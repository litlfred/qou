import QOU.StandardModel.NeutrinoKnotWordRingMass
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination

/-!
# The lepton ladder at `q = i` with the ruled τ word `σ₀⁶σ₁⁻¹`

Draft analogue of `QOU.Observations.LeptonMassAtI` (about the excluded word `C0`).

**In words.** Write the `N = 2` ring masses as `m = (q² + 1)·J`. At a square root of `−1`
the reduced masses of `e = σ₀σ₁σ₀`, `μ = σ₀⁴σ₁⁻¹`, `τ = σ₀⁶σ₁⁻¹` are `−2, 4, −6`
(`reduced_at_i_tau6`). Their absolute values are `|2 − tr ρ(β)|` with `ρ : B₃ → SL(2, ℤ)`
(written as `2 × 2` integer arrays with the ring-level product `mul2` and trace `tr2` of
`NeutrinoKnotWordRingMass`),
traces `0, 6, 8`, i.e. the determinants `2, 4, 6` of `T(2,2), T(2,4), T(2,6)`, which are
`2·lk`. So at `q = i` the ladder is **arithmetic**, `J = (−1)ᵏ·2k`, not doubling:
`2·J_τ(i) = −3·J_μ(i)` (`ladder_at_i_arithmetic`), where the `C0` ladder had `J_C0 = −2·J_μ`.
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.StandardModel.T26.LeptonMassAtI

open QOU.StandardModel.NeutrinoKnotWordRingMass (mk2 mul2 tr2)

/-- `B₃ → SL(2, ℤ)` on signed generators (the entries of `LeptonChargeClassTrace.genZ`, as
`2 × 2` integer arrays). -/
def genZ : Fin 2 → Bool → Fin 2 → Fin 2 → ℤ
  | 0, true => mk2 1 1 0 1
  | 0, false => mk2 1 (-1) 0 1
  | 1, true => mk2 1 0 (-1) 1
  | 1, false => mk2 1 0 1 1

/-- The image of a signed word, `ρ(g₁ ⋯ gₙ) = ρ(g₁) ⋯ ρ(gₙ)`. -/
def imgZ : List (Fin 2 × Bool) → Fin 2 → Fin 2 → ℤ
  | [] => mk2 1 0 0 1
  | (i, s) :: w => mul2 (genZ i s) (imgZ w)

def wE : List (Fin 2 × Bool) := [(0, true), (1, true), (0, true)]
def wMu : List (Fin 2 × Bool) := [(0, true), (0, true), (0, true), (0, true), (1, false)]
/-- The ruled τ word `σ₀⁶σ₁⁻¹`. -/
def wTau6 : List (Fin 2 × Bool) := List.replicate 6 (0, true) ++ [(1, false)]

theorem traces_tau6 :
    tr2 (imgZ wE) = 0 ∧ tr2 (imgZ wMu) = 6 ∧ tr2 (imgZ wTau6) = 8 := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

variable {F : Type*} [CommRing F]

theorem inverse_eq_of_mul_eq_one {a b : F} (h : a * b = 1) : Ring.inverse a = b :=
  Ring.inverse_unit (⟨a, b, h, by rw [mul_comm]; exact h⟩ : Fˣ)

/-- Reduced masses `J = m/(q² + 1)`; `Je`, `Jmu` as in the source module. -/
noncomputable def Je (q : F) : F := (q ^ 4 + 1) * Ring.inverse (q ^ 6)
noncomputable def Jmu (q : F) : F := (q ^ 8 + q ^ 4 - q ^ 2 + 1) * Ring.inverse (q ^ 12)
noncomputable def Jtau6 (q : F) : F := (q ^ 4 + 1) * (q ^ 8 - q ^ 2 + 1) * Ring.inverse (q ^ 18)

theorem reduced_at_i_tau6 {i : F} (hi : i * i = -1) :
    Je i = -2 ∧ Jmu i = 4 ∧ Jtau6 i = -6 := by
  have h2 : i ^ 2 = -1 := by rw [sq]; exact hi
  have h4 : i ^ 4 = 1 := by rw [show (4 : ℕ) = 2 * 2 from rfl, pow_mul, h2]; norm_num
  have h6 : i ^ 6 = -1 := by rw [show (6 : ℕ) = 4 + 2 from rfl, pow_add, h4, h2]; ring
  have h8 : i ^ 8 = 1 := by rw [show (8 : ℕ) = 4 * 2 from rfl, pow_mul, h4]; norm_num
  have h12 : i ^ 12 = 1 := by rw [show (12 : ℕ) = 4 * 3 from rfl, pow_mul, h4]; norm_num
  have h18 : i ^ 18 = -1 := by rw [show (18 : ℕ) = 12 + 6 from rfl, pow_add, h12, h6]; ring
  have hm : Ring.inverse (-1 : F) = -1 := inverse_eq_of_mul_eq_one (by ring)
  refine ⟨?_, ?_, ?_⟩ <;>
    simp only [Je, Jmu, Jtau6, h2, h4, h6, h8, h12, h18, hm, Ring.inverse_one] <;> norm_num

/-- `J(i) = ±(2 − tr ρ(β))` on `e`, `μ`, `τ` (traces `0, 6, 8`). -/
theorem reduced_eq_two_sub_trace_tau6 {i : F} (hi : i * i = -1) :
    Je i = -(2 - ((tr2 (imgZ wE) : ℤ) : F)) ∧
    Jmu i = -(2 - ((tr2 (imgZ wMu) : ℤ) : F)) ∧
    Jtau6 i = (2 - ((tr2 (imgZ wTau6) : ℤ) : F)) := by
  obtain ⟨h1, h2, h3⟩ := reduced_at_i_tau6 hi
  obtain ⟨t1, t2, t3⟩ := traces_tau6
  rw [h1, h2, h3, t1, t2, t3]; norm_num

/-- **The ladder is arithmetic at `q = i`:** `J_μ = −2·J_e` but `2·J_τ = −3·J_μ`
(division-free form of the ratios `−2` and `−3/2`). -/
theorem ladder_at_i_arithmetic {i : F} (hi : i * i = -1) :
    Jmu i = -2 * Je i ∧ 2 * Jtau6 i = -3 * Jmu i := by
  obtain ⟨h1, h2, h3⟩ := reduced_at_i_tau6 hi
  rw [h1, h2, h3]; constructor <;> ring

end QOU.StandardModel.T26.LeptonMassAtI
