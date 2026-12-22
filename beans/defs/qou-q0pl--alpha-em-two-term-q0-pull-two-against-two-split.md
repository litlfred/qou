---
# qou-q0pl
$schema: bean/1.0.0
title: 'alpha_em vs the two-term q0 re-pin: q0 determinations split two-against-two ({m_p 1-term, alpha_B} vs {m_p 2-term, m_mu})'
status: todo
type: task
priority: high
tags:
    - alpha-em
    - q0
    - two-term-qed
    - compute-accuracy
created_at: 2026-11-20T16:00:00Z
updated_at: 2026-12-20T11:58:05Z
parent: qou-3l2l
---

Owner question (Carl, 2026-11-20): why did the two-term make alpha worse?
Audit: docs/audits/2026-11-20-alpha-em-two-term-q0-pull.md. Probe:
computations/probes/alpha_em_two_term_q0_pull_probe.py (70 dps, 5/5). PR #8562.

Measured: form-B d ln(1/alpha)/d ln q = 6.833390293 (bare q[9][10]: 1 + 2.6296
+ 3.2144 = 6.8440; d ln[n]_q/d ln q = n coth(n lam) - coth(lam)). Two-term pin
+11.170941 ppb => form-B resid -0.36523 -> +75.97018 ppb (linear account exact
to 5e-6 ppb). q* (alpha = CODATA 2022): form B +0.0534 ppb from one-term pin
(2.38 sigma_q, sigma_q = 0.02243 ppb), -11.117 ppb from two-term (-495.7 sigma),
-11.561 from muon. Pairs: m_mu vs m_p two-term 0.443 ppb (0.36 sigma); alpha_B vs
m_p one-term 2.38 sigma. CS tower q* +68.1 ppb (sides with neither).
Muon relation would need delta_mu = -211.2058 ppb (diagnostic only; -9.09e-5
alpha/pi, -3.97e-3 alpha^2) — no corpus object found supplying it.

Open:
- Owner decision (also qou-aemx): which alpha functional is canonical. Form B
  and CS tower are DIFFERENT functions of q (8/(12 pi) const vs pi^2(98/45)
  [2]_q/2 hbar^2; agree 2.3e-4 at q0, factor 0.23/2.9 at q=1.05/1.2).
- Owner decision: keep #8554 two-term re-pin (selection-scoped term) vs one-term.
- np_two_term_qed_mup_tension_probe.py docstring calls the RULED-OUT
  45[3]_q(1+dCS+8q dCS^2) PSLQ form 'QOU derived'; 2026-11-18 audit quotes it.
- alpha_em_anchor_preference_probe.py docstring/witness source carry the
  CODATA-2018 '0.245 ppb' (form A); 2022 value is -0.145 ppb.
- Not formalised: monotonicity of the form-B root in q on q > 1.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-20 — the two labelling items fixed in PR #16123 (https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
- np_two_term_qed_mup_tension_probe.alpha_em_inv_qou: docstring now says RULED OUT single-point PSLQ fit, comparison arm only.
- alpha_em_anchor_preference_probe: the "0.245 ppb" literals are now computed (0.145 ppb vs CODATA 2022). Issue #16122.
Still open, owner decisions: canonical α functional (form B vs CS tower, also qou-aemx); keep #8554 two-term re-pin or one-term. Not formalised: monotonicity of the form-B root in q on q > 1. The 2026-11-18 audit's quote of the 45·[3]_q form is left as written (audits are dated records).


## Triage 2026-12-22 (Bohr thread, https://claude.ai/code/session_01Qmmkt4sgoMU66tAbhNUM3z), not run
The first owner decision is already made: Form C is the canonical alpha form (owner-rulings 2026-12-15). The second, whether the proton pin of q0 uses the one-term or the two-term trace, is asked on a card in the Bohr thread (recommended: two-term, the 2026-11-21 scoreboard ruling). After the answer: re-measure Form C at that pin as a labelled comparison.

## 2026-12-22 owner chose the two-term pin; Form C re-measured (Bohr thread, https://claude.ai/code/session_01Qmmkt4sgoMU66tAbhNUM3z)
Prereg 832909ddb7b before the run; result commit 9654861e195, PR #17440, computations/probes/q0pl_formc_two_term_pin/. Form C 1/alpha residual vs CODATA 2022: -0.024 ppb at the one-term pin, +76.31 ppb at the two-term pin (about 500 sigma), all from the pin shift (slope 6.8334). Labelled tension, nothing wired. Both owner decisions are made, so this work item is now a recorded tension, no longer blocked on the owner.
