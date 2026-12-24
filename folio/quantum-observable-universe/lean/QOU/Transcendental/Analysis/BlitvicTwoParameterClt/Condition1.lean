import QOU.Transcendental.Analysis.BlitvicTwoParameterClt

/-!
# Condition 1 of Blitvić's central limit theorems

The hypotheses of Theorem 1, Speicher's central limit theorem for elements that commute or
anticommute. They are weaker than Condition 2: the covariances `φ(b^ε b^ε')` are arbitrary.

-- Ref: [blitvic2012-clt] §1, Condition 1 (arXiv:1205.4003v1, p. 2)
-/

namespace QOU.Transcendental.Analysis.BlitvicTwoParameterClt

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℂ A]

/-- Condition 1 (1)–(4) of the source. -/
structure Condition1 (φ : A →ₗ[ℂ] ℂ) (b : ℕ → A) : Prop where
  centred : ∀ i, φ (b i) = 0 ∧ φ (star (b i)) = 0
  covariance_const : ∀ i j (ε ε' : Bool),
    φ (pw (b i) ε * pw (b i) ε') = φ (pw (b j) ε * pw (b j) ε')
  bounded : ∃ α : ℕ → ℝ, ∀ (n : ℕ) (j : Fin n → ℕ) (ε : Fin n → Bool),
    ‖φ (List.ofFn (fun k => pw (b (j k)) (ε k))).prod‖ ≤ α n
  factors : FactorsNaturallyOrdered φ b

end QOU.Transcendental.Analysis.BlitvicTwoParameterClt
