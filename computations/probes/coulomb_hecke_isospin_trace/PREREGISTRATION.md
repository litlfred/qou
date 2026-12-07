# Preregistration: Coulomb pair weights from the Hecke isospin trace

**Date:** 2026-12-07 · **Thread:** "Derive the nuclear Coulomb term" · **Follows:** the site-sum Coulomb
of issue #12608 ([`2026-12-07-coulomb-site-sum-all-mirror-pairs.md`](../../../docs/audits/2026-12-07-coulomb-site-sum-all-mirror-pairs.md))
and the α-step diagnosis (`2026-12-07-alpha-q-structure.md`, branch `claude/project-thread-b0ehrb`).
Committed before any probe code exists. Scope (a): a comparison probe; nothing is wired.

## Question

The site-sum Coulomb weights every site pair by the commutative isospin average
`w̄ = Z(Z−1)/(A(A−1))`: every placement of `Z` protons on the `A` ordered sites equally likely. In the
corpus the `A` nucleon strands carry the Hecke algebra `H_A(q)` (Jimbo Ř, eigenvalues `q`, `−q⁻¹`), and
the nucleus is a state of definite isospin. Evaluate the same pair observable in that state instead:

    w_ij(Z, A; q) = tr(P_λ n_i n_j) / tr(P_λ),   restricted to the Z-proton weight space V_Z,

with `n_i` the proton projector on site `i` (`|1⟩⟨1|`, the K = diag(1, q²) weight-`q²` state), and `P_λ` the
central idempotent of `H_A(q)` for the two-row shape `λ = (A−k, k)`, `k = min(Z, A−Z)` (ground isospin
`T = |A−2Z|/2`). On `V_Z` the site weight `K^{⊗A}` is the scalar `q^{2Z}`, so the quantum trace and the
plain trace agree there and no further weight enters. `n_i` does not commute with `P_λ` when `q ≠ 1`:
this is the noncommutative evaluation. Then

    E_C^H(Z, A) = Σ_{i<j} w_ij · V(r_ij),

on the same sites, order, potential and lengths as the main arm of #12608: `fcc_ball(A)` sites in its
order (radial, then lexicographic) as the strand order, spacing `d = (3/2)λ̄_π`, Yukawa-smeared range
`a = λ̄_π/2`, α from `solve_form_b_alpha_inv(q₀)`, proton pin `q₀`. `P_λ` is built from the sum of the
multiplicative Jucys–Murphy elements `L₁ = 1`, `L_{m+1} = Ř_m L_m Ř_m`, which acts on `S^{(A−k,k)}` as
`Σ_boxes q^{2·content}` (distinct for distinct `k` at generic `q`).

## Arms (fixed now)

* **U** (baseline): `w̄`, the #12608 main arm, recomputed here.
* **H+** (main): proton = the weight-`q²` basis state, `q = q₀`.
* **H−** (comparison): proton = the weight-`1` basis state. By check C3 this equals H+ with the strand
  order reversed.

Mirror pairs: every AME2020 measured T = ½ pair with A = 5, 7, 9, 11, 13 (A ≤ 13 keeps `dim V_Z ≤ 1716`).
Displacement `ΔE = E(Z+1, A) − E(Z, A)`, `A = 2Z+1`; both members use the same shape `(Z+1, Z)`.

## Checks (structural; must hold, else the code is wrong)

* **C1.** `Σ_{i<j} w_ij = Z(Z−1)/2` exactly, at rational `q ∈ {11/10, 7/5}` (exact arithmetic) and at `q₀`
  (to working precision). Reason: on `V_Z`, `Σ_i n_i = Z` and `n_i² = n_i`, for any state.
* **C2.** At `q = 1`, `w_ij = w̄` for every pair (the idempotent is S_A-central).
* **C3.** Label swap equals order reversal: `w^{H−}_{ij}(Z) = w^{H+}_{A+1−i, A+1−j}(Z)` (flip every strand
  and reverse the order sends `Ř_m` to `Ř_{A−m}` and fixes central idempotents).
* **C4.** `P_λ` commutes with every `Ř_m` and is idempotent (residual below 10⁻⁴⁰ at 256-bit precision).

## Hypotheses (outcomes not known when written)

* **H1.** At `q₀` the weights are not uniform: `max_ij |w_ij/w̄ − 1| > 10⁻³` for every pair studied.
* **H2.** H+ improves on U: median `|ΔE/ΔE_AME − 1|` over A = 7..13 is lower for H+ than for U, **and**
  `|err|` falls at both A = 9 and A = 11 (U: +10.4 %, −10.5 %).
* **H3.** The relative correction `|ΔE^{H+}/ΔE^U − 1|` decreases from A = 5 to A = 13.

Reading rule: if H2 fails, no Conditional column is proposed from H+ and the result is recorded as
negative. If H1 fails, the Hecke evaluation reproduces the commutative average and the Z(Z−1) site sum is
the noncommutative answer as well (a positive structural result). AME2020 is the comparison boundary
only; no number is fitted, and no measured value enters any Lean statement.

## Literature

Jimbo, Lett. Math. Phys. 11 (1986) 247 (Hecke–U_q(sl₂) duality); Jones, Ann. Math. 126 (1987) 335
(Markov trace); Mallows, Biometrika 44 (1957) 114 and Liggett, *Interacting Particle Systems* (1985)
(the q-weighted placement measures that a q-symmetric state induces, ASEP blocking measures; corpus
reading in [`2026-11-30-asep-hecke-exploration.md`](../../../docs/audits/2026-11-30-asep-hecke-exploration.md));
Bonatsos–Daskaloyannis, Prog. Part. Nucl. Phys. 43 (1999) 537 (su_q(2) in nuclear structure);
Nolen–Schiffer, Ann. Rev. Nucl. Sci. 19 (1969) 471 (mirror displacement energies).
