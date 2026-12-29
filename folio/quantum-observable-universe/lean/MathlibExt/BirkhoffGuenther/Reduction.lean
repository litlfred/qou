import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Abel

/-!
# The Birkhoff–Guenther reduction, one difference of slopes at a time

Arrays `U : ι → ι → S` over a commutative ring `S` with an endomorphism `σ` (the `q`-shift), and a
slope `μ i` for each index. A gauge transformation `1 + X` with `X` strictly upper (nonzero only
where `μ i < μ j`) carries `B + V` to `B + U` when `σ(1 + X)(B + V) = (B + U)(1 + X)`.

If the linear equation for a single difference of slopes `d = μ j - μ i > 0` has exactly one
solution with its remainder in a prescribed group `N i j` (`LevelRed`), then each `U` can be
carried to an array with entries in the `N i j`, and in only one way. The induction is over `d`.

Source: J.-P. Ramis, J. Sauloy, C. Zhang, *Local analytic classification of q-difference
equations*, section 3.3 [ramis-sauloy-zhang2013].
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

variable {ι S : Type*} [Fintype ι] [CommRing S]

/-- The product of two arrays. -/
def blockMul (F G : ι → ι → S) (i j : ι) : S := ∑ l, F i l * G l j

theorem blockMul_assoc (F G H : ι → ι → S) :
    blockMul (blockMul F G) H = blockMul F (blockMul G H) := by
  funext i j
  simp only [blockMul, Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => mul_assoc _ _ _

theorem blockMul_map (σ : S →+* S) (F G : ι → ι → S) :
    (fun i j => σ (blockMul F G i j)) = blockMul (fun i j => σ (F i j)) fun i j => σ (G i j) := by
  funext i j; simp only [blockMul, map_sum, map_mul]

theorem blockMul_eq_zero {F G : ι → ι → S} {i j : ι} (h : ∀ l, F i l = 0 ∨ G l j = 0) :
    blockMul F G i j = 0 :=
  Finset.sum_eq_zero fun l _ => mul_eq_zero_of_ne_zero_imp_eq_zero' (h l)
where
  mul_eq_zero_of_ne_zero_imp_eq_zero' {a b : S} (h : a = 0 ∨ b = 0) : a * b = 0 := by
    rcases h with h | h <;> simp [h]

theorem blockMul_add_left (F F' G : ι → ι → S) (i j : ι) :
    blockMul (fun i j => F i j + F' i j) G i j = blockMul F G i j + blockMul F' G i j := by
  simp only [blockMul, add_mul, Finset.sum_add_distrib]

theorem blockMul_add_right (F G G' : ι → ι → S) (i j : ι) :
    blockMul F (fun i j => G i j + G' i j) i j = blockMul F G i j + blockMul F G' i j := by
  simp only [blockMul, mul_add, Finset.sum_add_distrib]

theorem blockMul_sub_left (F F' G : ι → ι → S) (i j : ι) :
    blockMul (fun i j => F i j - F' i j) G i j = blockMul F G i j - blockMul F' G i j := by
  simp only [blockMul, sub_mul, Finset.sum_sub_distrib]

theorem blockMul_sub_right (F G G' : ι → ι → S) (i j : ι) :
    blockMul F (fun i j => G i j - G' i j) i j = blockMul F G i j - blockMul F G' i j := by
  simp only [blockMul, mul_sub, Finset.sum_sub_distrib]

/-- The strictly upper triangular arrays, for the slopes `μ`. -/
def Upper (μ : ι → ℤ) (X : ι → ι → S) : Prop := ∀ i j, ¬μ i < μ j → X i j = 0

/-- The gauge equation `(σF) A_V = A_U F` for `F = 1 + X`, `A_U = B + U` and `A_V = B + V`. -/
def Gauge (σ : S →+* S) (B U V X : ι → ι → S) : Prop := ∀ i j,
  V i j + blockMul (fun i j => σ (X i j)) V i j + blockMul (fun i j => σ (X i j)) B i j =
    blockMul B X i j + blockMul U X i j + U i j

/-- One level can be reduced: for each `d > 0` the equation `(σX) B - B X = W - V` on the pairs
with `μ j - μ i = d` has a unique solution with `V` in `N`. -/
structure LevelRed (σ : S →+* S) (μ : ι → ℤ) (B : ι → ι → S) (N : ι → ι → AddSubgroup S) : Prop
    where
  diag : ∀ i j, μ i ≠ μ j → B i j = 0
  exist : ∀ d : ℤ, 0 < d → ∀ W : ι → ι → S, ∃ X V : ι → ι → S,
    (∀ i j, μ j - μ i ≠ d → X i j = 0 ∧ V i j = 0) ∧ (∀ i j, V i j ∈ N i j) ∧
      ∀ i j, μ j - μ i = d →
        blockMul (fun i j => σ (X i j)) B i j - blockMul B X i j = W i j - V i j
  unique : ∀ d : ℤ, 0 < d → ∀ X V : ι → ι → S,
    (∀ i j, μ j - μ i ≠ d → X i j = 0 ∧ V i j = 0) → (∀ i j, V i j ∈ N i j) →
      (∀ i j, μ j - μ i = d →
        blockMul (fun i j => σ (X i j)) B i j - blockMul B X i j = -V i j) → X = 0 ∧ V = 0

variable {σ : S →+* S} {μ : ι → ℤ} {B : ι → ι → S} {N : ι → ι → AddSubgroup S}

/-- **Existence of the normal form.** -/
theorem LevelRed.exists_normal (H : LevelRed σ μ B N) {U : ι → ι → S} (hU : Upper μ U) :
    ∃ X V, Upper μ X ∧ Upper μ V ∧ (∀ i j, V i j ∈ N i j) ∧ Gauge σ B U V X := by
  have key : ∀ D : ℕ, ∃ X V, Upper μ X ∧ Upper μ V ∧ (∀ i j, V i j ∈ N i j) ∧
      ∀ i j, μ j - μ i ≤ D →
        V i j + blockMul (fun i j => σ (X i j)) V i j + blockMul (fun i j => σ (X i j)) B i j =
          blockMul B X i j + blockMul U X i j + U i j := fun D => by
    induction D with
    | zero =>
      refine ⟨0, 0, fun _ _ _ => rfl, fun _ _ _ => rfl, fun i j => (N i j).zero_mem,
          fun i j h => ?_⟩
      simp [blockMul, hU i j (by push_cast at h; linarith)]
    | succ D ih =>
      obtain ⟨X, V, hX, hV, hN, h⟩ := ih
      obtain ⟨X₁, V₁, h1, hN₁, h2⟩ := H.exist (D + 1) (by positivity)
        fun i j => U i j + blockMul U X i j - blockMul (fun i j => σ (X i j)) V i j -
          (blockMul (fun i j => σ (X i j)) B i j - blockMul B X i j) - V i j
      have hX₁ : ∀ i j, X₁ i j ≠ 0 → μ j - μ i = D + 1 := fun i j h => by
        by_contra h'; exact h (h1 i j h').1
      have hV₁ : ∀ i j, V₁ i j ≠ 0 → μ j - μ i = D + 1 := fun i j h => by
        by_contra h'; exact h (h1 i j h').2
      have uX : ∀ i j, X i j ≠ 0 → μ i < μ j := fun i j h => by
        by_contra h'; exact h (hX i j h')
      have uV : ∀ i j, V i j ≠ 0 → μ i < μ j := fun i j h => by
        by_contra h'; exact h (hV i j h')
      have uU : ∀ i j, U i j ≠ 0 → μ i < μ j := fun i j h => by
        by_contra h'; exact h (hU i j h')
      have uB : ∀ i j, B i j ≠ 0 → μ i = μ j := fun i j h => by
        by_contra h'; exact h (H.diag i j h')
      refine ⟨fun i j => X i j + X₁ i j, fun i j => V i j + V₁ i j, fun i j hij => ?_,
          fun i j hij => ?_,
        fun i j => (N i j).add_mem (hN i j) (hN₁ i j), fun i j hij => ?_⟩
      · simp only [hX i j hij, (h1 i j (by omega)).1, add_zero]
      · simp only [hV i j hij, (h1 i j (by omega)).2, add_zero]
      push_cast at hij
      simp only [map_add]
      rw [blockMul_add_left _ _ B, blockMul_add_right B, blockMul_add_right U,
        blockMul_add_left _ _ fun i j => V i j + V₁ i j, blockMul_add_right, blockMul_add_right]
      have z1 : blockMul (fun i j => σ (X i j)) V₁ i j = 0 := blockMul_eq_zero fun l => by
        by_contra hc; push_neg at hc
        have := uX i l fun h => hc.1 (by rw [h, map_zero]); have := hV₁ l j hc.2; omega
      have z2 : blockMul (fun i j => σ (X₁ i j)) V i j = 0 := blockMul_eq_zero fun l => by
        by_contra hc; push_neg at hc
        have := hX₁ i l fun h => hc.1 (by rw [h, map_zero]); have := uV l j hc.2; omega
      have z3 : blockMul (fun i j => σ (X₁ i j)) V₁ i j = 0 := blockMul_eq_zero fun l => by
        by_contra hc; push_neg at hc
        have := hX₁ i l fun h => hc.1 (by rw [h, map_zero]); have := hV₁ l j hc.2; omega
      have z4 : blockMul U X₁ i j = 0 := blockMul_eq_zero fun l => by
        by_contra hc; push_neg at hc
        have := uU i l hc.1; have := hX₁ l j hc.2; omega
      rw [z1, z2, z3, z4]
      rcases eq_or_ne (μ j - μ i) (D + 1) with he | he
      · linear_combination h2 i j he
      · have z5 : blockMul (fun i j => σ (X₁ i j)) B i j = 0 := blockMul_eq_zero fun l => by
          by_contra hc; push_neg at hc
          have := hX₁ i l fun h => hc.1 (by rw [h, map_zero]); have := uB l j hc.2; omega
        have z6 : blockMul B X₁ i j = 0 := blockMul_eq_zero fun l => by
          by_contra hc; push_neg at hc
          have := uB i l hc.1; have := hX₁ l j hc.2; omega
        rw [z5, z6, (h1 i j he).2]
        linear_combination h i j (by omega)
  obtain ⟨D, hD⟩ : ∃ D : ℕ, ∀ i j, μ j - μ i ≤ D := by
    refine ⟨∑ p : ι × ι, (μ p.2 - μ p.1).natAbs, fun i j => Int.le_natAbs.trans ?_⟩
    exact_mod_cast Finset.single_le_sum (f := fun p : ι × ι => (μ p.2 - μ p.1).natAbs)
      (fun _ _ => Nat.zero_le _) (Finset.mem_univ (i, j))
  obtain ⟨X, V, hX, hV, hN, h⟩ := key D
  exact ⟨X, V, hX, hV, hN, fun i j => h i j (hD i j)⟩

/-- **Uniqueness of the normal form.** -/
theorem LevelRed.unique_normal (H : LevelRed σ μ B N) {U X V X' V' : ι → ι → S} (hU : Upper μ U)
    (hX : Upper μ X) (hV : Upper μ V) (hN : ∀ i j, V i j ∈ N i j) (h : Gauge σ B U V X)
    (hX' : Upper μ X') (hV' : Upper μ V') (hN' : ∀ i j, V' i j ∈ N i j) (h' : Gauge σ B U V' X') :
    X = X' ∧ V = V' := by
  have uX : ∀ i j, X i j ≠ 0 → μ i < μ j := fun i j h => by by_contra c; exact h (hX i j c)
  have uX' : ∀ i j, X' i j ≠ 0 → μ i < μ j := fun i j h => by by_contra c; exact h (hX' i j c)
  have uV : ∀ i j, V i j ≠ 0 → μ i < μ j := fun i j h => by by_contra c; exact h (hV i j c)
  have uV' : ∀ i j, V' i j ≠ 0 → μ i < μ j := fun i j h => by by_contra c; exact h (hV' i j c)
  have uB : ∀ i j, B i j ≠ 0 → μ i = μ j := fun i j h => by by_contra c; exact h (H.diag i j c)
  have uU : ∀ i j, U i j ≠ 0 → μ i < μ j := fun i j h => by by_contra c; exact h (hU i j c)
  have key : ∀ D : ℕ, ∀ i j, μ j - μ i ≤ D → X i j = X' i j ∧ V i j = V' i j := fun D => by
    induction D with
    | zero =>
      intro i j hij
      have c : ¬μ i < μ j := by push_cast at hij; linarith
      rw [hX i j c, hX' i j c, hV i j c, hV' i j c]; exact ⟨rfl, rfl⟩
    | succ D ih =>
      have h0 := H.unique (D + 1) (by positivity)
        (fun i j => if μ j - μ i = D + 1 then X i j - X' i j else 0)
        (fun i j => if μ j - μ i = D + 1 then V i j - V' i j else 0)
        (fun i j hij => by simp only [if_neg hij, and_self])
        (fun i j => by
          try simp only
          split_ifs
          exacts [(N i j).sub_mem (hN i j) (hN' i j), (N i j).zero_mem]) fun i j hij => by
          have e1 : blockMul (fun i j => σ (if μ j - μ i = D + 1 then X i j - X' i j else 0)) B i
              j =
              blockMul (fun i j => σ (X i j)) B i j - blockMul (fun i j => σ (X' i j)) B i j := by
            rw [← blockMul_sub_left]
            refine Finset.sum_congr rfl fun l _ => ?_
            by_cases c : B l j = 0
            · rw [c, mul_zero, mul_zero]
            · have := uB l j c
              simp only [if_pos (show μ l - μ i = D + 1 by omega), map_sub]
          have e2 : blockMul B (fun i j => if μ j - μ i = D + 1 then X i j - X' i j else 0) i j =
              blockMul B X i j - blockMul B X' i j := by
            rw [← blockMul_sub_right]
            refine Finset.sum_congr rfl fun l _ => ?_
            by_cases c : B i l = 0
            · rw [c, zero_mul, zero_mul]
            · have := uB i l c
              simp only [if_pos (show μ j - μ l = D + 1 by omega)]
          have e3 : blockMul (fun i j => σ (X i j)) V i j = blockMul (fun i j => σ (X' i j)) V' i
              j := by
            refine Finset.sum_congr rfl fun l _ => ?_
            by_cases c : μ i < μ l ∧ μ l < μ j
            · simp only [(ih i l (by omega)).1, (ih l j (by omega)).2]
            · by_cases c1 : μ i < μ l
              · rw [hV l j fun c2 => c ⟨c1, c2⟩, hV' l j fun c2 => c ⟨c1, c2⟩, mul_zero, mul_zero]
              · simp only [hX i l c1, hX' i l c1, map_zero, zero_mul]
          have e4 : blockMul U X i j = blockMul U X' i j := by
            refine Finset.sum_congr rfl fun l _ => ?_
            by_cases c : U i l = 0
            · rw [c, zero_mul, zero_mul]
            · have := uU i l c
              rw [(ih l j (by omega)).1]
          rw [e1, e2]
          simp only [if_pos hij]
          linear_combination h i j - h' i j - e3 + e4
      intro i j hij
      push_cast at hij
      rcases eq_or_ne (μ j - μ i) (D + 1) with he | he
      · have a := congrFun (congrFun h0.1 i) j
        have b := congrFun (congrFun h0.2 i) j
        simp only [if_pos he, Pi.zero_apply] at a b
        exact ⟨sub_eq_zero.1 a, sub_eq_zero.1 b⟩
      · exact ih i j (by omega)
  have key' : ∀ i j, X i j = X' i j ∧ V i j = V' i j := fun i j =>
    key (μ j - μ i).toNat i j (Int.self_le_toNat _)
  exact ⟨funext fun i => funext fun j => (key' i j).1, funext fun i => funext fun j => (key' i j).2⟩

end MathlibExt.BirkhoffGuenther
