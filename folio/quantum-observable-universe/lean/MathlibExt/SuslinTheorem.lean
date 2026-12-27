import MathlibExt.StableBlochMap
import Mathlib.RingTheory.Flat.Localization

/-!
# Suslin's theorem on the indecomposable `K₃` and the Bloch group

Let `R` be a commutative ring with many units, for example a commutative ring with finitely many maximal ideals and
infinite residue fields.

* `SuslinTheorem.exists_torus_of_ratBloch_eq_zero`: the kernel of the Bloch map on `H_3(GL₂(R); k)` is the image of the
  homology of the block diagonal automorphisms.
* `SuslinTheorem.indBloch`: the Bloch map on `K_3^ind(R)_ℚ`.
* `SuslinTheorem.kerEquiv`: the kernel of `[u] ↦ u ∧ (1 - u)` on `ℚ ⊗ P(R)` is `ℚ ⊗ B(R)`.
* `SuslinTheorem.suslinEquiv`: **`K_3^ind(R)_ℚ ≃ ℚ ⊗ B(R)`**.
* `SuslinTheorem.suslinEquiv_levelToInd`: the equivalence takes the class of `x ∈ H_3(GL₂(R); ℤ)` to the Bloch map of
  `x`.

Reference: A. A. Suslin (1991), *K_3 of a field, and the Bloch group*, Proc. Steklov Inst. Math. 183, 217-239.
-/

open CategoryTheory TensorProduct AlternatingChains Config groupHomology KTheory LineConfiguration LineHomology
  LineGenerators LineTower PlaneBloch PlaneBlochImage PlaneBlochMap StableBloch ConfigurationComparison MathlibExt.PlaneConfiguration
  MathlibExt.BlochSuslinAndGoncharovB3
open scoped Pointwise

universe u

namespace SuslinTheorem

local notation "GL" => LinearMap.GeneralLinearGroup

noncomputable section

section Kernel

variable {R : Type u} [CommRing R] [ManyUnits R] [DecidableEq R] (k : Type u) [CommRing k] [Algebra ℚ k]

/-- **The kernel of the Bloch map** is the image of the homology of the block diagonal automorphisms. -/
theorem exists_torus_of_ratBloch_eq_zero (θ₁ : ((Fin 1 → R) × (Fin 1 → R)) ≃ₗ[R] (Fin 2 → R)) (x)
    (hx : ratBloch (R := R) k x = 0) : ∃ t, homologyMap k (levi θ₁) 3 t = x := by
  let θ : ((Fin 2 → R) × (Fin 0 → R)) ≃ₗ[R] (Fin 2 → R) := split R rfl
  have hθ : frame θ ∈ (lines R (Fin 2 → R) 2).S 2 := LineGenerators.frame_mem θ (Pi.basisFun R (Fin 0)) rfl
  obtain ⟨v, hv⟩ := genPos R 2 {frame θ} (Set.finite_singleton _) (Set.singleton_subset_iff.2 hθ)
  let _ := LineGenerators.decidableEqHom (M' := Fin 1 → R) (Pi.basisFun R (Fin 1))
  refine PlaneLines.exists_torus k θ₁ (genPos R) hθ (LineGenerators.frame_mem θ₁ (Pi.basisFun R (Fin 1)) rfl)
    (hv _ rfl) (nil_mem (R := R) fun i => i.elim0) x ?_
  have h := congrArg (ofBloch R k) hx
  rw [map_zero] at h
  exact (ofBloch_toBloch k _).symm.trans h

end Kernel

section Bloch

variable {R : Type} [CommRing R]

variable (R) in
/-- The inclusion of the Bloch group. -/
def inclBloch : ℚ ⊗[ℤ] BlochGroup₂ R →ₗ[ℚ] ℚ ⊗[ℤ] PreBlochGroup₂ R :=
  (BlochGroup₂ R).subtype.toIntLinearMap.baseChange ℚ

theorem inclBloch_injective : Function.Injective (inclBloch R) := by
  have := IsLocalization.flat ℚ (nonZeroDivisors ℤ)
  exact Module.Flat.lTensor_preserves_injective_linearMap (M := ℚ) (BlochGroup₂ R).subtype.toIntLinearMap
    Subtype.val_injective

/-- The rational Bloch group is a kernel. -/
theorem range_inclBloch : LinearMap.range (inclBloch R) = LinearMap.ker (dehnSuslin R ℚ) := by
  have := IsLocalization.flat ℚ (nonZeroDivisors ℤ)
  have h : Function.Exact (BlochGroup₂ R).subtype.toIntLinearMap (dehnSuslin₂ModPreBloch R).toIntLinearMap := fun x =>
    ⟨fun hx => ⟨⟨x, hx⟩, rfl⟩, by rintro ⟨x, rfl⟩; exact x.2⟩
  exact Submodule.ext fun x => (Module.Flat.lTensor_exact ℚ h x).symm

variable [ManyUnits R] [DecidableEq R]

/-- The classes from block sums and from the units are in the kernel of the Bloch map. -/
theorem decomposable_le : decomposable R 3 ≤ LinearMap.ker (stableBloch R ℚ) := by
  refine sup_le ?_ ?_
  · rintro _ ⟨z, rfl⟩
    exact LinearMap.congr_fun (stableBloch_additivity ℚ) z
  · rintro _ ⟨x, rfl⟩
    exact stableBloch_one ℚ x

variable (R) in
/-- **The Bloch map** `K_3^ind(R)_ℚ → ℚ ⊗ P(R)`. -/
def indBloch : RationalKInd R 3 →ₗ[ℚ] ℚ ⊗[ℤ] PreBlochGroup₂ R := (decomposable R 3).liftQ (stableBloch R ℚ) decomposable_le

theorem indBloch_levelToInd (x) :
    indBloch R (levelToInd R 3 2 x) = ratBloch ℚ (homologyMap ℚ (levelGLEquiv R 2).toMonoidHom 3 x) :=
  (Submodule.liftQ_apply _ _ _).trans (stableBloch_level ℚ 0 x)

/-- **The Bloch map on the indecomposable `K₃` is injective.** -/
theorem indBloch_injective : Function.Injective (indBloch R) := by
  refine (injective_iff_map_eq_zero _).2 fun y hy => ?_
  obtain ⟨x, rfl⟩ := levelToInd_two_surjective y
  rw [indBloch_levelToInd] at hy
  obtain ⟨t, ht⟩ := exists_torus_of_ratBloch_eq_zero ℚ (split R rfl) _ hy
  let j : (Fin 1 → Rˣ) × GL R (Fin 1 → R) →* levelGL R 1 × levelGL R 1 :=
    ((levelGLEquiv R 1).symm.toMonoidHom.comp (diagUnits R 1)).prodMap (levelGLEquiv R 1).symm.toMonoidHom
  have hj : (levelSum R 1 1).comp j = (levelGLEquiv R 2).symm.toMonoidHom.comp (levi (split R rfl)) := by
    rw [← diagSum_diagUnits]
    refine MonoidHom.ext fun x => congrArg (levelGLEquiv R 2).symm (congrArg (diagSum R 1 1) ?_)
    exact Prod.ext ((levelGLEquiv R 1).apply_symm_apply _) ((levelGLEquiv R 1).apply_symm_apply _)
  have hx : homologyMap ℚ (levelSum R 1 1) 3 (homologyMap ℚ j 3 t) = x := by
    rw [← homologyMap_comp, hj, homologyMap_comp, ht, ← homologyMap_comp]
    have h : (levelGLEquiv R 2).symm.toMonoidHom.comp (levelGLEquiv R 2).toMonoidHom = MonoidHom.id _ :=
      MonoidHom.ext fun y => (levelGLEquiv R 2).symm_apply_apply y
    rw [h, homologyMap_id']
  rw [← hx]
  refine (levelToInd_levelSum 3 1 1 _).trans ?_
  rw [levelToInd_one, LinearMap.zero_apply, LinearMap.zero_apply, add_zero]

/-- **The image of the indecomposable `K₃`** is the rational Bloch group. -/
theorem range_indBloch : LinearMap.range (indBloch R) = LinearMap.range (inclBloch R) := by
  rw [range_inclBloch, ← range_ratBloch]
  refine le_antisymm ?_ ?_
  · rintro _ ⟨y, rfl⟩
    obtain ⟨x, rfl⟩ := levelToInd_two_surjective y
    exact ⟨_, (indBloch_levelToInd x).symm⟩
  · rintro _ ⟨x, rfl⟩
    refine ⟨levelToInd R 3 2 (homologyMap ℚ (levelGLEquiv R 2).symm.toMonoidHom 3 x), ?_⟩
    rw [indBloch_levelToInd, ← homologyMap_comp]
    have h : (levelGLEquiv R 2).toMonoidHom.comp (levelGLEquiv R 2).symm.toMonoidHom = MonoidHom.id _ :=
      MonoidHom.ext fun y => (levelGLEquiv R 2).apply_symm_apply y
    rw [h, homologyMap_id']

variable (R) in
/-- **Suslin's theorem**: `K_3^ind(R)_ℚ ≃ ℚ ⊗ B(R)` for a commutative ring `R` with many units. -/
def suslinEquiv : RationalKInd R 3 ≃ₗ[ℚ] ℚ ⊗[ℤ] BlochGroup₂ R :=
  ((LinearEquiv.ofInjective _ indBloch_injective).trans (LinearEquiv.ofEq _ _ range_indBloch)).trans
    (LinearEquiv.ofInjective _ inclBloch_injective).symm

theorem inclBloch_suslinEquiv (y) : inclBloch R (suslinEquiv R y) = indBloch R y :=
  congrArg Subtype.val ((LinearEquiv.ofInjective _ (inclBloch_injective (R := R))).apply_symm_apply
    (LinearEquiv.ofEq _ _ range_indBloch (LinearEquiv.ofInjective _ indBloch_injective y)))

/-- **On the classes of `GL₂(R)`** the equivalence is the Bloch map with rational coefficients. -/
theorem suslinEquiv_level (x) : inclBloch R (suslinEquiv R (levelToInd R 3 2 x)) =
    ratBloch ℚ (homologyMap ℚ (levelGLEquiv R 2).toMonoidHom 3 x) :=
  (inclBloch_suslinEquiv _).trans (indBloch_levelToInd x)

/-- **On the integral classes of `GL₂(R)`** the equivalence is the Bloch map given by the cross-ratio of four vectors. -/
theorem suslinEquiv_levelToInd (x : groupHomology (Rep.trivial ℤ (GL R (Fin 2 → R)) ℤ) 3) :
    suslinEquiv R (levelToInd R 3 2 (homologyMap ℚ (levelGLEquiv R 2).symm.toMonoidHom 3
      (Comparison.scalarMap ℤ ℚ (GL R (Fin 2 → R)) 3 x))) = 1 ⊗ₜ ⟨blochMap x, blochMap_mem x⟩ := by
  refine inclBloch_injective ((suslinEquiv_level _).trans ?_)
  rw [← homologyMap_comp]
  have h : (levelGLEquiv R 2).toMonoidHom.comp (levelGLEquiv R 2).symm.toMonoidHom = MonoidHom.id _ :=
    MonoidHom.ext fun y => (levelGLEquiv R 2).apply_symm_apply y
  rw [h, homologyMap_id']
  exact ratBloch_scalarMap ℚ x

end Bloch

end

end SuslinTheorem
