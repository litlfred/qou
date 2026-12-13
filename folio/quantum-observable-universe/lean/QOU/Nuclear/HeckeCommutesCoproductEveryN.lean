/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.JimboEveryN

/-!
# Every Hecke generator commutes with `U_q(sl₂)` on `V^{⊗n}`

Bean `qou-i9et`, hypothesis (H1) of `conj:strong-charge-symmetric`. On the tower `V^{⊗n}` of
`JimboEveryN`, the Jimbo `Ř` on strands `(i+1, i+2)`, extended by the identity on the strands after
it, commutes with `Δ⁽ⁿ⁾(E)`, `Δ⁽ⁿ⁾(F)`, `Δ⁽ⁿ⁾(K)` and `Δ⁽ⁿ⁾(K⁻¹)`, for every `n` and every position.

Two facts give it:
* `rcheck3_commutes`: `Ř` on the last two factors of `M ⊗ V ⊗ V` commutes with the coproduct, for
  every module `M` (a direct `2×2×2×2` block computation).
* `diag2_commutes`: an operator on `M` that commutes with the generators still commutes after
  adding a strand (`x ↦ x ⊗ 1`), because `Δ` of each generator has `M`-entries in the generators.

Any commutative ring `R`, `q : Rˣ`. No `sorry`, no `ℝ`.
-/

set_option autoImplicit false

universe u

namespace QOU.Nuclear.HeckeCommutesCoproduct

open Matrix QOU.Nuclear.TwoRowSpinDuality QOU.Nuclear.JimboEveryN

variable {R : Type u} [CommRing R] {q : Rˣ}
variable {A : Type*} [Ring A] [Algebra R A]

/-- `x` commutes with the images of `E, F, K, K⁻¹`. -/
def Commutes (ρ : UqRep q A) (x : A) : Prop :=
  x * ρ.E = ρ.E * x ∧ x * ρ.F = ρ.F * x ∧ x * ρ.K = ρ.K * x ∧ x * ρ.Ki = ρ.Ki * x

/-- **Locality.** Adding a strand keeps commutation: `x ⊗ 1` commutes with `Δ` of the generators. -/
theorem diag2_commutes (ρ : UqRep q A) (x : A) (h : Commutes ρ x) :
    Commutes ρ.tensorV (diag2 x) := by
  obtain ⟨hE, hF, hK, hKi⟩ := h
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [UqRep.tensorV, diag2, Matrix.mul_apply, Fin.sum_univ_two, hE, hF, hK, hKi]

set_option maxHeartbeats 4000000 in
/-- **`Ř` commutes with the coproduct** on the last two factors of `M ⊗ V ⊗ V`, for every `M`. -/
theorem rcheck3_commutes (ρ : UqRep q A) :
    Commutes ρ.tensorV.tensorV (rcheck3 (q := q) (A := A)) := by
  have hxy := qp_one_mul_neg q
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
  · ext i j a b; fin_cases i <;> fin_cases j <;> fin_cases a <;> fin_cases b <;>
      simp [rcheck3, UqRep.tensorV, hq, Matrix.mul_apply, Fin.sum_univ_two,
        smul_smul, Algebra.algebraMap_eq_smul_one]
    all_goals first | rfl | (match_scalars; grind)

variable (q) in
/-- `k` added strands: `x ↦ x ⊗ 1^{⊗k}` from level `n` to level `n + k`. -/
def liftK (n : ℕ) : (k : ℕ) → (tower q n).A → (tower q (n + k)).A
  | 0, x => x
  | k + 1, x => diag2 (liftK n k x)

theorem liftK_commutes (n k : ℕ) (x : (tower q n).A) (h : Commutes (tower q n).ρ x) :
    Commutes (tower q (n + k)).ρ (liftK q n k x) := by
  induction k with
  | zero => exact h
  | succ k ih => exact diag2_commutes (tower q (n + k)).ρ _ ih

variable (q) in
/-- The Hecke generator `Ř_{n+1}` on strands `(n+1, n+2)` of `V^{⊗(n+2+k)}`. -/
def heckeGen (n k : ℕ) : (tower q (n + 2 + k)).A :=
  liftK q (n + 2) k (rcheck3 (q := q) (A := (tower q n).A))

/-- **(H1) on `n` strands.** Every Hecke generator on `V^{⊗N}` commutes with the coproduct images
of `E, F, K, K⁻¹`. -/
theorem heckeGen_commutes (n k : ℕ) :
    Commutes (tower q (n + 2 + k)).ρ (heckeGen q n k) :=
  liftK_commutes (n + 2) k _ (rcheck3_commutes (tower q n).ρ)

end QOU.Nuclear.HeckeCommutesCoproduct
