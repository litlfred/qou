/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.JimboEveryN

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Every Hecke generator commutes with `U_q(sl₂)` on `V^{⊗n}`

Bean `qou-i9et`, hypothesis (H1) of `conj:strong-charge-symmetric`. On the tower `V^{⊗n}` of
`JimboEveryN`, the Jimbo `Ř` on strands `(i+1, i+2)`, extended by the identity on the strands after
it, commutes with `Δ⁽ⁿ⁾(E)`, `Δ⁽ⁿ⁾(F)`, `Δ⁽ⁿ⁾(K)` and `Δ⁽ⁿ⁾(K⁻¹)`, for every `n` and every position.

Two facts give it:
* `rcheck3_commutes`: `Ř` on the last two factors of `M ⊗ V ⊗ V` commutes with the coproduct, for
  every module `M` (a block computation in two nested doublings).
* `ι_commutes`: an operator on `M` that commutes with the generators still commutes after
  adding a strand (`x ↦ x ⊗ 1`), because `Δ` of each generator has `M`-entries in the generators.

Any commutative ring `R`, `q : Rˣ`. No `sorry`, no `ℝ`.
-/

set_option autoImplicit false

universe u

namespace QOU.Nuclear.HeckeCommutesCoproduct

open QOU.Nuclear.TwoRowSpinDuality QOU.Nuclear.JimboEveryN QOU.Core.TwoBlock

variable {R : Type u} [CommRing R] {q : Rˣ}
variable {A : Type*} [Ring A] [Algebra R A]
variable {B : Type*} [Ring B] [Algebra R B] (S : Doubling (R := R) A B)
variable {C : Type*} [Ring C] [Algebra R C] (S₂ : Doubling (R := R) B C)

/-- `x` commutes with the images of `E, F, K, K⁻¹`. -/
def Commutes (ρ : UqRep q A) (x : A) : Prop :=
  x * ρ.E = ρ.E * x ∧ x * ρ.F = ρ.F * x ∧ x * ρ.K = ρ.K * x ∧ x * ρ.Ki = ρ.Ki * x

/-- **Locality.** Adding a strand keeps commutation: `x ⊗ 1` commutes with `Δ` of the generators. -/
theorem ι_commutes (ρ : UqRep q A) (x : A) (h : Commutes ρ x) :
    Commutes (ρ.tensorV S) (S.ι x) := by
  obtain ⟨hE, hF, hK, hKi⟩ := h
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
  · simp only [UqRep.tensorV, S.ι_eq_blk, S.blk_mul]
    refine S.blk_congr ?_ ?_ ?_ ?_ <;>
      simp [hE, hF, hK, hKi, mul_smul_comm, smul_mul_assoc]

set_option maxHeartbeats 4000000 in
/-- **`Ř` commutes with the coproduct** on the last two factors of `M ⊗ V ⊗ V`, for every `M`. -/
theorem rcheck3_commutes (ρ : UqRep q A) :
    Commutes ((ρ.tensorV S).tensorV S₂) (rcheck3 (q := q) S S₂) := by
  have hxy := qp_one_mul_neg q
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
  · simp only [rcheck3, UqRep.tensorV, S₂.blk_mul]
    refine S₂.blk_congr ?_ ?_ ?_ ?_ <;>
      simp only [S.blk_mul, S.blk_smul, S.blk_add, mul_zero, zero_mul, add_zero, zero_add,
        mul_one, one_mul, smul_zero] <;>
      refine S.blk_congr ?_ ?_ ?_ ?_ <;>
      simp [hq, smul_smul, smul_add, smul_mul_assoc, mul_smul_comm,
        Algebra.algebraMap_eq_smul_one]
    all_goals first | rfl | (match_scalars <;> grind)

variable (q) in
/-- `k` added strands: `x ↦ x ⊗ 1^{⊗k}` from level `n` to level `n + k`. -/
def liftK (n : ℕ) : (k : ℕ) → (tower q n).A → (tower q (n + k)).A
  | 0, x => x
  | k + 1, x => (tower q (n + k)).D.ι (liftK n k x)

theorem liftK_commutes (n k : ℕ) (x : (tower q n).A) (h : Commutes (tower q n).ρ x) :
    Commutes (tower q (n + k)).ρ (liftK q n k x) := by
  induction k with
  | zero => exact h
  | succ k ih => exact ι_commutes (tower q (n + k)).D (tower q (n + k)).ρ _ ih

variable (q) in
/-- The Hecke generator `Ř_{n+1}` on strands `(n+1, n+2)` of `V^{⊗(n+2+k)}`. -/
def heckeGen (n k : ℕ) : (tower q (n + 2 + k)).A :=
  liftK q (n + 2) k (rcheck3 (q := q) (tower q n).D (tower q (n + 1)).D)

/-- **(H1) on `n` strands.** Every Hecke generator on `V^{⊗N}` commutes with the coproduct images
of `E, F, K, K⁻¹`. -/
theorem heckeGen_commutes (n k : ℕ) :
    Commutes (tower q (n + 2 + k)).ρ (heckeGen q n k) :=
  liftK_commutes (n + 2) k _ (rcheck3_commutes (tower q n).D (tower q (n + 1)).D (tower q n).ρ)

end QOU.Nuclear.HeckeCommutesCoproduct
