# A repulsive partner for the strand-pair bond: the algebra closes, the strength c does not (bean `qou-mbfv`)

**Date:** 2026-12-05 · follows PR #12063 · **Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/repulsive_partner_bond/PREREGISTRATION.md) (committed first) · **Probe:** `repulsive_partner_probe.py`, witness `repulsive-partner.witness.json`. Scope (a); nothing wired; no measured value used.

**Literature first.** Reid soft core, Argonne v18, Nijmegen: a fitted S-wave repulsive core of range about 0.4–0.5 fm. Brueckner/G-matrix: the core, with Pauli blocking, produces saturation. The corpus's own exchange-sign content: Pauli hidden channels (4 of 5 at A = 2, `gap1_4he_wigner_pauli_12q`). None of those sources derives a core from the strands; the Lean fact `bondAmp_lt_amp` says a k'-strand bond is strictly shorter-ranged than a k-strand one.

**Model.** V(r) = −ε e^{−2r/λ̄} + η e^{−k'r/λ̄}, k' ∈ {3, 4}, c = η/ε. Equilibrium r_e = λ̄·ln(k'c/2)/(k'−2). Curvature at the minimum is 2(k'−2)·ε e^{−2r_e}/λ̄², which for k' = 4 is exactly the formal 4ε e^{−2d}/λ̄² of PR #12063.

**Results.**
1. **A real ħω exists once c is given, and for k' = 4 it equals the earlier formal value** (28–35 MeV at A = 3 for the two unit choices; Q1 held). So the anti-spring finding is resolved by the repulsive term; what remains missing is c.
2. **Needed strength (no fit):** c = e³/2 = 10.04 (k' = 4) or 2.99 (k' = 3) for r_e = 3/2 λ̄; 9.55 and 2.91 for d* = 1.4746 (Q2 held).
3. **Corpus counts as c** (16 candidates: hidden-channel counts 4/5, 4, 5, 41, 42, 461; [2]_q₀, [3]_q₀; q₀ⁿ, n = 1..8): none for k' = 4; for k' = 3 only c = [3]_q₀ lands (r_e = 1.5185 λ̄, +2.98 % from d*, +1.2 % from 3/2). **That is a selection hazard**: 32 trials, a ±3 % window, a hit is expected by chance. It is not a derivation. (Q3, Q4 held: at most one hit.)
4. Post hoc and not preregistered: k' = 3 with c = 3 gives r_e = ln(9/2) = 1.504 λ̄, within 0.3 % of 3/2. Noted as a lead only; c = 3 has no corpus derivation here.

**Scope.** The negative: nothing in the corpus counting reviewed here derives the repulsive strength. The positive: the strand-pair exponential family already contains the Morse-like closure, so the missing object is the single dimensionless c (and which k'). Next: the bond energy unit ε, then the mass ratio.
