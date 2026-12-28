import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import Mathlib.Analysis.Normed.Module.FiniteDimension
import BraidKnotOctonion.FlagLie
import QOU.Transcendental.MathlibExt.ExpInvariant
import QOU.Transcendental.MathlibExt.ExpTrilinear

/-!
# The Lie algebra of `SU(3)` in the continuous linear maps of `ℂ³`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAlgebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.exists_exp`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open MathlibExt.FlagFrame NormedSpace

/-- The algebra of the continuous complex linear maps of `ℂ³`. -/
abbrev End3 := C3 →L[ℂ] C3

instance : FiniteDimensional ℝ End3 := FiniteDimensional.complexToReal End3

/-- The representation of `SU(3)` on `ℂ³`. -/
noncomputable def rep3 : SU 3 →* End3 where
  toFun g := LinearMap.toContinuousLinearMap (lin g)
  map_one' := ContinuousLinearMap.ext fun x => by
    change lin 1 x = x
    simp [lin]
  map_mul' g h := ContinuousLinearMap.ext (lin_mul g h)

theorem her_add_left (x y z : C3) : her (x + y) z = her x z + her y z := by
  simp only [her_eq, Pi.add_apply]; ring

theorem her_add_right (x y z : C3) : her x (y + z) = her x y + her x z := by
  simp only [her_eq, Pi.add_apply, star_add]; ring

theorem her_smul_left (c : ℝ) (x y : C3) : her (c • x) y = c • her x y := by
  simp only [her_eq, Pi.smul_apply, Complex.real_smul]; ring

theorem her_smul_right (c : ℝ) (x y : C3) : her x (c • y) = c • her x y := by
  simp only [her_eq, Pi.smul_apply, Complex.real_smul, star_mul',
    show star (c : ℂ) = c from Complex.conj_ofReal c]
  ring

/-- The Lie algebra of `SU(3)`: the infinitesimal symmetries of the hermitian form and the
determinant. -/
def lieSU3 : LieSubalgebra ℝ End3 where
  carrier := {a | IsInfSym (a : C3 →ₗ[ℂ] C3)}
  zero_mem' := ⟨fun x y => by simp [her_eq], fun x y z => by simp [vol_eq]⟩
  add_mem' {a b} ha hb := ⟨fun x y => by
      change her (a x + b x) y + her x (a y + b y) = 0
      have h1 := ha.skew x y
      have h2 := hb.skew x y
      rw [her_add_left, her_add_right]
      linear_combination h1 + h2,
    fun x y z => by
      change vol (a x + b x) y z + vol x (a y + b y) z + vol x y (a z + b z) = 0
      have h1 : vol (a x) y z + vol x (a y) z + vol x y (a z) = 0 := ha.trace x y z
      have h2 : vol (b x) y z + vol x (b y) z + vol x y (b z) = 0 := hb.trace x y z
      simp only [vol_eq, Pi.add_apply] at h1 h2 ⊢
      linear_combination h1 + h2⟩
  smul_mem' c a ha := ⟨fun x y => by
      change her (c • a x) y + her x (c • a y) = 0
      have h1 : her (a x) y + her x (a y) = 0 := ha.skew x y
      rw [her_smul_left, her_smul_right, ← smul_add, h1, smul_zero],
    fun x y z => by
      change vol (c • a x) y z + vol x (c • a y) z + vol x y (c • a z) = 0
      have h1 : vol (a x) y z + vol x (a y) z + vol x y (a z) = 0 := ha.trace x y z
      simp only [vol_eq, Pi.smul_apply, Complex.real_smul] at h1 ⊢
      linear_combination (c : ℂ) * h1⟩
  lie_mem' {a b} ha hb := ⟨fun x y => by
      change her (a (b x) - b (a x)) y + her x (a (b y) - b (a y)) = 0
      have h1 := ha.skew (b x) y
      have h2 := ha.skew x (b y)
      have h3 := hb.skew (a x) y
      have h4 := hb.skew x (a y)
      simp only [her_eq, Pi.sub_apply, star_sub, ContinuousLinearMap.coe_coe] at h1 h2 h3 h4 ⊢
      linear_combination h1 + h2 - h3 - h4,
    fun x y z => by
      change vol (a (b x) - b (a x)) y z + vol x (a (b y) - b (a y)) z +
        vol x y (a (b z) - b (a z)) = 0
      have h1 := ha.trace (b x) y z
      have h2 := ha.trace x (b y) z
      have h3 := ha.trace x y (b z)
      have h4 := hb.trace (a x) y z
      have h5 := hb.trace x (a y) z
      have h6 := hb.trace x y (a z)
      simp only [vol_eq, Pi.sub_apply, ContinuousLinearMap.coe_coe] at h1 h2 h3 h4 h5 h6 ⊢
      linear_combination h1 + h2 + h3 - h4 - h5 - h6⟩

instance : FiniteDimensional ℝ lieSU3 :=
  FiniteDimensional.finiteDimensional_submodule lieSU3.toSubmodule

/-- The hermitian form as a continuous real bilinear map. -/
noncomputable def herL : C3 →L[ℝ] C3 →L[ℝ] ℂ := LinearMap.toContinuousLinearMap
  (LinearMap.toContinuousLinearMap.toLinearMap ∘ₗ LinearMap.mk₂ ℝ her her_add_left
    her_smul_left her_add_right her_smul_right)

/-- The cross product as a continuous real bilinear map. -/
noncomputable def crossL : C3 →L[ℝ] C3 →L[ℝ] C3 := LinearMap.toContinuousLinearMap
  (LinearMap.toContinuousLinearMap.toLinearMap ∘ₗ LinearMap.mk₂ ℝ (fun x y => crossProduct x y)
    (fun x y z => by simp) (fun c x y => by
      refine funext3 ?_ ?_ ?_ <;>
        simp only [cross0, cross1, cross2, Pi.smul_apply, Complex.real_smul] <;> ring)
    (fun x y z => by simp) (fun c x y => by
      refine funext3 ?_ ?_ ?_ <;>
        simp only [cross0, cross1, cross2, Pi.smul_apply, Complex.real_smul] <;> ring))

/-- The scalar product as a continuous real bilinear map. -/
noncomputable def dotL : C3 →L[ℝ] C3 →L[ℝ] ℂ := LinearMap.toContinuousLinearMap
  (LinearMap.toContinuousLinearMap.toLinearMap ∘ₗ LinearMap.mk₂ ℝ (fun x y => dotProduct x y)
    (fun x y z => by simp only [dot3, Pi.add_apply]; ring)
    (fun c x y => by simp only [dot3, Pi.smul_apply, Complex.real_smul]; ring)
    (fun x y z => by simp only [dot3, Pi.add_apply]; ring)
    (fun c x y => by simp only [dot3, Pi.smul_apply, Complex.real_smul]; ring))

/-- The action of the algebra as a continuous real linear map. -/
noncomputable def evalL : End3 →L[ℝ] C3 →L[ℝ] C3 := LinearMap.toContinuousLinearMap
  { toFun := fun A => A.restrictScalars ℝ
    map_add' := fun _ _ => rfl
    map_smul' := fun _ _ => rfl }

theorem evalL_apply (A : End3) (x : C3) : evalL A x = A x := rfl

theorem dotL_crossL (x y z : C3) : dotL (crossL x y) z = vol x y z := rfl

/-- **The exponentials of the Lie algebra lie in the group.** -/
theorem exists_exp {a : End3} (ha : a ∈ lieSU3) : ∃ g, rep3 g = exp ℝ a := by
  have h1 (x y : C3) : her (exp ℝ a x) (exp ℝ a y) = her x y := by
    let ev (x : C3) : End3 →L[ℝ] C3 := (ContinuousLinearMap.apply ℂ C3 x).restrictScalars ℝ
    have hF (A : End3) : HasFDerivAt (fun A : End3 => herL (A x) (A y))
        (herL.precompR End3 (ev x A) (ev y) + herL.precompL End3 (ev x) (ev y A)) A :=
      herL.hasFDerivAt_of_bilinear (ev x).hasFDerivAt (ev y).hasFDerivAt
    exact MathlibExt.exp_invariant hF fun A => by
      have := ha.skew (A x) (A y)
      rw [add_comm] at this
      exact this
  have h2 (x y z : C3) : vol (exp ℝ a x) (exp ℝ a y) (exp ℝ a z) = vol x y z := by
    have k := MathlibExt.exp_trilinear evalL (fun x => by rw [evalL_apply]; rfl)
      (fun a b x => by rw [evalL_apply, evalL_apply, evalL_apply]; rfl) crossL dotL (a := a)
      (fun x y z => by
        rw [dotL_crossL, dotL_crossL, dotL_crossL, evalL_apply, evalL_apply, evalL_apply]
        exact ha.trace x y z) x y z
    rwa [dotL_crossL, dotL_crossL, evalL_apply, evalL_apply, evalL_apply] at k
  obtain ⟨g, hg⟩ := exists_lin (B := ((exp ℝ a : End3) : C3 →ₗ[ℂ] C3)) h1 h2
  exact ⟨g, ContinuousLinearMap.ext fun x => DFunLike.congr_fun hg x⟩

end QOU.Eightfold.ButruilleNK.Flag
