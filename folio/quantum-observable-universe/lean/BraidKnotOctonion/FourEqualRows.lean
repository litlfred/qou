import QOU.Nuclear.NucleonPairSums
import Mathlib.LinearAlgebra.FreeModule.PID
import Mathlib.Algebra.Order.Ring.Star

/-!
# Four equal rows: spin and isospin vanish

A state of `A = 4m` nucleons on which the sum of the spin–isospin exchanges is the content sum of the shape with
four rows of length `m`, that is `2c = 4m² - 16m`, has `S = T = 0` (`four_rows_spin_isospin`). The values may lie in any abelian
group without torsion.

Proof. For labels `a`, `b` out of the four let `E_{ab}` replace one label `b` by `a`, summed over the nucleons. Then
`∑_{a,b} |E_{ab} f|² = (4A + 2c) |f|² = 4m² |f|²` for integer values; a finitely generated group without torsion is free, so integer
values suffice. The terms with `a = b` give `∑_a n_a² |f|²`, at least `4m² |f|²`. So all others vanish, and `f` lives where each label occurs `m` times.
-/

set_option autoImplicit false

namespace QOU.Nuclear.NucleonPairSums

open Finset Equiv

section Four

variable {A : ℕ}

/-- The four spin–isospin labels. -/
abbrev Lab : Type := Bool × Bool

/-- Replace one label `b` by `a`, summed over the nucleons. -/
def repl {M : Type*} [AddCommGroup M] (a b : Lab) (f : (Fin A → Lab) → M) (w : Fin A → Lab) : M :=
  ∑ i, if w i = a then f (Function.update w i b) else 0

/-- For two nucleons the sum over equal labels is the sum of the exchange. -/
theorem sum_equal_labels {i j : Fin A} (hij : i ≠ j) (f : (Fin A → Lab) → ℤ) :
    ∑ w : Fin A → Lab, ∑ b, (if w i = w j then f (Function.update w i b) * f (Function.update w j b) else 0)
      = ∑ u : Fin A → Lab, f u * f (u ∘ swap i j) := by
  rw [← Fintype.sum_prod_type', ← sum_filter]
  refine sum_nbij' (fun p => Function.update p.1 i p.2) (fun u => (Function.update u i (u j), u i)) ?_ ?_ ?_ ?_ ?_
  · intro p _; exact mem_univ _
  · intro u _; simp [Function.update_of_ne hij.symm]
  · rintro ⟨w, b⟩ h
    have h' : w i = w j := (mem_filter.1 h).2
    refine Prod.ext ?_ (by simp)
    funext k
    by_cases hk : k = i
    · subst hk; simp [Function.update_of_ne hij.symm, h']
    · simp [Function.update_of_ne hk]
  · intro u _
    funext k
    by_cases hk : k = i
    · subst hk; simp
    · simp [Function.update_of_ne hk]
  · rintro ⟨w, b⟩ h
    have h' : w i = w j := (mem_filter.1 h).2
    have h2 : Function.update w j b = Function.update w i b ∘ swap i j := by
      funext k
      rw [Function.comp_apply]
      by_cases hk : k = i
      · subst hk; rw [swap_apply_left, Function.update_of_ne hij, Function.update_of_ne hij.symm, h']
      · by_cases hk' : k = j
        · subst hk'; rw [swap_apply_right, Function.update_self, Function.update_self]
        · rw [swap_apply_of_ne_of_ne hk hk', Function.update_of_ne hk, Function.update_of_ne hk']
    show f (Function.update w i b) * f (Function.update w j b) = _
    rw [h2]

/-- `∑_w ∑_b f(w[i := b])² = 4 |f|²`. -/
theorem sum_same_label (i : Fin A) (f : (Fin A → Lab) → ℤ) :
    ∑ w : Fin A → Lab, ∑ b, f (Function.update w i b) * f (Function.update w i b) = 4 * ∑ u, f u * f u := by
  have h : ∑ p : (Fin A → Lab) × Lab, f (Function.update p.1 i p.2) * f (Function.update p.1 i p.2)
      = ∑ p : (Fin A → Lab) × Lab, f p.1 * f p.1 := by
    refine Fintype.sum_equiv
      { toFun := fun p => (Function.update p.1 i p.2, p.1 i)
        invFun := fun p => (Function.update p.1 i p.2, p.1 i)
        left_inv := fun p => by ext <;> simp
        right_inv := fun p => by ext <;> simp } _ _ fun p => rfl
  rw [Fintype.sum_prod_type, Fintype.sum_prod_type] at h
  rw [h, mul_sum]
  refine sum_congr rfl fun u _ => ?_
  show ∑ _y : Lab, f u * f u = 4 * (f u * f u)
  rw [sum_const, card_univ, show Fintype.card Lab = 4 from rfl, nsmul_eq_mul]; norm_num

/-- `∑_{a,b} |E_{ab} f|² = (4A + c) |f|²`, when `c` is twice the sum of the exchanges. -/
theorem sum_repl_sq (f : (Fin A → Lab) → ℤ) (c : ℤ)
    (hc : ∀ w, 2 * ∑ p ∈ pairs A, f (w ∘ swap p.1 p.2) = c * f w) :
    ∑ w : Fin A → Lab, ∑ a, ∑ b, repl a b f w ^ 2 = (4 * A + c) * ∑ w, f w * f w := by
  have e1 : ∀ w : Fin A → Lab, ∑ a, ∑ b, repl a b f w ^ 2
      = ∑ i, ∑ j, ∑ b, if w i = w j then f (Function.update w i b) * f (Function.update w j b) else 0 := by
    intro w
    have e : ∀ a b, repl a b f w ^ 2 = ∑ i, ∑ j,
        if w i = a then (if w j = a then f (Function.update w i b) * f (Function.update w j b) else 0) else 0 := by
      intro a b
      rw [repl, pow_two, sum_mul_sum]
      refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
      split_ifs <;> simp
    simp only [e]
    rw [sum_comm]
    simp only [sum_comm (s := (univ : Finset Lab)) (t := (univ : Finset (Fin A)))]
    refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
    refine sum_congr rfl fun b _ => ?_
    rw [sum_ite_eq univ (w i)]
    simp [eq_comm]
  simp only [e1]
  rw [sum_comm]
  simp only [sum_comm (s := (univ : Finset (Fin A → Lab))) (t := (univ : Finset (Fin A)))]
  have e2 : ∀ i j : Fin A, (∑ w : Fin A → Lab, ∑ b,
      if w i = w j then f (Function.update w i b) * f (Function.update w j b) else 0)
      = (if i = j then 3 * ∑ u, f u * f u else 0) + ∑ u, f u * f (u ∘ swap i j) := by
    intro i j
    by_cases h : i = j
    · subst h
      simp only [if_true, swap_self, Equiv.coe_refl, Function.comp_id]
      rw [sum_same_label]; ring
    · rw [if_neg h, zero_add, sum_equal_labels h]
  simp only [e2, sum_add_distrib, sum_ite_eq, mem_univ, if_true, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]
  have e3 : ∑ i : Fin A, ∑ j, ∑ u, f u * f (u ∘ swap i j) = (A + c) * ∑ u, f u * f u := by
    have h := sum_sum_eq (fun i j : Fin A => ∑ u, f u * f (u ∘ swap i j)) (fun i j => by simp only [swap_comm])
    have h1 : 2 * ∑ p ∈ pairs A, ∑ u, f u * f (u ∘ swap p.1 p.2) = c * ∑ u, f u * f u := by
      rw [sum_comm, mul_sum, mul_sum]
      refine sum_congr rfl fun u _ => ?_
      rw [← mul_sum]; linear_combination f u * hc u
    rw [h, zsmul_eq_mul, Int.cast_ofNat, h1]
    simp only [swap_self, Equiv.coe_refl, Function.comp_id, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]
    ring
  rw [e3]; ring

/-- The number of nucleons with the label `a`. -/
def cnt (a : Lab) (w : Fin A → Lab) : ℤ := ∑ i, if w i = a then 1 else 0

theorem repl_self (a : Lab) (f : (Fin A → Lab) → ℤ) (w : Fin A → Lab) : repl a a f w = cnt a w * f w := by
  rw [repl, cnt, sum_mul]
  refine sum_congr rfl fun i _ => ?_
  by_cases h : w i = a
  · rw [if_pos h, if_pos h, ← h, Function.update_eq_self, one_mul]
  · rw [if_neg h, if_neg h, zero_mul]

theorem sum_cnt (w : Fin A → Lab) : ∑ a, cnt a w = A := by
  unfold cnt
  rw [sum_comm]
  simp

/-- **Four equal rows, integer values.** All `E_{ab} f` with `a ≠ b` vanish, and `f` lives where every label occurs `m`
times. -/
theorem four_rows_int {m : ℕ} (hA : A = 4 * m) (f : (Fin A → Lab) → ℤ)
    (hc : ∀ w, 2 * ∑ p ∈ pairs A, f (w ∘ swap p.1 p.2) = (4 * (m : ℤ) ^ 2 - 16 * m) * f w) :
    (∀ a b, a ≠ b → ∀ w, repl a b f w = 0) ∧ ∀ w, f w ≠ 0 → ∀ a, cnt a w = m := by
  have hA' : (A : ℤ) = 4 * m := by exact_mod_cast hA
  have h := sum_repl_sq f _ hc
  rw [show (4 * (A : ℤ) + (4 * (m : ℤ) ^ 2 - 16 * m)) = 4 * m ^ 2 by rw [hA']; ring, mul_sum, ← sub_eq_zero, ← sum_sub_distrib] at h
  -- the diagonal terms, and the square sum of the deviations of the counts
  have e : ∀ w : Fin A → Lab, ∑ a, ∑ b, repl a b f w ^ 2 - 4 * (m : ℤ) ^ 2 * (f w * f w)
      = (∑ a, ∑ b, if a = b then 0 else repl a b f w ^ 2) + (∑ a, (cnt a w - m) ^ 2) * f w ^ 2 := by
    intro w
    have e1 : ∀ a, ∑ b, repl a b f w ^ 2 = (∑ b, if a = b then 0 else repl a b f w ^ 2) + (cnt a w * f w) ^ 2 := by
      intro a
      have : ∀ b, repl a b f w ^ 2
          = (if a = b then 0 else repl a b f w ^ 2) + if a = b then (cnt a w * f w) ^ 2 else 0 := fun b => by
        by_cases h : a = b
        · subst h; rw [if_pos rfl, if_pos rfl, zero_add, repl_self]
        · rw [if_neg h, if_neg h, add_zero]
      rw [sum_congr rfl fun b _ => this b, sum_add_distrib, sum_ite_eq, if_pos (mem_univ _)]
    rw [sum_congr rfl fun a _ => e1 a, sum_add_distrib]
    have hs := sum_cnt w
    rw [hA'] at hs
    have e2 : ∑ a, (cnt a w - m) ^ 2 = ∑ a, cnt a w ^ 2 - 4 * (m : ℤ) ^ 2 := by
      have : ∀ a, (cnt a w - m) ^ 2 = cnt a w ^ 2 - 2 * m * cnt a w + (m : ℤ) ^ 2 := fun a => by ring
      rw [sum_congr rfl fun a _ => this a, sum_add_distrib, sum_sub_distrib, ← mul_sum, hs, sum_const, card_univ,
        show Fintype.card Lab = 4 from rfl, nsmul_eq_mul]
      push_cast; ring
    rw [e2, sub_mul, sum_mul]
    simp only [mul_pow]
    ring
  rw [sum_congr rfl fun w _ => e w] at h
  have p1 : ∀ w : Fin A → Lab, ∀ a, 0 ≤ ∑ b, if a = b then 0 else repl a b f w ^ 2 := fun w a =>
    sum_nonneg fun b _ => by split_ifs <;> positivity
  have p2 : ∀ w : Fin A → Lab, 0 ≤ (∑ a, (cnt a w - m) ^ 2) * f w ^ 2 := fun w =>
    mul_nonneg (sum_nonneg fun a _ => sq_nonneg _) (sq_nonneg _)
  have h1 := fun w => (sum_eq_zero_iff_of_nonneg fun w _ => add_nonneg (sum_nonneg fun a _ => p1 w a) (p2 w)).1 h w
    (mem_univ w)
  constructor
  · intro a b hab w
    have h2 := ((add_eq_zero_iff_of_nonneg (sum_nonneg fun a _ => p1 w a) (p2 w)).1 (h1 w)).1
    have h3 := (sum_eq_zero_iff_of_nonneg fun a _ => p1 w a).1 h2 a (mem_univ a)
    have h4 := (sum_eq_zero_iff_of_nonneg fun b _ => by split_ifs <;> positivity).1 h3 b (mem_univ b)
    rw [if_neg hab] at h4
    exact pow_eq_zero_iff two_ne_zero |>.1 h4
  · intro w hw a
    have h2 := ((add_eq_zero_iff_of_nonneg (sum_nonneg fun a _ => p1 w a) (p2 w)).1 (h1 w)).2
    have h3 := (mul_eq_zero.1 h2).resolve_right (pow_ne_zero 2 hw)
    have h4 := (sum_eq_zero_iff_of_nonneg fun a _ => sq_nonneg _).1 h3 a (mem_univ a)
    exact sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h4)

end Four

section Vanish

variable {A : ℕ} {M : Type*} [AddCommGroup M]

theorem pauliX_sum (i : Fin A) (g : Fin A → (Fin A → Bool) → M) : pauliX i (∑ j, g j) = ∑ j, pauliX i (g j) := by
  funext x; simp [pauliX]

theorem pauliW_sum (i : Fin A) (g : Fin A → (Fin A → Bool) → M) : pauliW i (∑ j, g j) = ∑ j, pauliW i (g j) := by
  funext x; simp [pauliW, smul_sum]

theorem pauliZ_sum (i : Fin A) (g : Fin A → (Fin A → Bool) → M) : pauliZ i (∑ j, g j) = ∑ j, pauliZ i (g j) := by
  funext x; simp [pauliZ, smul_sum]

/-- `4S² = (∑ σ_x)² - (∑ W)² + (∑ σ_z)²`. -/
theorem fourSpinSq_eq (f : (Fin A → Bool) → M) :
    fourSpinSq f = ∑ i, pauliX i (∑ j, pauliX j f) - ∑ i, pauliW i (∑ j, pauliW j f)
      + ∑ i, pauliZ i (∑ j, pauliZ j f) := by
  simp only [pauliX_sum, pauliW_sum, pauliZ_sum, fourSpinSq, pauliDot, sum_add_distrib, sum_sub_distrib]

/-- If the three total spin operators kill `f`, then so does `4S²`. -/
theorem fourSpinSq_eq_zero {f : (Fin A → Bool) → M} (hx : ∑ j, pauliX j f = 0) (hw : ∑ j, pauliW j f = 0)
    (hz : ∑ j, pauliZ j f = 0) : fourSpinSq f = 0 := by
  rw [fourSpinSq_eq, hx, hw, hz]
  funext x
  simp [pauliX, pauliW, pauliZ]

/-- `4S²` commutes with every additive map of the values. -/
theorem fourSpinSq_map {N : Type*} [AddCommGroup N] (φ : M →+ N) (f : (Fin A → Bool) → M) :
    fourSpinSq (fun x => φ (f x)) = fun x => φ (fourSpinSq f x) := by
  funext x
  simp only [fourSpinSq, Finset.sum_apply, map_sum, pauliDot, pauliX, pauliW, pauliZ, Pi.add_apply, Pi.sub_apply,
    map_add, map_sub, map_zsmul]

theorem fourS_apply (ψ : State A M) (x y : Fin A → Bool) : fourS ψ x y = fourSpinSq (fun x => ψ x y) x :=
  (congrFun (fourSpinSq_map (Pi.evalAddMonoidHom (fun _ : Fin A → Bool => M) y) ψ) x).symm

theorem fourS_map {N : Type*} [AddCommGroup N] (φ : M →+ N) (ψ : State A M) :
    fourS (fun x y => φ (ψ x y)) = fun x y => φ (fourS ψ x y) := by
  funext x y
  rw [fourS_apply, fourS_apply]
  exact congrFun (fourSpinSq_map φ fun x => ψ x y) x

theorem fourT_map {N : Type*} [AddCommGroup N] (φ : M →+ N) (ψ : State A M) :
    fourT (fun x y => φ (ψ x y)) = fun x y => φ (fourT ψ x y) := by
  funext x y
  exact congrFun (fourSpinSq_map φ (ψ x)) y

theorem pauliX_neg (i : Fin A) (f : (Fin A → Bool) → M) : pauliX i (-f) = -pauliX i f := rfl

theorem pauliW_neg (i : Fin A) (f : (Fin A → Bool) → M) : pauliW i (-f) = -pauliW i f := by
  funext x; simp [pauliW]

theorem pauliZ_zsmul (i : Fin A) (z : ℤ) (f : (Fin A → Bool) → M) : pauliZ i (z • f) = z • pauliZ i f := by
  funext x; simp only [pauliZ, Pi.smul_apply]; rw [smul_comm]

/-- `σ_x` and `W` commute on two nucleons and satisfy `σ_x W - W σ_x = -2 σ_z` on one. -/
theorem pauliX_pauliW (i j : Fin A) (f : (Fin A → Bool) → M) :
    pauliX i (pauliW j f) - pauliW j (pauliX i f) = if i = j then (-2 : ℤ) • pauliZ i f else 0 := by
  funext x
  by_cases h : i = j
  · subst h
    have e : flip i (flip i x) = x := by simp [flip]
    have e2 : flip i x i = !x i := by simp [flip]
    rw [if_pos rfl]
    simp only [pauliX, pauliW, pauliZ, Pi.sub_apply, Pi.smul_apply, e, e2]
    cases x i <;> simp [sg] <;> abel
  · have e2 : flip i x j = x j := by simp [flip, Function.update_of_ne (Ne.symm h)]
    have e3 : flip j (flip i x) = flip i (flip j x) := by
      simp only [flip, Function.update_of_ne h, Function.update_of_ne (Ne.symm h)]
      rw [Function.update_comm h]
    rw [if_neg h]
    simp only [pauliX, pauliW, Pi.sub_apply, Pi.zero_apply, e2, e3, sub_self]

/-- **Highest weight.** If the raising operator kills `f` and `f` has the weight `z`, then `4S²` is `z(z + 2)` on `f`. -/
theorem fourSpinSq_of_highest {f : (Fin A → Bool) → M} {z : ℤ} (hU : ∑ j, pauliW j f = -∑ j, pauliX j f)
    (hZ : ∑ j, pauliZ j f = z • f) : fourSpinSq f = (z ^ 2 + 2 * z) • f := by
  have h := congrArg (fun F : Fin A → (Fin A → Bool) → M => ∑ i, F i) (funext fun i =>
    show ∑ j, (pauliX i (pauliW j f) - pauliW j (pauliX i f)) = ∑ j, _ from sum_congr rfl fun j _ => pauliX_pauliW i j f)
  simp only [sum_ite_eq, mem_univ, if_true, sum_sub_distrib] at h
  rw [sum_comm (f := fun i j => pauliW j (pauliX i f))] at h
  simp only [← pauliX_sum, ← pauliW_sum, hU, pauliX_neg, ← smul_sum, hZ, sum_neg_distrib] at h
  rw [fourSpinSq_eq, hU, hZ]
  simp only [pauliW_neg, pauliZ_zsmul, ← smul_sum, hZ, sum_neg_distrib]
  rw [sub_neg_eq_add, add_smul, mul_smul, pow_two, mul_smul]
  have h2 : (2 : ℤ) • z • f = ∑ i, pauliX i (∑ j, pauliX j f) + ∑ i, pauliW i (∑ j, pauliX j f) := by
    rw [neg_smul] at h
    rw [← neg_neg ((2 : ℤ) • z • f), ← h]; abel
  rw [h2]
  abel

/-- A state as a function of the labels. -/
def onLab (ψ : State A M) (w : Fin A → Lab) : M := ψ (fun i => (w i).1) fun i => (w i).2

theorem sum_repl (g : Lab → ℤ) (b : Lab → Lab) (f : (Fin A → Lab) → ℤ) (w : Fin A → Lab) :
    ∑ a, g a * repl a (b a) f w = ∑ i, g (w i) * f (Function.update w i (b (w i))) := by
  simp only [repl, mul_sum, mul_ite, mul_zero]
  rw [sum_comm]
  refine sum_congr rfl fun i _ => ?_
  rw [sum_ite_eq univ (w i), if_pos (mem_univ _)]

theorem sum_cnt_mul (g : Lab → ℤ) (w : Fin A → Lab) : ∑ i, g (w i) = ∑ a, g a * cnt a w := by
  simp only [cnt, mul_sum, mul_ite, mul_zero, mul_one]
  rw [sum_comm]
  refine sum_congr rfl fun i _ => ?_
  rw [sum_ite_eq univ (w i), if_pos (mem_univ _)]

omit [AddCommGroup M] in
theorem onLab_spin (ψ : State A M) (x y : Fin A → Bool) (i : Fin A) (b : Bool) :
    onLab ψ (Function.update (fun i => (x i, y i)) i (b, y i)) = ψ (Function.update x i b) y := by
  unfold onLab
  congr 1 <;> funext k <;> by_cases h : k = i
  · subst h; simp
  · simp [Function.update_of_ne h]
  · subst h; simp
  · simp [Function.update_of_ne h]

omit [AddCommGroup M] in
theorem onLab_iso (ψ : State A M) (x y : Fin A → Bool) (i : Fin A) (b : Bool) :
    onLab ψ (Function.update (fun i => (x i, y i)) i (x i, b)) = ψ x (Function.update y i b) := by
  unfold onLab
  congr 1 <;> funext k <;> by_cases h : k = i
  · subst h; simp
  · simp [Function.update_of_ne h]
  · subst h; simp
  · simp [Function.update_of_ne h]

/-- **Four equal rows, integer values**: `4S²` and `4T²` kill the state. -/
theorem four_rows_vanish_int {m : ℕ} (hA : A = 4 * m) (ψ : State A ℤ)
    (hc : (2 : ℤ) • ∑ p ∈ pairs A, spinEx p (isoEx p ψ) = (4 * (m : ℤ) ^ 2 - 16 * m) • ψ) :
    fourS ψ = 0 ∧ fourT ψ = 0 := by
  obtain ⟨h1, h2⟩ := four_rows_int hA (onLab ψ) (fun w => by
    have h := congrFun (congrFun hc fun i => (w i).1) fun i => (w i).2
    simp only [Pi.smul_apply, Finset.sum_apply, smul_eq_mul] at h
    exact h)
  have key : ∀ (g : Lab → ℤ) (b : Lab → Lab) (_ : ∀ a, a ≠ b a) (w : Fin A → Lab),
      ∑ i, g (w i) * onLab ψ (Function.update w i (b (w i))) = 0 := fun g b hb w => by
    rw [← sum_repl]
    exact sum_eq_zero fun a _ => by rw [h1 a (b a) (hb a), mul_zero]
  have key2 : ∀ (g : Lab → ℤ) (_ : ∑ a, g a = 0) (w : Fin A → Lab), ∑ i, g (w i) * onLab ψ w = 0 := fun g hg w => by
    by_cases h : onLab ψ w = 0
    · simp [h]
    · rw [← sum_mul, sum_cnt_mul, sum_congr rfl fun a _ => by rw [h2 w h a], ← sum_mul, hg, zero_mul, zero_mul]
  constructor
  · refine fourSpinSq_eq_zero ?_ ?_ ?_ <;> funext x y <;> simp only [Finset.sum_apply, Pi.zero_apply, pauliX, pauliW,
      pauliZ, Pi.smul_apply, smul_eq_mul]
    · have h := key (fun _ => 1) (fun a => (!a.1, a.2)) (by decide) fun i => (x i, y i)
      simp only [onLab_spin, one_mul] at h
      exact h
    · have h := key (fun a => sg a.1) (fun a => (!a.1, a.2)) (by decide) fun i => (x i, y i)
      simp only [onLab_spin] at h
      exact h
    · exact key2 (fun a => sg a.1) (by decide) fun i => (x i, y i)
  · funext x
    refine fourSpinSq_eq_zero ?_ ?_ ?_ <;> funext y <;> simp only [Finset.sum_apply, Pi.zero_apply, pauliX, pauliW,
      pauliZ, smul_eq_mul]
    · have h := key (fun _ => 1) (fun a => (a.1, !a.2)) (by decide) fun i => (x i, y i)
      simp only [onLab_iso, one_mul] at h
      exact h
    · have h := key (fun a => sg a.2) (fun a => (a.1, !a.2)) (by decide) fun i => (x i, y i)
      simp only [onLab_iso] at h
      exact h
    · exact key2 (fun a => sg a.2) (by decide) fun i => (x i, y i)

/-- **The Casimir operator of the four labels**: `∑_{a,b} E_{ab} E_{ba} = 4A + 2 ∑_{i<j} (exchange of i and j)`. -/
theorem sum_repl_repl (f : (Fin A → Lab) → M) (w : Fin A → Lab) :
    ∑ a, ∑ b, repl a b (repl b a f) w = (4 * A : ℤ) • f w + (2 : ℤ) • ∑ p ∈ pairs A, f (w ∘ swap p.1 p.2) := by
  have e : ∀ a b, repl a b (repl b a f) w = ∑ i, ∑ j, if w i = a then
      (if Function.update w i b j = b then f (Function.update (Function.update w i b) j a) else 0) else 0 := by
    intro a b
    simp only [repl]
    exact sum_congr rfl fun i _ => by split_ifs <;> simp
  have e2 : ∀ i j, (∑ a, ∑ b, if w i = a then
      (if Function.update w i b j = b then f (Function.update (Function.update w i b) j a) else 0) else 0)
      = (if i = j then (3 : ℤ) • f w else 0) + f (w ∘ swap i j) := by
    intro i j
    by_cases h : i = j
    · subst h
      have : ∀ a b : Lab, (if w i = a then
          (if Function.update w i b i = b then f (Function.update (Function.update w i b) i a) else 0) else 0)
          = if w i = a then f w else 0 := by
        intro a b
        by_cases h1 : w i = a
        · rw [if_pos h1, if_pos h1, Function.update_self, if_pos rfl, Function.update_idem, ← h1, Function.update_eq_self]
        · rw [if_neg h1, if_neg h1]
      simp only [this, sum_const, card_univ, show Fintype.card Lab = 4 from rfl, ← smul_sum, sum_ite_eq, mem_univ, if_true,
        swap_self, Equiv.coe_refl, Function.comp_id]
      rw [← natCast_zsmul, show ((4 : ℕ) : ℤ) = 3 + 1 by norm_num, add_smul, one_smul]
    · have : ∀ a b : Lab, (if w i = a then
          (if Function.update w i b j = b then f (Function.update (Function.update w i b) j a) else 0) else 0)
          = if w i = a then (if w j = b then f (w ∘ swap i j) else 0) else 0 := by
        intro a b
        by_cases h1 : w i = a
        · rw [if_pos h1, if_pos h1, Function.update_of_ne (Ne.symm h)]
          by_cases h2 : w j = b
          · rw [if_pos h2, if_pos h2]
            congr 1
            funext k
            rw [Function.comp_apply]
            by_cases h3 : k = j
            · subst h3; rw [Function.update_self, swap_apply_right, h1]
            · rw [Function.update_of_ne h3]
              by_cases h4 : k = i
              · subst h4; rw [Function.update_self, swap_apply_left, h2]
              · rw [Function.update_of_ne h4, swap_apply_of_ne_of_ne h4 h3]
          · rw [if_neg h2, if_neg h2]
        · rw [if_neg h1, if_neg h1]
      simp only [this, if_neg h, zero_add, sum_ite_eq, mem_univ, if_true, sum_ite_irrel, sum_const_zero]
  simp only [e]
  simp only [sum_comm (s := (univ : Finset Lab)) (t := (univ : Finset (Fin A)))]
  simp only [e2, sum_add_distrib, sum_ite_eq, mem_univ, if_true, sum_const, card_univ, Fintype.card_fin]
  have h := sum_sum_eq (fun i j : Fin A => f (w ∘ swap i j)) (fun i j => by simp only [swap_comm])
  rw [h]
  simp only [swap_self, Equiv.coe_refl, Function.comp_id, sum_const, card_univ, Fintype.card_fin]
  rw [← natCast_zsmul, ← natCast_zsmul, smul_smul, ← add_assoc, ← add_smul]
  congr 2; ring

/-- Four times the Casimir operator of `su(4)` on the four labels: `4 ∑_{a,b} E_{ab} E_{ba} - A²`. -/
def fourCasimir (ψ : State A M) : State A M := fun x y =>
  (4 : ℤ) • ∑ a, ∑ b, repl a b (repl b a (onLab ψ)) (fun i => (x i, y i)) - ((A : ℤ) ^ 2) • ψ x y

theorem fourCasimir_eq (ψ : State A M) :
    fourCasimir ψ = (16 * A - A ^ 2 : ℤ) • ψ + (8 : ℤ) • ∑ p ∈ pairs A, spinEx p (isoEx p ψ) := by
  funext x y
  have h : onLab ψ (fun i => (x i, y i)) = ψ x y := rfl
  have h2 : ∀ p : Fin A × Fin A, onLab ψ ((fun i => (x i, y i)) ∘ swap p.1 p.2) = spinEx p (isoEx p ψ) x y := fun _ => rfl
  simp only [fourCasimir, sum_repl_repl, h, h2, Pi.add_apply, Pi.smul_apply, Finset.sum_apply]
  rw [smul_add, smul_smul, smul_smul, sub_smul, show (4 * (4 * A) : ℤ) = 16 * A by ring, show (4 * 2 : ℤ) = 8 by norm_num]
  abel

/-- **Four equal rows force spin and isospin zero.** `M` is any abelian group without torsion, for example the functions of
the positions with values in a field that contains the rationals. The hypothesis is that the spin–isospin exchanges sum to
the content sum of the shape with four rows of length `m`. -/
theorem four_rows_spin_isospin [IsAddTorsionFree M] {m : ℕ} (hA : A = 4 * m) (ψ : State A M)
    (hc : (2 : ℤ) • ∑ p ∈ pairs A, spinEx p (isoEx p ψ) = (4 * (m : ℤ) ^ 2 - 16 * m) • ψ) :
    fourS ψ = 0 ∧ fourT ψ = 0 := by
  let P : Submodule ℤ M := Submodule.span ℤ (Set.range fun p : (Fin A → Bool) × (Fin A → Bool) => ψ p.1 p.2)
  have : Module.Finite ℤ P := Module.Finite.span_of_finite ℤ (Set.finite_range _)
  have : HasUniqueDiv P := ⟨fun n hn a b hab => Subtype.ext
    (eq_of_nsmul_eq_nsmul_of_addCommute hn (AddCommute.all (a : M) b)
      (by simpa using congrArg Subtype.val hab))⟩
  have : Module.Free ℤ P := inferInstance
  let b := Module.Free.chooseBasis ℤ P
  let ψ' : State A P := fun x y => ⟨ψ x y, Submodule.subset_span ⟨(x, y), rfl⟩⟩
  have hc' : (2 : ℤ) • ∑ p ∈ pairs A, spinEx p (isoEx p ψ') = (4 * (m : ℤ) ^ 2 - 16 * m) • ψ' := by
    funext x y
    apply Subtype.ext
    have h := congrFun (congrFun hc x) y
    simp only [Pi.smul_apply, Finset.sum_apply] at h ⊢
    rw [Submodule.coe_smul, Submodule.coe_smul, AddSubmonoidClass.coe_finset_sum]
    exact h
  have hk := fun k => four_rows_vanish_int hA (fun x y => (b.coord k).toAddMonoidHom (ψ' x y)) (by
    funext x y
    have h := congrArg (b.coord k).toAddMonoidHom (congrFun (congrFun hc' x) y)
    simp only [Pi.smul_apply, Finset.sum_apply, map_zsmul, map_sum] at h ⊢
    exact h)
  have hS : fourS ψ' = 0 := by
    funext x y
    refine b.ext_elem fun k => ?_
    have h := congrFun (congrFun (hk k).1 x) y
    rw [fourS_map] at h
    simpa using h
  have hT : fourT ψ' = 0 := by
    funext x y
    refine b.ext_elem fun k => ?_
    have h := congrFun (congrFun (hk k).2 x) y
    rw [fourT_map] at h
    simpa using h
  have e1 := fourS_map P.subtype.toAddMonoidHom ψ'
  have e2 := fourT_map P.subtype.toAddMonoidHom ψ'
  rw [hS] at e1
  rw [hT] at e2
  exact ⟨e1.trans (by funext x y; simp), e2.trans (by funext x y; simp)⟩

end Vanish

end QOU.Nuclear.NucleonPairSums
