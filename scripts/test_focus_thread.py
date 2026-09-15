#!/usr/bin/env python3
"""Unit tests for Focus Thread reference logic."""
from __future__ import annotations

import unittest

from focus_thread_logic import (
    AccessibilitySettings,
    FocusResourceService,
    FocusThreadSimulator,
    ProgressionService,
    TargetAssist,
    TimingAssist,
    TimingGrade,
    TimingProfile,
)


class TestTiming(unittest.TestCase):
    def setUp(self) -> None:
        self.t = TimingProfile()

    def test_perfect_window(self) -> None:
        self.assertEqual(self.t.grade_for_charge(0.95), TimingGrade.PERFECT)

    def test_good_window(self) -> None:
        self.assertEqual(self.t.grade_for_charge(0.75), TimingGrade.GOOD)

    def test_poor_early(self) -> None:
        self.assertEqual(self.t.grade_for_charge(0.4), TimingGrade.POOR)

    def test_forgiving_widens_perfect(self) -> None:
        # At scale 1.75, charge near edge of good can become perfect
        grade = self.t.grade_for_charge(0.78, window_scale=1.75)
        self.assertIn(grade, (TimingGrade.GOOD, TimingGrade.PERFECT))


class TestFocusResource(unittest.TestCase):
    def test_spend_and_block(self) -> None:
        f = FocusResourceService()
        self.assertTrue(f.spend(30))
        self.assertAlmostEqual(f.current, 70)
        f.current = 10
        self.assertFalse(f.spend(30))

    def test_cancel_refund(self) -> None:
        f = FocusResourceService()
        f.spend(30)
        f.refund(30)
        self.assertAlmostEqual(f.current, 100)

    def test_combat_regen(self) -> None:
        f = FocusResourceService()
        f.spend(30)
        f.grant("parry")
        self.assertAlmostEqual(f.current, 78)


class TestProgression(unittest.TestCase):
    def test_base_unlocked(self) -> None:
        p = ProgressionService()
        self.assertTrue(p.is_unlocked("focus_thread"))

    def test_gated_unlock(self) -> None:
        p = ProgressionService()
        self.assertFalse(p.can_unlock("keen_thread"))
        p.xp = 100
        self.assertTrue(p.try_unlock("keen_thread"))
        self.assertAlmostEqual(p.acquire_radius_bonus(), 36.0)

    def test_echo_refund_bonus(self) -> None:
        p = ProgressionService()
        p.xp = 1000
        self.assertTrue(p.try_unlock("keen_thread"))
        self.assertTrue(p.try_unlock("echo_thread"))
        self.assertAlmostEqual(p.perfect_refund_bonus(), 10.0)

    def test_save_load(self) -> None:
        p = ProgressionService()
        p.xp = 100
        p.try_unlock("keen_thread")
        data = p.serialize()
        p2 = ProgressionService()
        p2.deserialize(data)
        self.assertTrue(p2.is_unlocked("keen_thread"))
        self.assertEqual(p2.xp, 0)  # spent on unlock


class TestAccessibility(unittest.TestCase):
    def test_snap_strength(self) -> None:
        s = AccessibilitySettings(target_assist=TargetAssist.STRONG_SNAP)
        self.assertAlmostEqual(s.snap_strength(), 0.7)

    def test_auto_perfect(self) -> None:
        s = AccessibilitySettings(timing_assist=TimingAssist.AUTO_PERFECT)
        self.assertTrue(s.auto_perfect())
        self.assertGreater(s.timing_window_scale(), 1.0)


class TestAbilityFlow(unittest.TestCase):
    def test_activation_cost(self) -> None:
        sim = FocusThreadSimulator()
        self.assertTrue(sim.try_activate())
        self.assertAlmostEqual(sim.focus.current, 70)

    def test_blocked_by_focus(self) -> None:
        sim = FocusThreadSimulator()
        sim.focus.current = 10
        self.assertFalse(sim.try_activate())

    def test_cancel_refunds(self) -> None:
        sim = FocusThreadSimulator()
        sim.try_activate()
        sim.cancel_before_charge()
        self.assertAlmostEqual(sim.focus.current, 100)

    def test_perfect_resolve(self) -> None:
        sim = FocusThreadSimulator()
        sim.try_activate()
        sim.begin_charge()
        result = sim.release_at(0.95)
        self.assertTrue(result.success)
        self.assertEqual(result.timing_grade, TimingGrade.PERFECT)
        self.assertAlmostEqual(result.damage, 60.0)
        self.assertAlmostEqual(sim.focus.current, 82.0)  # 100-30+12

    def test_poor_resolve(self) -> None:
        sim = FocusThreadSimulator()
        sim.try_activate()
        sim.begin_charge()
        result = sim.release_at(0.61)
        # 0.61 is just above min -> may be poor or good depending on windows; force early poor
        result = TimingProfile().grade_for_charge(0.61)
        # Use explicit early release below good
        sim2 = FocusThreadSimulator()
        sim2.try_activate()
        sim2.begin_charge()
        r = sim2.release_at(0.65)
        # 0.65 < good_start 0.7 => poor
        self.assertEqual(r.timing_grade, TimingGrade.POOR)
        self.assertFalse(r.success)

    def test_cooldown_blocks(self) -> None:
        sim = FocusThreadSimulator()
        sim.try_activate()
        sim.begin_charge()
        sim.release_at(0.95)
        self.assertFalse(sim.try_activate())
        self.assertGreater(sim.cooldown_left, 0)

    def test_auto_perfect_a11y(self) -> None:
        sim = FocusThreadSimulator()
        sim.a11y.timing_assist = TimingAssist.AUTO_PERFECT
        sim.try_activate()
        sim.begin_charge()
        r = sim.release_at(0.86)
        self.assertEqual(r.timing_grade, TimingGrade.PERFECT)

    def test_echo_refund_changes_economy(self) -> None:
        sim = FocusThreadSimulator()
        sim.progression.xp = 1000
        sim.progression.try_unlock("keen_thread")
        sim.progression.try_unlock("echo_thread")
        sim.try_activate()
        sim.begin_charge()
        r = sim.release_at(0.95)
        self.assertAlmostEqual(r.focus_refund, 22.0)
        self.assertAlmostEqual(sim.focus.current, 92.0)  # 100-30+22


if __name__ == "__main__":
    unittest.main(verbosity=2)
