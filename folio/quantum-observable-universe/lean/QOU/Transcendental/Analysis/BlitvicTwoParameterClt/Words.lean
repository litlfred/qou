import QOU.Transcendental.Analysis.BlitvicTwoParameterClt

/-!
# Blitvić's two-parameter central limit theorem

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/


namespace QOU.Transcendental.Analysis.BlitvicTwoParameterClt

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℂ A]

/-- The letters of the words. -/
def letter (b : ℕ → A) (p : ℕ × Bool) : A := pw (b p.1) p.2

/-- The value of `φ` on the word with labels `i` and signs `ε`. -/
noncomputable def wordMoment (φ : A →ₗ[ℂ] ℂ) (b : ℕ → A) {m : ℕ} (ε : Fin m → Bool) (i : Fin m → ℕ) : ℂ :=
  φ (List.ofFn fun k => letter b (i k, ε k)).prod

end QOU.Transcendental.Analysis.BlitvicTwoParameterClt
