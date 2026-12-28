import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Analysis.Normed.Module.FiniteDimension
import BraidKnotOctonion.G2Lie
import QOU.Transcendental.MathlibExt.ExpTrilinear

/-!
# The Lie algebra of `G₂` in the continuous linear maps of `ℝ⁷`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleS6Algebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.exists_exp`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open MathlibExt.CrossSeven NormedSpace

/-- The algebra of the continuous linear maps of `ℝ⁷`. -/
abbrev End7 := V7 ℝ →L[ℝ] V7 ℝ

/-- The representation of `G₂` on `ℝ⁷`. -/
noncomputable def rep7 : G2 →* End7 where
  toFun g := LinearMap.toContinuousLinearMap (G2.lin g)
  map_one' := ContinuousLinearMap.ext fun x => DFunLike.congr_fun G2.lin_one x
  map_mul' g h := ContinuousLinearMap.ext (G2.lin_mul g h)

/-- The Lie algebra of `G₂`: the infinitesimal symmetries of the scalar product and the 3-form. -/
def lieG2 : LieSubalgebra ℝ End7 where
  carrier := {a | G2.IsInfSym (a : V7 ℝ →ₗ[ℝ] V7 ℝ)}
  zero_mem' := ⟨fun x y => by simp, fun x y z => by simp⟩
  add_mem' {a b} ha hb := ⟨fun x y => by
      change (a x + b x) ⬝ᵥ y + x ⬝ᵥ (a y + b y) = 0
      have h1 : a x ⬝ᵥ y + x ⬝ᵥ a y = 0 := ha.skew x y
      have h2 : b x ⬝ᵥ y + x ⬝ᵥ b y = 0 := hb.skew x y
      rw [add_dotProduct, dotProduct_add]
      linear_combination h1 + h2,
    fun x y z => by
      change cross7 (a x + b x) y ⬝ᵥ z + cross7 x (a y + b y) ⬝ᵥ z +
        cross7 x y ⬝ᵥ (a z + b z) = 0
      have h1 : cross7 (a x) y ⬝ᵥ z + cross7 x (a y) ⬝ᵥ z + cross7 x y ⬝ᵥ a z = 0 := ha.form x y z
      have h2 : cross7 (b x) y ⬝ᵥ z + cross7 x (b y) ⬝ᵥ z + cross7 x y ⬝ᵥ b z = 0 := hb.form x y z
      simp only [map_add, LinearMap.add_apply, add_dotProduct, dotProduct_add]
      linear_combination h1 + h2⟩
  smul_mem' c a ha := ⟨fun x y => by
      change (c • a x) ⬝ᵥ y + x ⬝ᵥ (c • a y) = 0
      have h1 : a x ⬝ᵥ y + x ⬝ᵥ a y = 0 := ha.skew x y
      rw [smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul]
      linear_combination c * h1,
    fun x y z => by
      change cross7 (c • a x) y ⬝ᵥ z + cross7 x (c • a y) ⬝ᵥ z + cross7 x y ⬝ᵥ (c • a z) = 0
      have h1 : cross7 (a x) y ⬝ᵥ z + cross7 x (a y) ⬝ᵥ z + cross7 x y ⬝ᵥ a z = 0 := ha.form x y z
      simp only [map_smul, LinearMap.smul_apply, smul_dotProduct, dotProduct_smul, smul_eq_mul]
      linear_combination c * h1⟩
  lie_mem' {a b} ha hb := ⟨fun x y => by
      change (a (b x) - b (a x)) ⬝ᵥ y + x ⬝ᵥ (a (b y) - b (a y)) = 0
      have h1 : a (b x) ⬝ᵥ y + b x ⬝ᵥ a y = 0 := ha.skew (b x) y
      have h2 : a x ⬝ᵥ b y + x ⬝ᵥ a (b y) = 0 := ha.skew x (b y)
      have h3 : b (a x) ⬝ᵥ y + a x ⬝ᵥ b y = 0 := hb.skew (a x) y
      have h4 : b x ⬝ᵥ a y + x ⬝ᵥ b (a y) = 0 := hb.skew x (a y)
      rw [sub_dotProduct, dotProduct_sub]
      linear_combination h1 + h2 - h3 - h4,
    fun x y z => by
      change cross7 (a (b x) - b (a x)) y ⬝ᵥ z + cross7 x (a (b y) - b (a y)) ⬝ᵥ z +
        cross7 x y ⬝ᵥ (a (b z) - b (a z)) = 0
      have h (x y z : V7 ℝ) :
        cross7 (a x) y ⬝ᵥ z + cross7 x (a y) ⬝ᵥ z + cross7 x y ⬝ᵥ a z = 0 := ha.form x y z
      have h' (x y z : V7 ℝ) :
        cross7 (b x) y ⬝ᵥ z + cross7 x (b y) ⬝ᵥ z + cross7 x y ⬝ᵥ b z = 0 := hb.form x y z
      simp only [map_sub, LinearMap.sub_apply, sub_dotProduct, dotProduct_sub]
      linear_combination h (b x) y z + h x (b y) z + h x y (b z) - h' (a x) y z - h' x (a y) z -
        h' x y (a z)⟩

instance : FiniteDimensional ℝ lieG2 :=
  FiniteDimensional.finiteDimensional_submodule lieG2.toSubmodule

/-- The cross product as a continuous bilinear map. -/
noncomputable def crossL : V7 ℝ →L[ℝ] V7 ℝ →L[ℝ] V7 ℝ := LinearMap.toContinuousLinearMap
  (LinearMap.toContinuousLinearMap.toLinearMap ∘ₗ cross7)

/-- The scalar product as a continuous bilinear map. -/
noncomputable def dotL : V7 ℝ →L[ℝ] V7 ℝ →L[ℝ] ℝ := LinearMap.toContinuousLinearMap
  (LinearMap.toContinuousLinearMap.toLinearMap ∘ₗ LinearMap.mk₂ ℝ (fun x y => x ⬝ᵥ y)
    add_dotProduct smul_dotProduct dotProduct_add fun c x y => dotProduct_smul c x y)

theorem dotL_crossL (x y z : V7 ℝ) : dotL (crossL x y) z = cross7 x y ⬝ᵥ z := rfl

/-- **The exponentials of the Lie algebra lie in the group.** -/
theorem exists_exp {a : End7} (ha : a ∈ lieG2) : ∃ g, rep7 g = exp ℝ a := by
  have h (x y z : V7 ℝ) : cross7 (exp ℝ a x) (exp ℝ a y) ⬝ᵥ exp ℝ a z = cross7 x y ⬝ᵥ z := by
    have k := MathlibExt.exp_trilinear (ContinuousLinearMap.id ℝ End7) (fun _ => rfl)
      (fun _ _ _ => rfl) crossL dotL (a := a) (fun x y z => by
        rw [dotL_crossL, dotL_crossL, dotL_crossL]
        exact ha.form x y z) x y z
    rwa [dotL_crossL, dotL_crossL] at k
  obtain ⟨g, hg⟩ := G2.exists_lin (A := ((exp ℝ a : End7) : V7 ℝ →ₗ[ℝ] V7 ℝ)) h
  exact ⟨g, ContinuousLinearMap.ext fun x => DFunLike.congr_fun hg x⟩

end QOU.Eightfold.ButruilleNK.S6
