---
# qou-8xyf
$schema: bean/1.0.0
title: 'Probe 10_123 near-positive Habiro sum: c_k to k~20, negative-mass bound for a squeeze'
status: todo
type: task
created_at: 2026-11-27T14:54:15Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-frv1
---

From audit docs/audits/2026-11-27-knot-volume-conjecture.md section 7. PR #9456.

## 2027-01-01T17:50:00Z — drain verdict (thread "5₂ Kashaev: algebraic route and horn split", epic qou-frv1 drain; main 0745b2f493e)
**Open, computational.** Needs the cyclotomic (Habiro) expansion of the coloured Jones of 10₁₂₃ to k ≈ 20. Nothing on main computes it yet (the 8₁₈ sign result is in `EightEighteenHabiroSign.lean`). Tractable but heavy. Not started in this drain; left todo for a compute lane.

## 2027-01-01T20:10Z — c_k(10₁₂₃) extended to k = 16; negatives stay sparse and negligible (thread "5₂ Kashaev: algebraic route and horn split")
Exact Habiro coefficients c_0..c_16 of 10₁₂₃ = closure of (σ₀σ₁⁻¹)⁵, by triangular solve with exact division (Habiro integrality checked at every step). This was previously done to k = 13.
The solver is the one on main (`weaving_habiro_coefficients.py`), with the Laurent arithmetic moved to FLINT and normalisation made lazy, about 2.5× faster.
The cost still doubles per k (c_16 took 1151 s cumulative), so k = 20 needs roughly another 4 h, or a compiled state sum.
Data, scripts and output: /mnt/project-files/volume-conjecture-drain-2027-01-01/ (c10123.json, h10123f.py, an10123.py, analysis-K16.txt).
Cross-check: ⟨10₁₂₃⟩_14 = 5.62580612892e16, agreeing with the audit's value.
- **Signs of c_k(ζ_M), k ≤ 16, M = k+1..120:** strictly negative only at (k, M) = (1, 5), (6, 14), (13, 28), with values −0.562, −0.370, −0.316. Those are O(1), while the positive values are large.
  There are exact zeros at (1, 4), (1, 6), (2, 6). No new negatives appear for k = 14, 15, 16.
- **Kashaev-point Habiro terms t_k(N) = c_k(ζ_N)∏4sin²(πj/N), N ≤ 17:** negative terms occur only at N = 5 (k = 1) and N = 14 (k = 6).
  Negative mass over max term: 1.5·10⁻⁶ at N = 5 and 8.5·10⁻¹⁷ at N = 14. Zero at every other N ≤ 17.
  So ⟨10₁₂₃⟩_N is term-wise positive for N = 6..13 and 15..17.
- (2π/N)·log⟨10₁₂₃⟩_N − Vol: +0.224, +0.245, +0.261, +0.274 at N = 14..17. Still rising, so no limit can be read off (as the audit said).
**Verdict.** Empirically, the squeeze route for 10₁₂₃ survives to N = 17. The negatives are isolated, of size O(1) in c_k, and their mass is negligible against the max term.
A proof still needs a uniform statement for all N, e.g. that c_k(ζ_N) > −C for k < N, or a bound of the negative mass by o(max term). None is in sight; stays open.
Next step if pursued: a compiled (C/FLINT) state sum to reach k ≈ 25, and a search for the pattern (1,5), (6,14), (13,28) → next negative.
