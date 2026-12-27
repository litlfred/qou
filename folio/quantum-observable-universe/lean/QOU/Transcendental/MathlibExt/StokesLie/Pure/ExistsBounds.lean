import QOU.Transcendental.MathlibExt.StokesLie.Pure.ThetaBack

/-!
# Solutions of a pure equation on a sector: `exists_bounds`

A step of `Pure`.

Archimedean step: T2 exists_bounds
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

/-- Polynomial growth at `0` on the sector `U`: on the spiral closure of every compact part of `U`,
a function is bounded by a negative power of the variable. -/
def PolyGrowth (q : ℂˣ) (U : Set ℂˣ) (g : ℂˣ → ℝ) : Prop :=
  ∀ K ⊆ U, IsCompact K → ∃ C : ℝ, ∃ N : ℕ, ∀ z ∈ K, ∀ m : ℕ,
    |g (back q m z)| ≤ C * (‖((back q m z : ℂˣ) : ℂ)‖⁻¹) ^ N

/-- `X` has level of flatness at least `t` on `U`: the function `X |θ|^t` has polynomial growth at
`0`, where `θ(z) = Θ(z / c)`. -/
def TFlat (q : ℂˣ) (Θ : ℂ → ℂ) (c : ℂˣ) (U : Set ℂˣ) (t : ℝ) (X : ℂˣ → E) : Prop :=
  PolyGrowth q U fun z => ‖X z‖ * ‖Θ (z / c)‖ ^ t

/-- `X` is infinitely flat on `U`: every `z^{-N} X` is bounded on the spiral closure of every
compact part of `U`. -/
def InfFlat (q : ℂˣ) (U : Set ℂˣ) (X : ℂˣ → E) : Prop :=
  ∀ K ⊆ U, IsCompact K → ∀ N : ℕ, ∃ C : ℝ, ∀ z ∈ K, ∀ m : ℕ,
    ‖X (back q m z)‖ ≤ C * ‖((back q m z : ℂˣ) : ℂ)‖ ^ N

omit [NormedSpace ℂ E] in
/-- A compact set of units lies in a disc and its norms stay bounded; a continuous function is
bounded on it. -/
theorem exists_bounds {U K : Set ℂˣ} (hK : K ⊆ U) (hc : IsCompact K) {X : ℂˣ → E}
    (hX : ContinuousOn X U) :
    ∃ ρ : ℝ, 1 ≤ ρ ∧ ∀ z ∈ K, ‖(z : ℂ)‖ ≤ ρ ∧ ‖(z : ℂ)‖⁻¹ ≤ ρ ∧ ‖X z‖ ≤ ρ := by
  obtain ⟨a, ha⟩ := hc.exists_bound_of_continuousOn (f := fun z : ℂˣ => (z : ℂ))
    Units.continuous_val.continuousOn
  obtain ⟨b, hb⟩ := hc.exists_bound_of_continuousOn (f := fun z : ℂˣ => ((z⁻¹ : ℂˣ) : ℂ))
    (Units.continuous_val.comp continuous_inv).continuousOn
  obtain ⟨e, he⟩ := hc.exists_bound_of_continuousOn (hX.mono hK)
  refine ⟨max 1 (max a (max b e)), le_max_left _ _, fun z hz => ⟨?_, ?_, ?_⟩⟩
  · exact (ha z hz).trans (by simp)
  · have := hb z hz
    rw [Units.val_inv_eq_inv_val, norm_inv] at this
    exact this.trans (by simp)
  · exact (he z hz).trans (by simp)

end MathlibExt.StokesLie
