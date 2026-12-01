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
