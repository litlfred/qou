import QOU.Core.KZTwoStrandHecke
import Mathlib.Data.Complex.Basic

/-!
# Kohno, Theorem 1.2.8: the abstract two-strand intertwiner

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.KohnoThm128`** (per-theorem
strangler, issue #13939, `skills/local/qou-lean-rules.md` §7c, §7e). The declarations keep their
names and namespace; the transcendental module imports this one.

Restated from a normed `ℂ`-algebra to any `ℂ`-algebra `A`: the proofs use only the ring and
module structure.

* `invol`: `P' = (2T − (1 − q²))/(1 + q²)`, the involution with the eigenspaces of `T`.
* `invol_sq`: `P'² = 1` when `T² = (1 − q²)T + q²` and `1 + q² ≠ 0`.
* `intertwine`: `U = 1 + P'P` carries `s e₊(P) − s q² e₋(P)` to `s T`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Mass.KohnoThm128

open QOU.Mass.KZTwoStrandHecke (eP eM)

section Abstract

variable {A : Type*} [Ring A] [Algebra ℂ A]

/-- `P' = (2T − (1 − q²))/(1 + q²)`, the involution with the eigenspaces of `T`. -/
noncomputable def invol (q : ℂ) (T : A) : A :=
  (1 + q ^ 2)⁻¹ • ((2 : ℂ) • T - (1 - q ^ 2) • (1 : A))

theorem invol_sq {q : ℂ} (hq : 1 + q ^ 2 ≠ 0) {T : A}
    (hT : T * T = (1 - q ^ 2) • T + q ^ 2 • (1 : A)) : invol q T * invol q T = 1 := by
  unfold invol
  rw [smul_mul_smul_comm]
  have e : ((2 : ℂ) • T - (1 - q ^ 2) • (1 : A)) * ((2 : ℂ) • T - (1 - q ^ 2) • (1 : A)) =
      ((1 + q ^ 2) ^ 2) • (1 : A) := by
    simp only [sub_mul, mul_sub, smul_mul_smul_comm, mul_one, one_mul, smul_mul_assoc,
      mul_smul_comm, hT]
    module
  rw [e, smul_smul]
  have : (1 + q ^ 2)⁻¹ * (1 + q ^ 2)⁻¹ * (1 + q ^ 2) ^ 2 = 1 := by
    rw [← mul_inv, ← sq, inv_mul_cancel₀ (pow_ne_zero 2 hq)]
  rw [this, one_smul]

/-- **The abstract two-strand intertwiner.** If `P² = 1` and `T² = (1 − q²)T + q²`,
`1 + q² ≠ 0`, then `U = 1 + P'P` satisfies `U (s e₊(P) − s q² e₋(P)) = (s T) U`. -/
theorem intertwine {q s : ℂ} (hq : 1 + q ^ 2 ≠ 0) {P T : A} (hP : P * P = 1)
    (hT : T * T = (1 - q ^ 2) • T + q ^ 2 • (1 : A)) :
    (1 + invol q T * P) * (s • eP ℂ P - (s * q ^ 2) • eM ℂ P) = (s • T) * (1 + invol q T * P) := by
  set P' := invol q T with hP'
  have h2 := invol_sq hq hT
  have hUP : (1 + P' * P) * P = P' * (1 + P' * P) := by
    rw [add_mul, one_mul, mul_assoc, hP, mul_one, mul_add, mul_one, ← mul_assoc, h2, one_mul,
      add_comm]
  have hT' : T = (1 / 2 : ℂ) • ((1 + q ^ 2) • P' + (1 - q ^ 2) • (1 : A)) := by
    rw [hP', invol, smul_smul, mul_inv_cancel₀ hq, one_smul, sub_add_cancel, smul_smul]
    norm_num
  unfold eP eM
  rw [Ring.inverse_eq_inv']
  rw [mul_sub, mul_smul_comm, mul_smul_comm, mul_smul_comm, mul_smul_comm, mul_add, mul_sub,
    mul_one, hUP, hT']
  simp only [smul_mul_assoc, add_mul, sub_mul, one_mul, smul_add, smul_sub, smul_smul]
  module

end Abstract


end QOU.Mass.KohnoThm128
