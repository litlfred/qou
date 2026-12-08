---
# qou-ws1w
$schema: bean/1.0.0
title: 'O2: derive integer-Stokes → small-signed-real map (sign asymmetry + co-occurring 4 + tower); PARAMETER-FREE or it is a fit'
status: completed
type: task
priority: high
created_at: 2026-08-14T22:05:40Z
updated_at: 2026-08-14T22:24:38Z
parent: qou-fiag
---

---
**2026-08-14 — O2 FAILS (rigorous negative, grounded in the canonical witness).**
Probe computations/probes/aomega_o2_stokes_to_observable_mechanism.py (EXIT 0).
Three compounding obstructions: (1) individual S targets NOT robustly defined —
±1.262 CAL-3 uncertainty = 130× (muon) / 32× (proton) the value; the witness
itself says the sign flip is NOT established. (2) The one resolved quantity, the
swing S(μ)−S(p)=0.0491, is exactly c₃(μ)−c₃(p) — Vol(4₁) and A_ω cancel, so it is
A_ω-free. (3) Integrality (q3np, reinforced by M2 abelian spectrum): integer A_ω
cannot map to non-integer opposite-signed reals whose sign is unestablished
without free inputs. The natural ℏ_q² near-match is an unfalsifiable fit (~1% off,
2 free inputs, inside the ±1.262 band, uses no Stokes integer). No parameter-free
map; target ill-posed. ⇒ O1-remove fires. Audit:
docs/audits/2026-08-14-aomega-to-S-bridge-refuted-O2-negative.md
