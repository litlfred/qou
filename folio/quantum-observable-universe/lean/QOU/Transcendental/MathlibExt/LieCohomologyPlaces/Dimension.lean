import MathlibExt.LieCohomology.PairDimension
import QOU.Transcendental.MathlibExt.LieCohomologyPlaces

/-!
# The dimension of the relative cohomology of `GL_N` over the infinite places

For `𝔤 = ∏_v 𝔤𝔩(V v) × ∏_w 𝔤𝔩(W w)` over `r₁` real and `r₂` complex places, all of dimension at least
`N`, and coefficients in a finite-dimensional complex vector space `M` with trivial action,

  `dim_ℂ Hⁿ(𝔤, K; M) = c n · dim_ℂ M`   for `n ≤ N`,

where `c n` is the coefficient of `Xⁿ` in `(∏_i (1 + X^{4i+1}))^{r₁} (∏_i (1 + X^{2i+1}))^{r₂}`.

Archimedean step: T3 finrank_relCohomology_places (through `isPair_places`).

Reference: A. Borel, *Stable real cohomology of arithmetic groups*, Ann. Sci. ÉNS 7 (1974), 235–272.
-/

set_option autoImplicit false

namespace LieCohomology

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

universe u

variable {ι₁ ι₂ : Type} (V : ι₁ → Type u) (W : ι₂ → Type u)
variable [∀ v, NormedAddCommGroup (V v)] [∀ v, InnerProductSpace ℝ (V v)]
variable [∀ v, FiniteDimensional ℝ (V v)]
variable [∀ w, NormedAddCommGroup (W w)] [∀ w, InnerProductSpace ℂ (W w)]
variable [∀ w, FiniteDimensional ℂ (W w)] [∀ w, Module ℝ (W w)] [∀ w, IsScalarTower ℝ ℂ (W w)]
variable [Fintype ι₁] [Fintype ι₂] [DecidableEq ι₁] [DecidableEq ι₂]
variable (M : Type u) [AddCommGroup M] [Module ℝ M] [Module ℂ M] [IsScalarTower ℝ ℂ M]
variable [LieRingModule (PlacesLie V W) M] [LieModule ℝ (PlacesLie V W) M]
variable [LieModule.IsTrivial (PlacesLie V W) M]

/-- The relative cohomology `Hⁿ(𝔤, K; M)` of the infinite places. -/
noncomputable abbrev placesCohomology (n : ℕ) : ModuleCat ℝ :=
  relCohomology (placesK V W) (trivialSymmetries (placesConj V W) M) n

/-- The complex structure on `Hⁿ(𝔤, K; M)`, from that of `M`. -/
noncomputable instance placesCohomologyModule (n : ℕ) : Module ℂ (placesCohomology V W M n) :=
  relCohomologyModule _ _ (fun s x m => by rw [trivial_lie_zero, trivial_lie_zero, smul_zero])
    (fun _ _ _ => rfl) n

instance placesCohomology_isScalarTower (n : ℕ) :
    IsScalarTower ℝ ℂ (placesCohomology V W M n) :=
  relCohomologyModule_isScalarTower _ _ _ _ n

/-- **The dimension of `Hⁿ(𝔤, K; M)`** for `n ≤ N`. -/
theorem finrank_relCohomology_places [Module.Finite ℂ M] {N : ℕ} (hV : ∀ v, N ≤ Module.finrank ℝ (V v))
    (hW : ∀ w, N ≤ Module.finrank ℂ (W w)) {n : ℕ} (hn : n ≤ N) :
    Module.Finite ℂ (placesCohomology V W M n) ∧
      Module.finrank ℂ (placesCohomology V W M n) =
        PowerSeries.coeff n (placesSeries (Fintype.card ι₁) (Fintype.card ι₂) N) *
          Module.finrank ℂ M := by
  obtain ⟨h, hc⟩ := isPair_places V W hV hW
  have : Module.Finite ℝ M := Module.Finite.trans ℂ M
  obtain ⟨e⟩ := HasCount.relCohomology (T := trivialSymmetries (placesConj V W) M) hc
    h.isSymmetricPair (fun _ _ => rfl) hn
  have : Module.Finite ℝ (placesCohomology V W M n) := Module.Finite.equiv e.symm
  exact ⟨Module.Finite.of_restrictScalars_finite ℝ ℂ _, finrank_of_finrank_base ℂ
    Module.finrank_pos (HasCount.finrank_relCohomology (T := trivialSymmetries (placesConj V W) M) hc
      h.isSymmetricPair (fun _ _ => rfl) hn)⟩

end LieCohomology
