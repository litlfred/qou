import QOU.EightfoldWay.ThreeGenerationBringGenusAndAdamsCablingPrimitivity
import QOU.StandardModel.VacuumRingDescent

set_option autoImplicit false

/-!
# The Adams–Lucas traces `V_n(δ)` in terms of the vacuum-ring `u_n(δ)`

Bean `qou-sm5m`, Master Theorem II. The three-generation cutoff
`bring_seifert_adams_primitive_generations_eq_three`
(`QOU.EightfoldWay.Wall2AdamsCabling`) is stated with the Lucas trace sequence
`V_n = adamsLucas n`: `V₀ = 2`, `V₁ = δ`, `V_{n+2} = δ V_{n+1} − V_n`, already a function of
`δ` alone. The vacuum-ring sequence of the rest of Master Theorem II is
`QOU.StandardModel.VacuumRingDescent.chebU`: `u₀ = 0`, `u₁ = 1`, `u_{n+2} = δ u_{n+1} − u_n`.

This file relates the two over any commutative ring:

* `V_{n+1}(δ) = u_{n+2}(δ) − u_n(δ)` (the trace is a difference of two `u`);
* `V_n(δ) = δ u_n(δ) − 2 u_{n−1}(δ)` for `n ≥ 1`;
* the cabling step `V_9 = V_3 ∘ V_3` therefore reads `u_{10}(δ) − u_8(δ) = V_3(V_3(δ))`.

No new carrier is defined, and nothing about which `n` are generations changes: the cutoff theorem
is unchanged and only gains a vacuum-ring reading.
-/

namespace QOU.StandardModel.AdamsLucasVacuumRingBridge

open QOU.EightfoldWay.Wall2AdamsCabling
open QOU.StandardModel.VacuumRingDescent

variable {k : Type*} [CommRing k]

/-- `V_{n+1}(δ) = u_{n+2}(δ) − u_n(δ)`: each Lucas trace is a difference of two vacuum-ring
values. Both sides satisfy the recurrence `a_{n+2} = δ a_{n+1} − a_n` and agree at `n = 0, 1`. -/
theorem adamsLucas_succ_eq_chebU_sub (δ : k) :
    ∀ n : ℕ, adamsLucas (n + 1) δ = chebU δ (n + 2) - chebU δ n
  | 0 => by simp [adamsLucas, chebU]
  | 1 => by simp [adamsLucas, chebU]; ring
  | n + 2 => by
    have h1 := adamsLucas_succ_eq_chebU_sub δ (n + 1)
    have h0 := adamsLucas_succ_eq_chebU_sub δ n
    show δ * adamsLucas (n + 2) δ - adamsLucas (n + 1) δ = _
    rw [h1, h0]
    simp only [chebU]
    ring

/-- `V_n(δ) = δ u_n(δ) − 2 u_{n−1}(δ)` for `n ≥ 1`. -/
theorem adamsLucas_succ_eq_delta_chebU (δ : k) (n : ℕ) :
    adamsLucas (n + 1) δ = δ * chebU δ (n + 1) - 2 * chebU δ n := by
  rw [adamsLucas_succ_eq_chebU_sub]
  simp only [chebU]
  ring

/-- The self-cabling `V_9 = V_3 ∘ V_3` in vacuum-ring form:
`u_{10}(δ) − u_8(δ) = V_3(V_3(δ))`, where `V_3(δ) = u_4(δ) − u_2(δ)`. -/
theorem nine_cabling_eq_chebU (δ : k) :
    chebU δ 10 - chebU δ 8 = adamsLucas 3 (chebU δ 4 - chebU δ 2) := by
  rw [← adamsLucas_succ_eq_chebU_sub δ 8, ← adamsLucas_succ_eq_chebU_sub δ 2]
  exact (adamsLucas_comp 3 3 δ).symm

end QOU.StandardModel.AdamsLucasVacuumRingBridge
