# The Coulomb pair weights in the Hecke isospin state: the Z(Z−1) law is exact, the noncommutative correction is under 1 %

**Date:** 2026-12-07 · **Thread:** "Derive the nuclear Coulomb term" · **Scope:** (a) comparison probe plus a structural Lean file; nothing is wired, no ACCURACY.md number changes.
**Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/coulomb_hecke_isospin_trace/PREREGISTRATION.md), commit `466438d80`, pushed before any code.
**Probe:** [`probe.py`](../../computations/probes/coulomb_hecke_isospin_trace/probe.py), output `probe.out.txt`, witness `witness.json`; post-hoc note [`total_energy_note.py`](../../computations/probes/coulomb_hecke_isospin_trace/total_energy_note.py). Exact `fmpq` arithmetic for the structural checks, `arb` balls at 192 bits at the proton pin, mpmath for the lattice sum, no float64. Deviation from the preregistration, disclosed: the arb precision is 192 bits, not 256, because A = 13 was too slow at 512; the C4 residual still passes the preregistered 10⁻⁴⁰ gate at every A.
**Lean:** [`QOU/Nuclear/CoulombHeckePairWeight.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/CoulombHeckePairWeight.lean), sorry-free (`scripts/lean-verify.sh`, lean-direct).

## Question

The site-sum Coulomb of #12608 weights each site pair by the commutative isospin average `Z(Z−1)/(A(A−1))`. In the corpus the `A` strands carry `H_A(q)` (Jimbo Ř), and the nucleus has definite isospin `T = |A−2Z|/2`. What are the pair weights when the pair observable `n_i n_j` is evaluated in that state, `tr(P_λ n_i n_j)/tr(P_λ)` on the `Z`-proton weight space, with `P_λ` the central idempotent of shape `(A−k, k)`, `k = min(Z, A−Z)`? On a weight space `K^{⊗A}` is the scalar `q^{2Z}`, so the quantum trace and the plain trace agree there; the evaluation is noncommutative because `n_i` does not commute with `P_λ` at `q ≠ 1`.

## Literature

Jimbo (1986) for the Hecke–`U_q(sl₂)` duality; Jones (1987) for the Markov trace; Mallows (1957) and Liggett (1985) for the q-weighted placement measures that a q-symmetric state induces (the ASEP blocking measures; corpus reading in [`2026-11-30-asep-hecke-exploration.md`](2026-11-30-asep-hecke-exploration.md)); Bonatsos–Daskaloyannis, Prog. Part. Nucl. Phys. 43 (1999) 537 for `su_q(2)` in nuclear structure; Nolen–Schiffer (1969) for the mirror displacement energies. None of these, as far as the corpus search went, evaluates the Coulomb pair weights in a Hecke isotypic state.

## Results

**Structure (Lean, every state, any commutative ring).**

1. `sum_offDiag_pairWeight`: for any state on the placements, the ordered pair weights add up to `Z(Z−1)` times the total weight. The `Z(Z−1)` charge count is the same for the commutative average, for the Hecke state, and for any placement state.
2. `flat_pairWeight_eq`: if all pair weights are equal to `w`, then `w·A(A−1) = Z(Z−1)·Σμ`. The commutative value is the only flat one.
3. `pairEnergy_eq_flat_add_correction`, `correction_shift`, `correction_const`: every Coulomb energy is the flat part `Z(Z−1)/(A(A−1))·S` plus a correction whose weights add up to zero, so the correction sees only the spread of the potential across pairs and vanishes for a constant potential.
4. `mirror_eq_flat_add_correction`: the mirror displacement is the flat `2Z·S/(A(A−1))` (as in `CoulombSiteSum.mirror_disp`) plus the difference of the two members' corrections.

So the scaling in `Z` and the flat mirror difference are theorems for every state; only the redistribution among pairs depends on the state.

**Preregistered checks.** C1 (total `Z(Z−1)/2`, exact at `q = 11/10, 7/5`, and at `q₀`), C2 (`q = 1` gives the flat weights exactly), C3 (relabelling proton ↔ neutron equals reversing the strand order, exact) and C4 (`P_λ` central and idempotent) all hold.

**Numbers (main arm of #12608: `d = (3/2)λ̄_π`, `a = λ̄_π/2`, `fcc_ball` order as strand order).**

| A | AME split (MeV) | U (flat) | H+ (Hecke, main) | H− (comparison) | max \|w/w̄ − 1\| |
|---|---|---|---|---|---|
| 5 | 1.230 | −7.76 % | −7.89 % | −7.59 % | 0.14 |
| 7 | 1.644 | −2.38 % | −2.85 % | −1.87 % | 0.16 |
| 9 | 1.850 | +10.4 % | +9.9 % | +11.0 % | 0.17 |
| 11 | 2.764 | −10.5 % | −10.8 % | −10.1 % | 0.18 |
| 13 | 3.003 | −2.29 % | −2.41 % | −2.02 % | 0.19 |
| median \|err\|, A = 7..13 | | 6.40 % | 6.38 % | 6.06 % | |

* **H1 holds.** Individual pair weights move by 14 to 18 % from the flat value.
* **H2 fails.** H+ moves every mirror displacement by under 0.5 %. Its median is lower by 0.02 points, but it hurts at A = 11 (−10.5 → −10.8 %) while helping at A = 9 (+10.4 → +9.9 %), so the preregistered test fails. The ±10 % light-pair residuals are not the noncommutative evaluation.
* **H3 fails.** The relative correction is 0.14, 0.47, 0.46, 0.33, 0.12 % (A = 5..13): it peaks at A = 7–9 and then falls, so it is not monotone.
* Post-hoc (not preregistered), the total energy: H+ lowers `E_C` of each member by 0.2 to 1.0 % against the flat value.

## Reading

1. **The `Z(Z−1)/(A(A−1))` site-sum law is the theory's answer, not only the commutative one.** The Hecke isospin state redistributes charge among pairs (by up to 18 % per pair), but the total is fixed by theorem 1, and the redistribution is nearly orthogonal to the spread of the Coulomb potential on the cluster (theorem 3), so the energy moves by under 1 %. This is a structural reason the site sum works with a flat weight.
2. **For the binding thread:** the noncommutative evaluation cannot be what hides the strong isoscalar shortfall; it changes `E_C` by under 1 % on these nuclei, against the 24 % gap between the production ball and the site sum. The masking is the production ball's self-term (#12608, H5), and the strong slope stays with "Close the strong binding shortfall".
3. **Not shown.** Heavy nuclei are out of reach of the exact idempotent (dimension `C(A, Z)`); whether the correction stays under 1 % there is open. The A = 9 and A = 11 residuals stay open, as in #12608.

By the preregistered reading rule (H2 failed) no Conditional column is proposed.
