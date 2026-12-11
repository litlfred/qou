---
# qou-c3kt
$schema: bean/1.0.0
title: 'Colour-singlet framing phase for multi-baryon singlets (A,A,A): fix R-matrix normalisation κ and strand twist t separately'
status: completed
type: task
priority: normal
tags:
    - 8f-colour
created_at: 2026-12-04T16:10:00Z
updated_at: 2026-12-04T16:40:00Z
parent: qou-8lxd
---

Follow-up to PR #11305 (`ColourSingletFramingPhase.lean`). On three strands the singlet equation fixes only ν = κ⁶t³ = q⁶. On 3A strands the singlet (A,A,A) has full-twist eigenvalue q^{2c}, c = (3A² − 9A)/2, and normalisation κ^{3A(3A−1)} t^{3A}, which needs κ and t separately. The duality relation θ_{W*} = θ_W with Λ²W ≅ W* gives κ²t = q², the same equation. Find one more categorical relation (e.g. the quantum trace of θ_W against dim_q W = [3]_q) and prove the (A,A,A) framing phase is 1 for all A. Tier standard. No empirical input.

## 2026-12-04 — reframed and half done (PR #11305, head f94788b7375)
Correction to the body above: a summand isomorphic to 𝟙 has twist 1 by naturality, so the (A,A,A) framing phase is 1 for free. The real content is the constraint it adds. `singlet_pair_forces_su3_normalisation` (0 sorry): the baryon (1³) and two-baryon (2,2,2) singlet equations force κ¹⁸ = q⁻⁶, t⁹ = q²⁴, i.e. the SU(3) normalisation κ = q^{−1/3}, t = q^{8/3} up to roots of unity (not U(3)); `su3_normalisation_solves` shows consistency. Remaining: discharge the named hypothesis hJM6 (full twist acts on the 5-dim Specht module S^{(2,2,2)} of H₆(q) by q⁻⁶): build the seminormal rep, or prove the general Jucys–Murphy eigenvalue q^{2c(λ)} (Mathas 1999 Ch. 3). Owner ruling 2026-12-04 15:21Z: colour W stays a named hypothesis.

## 2026-12-04 — completed (PR #11305, head 9c6698b907e)
hJM6 discharged: `fullTwist_222` proves the full twist on S^{(2,2,2)} is q⁻⁶ via the Temperley–Lieb module on the five non-crossing matchings of six points (σ'_i = e_i − q⁻¹; σ'_1⋯σ'_5 = q⁻¹·P, P the hexagon rotation, P⁶ = 1; Hecke relations checked). `su3_normalisation_of_singlets` now has no hypothesis beyond the two singlet equations. `twist_eq_id_of_iso_unit`: twist is id on every object ≅ 𝟙, so the framing phase is 1 on every colour singlet at every baryon number.
