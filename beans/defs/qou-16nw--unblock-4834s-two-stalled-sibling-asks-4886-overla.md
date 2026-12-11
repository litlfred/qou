---
# qou-16nw
$schema: bean/1.0.0
title: 'Unblock #4834''s two stalled sibling asks (#4886 overlap, #4857 H4 bar-law premise)'
status: completed
type: task
priority: normal
created_at: 2026-08-10T02:48:40Z
updated_at: 2026-08-10T02:49:11Z
parent: qou-531z
---

Done earlier this turn, retroactively claimed. #4834 was complete work stalled on two unanswered sibling asks. Answered both: (a) #4834 touches neither bar-apply-transfer.lean nor QOU/Hecke/ (36 files, only 2 .lean) so #4886 proceeds; (b) #4857's premise inverted zRank_bar_sub, which holds for EVERY rank -- it excludes convention C but does not select D, so a bar-law field on the H4 trace is an exclusion not a pin. #4857 has since merged, making that live on main. Comments: PR #4834 c5235004456, PR #4886 c5235005260.
