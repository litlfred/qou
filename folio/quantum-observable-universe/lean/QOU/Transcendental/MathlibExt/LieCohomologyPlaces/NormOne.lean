import QOU.Transcendental.MathlibExt.LieCohomologyPlaces.Dimension
import QOU.Transcendental.MathlibExt.LieCohomologyPlaces.Trace

/-!
# The dimension for the elements of norm one

Let `𝔤 = ∏_v 𝔤𝔩(V v) × ∏_w 𝔤𝔩(W w)` over `r₁` real and `r₂` complex places, not both zero. The
elements of the group with `∏_v |det g_v| · ∏_w |det g_w|² = 1` have the Lie algebra

  `𝔤¹ = {(X, Y) | ∑_v tr X_v + 2 ∑_w Re tr Y_w = 0}`,

the kernel of `placesTrace`. For `0 < N`, with `N` at most every dimension, and coefficients in a
finite-dimensional complex vector space `M` with trivial action,

  `dim_ℂ Hⁿ(𝔤¹, K; M) = c n · dim_ℂ M`   for `n ≤ N`,

where `c n` is the coefficient of `Xⁿ` in
`(1 + X)^{r₁+r₂-1} (∏_i (1 + X^{4i+5}))^{r₁} (∏_i (1 + X^{2i+3}))^{r₂}`.

Archimedean step: T3 finrank_relCohomology_normOne (through `isPair_places` and
`isTraceForm_places`). The passage from `𝔤` to `𝔤¹` is the algebraic theorem
`LieCohomology.IsTraceForm.finrank_relCohomology_ker`.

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
variable [Fintype ι₁] [Fintype ι₂]

variable (M : Type u) [AddCommGroup M] [Module ℝ M]
variable [LieRingModule (PlacesLie V W) M] [LieModule.IsTrivial (PlacesLie V W) M]

variable [LieModule ℝ (PlacesLie V W) M]

/-- The relative cohomology `Hⁿ(𝔤¹, K; M)`. -/
noncomputable abbrev normOneCohomology (n : ℕ) : ModuleCat ℝ :=
  relCohomology (IsTraceForm.kerK (σ := (trivialSymmetries (placesConj V W) M).onLie)
    (isTraceForm_places V W)) (IsTraceForm.kerSymmetries
    (T := trivialSymmetries (placesConj V W) M) (isTraceForm_places V W)) n

variable [Module ℂ M] [IsScalarTower ℝ ℂ M]

/-- The complex structure on `Hⁿ(𝔤¹, K; M)`, from that of `M`. -/
noncomputable instance normOneCohomologyModule (n : ℕ) : Module ℂ (normOneCohomology V W M n) :=
  relCohomologyModule _ _ (fun s x m => by
    change ⁅(x : PlacesLie V W), s • m⁆ = s • ⁅(x : PlacesLie V W), m⁆
    rw [trivial_lie_zero, trivial_lie_zero, smul_zero]) (fun _ _ _ => rfl) n

instance normOneCohomology_isScalarTower (n : ℕ) :
    IsScalarTower ℝ ℂ (normOneCohomology V W M n) :=
  relCohomologyModule_isScalarTower _ _ _ _ n

variable [DecidableEq ι₁] [DecidableEq ι₂] [Module.Finite ℂ M]

/-- **The dimension of `Hⁿ(𝔤¹, K; M)`** for `n ≤ N`. -/
theorem finrank_relCohomology_normOne {N : ℕ} (hN : 0 < N)
    (hr : 0 < Fintype.card ι₁ + Fintype.card ι₂) (hV : ∀ v, N ≤ Module.finrank ℝ (V v))
    (hW : ∀ w, N ≤ Module.finrank ℂ (W w)) {n : ℕ} (hn : n ≤ N) :
    Module.Finite ℂ (normOneCohomology V W M n) ∧
      Module.finrank ℂ (normOneCohomology V W M n) =
        PowerSeries.coeff n (normOneSeries (Fintype.card ι₁) (Fintype.card ι₂) N) *
          Module.finrank ℂ M := by
  obtain ⟨h, hc⟩ := isPair_places V W hV hW
  rw [placesSeries_eq hr] at hc
  have : Module.Finite ℝ M := Module.Finite.trans ℂ M
  -- the identity, scaled to weighted trace `1`
  let e : PlacesLie V W := (fun _ => 1, fun _ => 1)
  have he : placesTrace V W e =
      ∑ v, (Module.finrank ℝ (V v) : ℝ) + 2 * ∑ w, (Module.finrank ℂ (W w) : ℝ) := by
    simp only [placesTrace, e, LinearMap.coprod_apply, LinearMap.sum_apply, LinearMap.smul_apply,
      LinearMap.comp_apply, LinearMap.proj_apply, LinearMap.trace_one, smul_eq_mul]
    refine congrArg₂ _ rfl (congrArg _ (Finset.sum_congr rfl fun w _ => ?_))
    change (LinearMap.trace ℂ (W w) 1).re = _
    rw [LinearMap.trace_one, Complex.natCast_re]
  have h0 : placesTrace V W e ≠ 0 := by
    rw [he]
    have a : (N * Fintype.card ι₁ : ℝ) ≤ ∑ v, (Module.finrank ℝ (V v) : ℝ) := by
      rw [mul_comm, ← nsmul_eq_mul, ← Finset.card_univ]
      exact Finset.card_nsmul_le_sum _ _ _ fun v _ => Nat.cast_le.mpr (hV v)
    have b : (N * Fintype.card ι₂ : ℝ) ≤ ∑ w, (Module.finrank ℂ (W w) : ℝ) := by
      rw [mul_comm, ← nsmul_eq_mul, ← Finset.card_univ]
      exact Finset.card_nsmul_le_sum _ _ _ fun w _ => Nat.cast_le.mpr (hW w)
    have c : (0 : ℝ) < N * (Fintype.card ι₁ + Fintype.card ι₂) := by exact_mod_cast Nat.mul_pos hN hr
    have d : (0 : ℝ) ≤ N * Fintype.card ι₂ := by positivity
    nlinarith
  have heP : e ∈ placesP V W := by
    refine ⟨fun v _ x y => rfl, fun w _ => ?_⟩
    change -star (1 : Module.End ℂ (W w)) = -1
    rw [star_one]
  have heK : ∀ x : PlacesLie V W, ⁅x, e⁆ = 0 := fun x => by
    refine Prod.ext (funext fun v => ?_) (funext fun w => ?_)
    · change x.1 v * 1 - 1 * x.1 v = 0
      rw [mul_one, one_mul, sub_self]
    · change x.2 w * 1 - 1 * x.2 w = 0
      rw [mul_one, one_mul, sub_self]
  have heσ : ∀ g, placesConj V W g e = e := fun g => by
    refine Prod.ext (funext fun v => ?_) (funext fun w => ?_)
    · change (((g.1 v : (Module.End ℝ (V v))ˣ)⁻¹ : (Module.End ℝ (V v))ˣ) : Module.End ℝ (V v)) * 1 *
        (g.1 v : (Module.End ℝ (V v))ˣ) = 1
      rw [mul_one, Units.inv_mul]
    · change star (g.2 w : Module.End ℂ (W w)) * 1 * g.2 w = 1
      rw [mul_one, Unitary.coe_star_mul_self]
  have key := IsTraceForm.finrank_relCohomology_ker
    (T := trivialSymmetries (placesConj V W) M) (isTraceForm_places V W)
    (z := (placesTrace V W e)⁻¹ • e) h.isSymmetricPair ((placesP V W).smul_mem _ heP) ?_
    (fun _ _ => rfl) (fun x _ => ?_) (fun g => ?_) h.exists_id hc hn
  · have : Module.Finite ℝ (normOneCohomology V W M n) := key.1
    exact ⟨Module.Finite.of_restrictScalars_finite ℝ ℂ _, finrank_of_finrank_base ℂ
      Module.finrank_pos key.2⟩
  · rw [map_smul, smul_eq_mul, inv_mul_cancel₀ h0]
  · rw [lie_smul, heK, smul_zero]
  · exact ((placesConj V W g).map_smul _ _).trans (congrArg _ (heσ g))

end LieCohomology
