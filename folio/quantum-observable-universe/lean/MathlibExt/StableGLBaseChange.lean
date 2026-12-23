import MathlibExt.AlgebraicKOne
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Finsupp.Fintype
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.LinearAlgebra.GeneralLinearGroup
import Mathlib.LinearAlgebra.Pi

/-!
# `GL_N(R)` as a group of coordinates, and base change

`KTheory.levelGL R N` is `GL_N(R)` inside the units of the endomorphisms of `ℕ →₀ R`.

* `KTheory.levelGLEquiv`: the isomorphism of `levelGL R N` with the general linear group of
  `Fin N → R`.
* `KTheory.stableEndMap`: a ring homomorphism `φ : R → S` induces a ring homomorphism
  `End(ℕ →₀ R) → End(ℕ →₀ S)`, by applying `φ` to all coefficients.
* `KTheory.levelGLMap`: the induced homomorphism `GL_N(R) → GL_N(S)`.
-/

namespace KTheory

open Finset

section Coordinates

variable (R : Type*) [CommRing R] (N : ℕ)

/-- Extension by zero from the first `N` coordinates. -/
noncomputable def levelIncl : (Fin N → R) →ₗ[R] (ℕ →₀ R) :=
  ∑ i : Fin N, Finsupp.lsingle (i : ℕ) ∘ₗ LinearMap.proj i

/-- Restriction to the first `N` coordinates. -/
noncomputable def levelRestr : (ℕ →₀ R) →ₗ[R] (Fin N → R) :=
  LinearMap.pi fun i => Finsupp.lapply (i : ℕ)

variable {R N}

@[simp] theorem levelRestr_apply (v : ℕ →₀ R) (i : Fin N) : levelRestr R N v i = v i := rfl

theorem levelIncl_apply (v : Fin N → R) :
    levelIncl R N v = ∑ i : Fin N, Finsupp.single (i : ℕ) (v i) := by
  simp [levelIncl, LinearMap.sum_apply]

theorem levelIncl_single (i : Fin N) (r : R) :
    levelIncl R N (Pi.single i r) = Finsupp.single (i : ℕ) r := by
  rw [levelIncl_apply, Finset.sum_eq_single i]
  · rw [Pi.single_eq_same]
  · intro j _ hj; rw [Pi.single_eq_of_ne hj, Finsupp.single_zero]
  · exact fun h => absurd (mem_univ _) h

theorem levelRestr_comp_levelIncl : levelRestr R N ∘ₗ levelIncl R N = LinearMap.id := by
  refine LinearMap.ext fun v => funext fun i => ?_
  rw [LinearMap.comp_apply, levelRestr_apply, levelIncl_apply, Finsupp.finset_sum_apply,
    Finset.sum_eq_single i]
  · simp
  · intro j _ hj
    rw [Finsupp.single_apply, if_neg fun h => hj (Fin.ext h)]
  · exact fun h => absurd (mem_univ _) h

theorem levelIncl_comp_levelRestr : levelIncl R N ∘ₗ levelRestr R N = proj (Finset.range N) := by
  refine LinearMap.ext fun v => ?_
  rw [LinearMap.comp_apply, levelIncl_apply, proj, LinearMap.sum_apply,
    Finset.sum_range fun i => matUnit i i (1 : R) v]
  simp

theorem levelRestr_comp_proj : levelRestr R N ∘ₗ proj (Finset.range N) = levelRestr R N := by
  rw [← levelIncl_comp_levelRestr, ← LinearMap.comp_assoc, levelRestr_comp_levelIncl,
    LinearMap.id_comp]

theorem proj_comp_levelIncl : proj (Finset.range N) ∘ₗ levelIncl R N = levelIncl R N := by
  rw [← levelIncl_comp_levelRestr, LinearMap.comp_assoc, levelRestr_comp_levelIncl,
    LinearMap.comp_id]

/-- An element of `GL_N(R)` commutes with the projection to the first `N` coordinates. -/
theorem levelGL_comm (g : levelGL R N) :
    proj (Finset.range N) * ((g : (StableEnd R)ˣ) : StableEnd R) =
      ((g : (StableEnd R)ˣ) : StableEnd R) * proj (Finset.range N) := by
  have h := g.2.1.trans g.2.2.symm
  rwa [mul_sub, sub_mul, mul_one, one_mul, sub_left_inj] at h

/-- The action of `g ∈ GL_N(R)` on the first `N` coordinates. -/
noncomputable def levelGLToEnd : levelGL R N →* Module.End R (Fin N → R) where
  toFun g := levelRestr R N ∘ₗ ((g : (StableEnd R)ˣ) : StableEnd R) ∘ₗ levelIncl R N
  map_one' := levelRestr_comp_levelIncl
  map_mul' g h := by
    have e : levelIncl R N ∘ₗ levelRestr R N ∘ₗ ((h : (StableEnd R)ˣ) : StableEnd R) ∘ₗ
        levelIncl R N = ((h : (StableEnd R)ˣ) : StableEnd R) ∘ₗ levelIncl R N := by
      rw [← LinearMap.comp_assoc, levelIncl_comp_levelRestr, ← LinearMap.comp_assoc]
      change (proj (Finset.range N) * ((h : (StableEnd R)ˣ) : StableEnd R)) ∘ₗ _ = _
      rw [levelGL_comm]
      change (((h : (StableEnd R)ˣ) : StableEnd R) ∘ₗ proj (Finset.range N)) ∘ₗ _ = _
      rw [LinearMap.comp_assoc, proj_comp_levelIncl]
    change _ = (levelRestr R N ∘ₗ ((g : (StableEnd R)ˣ) : StableEnd R) ∘ₗ levelIncl R N) ∘ₗ
      levelRestr R N ∘ₗ ((h : (StableEnd R)ˣ) : StableEnd R) ∘ₗ levelIncl R N
    rw [LinearMap.comp_assoc, LinearMap.comp_assoc, e]
    rfl

theorem levelRestr_levelIncl (v : Fin N → R) : levelRestr R N (levelIncl R N v) = v :=
  LinearMap.congr_fun levelRestr_comp_levelIncl v

/-- Extension of an endomorphism of the first `N` coordinates by the identity on the others. -/
noncomputable def endToStable : Module.End R (Fin N → R) →* StableEnd R where
  toFun g := 1 + levelIncl R N ∘ₗ (g - 1) ∘ₗ levelRestr R N
  map_one' := by simp
  map_mul' g h := by
    refine LinearMap.ext fun v => ?_
    simp only [Module.End.mul_apply, LinearMap.add_apply, Module.End.one_apply,
      LinearMap.comp_apply, LinearMap.sub_apply, map_add, map_sub, levelRestr_levelIncl]
    abel

theorem endToStable_mem (g : (Module.End R (Fin N → R))ˣ) :
    Units.map endToStable g ∈ levelGL R N := by
  have e : ((Units.map endToStable g : (StableEnd R)ˣ) : StableEnd R) - 1 =
      levelIncl R N ∘ₗ ((g : Module.End R (Fin N → R)) - 1) ∘ₗ levelRestr R N :=
    add_sub_cancel_left _ _
  constructor
  · rw [e]
    change proj _ ∘ₗ _ = _
    rw [← LinearMap.comp_assoc, proj_comp_levelIncl]
  · rw [e]
    change (_ ∘ₗ _ ∘ₗ _) ∘ₗ proj _ = _
    rw [LinearMap.comp_assoc, LinearMap.comp_assoc, levelRestr_comp_proj]

variable (R N)

/-- `levelGL R N` is the general linear group of `Fin N → R`. -/
noncomputable def levelGLEquiv :
    levelGL R N ≃* LinearMap.GeneralLinearGroup R (Fin N → R) where
  toFun := levelGLToEnd.toHomUnits
  invFun g := ⟨Units.map endToStable g, endToStable_mem g⟩
  left_inv g := by
    refine Subtype.ext (Units.ext (LinearMap.ext fun v => ?_))
    have h1 (w : ℕ →₀ R) : levelIncl R N (levelRestr R N w) = proj (Finset.range N) w :=
      LinearMap.congr_fun levelIncl_comp_levelRestr w
    have h2 : proj (Finset.range N) (((g : (StableEnd R)ˣ) : StableEnd R)
        (proj (Finset.range N) v)) - proj (Finset.range N) v =
        ((g : (StableEnd R)ˣ) : StableEnd R) v - v := by
      have h3 := LinearMap.congr_fun g.2.1 (proj (Finset.range N) v)
      have h4 := LinearMap.congr_fun g.2.2 v
      simp only [Module.End.mul_apply, LinearMap.sub_apply, Module.End.one_apply, map_sub]
        at h3 h4
      have h5 : proj (Finset.range N) (proj (Finset.range N) v) = proj (Finset.range N) v :=
        LinearMap.congr_fun (proj_mul_proj (R := R) subset_rfl) v
      rw [h5] at h3
      rw [h3, h4]
    change v + levelIncl R N (levelRestr R N (((g : (StableEnd R)ˣ) : StableEnd R)
      (levelIncl R N (levelRestr R N v))) - levelRestr R N v) = _
    rw [map_sub, h1, h1, h2, add_sub_cancel]
  right_inv g := by
    refine Units.ext (LinearMap.ext fun v => ?_)
    change levelRestr R N (levelIncl R N v +
      levelIncl R N ((g : Module.End R (Fin N → R)) (levelRestr R N (levelIncl R N v)) -
        levelRestr R N (levelIncl R N v))) = _
    simp only [map_add, levelRestr_levelIncl, add_sub_cancel]
  map_mul' := map_mul _

variable {R N}

theorem levelGLEquiv_apply (g : levelGL R N) (v : Fin N → R) (i : Fin N) :
    ((levelGLEquiv R N g : LinearMap.GeneralLinearGroup R (Fin N → R)) :
      Module.End R (Fin N → R)) v i =
      ((g : (StableEnd R)ˣ) : StableEnd R) (levelIncl R N v) i := rfl

/-- The value of `g ∈ GL_N(R)` at a vector of the first `N` coordinates. -/
theorem levelGL_apply_incl (g : levelGL R N) (v : Fin N → R) :
    ((g : (StableEnd R)ˣ) : StableEnd R) (levelIncl R N v) =
      levelIncl R N (((levelGLEquiv R N g : LinearMap.GeneralLinearGroup R (Fin N → R)) :
        Module.End R (Fin N → R)) v) := by
  have h1 := LinearMap.congr_fun (levelGL_comm g) (levelIncl R N v)
  have h2 : proj (Finset.range N) (levelIncl R N v) = levelIncl R N v :=
    LinearMap.congr_fun proj_comp_levelIncl v
  rw [Module.End.mul_apply, Module.End.mul_apply, h2] at h1
  rw [← h1, ← levelIncl_comp_levelRestr]; rfl

end Coordinates

section BaseChange

variable {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S)

/-- Apply `φ` to the coefficients of a vector. -/
noncomputable def coeffMap : (ℕ →₀ R) →+ (ℕ →₀ S) := Finsupp.mapRange.addMonoidHom φ.toAddMonoidHom

@[simp] theorem coeffMap_apply (v : ℕ →₀ R) (i : ℕ) : coeffMap φ v i = φ (v i) := rfl

@[simp] theorem coeffMap_single (i : ℕ) (r : R) :
    coeffMap φ (Finsupp.single i r) = Finsupp.single i (φ r) :=
  Finsupp.mapRange_single (hf := map_zero φ)

theorem coeffMap_smul (r : R) (v : ℕ →₀ R) : coeffMap φ (r • v) = φ r • coeffMap φ v :=
  Finsupp.ext fun i => by simp

/-- Apply `φ` to the coefficients of an endomorphism, as a linear map. -/
noncomputable def stableEndMapFun (f : StableEnd R) : StableEnd S :=
  Finsupp.linearCombination S fun j => coeffMap φ (f (Finsupp.single j 1))

theorem stableEndMapFun_coeffMap (f : StableEnd R) (v : ℕ →₀ R) :
    stableEndMapFun φ f (coeffMap φ v) = coeffMap φ (f v) := by
  induction v using Finsupp.induction_linear with
  | zero => simp
  | add v w hv hw => rw [map_add, map_add, map_add, map_add, hv, hw]
  | single i r =>
    rw [coeffMap_single, stableEndMapFun, Finsupp.linearCombination_single, ← coeffMap_smul,
      ← map_smul, Finsupp.smul_single, smul_eq_mul, mul_one]

/-- `stableEndMapFun φ f` is the only linear map compatible with `f`. -/
theorem stableEnd_ext {f g : StableEnd S} (h : ∀ v : ℕ →₀ R, f (coeffMap φ v) = g (coeffMap φ v)) :
    f = g :=
  Finsupp.lhom_ext' fun i => LinearMap.ext_ring (by
    simpa using h (Finsupp.single i 1))

/-- A ring homomorphism `φ : R → S` induces one between the rings of endomorphisms of
`ℕ →₀ R` and `ℕ →₀ S`. -/
noncomputable def stableEndMap : StableEnd R →+* StableEnd S where
  toFun := stableEndMapFun φ
  map_one' := stableEnd_ext φ fun v => stableEndMapFun_coeffMap φ 1 v
  map_mul' f g := stableEnd_ext φ fun v => by
    rw [Module.End.mul_apply]; simp only [stableEndMapFun_coeffMap, Module.End.mul_apply]
  map_zero' := stableEnd_ext φ fun v => by
    rw [stableEndMapFun_coeffMap]; simp
  map_add' f g := stableEnd_ext φ fun v => by
    rw [LinearMap.add_apply]; simp only [stableEndMapFun_coeffMap, LinearMap.add_apply, map_add]

theorem stableEndMap_coeffMap (f : StableEnd R) (v : ℕ →₀ R) :
    stableEndMap φ f (coeffMap φ v) = coeffMap φ (f v) := stableEndMapFun_coeffMap φ f v

theorem stableEndMap_proj (A : Finset ℕ) : stableEndMap φ (proj A) = proj A := by
  refine stableEnd_ext φ fun v => ?_
  rw [stableEndMap_coeffMap, proj, proj, LinearMap.sum_apply, LinearMap.sum_apply, map_sum]
  simp

/-- The homomorphism `GL_N(R) → GL_N(S)` induced by `φ : R → S`. -/
noncomputable def levelGLMap (N : ℕ) : levelGL R N →* levelGL S N :=
  ((Units.map (stableEndMap φ).toMonoidHom).comp (levelGL R N).subtype).codRestrict _ (by
    rintro ⟨g, h1, h2⟩
    have k1 := congrArg (stableEndMap φ) h1
    have k2 := congrArg (stableEndMap φ) h2
    rw [map_mul, map_sub, map_one, stableEndMap_proj] at k1 k2
    exact ⟨k1, k2⟩)

theorem levelGLMap_apply (N : ℕ) (g : levelGL R N) (v : ℕ →₀ R) :
    ((levelGLMap φ N g : (StableEnd S)ˣ) : StableEnd S) (coeffMap φ v) =
      coeffMap φ (((g : (StableEnd R)ˣ) : StableEnd R) v) := stableEndMap_coeffMap φ _ v

end BaseChange

end KTheory
