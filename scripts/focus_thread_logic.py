"""Focus Thread reference logic (mirrors game/focus_thread GDScript contracts).

Used for headless unit tests in CI/cloud where a display may be unavailable.
Numbers and rules match the Godot data layer defaults.
"""
from __future__ import annotations

from dataclasses import dataclass, field
from enum import Enum, auto
from typing import Dict, List, Optional, Set


class TimingGrade(str, Enum):
    POOR = "poor"
    GOOD = "good"
    PERFECT = "perfect"


class TargetAssist(Enum):
    MANUAL = auto()
    SOFT_SNAP = auto()
    STRONG_SNAP = auto()
    AUTO_TARGET = auto()


class TimingAssist(Enum):
    STANDARD = auto()
    FORGIVING = auto()
    VERY_FORGIVING = auto()
    AUTO_PERFECT = auto()


@dataclass
class TimingProfile:
    min_charge_sec: float = 0.6
    good_start_sec: float = 0.7
    perfect_start_sec: float = 0.85
    perfect_end_sec: float = 1.05
    good_end_sec: float = 1.15
    max_charge_sec: float = 1.25
    time_scale: float = 0.35

    def grade_for_charge(self, charge_sec: float, window_scale: float = 1.0) -> TimingGrade:
        e = max(0.0, window_scale - 1.0)
        p0 = self.perfect_start_sec - (self.perfect_start_sec - self.good_start_sec) * e * 0.5
        p1 = self.perfect_end_sec + (self.good_end_sec - self.perfect_end_sec) * e * 0.5
        g0 = self.good_start_sec - (self.good_start_sec - self.min_charge_sec) * e
        g1 = self.good_end_sec + (self.max_charge_sec - self.good_end_sec) * e
        if charge_sec < self.min_charge_sec:
            return TimingGrade.POOR
        if p0 <= charge_sec <= p1:
            return TimingGrade.PERFECT
        if g0 <= charge_sec <= g1:
            return TimingGrade.GOOD
        return TimingGrade.POOR


@dataclass
class SkillDefinition:
    focus_cost: float = 30.0
    cooldown_sec: float = 8.0
    base_damage: float = 40.0
    perfect_damage_mult: float = 1.5
    good_damage_mult: float = 1.0
    poor_damage_mult: float = 0.6
    perfect_stagger: float = 1.4
    good_stagger: float = 1.0
    poor_stagger: float = 0.5
    perfect_focus_refund: float = 12.0
    interrupt_focus_fraction: float = 0.5
    require_line_of_sight: bool = True
    max_acquire_distance: float = 18.0
    acquire_screen_radius_px: float = 72.0
    timing: TimingProfile = field(default_factory=TimingProfile)


@dataclass
class UpgradeDefinition:
    upgrade_id: str
    display_name: str
    level: int
    description: str
    acquire_radius_bonus_px: float = 0.0
    perfect_refund_bonus: float = 0.0
    allow_twin_thread: bool = False
    reveal_hidden_focus_points: bool = False
    requires: List[str] = field(default_factory=list)


@dataclass
class AccessibilitySettings:
    target_assist: TargetAssist = TargetAssist.SOFT_SNAP
    timing_assist: TimingAssist = TimingAssist.STANDARD
    hold_to_charge: bool = True
    cursor_scale: float = 1.0
    high_contrast: bool = False
    reduced_shake: bool = False
    reduced_effects: bool = False
    reduced_time_compression: bool = False
    visual_timing_cues: bool = True
    audio_timing_cues: bool = True
    skill_volume_db: float = 0.0

    def timing_window_scale(self) -> float:
        return {
            TimingAssist.STANDARD: 1.0,
            TimingAssist.FORGIVING: 1.35,
            TimingAssist.VERY_FORGIVING: 1.75,
            TimingAssist.AUTO_PERFECT: 2.5,
        }[self.timing_assist]

    def time_scale_blend(self) -> float:
        return 0.55 if self.reduced_time_compression else 1.0

    def snap_strength(self) -> float:
        return {
            TargetAssist.MANUAL: 0.0,
            TargetAssist.SOFT_SNAP: 0.35,
            TargetAssist.STRONG_SNAP: 0.7,
            TargetAssist.AUTO_TARGET: 1.0,
        }[self.target_assist]

    def auto_perfect(self) -> bool:
        return self.timing_assist == TimingAssist.AUTO_PERFECT


@dataclass
class FocusResult:
    success: bool = False
    timing_grade: TimingGrade = TimingGrade.POOR
    target_id: Optional[str] = None
    damage: float = 0.0
    damage_multiplier: float = 1.0
    stagger: float = 0.0
    focus_refund: float = 0.0
    contextual_action: str = "sever"
    reason: str = ""


UPGRADES: List[UpgradeDefinition] = [
    UpgradeDefinition("focus_thread", "Focus Thread", 1, "Base targeting + sever."),
    UpgradeDefinition(
        "keen_thread", "Keen Thread", 2, "Wider acquisition.", acquire_radius_bonus_px=36.0, requires=["focus_thread"]
    ),
    UpgradeDefinition(
        "echo_thread", "Echo Thread", 3, "Perfect refunds more Focus.", perfect_refund_bonus=10.0, requires=["keen_thread"]
    ),
    UpgradeDefinition(
        "twin_thread", "Twin Thread", 4, "Perfect chains nearby.", allow_twin_thread=True, requires=["echo_thread"]
    ),
    UpgradeDefinition(
        "deep_thread",
        "Deep Thread",
        5,
        "Reveals hidden focus points.",
        reveal_hidden_focus_points=True,
        requires=["twin_thread"],
    ),
]

XP_COST = {1: 0, 2: 100, 3: 200, 4: 350, 5: 500}


class FocusResourceService:
    def __init__(self, maximum: float = 100.0) -> None:
        self.maximum = maximum
        self.current = maximum
        self.regen = {"hit": 4.0, "perfect_dodge": 6.0, "parry": 8.0, "weak_point": 7.0}

    def can_afford(self, cost: float) -> bool:
        return self.current + 1e-4 >= cost

    def spend(self, cost: float) -> bool:
        if not self.can_afford(cost):
            return False
        self.current = max(0.0, min(self.maximum, self.current - cost))
        return True

    def refund(self, amount: float) -> None:
        self.current = max(0.0, min(self.maximum, self.current + amount))

    def grant(self, kind: str) -> None:
        self.refund(self.regen[kind])


class ProgressionService:
    def __init__(self) -> None:
        self.unlocked: Set[str] = set()
        self.xp = 0
        self.catalog = {u.upgrade_id: u for u in UPGRADES}
        self.unlock("focus_thread")

    def is_unlocked(self, upgrade_id: str) -> bool:
        return upgrade_id in self.unlocked

    def can_unlock(self, upgrade_id: str) -> bool:
        if upgrade_id in self.unlocked:
            return False
        defn = self.catalog[upgrade_id]
        if any(r not in self.unlocked for r in defn.requires):
            return False
        return self.xp >= XP_COST[defn.level]

    def unlock(self, upgrade_id: str) -> bool:
        if upgrade_id in self.unlocked:
            return False
        defn = self.catalog[upgrade_id]
        if any(r not in self.unlocked for r in defn.requires):
            return False
        self.unlocked.add(upgrade_id)
        return True

    def try_unlock(self, upgrade_id: str) -> bool:
        if not self.can_unlock(upgrade_id):
            return False
        self.xp -= XP_COST[self.catalog[upgrade_id].level]
        return self.unlock(upgrade_id)

    def acquire_radius_bonus(self) -> float:
        return sum(self.catalog[i].acquire_radius_bonus_px for i in self.unlocked)

    def perfect_refund_bonus(self) -> float:
        return sum(self.catalog[i].perfect_refund_bonus for i in self.unlocked)

    def allows_twin_thread(self) -> bool:
        return "twin_thread" in self.unlocked

    def reveals_hidden(self) -> bool:
        return "deep_thread" in self.unlocked

    def serialize(self) -> Dict:
        return {"unlocked": sorted(self.unlocked), "xp": self.xp}

    def deserialize(self, data: Dict) -> None:
        self.unlocked = set(data.get("unlocked", []))
        self.xp = int(data.get("xp", 0))
        if "focus_thread" not in self.unlocked:
            self.unlock("focus_thread")


class FocusThreadSimulator:
    """Minimal state machine used by tests — mirrors FocusThreadAbility."""

    class State(Enum):
        IDLE = auto()
        ACQUIRING = auto()
        LOCKED = auto()
        CHARGING = auto()
        COOLDOWN = auto()

    def __init__(self) -> None:
        self.skill = SkillDefinition()
        self.focus = FocusResourceService()
        self.progression = ProgressionService()
        self.a11y = AccessibilitySettings()
        self.state = self.State.IDLE
        self.cooldown_left = 0.0
        self.charge_time = 0.0
        self.spent_on_open = 0.0
        self.locked_target: Optional[str] = None
        self.last_result: Optional[FocusResult] = None

    def try_activate(self, target: Optional[str] = "enemy_a") -> bool:
        if self.state not in (self.State.IDLE, self.State.COOLDOWN):
            return False
        if self.cooldown_left > 0:
            return False
        if not self.focus.spend(self.skill.focus_cost):
            return False
        self.spent_on_open = self.skill.focus_cost
        self.state = self.State.ACQUIRING
        if target:
            self.locked_target = target
            self.state = self.State.LOCKED
        return True

    def begin_charge(self) -> None:
        assert self.state == self.State.LOCKED
        self.charge_time = 0.0
        self.state = self.State.CHARGING

    def cancel_before_charge(self) -> None:
        assert self.state in (self.State.ACQUIRING, self.State.LOCKED)
        self.focus.refund(self.spent_on_open)
        self.spent_on_open = 0.0
        self._enter_cooldown()

    def release_at(self, charge_sec: float) -> FocusResult:
        assert self.state == self.State.CHARGING
        scale = self.a11y.timing_window_scale()
        grade = (
            TimingGrade.PERFECT
            if self.a11y.auto_perfect() and charge_sec >= self.skill.timing.perfect_start_sec
            else self.skill.timing.grade_for_charge(charge_sec, scale)
        )
        mult = {
            TimingGrade.PERFECT: self.skill.perfect_damage_mult,
            TimingGrade.GOOD: self.skill.good_damage_mult,
            TimingGrade.POOR: self.skill.poor_damage_mult,
        }[grade]
        stag = {
            TimingGrade.PERFECT: self.skill.perfect_stagger,
            TimingGrade.GOOD: self.skill.good_stagger,
            TimingGrade.POOR: self.skill.poor_stagger,
        }[grade]
        refund = 0.0
        if grade == TimingGrade.PERFECT:
            refund = self.skill.perfect_focus_refund + self.progression.perfect_refund_bonus()
            self.focus.refund(refund)
        result = FocusResult(
            success=grade != TimingGrade.POOR,
            timing_grade=grade,
            target_id=self.locked_target,
            damage=self.skill.base_damage * mult,
            damage_multiplier=mult,
            stagger=stag,
            focus_refund=refund,
            reason="" if grade != TimingGrade.POOR else "poor_timing",
        )
        self.last_result = result
        self._enter_cooldown()
        return result

    def _enter_cooldown(self) -> None:
        self.cooldown_left = self.skill.cooldown_sec
        self.state = self.State.COOLDOWN
        self.locked_target = None
        self.charge_time = 0.0
        self.spent_on_open = 0.0
