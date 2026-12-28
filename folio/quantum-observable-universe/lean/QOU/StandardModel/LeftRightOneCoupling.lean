import Mathlib.LinearAlgebra.BilinearForm.Basic
import QOU.StandardModel.OneMoreSymmetry

/-!
# One coupling in the left-right stage

`B` is a symmetric bilinear form on all five strand coordinates, not only on the zero-sum ones: right
isospin and `B - L` are not traceless. Gauge symmetry gives the permutations that keep colour and
isospin strands apart, and the reflection `rho` of right isospin. It leaves four norms. One more
permutation, which takes a colour strand to an isospin strand, leaves one.
-/

set_option autoImplicit false

namespace QOU.StandardModel.LeftRightOneCoupling

open Equiv Finset OneMoreSymmetry

variable {R : Type*} [CommRing R]

/-- The strand `i`. -/
def e (i : Fin 5) : Fin 5 → R := fun k => if k = i then 1 else 0

/-- The reflection of right isospin: `e₃ ↦ -e₄`, `e₄ ↦ -e₃`. -/
def rho (y : Fin 5 → R) : Fin 5 → R := ![y 0, y 1, y 2, -y 4, -y 3]

/-- The symmetries that the gauge group of the left-right stage supplies. -/
structure Gauge (B : LinearMap.BilinForm R (Fin 5 → R)) : Prop where
  symm : ∀ x y, B x y = B y x
  block : ∀ g, Block g → ∀ x y, B (act g x) (act g y) = B x y
  refl : ∀ x y, B (rho x) (rho y) = B x y

theorem act_e (g : Perm (Fin 5)) (i : Fin 5) : act g (e i : Fin 5 → R) = e (g i) := by
  funext k
  simp only [act, e, Equiv.symm_apply_eq]

/-- A form is read off its values on the strands. -/
theorem expand (B : LinearMap.BilinForm R (Fin 5 → R)) (x y : Fin 5 → R) :
    B x y = ∑ i, ∑ j, x i * y j * B (e i) (e j) := by
  have ex : ∀ v : Fin 5 → R, v = ∑ i, v i • e i := fun v => by
    funext k; simp [e]
  conv_lhs => rw [ex x, ex y]
  simp only [map_sum, LinearMap.sum_apply, map_smul, LinearMap.smul_apply, smul_eq_mul, mul_sum]
  rw [sum_comm]
  exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring

section
variable {B : LinearMap.BilinForm R (Fin 5 → R)}

theorem move {g : Perm (Fin 5)} (h : ∀ x y, B (act g x) (act g y) = B x y) (i j : Fin 5) :
    B (e (g i)) (e (g j)) = B (e i) (e j) := by
  rw [← act_e, ← act_e, h]

theorem fixes : ∀ i : Fin 5, i < 3 → swap 3 4 i = i := by decide

/-- **Five values, one of them zero.** -/
theorem values (hB : Gauge B) (h2 : IsRegular (2 : R)) :
    (∀ i, i < 3 → B (e i) (e i) = B (e 0) (e 0)) ∧
      (∀ i, ¬ i < 3 → B (e i) (e i) = B (e 3) (e 3)) ∧
      (∀ i j, i < 3 → j < 3 → i ≠ j → B (e i) (e j) = B (e 0) (e 1)) ∧
      (∀ i j, ¬ i < 3 → ¬ j < 3 → i ≠ j → B (e i) (e j) = B (e 3) (e 4)) ∧
      (∀ i j, i < 3 → ¬ j < 3 → B (e i) (e j) = 0) := by
  have s : ∀ i j k l : Fin 5, (i < 3 ↔ j < 3) →
      B (e (swap i j k)) (e (swap i j l)) = B (e k) (e l) := fun i j k l h =>
    move (hB.block _ (by revert h; revert i j; unfold Block; decide)) k l
  have a1 : B (e 0) (e 2) = B (e 0) (e 1) := s 1 2 0 1 (by decide)
  have a2 : B (e 1) (e 2) = B (e 0) (e 2) := s 0 1 0 2 (by decide)
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro i hi
    have := s 0 i 0 0 (by simp [hi])
    rwa [swap_apply_left] at this
  · intro i hi
    have := s 3 i 3 3 (by simp [hi])
    rwa [swap_apply_left] at this
  · intro i j hi hj hij
    fin_cases i <;> fin_cases j <;> first
      | exact absurd rfl hij
      | exact absurd hi (by decide)
      | exact absurd hj (by decide)
      | rfl
      | exact a1
      | exact a2.trans a1
      | exact hB.symm _ _
      | exact (hB.symm _ _).trans a1
      | exact (hB.symm _ _).trans (a2.trans a1)
  · intro i j hi hj hij
    fin_cases i <;> fin_cases j <;> first
      | exact absurd rfl hij
      | exact absurd (by decide) hi
      | exact absurd (by decide) hj
      | rfl
      | exact hB.symm _ _
  · intro i j hi hj
    have r3 : rho (e 3 : Fin 5 → R) = -e 4 := by
      funext k; fin_cases k <;> simp [rho, e]
    have ri : rho (e i : Fin 5 → R) = e i := by
      funext k
      fin_cases i <;> first
        | exact absurd hi (by decide)
        | (fin_cases k <;> simp [rho, e])
    have t : B (e i) (e 4) = B (e i) (e 3) := by
      have := s 3 4 i 3 (by decide)
      have h : swap 3 4 i = i := fixes i hi
      rwa [h, swap_apply_left] at this
    have z : B (e i) (e 3) = 0 := by
      have := hB.refl (e i) (e 3)
      rw [ri, r3, map_neg, t] at this
      apply h2.left
      show 2 * B (e i) (e 3) = 2 * 0
      linear_combination -this
    fin_cases j <;> first
      | exact absurd (by decide) hj
      | exact z
      | exact t.trans z

end

/-- `2 T₃` for left and right isospin, `3 X` with `X = (B - L)/2`. -/
def TL2 : Fin 5 → R := ![0, 0, 0, 1, -1]
def TR2 : Fin 5 → R := ![0, 0, 0, 1, 1]
def X3 : Fin 5 → R := ![-1, -1, -1, 0, 0]
def Col2 : Fin 5 → R := ![1, -1, 0, 0, 0]
/-- `6 Y`. -/
def Hyp6 : Fin 5 → R := ![-2, -2, -2, 3, 3]

/-- `6 Y = 3 (2 T₃ʳ) + 2 (3 X)`, and `rho` changes only the sign of right isospin. -/
theorem charges : (Hyp6 : Fin 5 → R) = (3 : R) • TR2 + (2 : R) • X3 ∧
    rho (TR2 : Fin 5 → R) = -TR2 ∧ rho (TL2 : Fin 5 → R) = TL2 ∧
    rho (X3 : Fin 5 → R) = X3 ∧ rho (Col2 : Fin 5 → R) = Col2 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> funext k <;> fin_cases k <;>
    simp [Hyp6, TR2, X3, TL2, Col2, rho]

/-- The norms of the charges under the gauge symmetries. -/
theorem norms {B : LinearMap.BilinForm R (Fin 5 → R)} (hB : Gauge B) (h2 : IsRegular (2 : R)) :
    B Col2 Col2 = 2 * (B (e 0) (e 0) - B (e 0) (e 1)) ∧
      B TL2 TL2 = 2 * (B (e 3) (e 3) - B (e 3) (e 4)) ∧
      B TR2 TR2 = 2 * (B (e 3) (e 3) + B (e 3) (e 4)) ∧
      B X3 X3 = 3 * (B (e 0) (e 0) + 2 * B (e 0) (e 1)) ∧ B TR2 X3 = 0 := by
  obtain ⟨d, d', c, w, m⟩ := values hB h2
  have m' : ∀ i j, ¬ i < 3 → j < 3 → B (e i) (e j) = 0 := fun i j hi hj =>
    (hB.symm _ _).trans (m j i hj hi)
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> rw [expand B] <;>
    simp only [Fin.sum_univ_five, d 1 (by decide), d 2 (by decide), d' 4 (by decide),
      c 0 2 (by decide) (by decide) (by decide), c 1 0 (by decide) (by decide) (by decide),
      c 1 2 (by decide) (by decide) (by decide), c 2 0 (by decide) (by decide) (by decide),
      c 2 1 (by decide) (by decide) (by decide), w 4 3 (by decide) (by decide) (by decide),
      m' 3 0 (by decide) (by decide), m' 3 1 (by decide) (by decide),
      m' 3 2 (by decide) (by decide), m' 4 0 (by decide) (by decide),
      m' 4 1 (by decide) (by decide), m' 4 2 (by decide) (by decide)] <;>
    simp [Col2, TL2, TR2, X3] <;> ring

/-- The form with values `p, r` on colour strands and `s, t` on isospin strands. -/
def four (p r s t : R) : LinearMap.BilinForm R (Fin 5 → R) :=
  LinearMap.mk₂ R (fun x y => ∑ i, ∑ j, x i * y j *
      (if i < 3 then (if j < 3 then (if i = j then p else r) else 0)
        else (if j < 3 then 0 else (if i = j then s else t))))
    (fun x x' y => by simp only [Pi.add_apply, add_mul, sum_add_distrib])
    (fun c x y => by
      simp only [Pi.smul_apply, smul_eq_mul, mul_sum]
      exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring)
    (fun x y y' => by simp only [Pi.add_apply, mul_add, add_mul, sum_add_distrib])
    (fun c x y => by
      simp only [Pi.smul_apply, smul_eq_mul, mul_sum]
      exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring)

/-- **All four values are free.** -/
theorem four_occurs (p r s t : R) :
    Gauge (four p r s t) ∧ four p r s t (e 0) (e 0) = p ∧ four p r s t (e 0) (e 1) = r ∧
      four p r s t (e 3) (e 3) = s ∧ four p r s t (e 3) (e 4) = t := by
  refine ⟨⟨?_, ?_, ?_⟩, ?_, ?_, ?_, ?_⟩
  · intro x y
    simp only [four, LinearMap.mk₂_apply, Fin.sum_univ_five]
    simp
    ring
  · intro g hg x y
    simp only [four, LinearMap.mk₂_apply, act]
    rw [← Equiv.sum_comp g]
    refine sum_congr rfl fun i _ => ?_
    rw [← Equiv.sum_comp g]
    refine sum_congr rfl fun j _ => ?_
    simp only [Equiv.symm_apply_apply, hg i, hg j, g.injective.eq_iff]
  · intro x y
    simp only [four, LinearMap.mk₂_apply, Fin.sum_univ_five, rho]
    simp
    ring
  all_goals
    simp only [four, LinearMap.mk₂_apply, e, ite_mul, one_mul, zero_mul]
    simp [show (0 : Fin 5) < 3 by decide, show (1 : Fin 5) < 3 by decide, show ¬ (4 : Fin 5) < 3 by decide]

/-- **One more symmetry leaves one number**: the form is a multiple of the sum of products. -/
theorem one_number {B : LinearMap.BilinForm R (Fin 5 → R)} (hB : Gauge B)
    (h2 : IsRegular (2 : R)) (g : Perm (Fin 5)) (hg : ∀ x y, B (act g x) (act g y) = B x y)
    (c : Fin 5) (hc : c < 3) (hgc : ¬ g c < 3) (x y : Fin 5 → R) :
    B x y = B (e 0) (e 0) * ∑ i, x i * y i := by
  obtain ⟨d, d', cc, w, m⟩ := values hB h2
  obtain ⟨⟨i, j, h1, h3, h4, h5, h6⟩, h7⟩ := moves g c hc hgc
  have E1 : B (e 3) (e 3) = B (e 0) (e 0) := by
    rw [← d' _ hgc, move hg, d c hc]
  have E2 : B (e 0) (e 1) = 0 := by
    rw [← cc i j h1 h3 h4, ← move hg, m _ _ h5 h6]
  have E3 : B (e 3) (e 4) = 0 := by
    rw [← move hg]
    by_cases p : g 3 < 3 <;> by_cases r : g 4 < 3
    · rw [cc _ _ p r (fun h => absurd (g.injective h) (by decide)), E2]
    · exact m _ _ p r
    · rw [hB.symm, m _ _ r p]
    · exact absurd h7 (by simp [p, r])
  have K : ∀ i j, B (e i) (e j) = if i = j then B (e 0) (e 0) else 0 := by
    intro i j
    by_cases hij : i = j
    · subst hij
      by_cases hi : i < 3
      · simp [d i hi]
      · simp [d' i hi, E1]
    · rw [if_neg hij]
      by_cases hi : i < 3 <;> by_cases hj : j < 3
      · rw [cc i j hi hj hij, E2]
      · exact m i j hi hj
      · rw [hB.symm, m j i hj hi]
      · rw [w i j hi hj hij, E3]
  rw [expand B, mul_sum]
  generalize B (e 0) (e 0) = a at K ⊢
  refine sum_congr rfl fun i _ => ?_
  simp only [K, mul_ite, mul_zero, sum_ite_eq, mem_univ, if_true]
  ring

/-- **The reflection is needed**: `a Σ xᵢyᵢ + b (Σ xᵢ)(Σ yᵢ)` has every permutation as a symmetry, and
its left and right norms are independent. -/
theorem all_permutations (a b : R) :
    ∃ B : LinearMap.BilinForm R (Fin 5 → R),
      (∀ x y, B x y = a * ∑ i, x i * y i + b * ((∑ i, x i) * ∑ i, y i)) ∧
      (∀ x y, B x y = B y x) ∧
      (∀ (g : Perm (Fin 5)) x y, B (act g x) (act g y) = B x y) ∧
      B Col2 Col2 = 2 * a ∧ B TL2 TL2 = 2 * a ∧ B TR2 TR2 = 2 * a + 4 * b ∧
      B Hyp6 Hyp6 = 30 * a := by
  refine ⟨LinearMap.mk₂ R (fun x y => a * ∑ i, x i * y i + b * ((∑ i, x i) * ∑ i, y i))
    ?_ ?_ ?_ ?_, fun _ _ => rfl, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro x x' y; simp only [Pi.add_apply, add_mul, sum_add_distrib]; ring
  · intro c x y; simp only [Pi.smul_apply, smul_eq_mul, mul_assoc, ← mul_sum]; ring
  · intro x y y'; simp only [Pi.add_apply, mul_add, sum_add_distrib]; ring
  · intro c x y; simp only [Pi.smul_apply, smul_eq_mul, mul_left_comm _ c, ← mul_sum]; ring
  · intro x y; simp only [LinearMap.mk₂_apply, mul_comm (y _), mul_comm (∑ i, y i)]
  · intro g x y
    simp only [LinearMap.mk₂_apply, act]
    rw [Equiv.sum_comp g.symm (fun i => x i * y i), Equiv.sum_comp g.symm x,
      Equiv.sum_comp g.symm y]
  all_goals
    simp only [LinearMap.mk₂_apply, Fin.sum_univ_five]
    simp [Col2, TL2, TR2, Hyp6]
    ring

/-- All items of the proposition. -/
theorem left_right_one_coupling :
    ((Hyp6 : Fin 5 → R) = (3 : R) • TR2 + (2 : R) • X3 ∧
      rho (TR2 : Fin 5 → R) = -TR2 ∧ rho (TL2 : Fin 5 → R) = TL2 ∧
      rho (X3 : Fin 5 → R) = X3 ∧ rho (Col2 : Fin 5 → R) = Col2) ∧
    (IsRegular (2 : R) → ∀ B : LinearMap.BilinForm R (Fin 5 → R), Gauge B →
      (B Col2 Col2 = 2 * (B (e 0) (e 0) - B (e 0) (e 1)) ∧
        B TL2 TL2 = 2 * (B (e 3) (e 3) - B (e 3) (e 4)) ∧
        B TR2 TR2 = 2 * (B (e 3) (e 3) + B (e 3) (e 4)) ∧
        B X3 X3 = 3 * (B (e 0) (e 0) + 2 * B (e 0) (e 1)) ∧ B TR2 X3 = 0) ∧
      ∀ g : Perm (Fin 5), (∀ x y, B (act g x) (act g y) = B x y) →
        ∀ c : Fin 5, c < 3 → ¬ g c < 3 →
          (∀ x y, B x y = B (e 0) (e 0) * ∑ i, x i * y i) ∧
          B Col2 Col2 = B TR2 TR2 ∧ B TL2 TL2 = B TR2 TR2 ∧
          2 * B X3 X3 = 3 * B TR2 TR2 ∧ B Hyp6 Hyp6 = 15 * B TR2 TR2) ∧
    (∀ p r s t : R, Gauge (four p r s t) ∧ four p r s t (e 0) (e 0) = p ∧
      four p r s t (e 0) (e 1) = r ∧ four p r s t (e 3) (e 3) = s ∧
      four p r s t (e 3) (e 4) = t) ∧
    (∀ a b : R, ∃ B : LinearMap.BilinForm R (Fin 5 → R),
      (∀ x y, B x y = a * ∑ i, x i * y i + b * ((∑ i, x i) * ∑ i, y i)) ∧
      (∀ x y, B x y = B y x) ∧
      (∀ (g : Perm (Fin 5)) x y, B (act g x) (act g y) = B x y) ∧
      B Col2 Col2 = 2 * a ∧ B TL2 TL2 = 2 * a ∧ B TR2 TR2 = 2 * a + 4 * b ∧
      B Hyp6 Hyp6 = 30 * a) := by
  refine ⟨charges, fun h2 B hB => ⟨norms hB h2, fun g hg c hc hgc => ?_⟩, four_occurs,
    all_permutations⟩
  have K := one_number hB h2 g hg c hc hgc
  refine ⟨K, ?_, ?_, ?_, ?_⟩
  all_goals
    simp only [K Col2 Col2, K TL2 TL2, K TR2 TR2, K X3 X3, K Hyp6 Hyp6, Fin.sum_univ_five]
    simp [Col2, TL2, TR2, X3, Hyp6]
  all_goals ring

end QOU.StandardModel.LeftRightOneCoupling
