# Proton law: can the −12 come from the first term? (P3 charts, A truncated cone)

Preregistration: `computations/probes/proton_chart_cone_constant/PREREGISTRATION.md` (bfb3b8912, before the first run).
Probe: `probe.py` (exact sympy); result: `result.json`. Plan: `docs/audits/2026-12-15-proton-law-plan-of-attack.md` §3 item 4, §4 P3.

## Literature first
- Weight-0 versus weight-2: Suslin's exact sequence 0 → Tor(F*,F*)~ → K₃^ind(F) → B(F) → 0, where the kernel is the
  unique nontrivial extension of Tor(F*,F*) = Tor(μ_F, μ_F) by ℤ/2 (Suslin 1991; see Zickert, arXiv 0910.4005).
- The Borel regulator on B(F) ⊗ ℚ is injective (Borel), so a rational, weight-0 constant cannot be the regulator of a
  Bloch class unless that class is torsion.
- Irrationality of Vol(4₁) = (3√3/2)·L(χ₋₃, 2) is, as far as this search found, not proved. So "Vol-free" below means
  free of the formal Bloch class ι(4[ζ]) in the ring-first relation of PR 14717, not a transcendence claim.

## Result (both negative, as the prior expected)
**P3.** Expand F_Bor = c₀ + c₁χ + c₂χ² + … at q = 1 in each declared chart (4 trials, of which X² = (q−1)²/q and q·ħ²
coincide, so 3 distinct):

| chart χ | c₀ | c₁ | c₂ | constant of first summand |
|---|---|---|---|---|
| ħ = 1 − q⁻¹ | 6 | −18 | 29 | 58·Vol |
| h = q − 1 | 6 | −18 | 47 | 94·Vol |
| X, X² = (q−1)²/q | 6 | −18 | 38 | 76·Vol |

Every coefficient multiplies Vol: the first summand 2·Vol·F_Bor/χ² is homogeneous of weight 2 in every chart, so no chart
produces a weight-0 constant. The −12 stays a separate input. (c₀ = 6 = F_Bor(1) and c₁ = −18 are chart-independent,
as they must be to this order.)

**A.** The truncated cone gives F(1) − 2F(pᴺ) + F(p²ᴺ) (`cone_double_telescope`, proved on main; re-checked exactly at
N = 3). Every boundary term is a value of the volume function, so it lies on the regulator line; the only constant is
−F(0), which is 0 for the volume function. No weight-0 constant appears.

## What this settles
The −12 cannot come from re-expanding or truncating the first term. Any derivation must supply a weight-0 class of its
own. On the Bloch side the only rational candidates are torsion: for F = ℚ(ζ₆), μ_F = μ₆, so Tor(μ_F, μ_F)~ has order
2·6 = 12. This is **a reading, not a derivation**: it shares the counting family of 12 = 2|S₃| and is a look-elsewhere
hit until some map sends the proton class to that kernel with coefficient −1. It is recorded here and not promoted.

## Status of the plan
Ruled out: P3, A (this note); 1-loop torsion (PR 14723). Open: C (Habiro-ring frame), L5 (sign Plancherel weight),
and the torsion reading above, which needs an owner card before any further work.
