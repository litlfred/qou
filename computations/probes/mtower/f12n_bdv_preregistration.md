# F12n-BDV pre-registration: formalise the Bichon–De Rijdt–Vaes rank step in Lean

2026-12-01. Owner, verbatim (relayed by the lead): *"work on lean BDV proof"*. The rank τ(V₁) = 2
is recorded as derived (#10667, #10678). The BDV step itself is cited in
`f12n_trace_classification.lean`, and this probe replaces as much of that citation as possible
with Lean.

## Claims to prove (sorry-free, standard axioms, lean-direct)

All statements are about E ∈ GL_n(ℂ), with ‖E‖² = Σ_ij |E_ij|².

- **B1 (cup/cap from E).** The cup is X = E⁻¹ ∈ V⊗V and the cap is the bilinear form E.
  - The zigzag identities hold.
  - The loop value is tr(E⁻¹Eᵗ).
  - U = cup∘cap satisfies U² = tr(E⁻¹Eᵗ)·U and the Temperley–Lieb relation U₁U₂U₁ = U₁ on V^{⊗3}.
  - So a rank-n representation of TL(δ) with δ = tr(E⁻¹Eᵗ) is built from E. The Bichon/EO
    condition is δ = −[2]_q.
- **B2 (dagger compatibility gives the Ē-condition).** If cap = λ·conj(cup), entrywise
  E = λ·conj(E⁻¹), then E·Ē = λ·I.
- **B3 (loop and Frobenius norm).** If E·Ē = c·I, then c·tr(E⁻¹Eᵗ) = ‖E‖².
- **B4 (Cauchy–Schwarz, no spectral theory).** If E·Ē = c·I, then n·|c| ≤ ‖E‖². Proof:
  n = tr(E·E⁻¹) and E⁻¹ = c⁻¹Ē, then |ab| ≤ (|a|² + |b|²)/2 entrywise.
- **B5 (chain).** Assume B1's condition δ = −[2]_q with q > 0, and E·Ē = c·I. Then:
  - c is real and negative, with c = −‖E‖²/[2];
  - n ≤ [2]_q;
  - c^n = |det E|² > 0, so n is even;
  - with n ≥ 2, n = 2 whenever [2]_q < 4.
- **B6 (q₀ chain end to end).** At the probes' q₀ = 110998/100000, with B5's hypotheses, n = 2.

## What stays cited, as single named premises

- **P-EO (classification direction).** Every fibre functor on Rep U_q(sl₂) (q not a root of unity)
  is isomorphic to the one built from some (V, E) with Tr(E(Eᵗ)⁻¹) = −q − q⁻¹. Source:
  Etingof–Ostrik, arXiv math/0302130, §Examples ("the fiber functors on C_q are classified by a
  vector space V and a bilinear form E such that Tr(E(E^t)^{-1}) = −q−q^{-1}"); Bichon,
  arXiv math/0111114.
- **P-TL (universality).** Rep U_q(sl₂) is the idempotent completion of TL(−[2]), so a TL
  representation determines a tensor functor.
- **P-dag (unitary ⇒ dagger-compatible duality).** In a unitary fibre functor, the cap on the
  self-dual V₁ is a scalar multiple of the adjoint of the cup. Source: BDV, arXiv math/0502018,
  Thm "fiberao" / Cor. "moneqao": unitary fibre functors are the A_o(F₁) with F₁F̄₁ = c₁·1.

Numbers checked by these steps: none fitted; q₀ is the existing anchor. No new choice is made.

## Results (2026-12-01)

Lean: `f12n_bdv_rank_two.lean` (namespace `F12nBDV`). lean-direct exit 0, standard axioms only, no
sorry. All of B1–B6 are proved as pre-registered.

| claim | Lean |
|---|---|
| B1 | `zigzag_left`, `zigzag_right`, `loop_eq_trace`, `U_sq`, `TL_relation` |
| B2 | `dagger_gives_conj_condition` |
| B3 | `inv_eq_conj`, `loop_frob` |
| B4 | `cross_le`, `rank_le_frob` |
| B5 | `c_ne_zero`, `det_conj_condition`, `bdv_rank_bound`, `bdv_rank_two` |
| B6 | `bdv_rank_two_q0` |
| consistency | `standard_E_satisfies`: E = antidiag(1, −q⁻¹) meets every hypothesis, with c = −q⁻¹ |

How the proofs go:

- **B4** needs no spectral theorem. Use n = tr(E·E⁻¹) and E⁻¹ = c⁻¹Ē, then the entrywise bound
  |E_ij||E_ji| ≤ (|E_ij|² + |E_ji|²)/2.
- **B5** uses n ≥ 1 only. Evenness (from c^n = |det E|² > 0 with c real and negative) excludes
  n = 1, so the separate EO bound n ≥ 2 is not needed.
- **BDV's normalisation is derived, not cited.** The relation Tr(F*F) = [2]_q ⇔ c = −1 comes out
  of B3: c = −‖E‖²/[2]_q.

Still cited, exactly the three named premises above:

- **P-EO**: every fibre functor arises from some E;
- **P-TL**: TL universality;
- **P-dag**: a unitary functor's cap is λ times the conjugate of its cup.

The matrix and arithmetic content of BDV's rank bound is now fully in Lean.
