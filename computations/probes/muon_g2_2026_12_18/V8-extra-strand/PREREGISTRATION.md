# V8 preregistration: a photon outside B₃ (an extra strand)

Written 2026-12-25 ~14:17Z, before any V8 computation or Lean. Convention: δ = q + q⁻¹,
σᵢ^{±1} = q^{±1} − eᵢ, real q > 0. The lepton words sit in B₃ ⊂ B₄ on strands 1–3 (σ₁, σ₂), and the
photon gets strand 4 (σ₃). Rule: the candidate vertices are fixed here, and none is chosen by its result.

## Candidate vertices (fixed now)
- **X1 = σ₂σ₃⁻¹**: the magnetic shape V moved to lepton strand 3 and photon strand 4 (exponent-balanced).
- **X2 = A₄ = σ₃σ₂σ₁²σ₂σ₃**: the photon strand makes a full loop around all three lepton strands. It is
  pure and commutes with B₃.
- **X3 = A₃₄ = σ₃²**: the photon strand winds once around lepton strand 3 (pure).

## Tests
- **T1 (tree, Markov trace on TL₄ via the spin-½^{⊗4} quantum trace).** Is ρ(ℓ, X) = tr(ℓX)/tr(ℓ)
  the same for e, μ, τ (lepton-universal)? Is it 1 for the balanced X1? Predictions: X1 gives ρ(e) = 1
  (eX1 is conjugate to e, by the B₃ argument shifted onto strands 2 and 3? I am not sure; compute).
  X2 and X3 are not balanced, so ρ ≠ 1, and they are probably lepton-dependent.
- **T2 (one-cup sign, any number of strands).** Prediction, to be proved in Lean for every word on
  any number of strands: on the cup line, every positive state gives a one-cup term ≤ 0. Each letter
  contributes −(positive power of q)·ω(eᵢ) ≤ 0. So a photon on extra strands cannot fix the sign on
  the cup line.
- **Verdict rule.** If T2 holds, record a no-go for the sign whatever T1 gives, and report T1 as found.
