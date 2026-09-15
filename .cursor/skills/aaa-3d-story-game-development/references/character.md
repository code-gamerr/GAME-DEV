# Character

Separate locomotion, combat orient, interaction, and ability components. Player owns input→intent; abilities consume intents. Enemies expose health/stagger/focus points via interfaces. Companions must not hard-lock player state without a channel.
