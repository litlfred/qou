import QOU.Transcendental.MathlibExt.QAlien.StokesLog.LogOpIntertwine

/-!
# Stokes operators and their logarithms: `logOp_tensor`

A step of `StokesLog`.

Archimedean step: T1 logOp_tensor
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

attribute [local instance] ratAlgebra

namespace QModule

variable {A B C : QModule}

/-- The logarithm of `u ⊗ v` is `log u ⊗ 1 + 1 ⊗ log v`. -/
theorem logOp_tensor {b : A.E →ₗ[ℂ] B.E →ₗ[ℂ] C.E} (hb : IsTensor A B C b) {u : A.E →L[ℂ] A.E}
    {v : B.E →L[ℂ] B.E} {w : C.E →L[ℂ] C.E} (hu : Up A.σ A.σ 1 (u - 1))
    (hv : Up B.σ B.σ 1 (v - 1)) (hw : Up C.σ C.σ 1 (w - 1))
    (h : ∀ x y, w (b x y) = b (u x) (v y)) (x : A.E) (y : B.E) :
    C.logOp w (b x y) = b (A.logOp u x) y + b x (B.logOp v y) := by
  obtain ⟨L, hL, -, -⟩ := hb.exists_map
  have hwL : w = L u 1 * L 1 v := hb.ext fun x y => by
    rw [ContinuousLinearMap.mul_apply, hL, hL, h]; rfl
  have hcomm : Commute (L u 1) (L 1 v) := hb.ext fun x y => by
    simp only [ContinuousLinearMap.mul_apply, hL]; rfl
  have e1 : L u 1 - 1 = L (u - 1) 1 := hb.ext fun x y => by
    simp only [ContinuousLinearMap.sub_apply, hL, ContinuousLinearMap.one_apply, map_sub,
      LinearMap.sub_apply]
  have e2 : L 1 v - 1 = L 1 (v - 1) := hb.ext fun x y => by
    simp only [ContinuousLinearMap.sub_apply, hL, ContinuousLinearMap.one_apply, map_sub]
  have n1 : IsNilpotent (L u 1 - 1) :=
    Up.isNilpotent (σ := C.σ) (by simpa using e1 ▸ hb.up (hL _ _) hu (Up.one (σ := B.σ)))
  have n2 : IsNilpotent (L 1 v - 1) :=
    Up.isNilpotent (σ := C.σ) (by simpa using e2 ▸ hb.up (hL _ _) (Up.one (σ := A.σ)) hv)
  obtain ⟨N, hN⟩ := logU_mul hcomm n1 n2
  have p1 : ∀ (n : ℕ) x y, ((L u 1 - 1) ^ n) (b x y) = b (((u - 1) ^ n) x) y := fun n => by
    induction n with
    | zero => intro x y; rfl
    | succ n ih =>
      intro x y
      rw [pow_succ, pow_succ, ContinuousLinearMap.mul_apply, ContinuousLinearMap.mul_apply, ← ih,
        e1, hL]; rfl
  have p2 : ∀ (n : ℕ) x y, ((L 1 v - 1) ^ n) (b x y) = b x (((v - 1) ^ n) y) := fun n => by
    induction n with
    | zero => intro x y; rfl
    | succ n ih =>
      intro x y
      rw [pow_succ, pow_succ, ContinuousLinearMap.mul_apply, ContinuousLinearMap.mul_apply, ← ih,
        e2, hL]; rfl
  let M := N + (Module.finrank ℂ A.E + Module.finrank ℂ B.E + Module.finrank ℂ C.E)
  rw [logOp_eq hu (show _ ≤ M by omega), logOp_eq hv (show _ ≤ M by omega),
    logOp_eq hw (show _ ≤ M by omega), hwL, hN M (by omega), ContinuousLinearMap.add_apply]
  congr 1
  · simp only [logU, ContinuousLinearMap.sum_apply, qsmul_apply, p1, map_sum, map_smul,
      LinearMap.sum_apply, LinearMap.smul_apply]
  · simp only [logU, ContinuousLinearMap.sum_apply, qsmul_apply, p2, map_sum, map_smul]

end QModule

end MathlibExt.QAlien
