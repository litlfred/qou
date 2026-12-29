import Mathlib.Algebra.Algebra.Subalgebra.Lattice
import Mathlib.Data.Multiset.Sort
import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.LinearAlgebra.Finsupp.VectorSpace
import Mathlib.Tactic.LinearCombination

/-!
# The monomial basis of a free graded-commutative algebra

Let `A` be an algebra over a commutative ring `k` with generators `x i`, where `i` runs over a
linearly ordered set and `x i` has degree `ω i`, such that

* `x i * x j = (-1) ^ (ω i * ω j) • (x j * x i)`,
* `x i * x i = 0` when `ω i` is odd,

and suppose that `A` is universal for these relations. Then the ordered monomials in which every
generator of odd degree occurs at most once form a basis of `A` (`SignedMonomial.basis`).

Universality is only used for one representation: the operators `shift ω i` on the free module on
all multisets satisfy the relations, so there is an algebra map from `A` that sends `x i` to
`shift ω i` (hypothesis `hφ`). It sends an ordered monomial to a map that takes the basis vector of
the empty multiset to the one of the monomial, which gives linear independence.
-/

set_option autoImplicit false

namespace SignedMonomial

variable {k σ : Type*} [CommRing k] [LinearOrder σ] (ω : σ → ℕ)

variable (k) in
/-- The sign `(-1) ^ (ω i * ω j)`. -/
def sgn (i j : σ) : k := (-1) ^ (ω i * ω j)

omit [LinearOrder σ] in
theorem sgn_mul_self (i j : σ) : sgn k ω i j * sgn k ω j i = 1 := by
  rw [sgn, sgn, mul_comm (ω j), ← pow_add, ← two_mul, pow_mul, neg_one_sq, one_pow]

variable (k) in
/-- The sign for moving `x i` to its place in the ordered monomial of `b`. -/
def moveSign (i : σ) (b : Multiset σ) : k := ((b.filter (· < i)).map (sgn k ω i)).prod

theorem moveSign_cons (i j : σ) (b : Multiset σ) :
    moveSign k ω i (j ::ₘ b) = (if j < i then sgn k ω i j else 1) * moveSign k ω i b := by
  rw [moveSign, Multiset.filter_cons]
  split_ifs <;> simp [moveSign]

theorem moveSign_of_le {i : σ} {b : Multiset σ} (h : ∀ j ∈ b, i ≤ j) : moveSign k ω i b = 1 := by
  rw [moveSign, Multiset.filter_eq_nil.mpr fun j hj => not_lt.mpr (h j hj)]
  rfl

/-- The generator `x i` cannot be added to `b`: its degree is odd and it is there already. -/
def Blocked (i : σ) (b : Multiset σ) : Prop := Odd (ω i) ∧ i ∈ b

instance (i : σ) (b : Multiset σ) : Decidable (Blocked ω i b) := instDecidableAnd

omit [LinearOrder σ] in
theorem blocked_cons {i j : σ} (h : i ≠ j) (b : Multiset σ) :
    Blocked ω i (j ::ₘ b) ↔ Blocked ω i b := by
  rw [Blocked, Blocked, Multiset.mem_cons, or_iff_right h]

/-- Every generator of odd degree occurs at most once. -/
def Good (b : Multiset σ) : Prop := ∀ i, Odd (ω i) → b.count i ≤ 1

theorem good_zero : Good ω (0 : Multiset σ) := fun i _ => by simp

theorem good_cons {i : σ} {b : Multiset σ} : Good ω (i ::ₘ b) ↔ Good ω b ∧ ¬Blocked ω i b := by
  constructor
  · refine fun h => ⟨fun j hj => (Multiset.count_le_count_cons j i b).trans (h j hj), fun hb => ?_⟩
    have := h i hb.1
    rw [Multiset.count_cons_self] at this
    have := Multiset.count_pos.mpr hb.2
    omega
  · rintro ⟨h, hb⟩ j hj
    rcases eq_or_ne j i with rfl | hji
    · rw [Multiset.count_cons_self, Multiset.count_eq_zero.mpr fun hm => hb ⟨hj, hm⟩]
    · rw [Multiset.count_cons_of_ne hji]
      exact h j hj

variable (k) in
/-- The operator of multiplication by `x i` on the free module on all multisets. -/
noncomputable def shift (i : σ) : Module.End k (Multiset σ →₀ k) :=
  Finsupp.linearCombination k fun b =>
    if Blocked ω i b then 0 else Finsupp.single (i ::ₘ b) (moveSign k ω i b)

theorem shift_single (i : σ) (b : Multiset σ) (c : k) : shift k ω i (Finsupp.single b c) =
    if Blocked ω i b then 0 else Finsupp.single (i ::ₘ b) (c * moveSign k ω i b) := by
  rw [shift, Finsupp.linearCombination_single]
  split_ifs
  · exact smul_zero _
  · rw [Finsupp.smul_single, smul_eq_mul]

theorem shift_mul_self {i : σ} (hi : Odd (ω i)) : shift k ω i * shift k ω i = 0 := by
  refine Finsupp.lhom_ext fun b c => ?_
  rw [Module.End.mul_apply, shift_single]
  split_ifs
  · exact map_zero _
  · rw [shift_single, if_pos ⟨hi, Multiset.mem_cons_self i b⟩]; rfl

theorem shift_comm (i j : σ) : shift k ω i * shift k ω j =
    sgn k ω i j • (shift k ω j * shift k ω i) := by
  rcases eq_or_ne i j with rfl | hij
  · rcases Nat.even_or_odd (ω i) with h | h
    · rw [sgn, (h.mul_left _).neg_one_pow, one_smul]
    · rw [shift_mul_self ω h, smul_zero]
  refine Finsupp.lhom_ext fun b c => ?_
  rw [LinearMap.smul_apply, Module.End.mul_apply, Module.End.mul_apply, shift_single, shift_single]
  by_cases hi : Blocked ω i b <;> by_cases hj : Blocked ω j b
  · rw [if_pos hi, if_pos hj, map_zero, map_zero, smul_zero]
  · rw [if_pos hi, if_neg hj, map_zero, smul_zero, shift_single,
      if_pos ((blocked_cons ω hij b).mpr hi)]
  · rw [if_neg hi, if_pos hj, map_zero, shift_single, if_pos ((blocked_cons ω hij.symm b).mpr hj),
      smul_zero]
  · rw [if_neg hi, if_neg hj, shift_single, shift_single, if_neg ((blocked_cons ω hij b).not.mpr hi),
      if_neg ((blocked_cons ω hij.symm b).not.mpr hj), Finsupp.smul_single, Multiset.cons_swap,
      moveSign_cons, moveSign_cons, smul_eq_mul]
    congr 1
    rcases lt_or_gt_of_ne hij with h | h
    · rw [if_neg h.not_gt, if_pos h]
      linear_combination (-c * moveSign k ω i b * moveSign k ω j b) * sgn_mul_self (k := k) ω i j
    · rw [if_pos h, if_neg h.not_gt]; ring

variable {A : Type*} [Ring A] [Algebra k A] (x : σ → A)

/-- The ordered monomial of a multiset of generators. -/
def mono (b : Multiset σ) : A := ((b.sort (· ≤ ·)).map x).prod

theorem mono_zero : mono x 0 = 1 := by rw [mono, Multiset.sort_zero]; rfl

theorem mono_cons {i : σ} {b : Multiset σ} (h : ∀ j ∈ b, i ≤ j) :
    mono x (i ::ₘ b) = x i * mono x b := by
  rw [mono, Multiset.sort_cons _ _ _ h, List.map_cons, List.prod_cons]; rfl

/-- Induction on a multiset by adding smaller elements. -/
theorem induction_min {C : Multiset σ → Prop} (h0 : C 0)
    (h1 : ∀ i b, (∀ j ∈ b, i ≤ j) → C b → C (i ::ₘ b)) (b : Multiset σ) : C b := by
  have : ∀ l : List σ, l.Pairwise (· ≤ ·) → C l := by
    intro l
    induction l with
    | nil => exact fun _ => h0
    | cons i l ih =>
      intro h
      rw [List.pairwise_cons] at h
      exact h1 i l (fun j hj => h.1 j hj) (ih h.2)
  have h := this (b.sort (· ≤ ·)) (b.pairwise_sort _)
  rwa [Multiset.sort_eq] at h

variable {ω x}

/-- Multiplying an ordered monomial by a generator. -/
theorem mul_mono (hcomm : ∀ i j, x i * x j = sgn k ω i j • (x j * x i))
    (hsq : ∀ i, Odd (ω i) → x i * x i = 0) (i : σ) (b : Multiset σ) :
    x i * mono x b = if Blocked ω i b then 0 else moveSign k ω i b • mono x (i ::ₘ b) := by
  induction b using induction_min with
  | h0 =>
    rw [if_neg (by simp [Blocked]), moveSign_of_le ω (by simp), one_smul, mono_cons x (by simp)]
  | h1 j b hj ih =>
    rcases le_or_gt i j with h | h
    · have hle : ∀ l ∈ j ::ₘ b, i ≤ l := fun l hl => by
        rcases Multiset.mem_cons.mp hl with rfl | hl
        · exact h
        · exact h.trans (hj l hl)
      rw [moveSign_of_le ω hle, one_smul, mono_cons x hle]
      split_ifs with hb
      · obtain rfl : i = j := by
          rcases Multiset.mem_cons.mp hb.2 with rfl | hm
          · rfl
          · exact le_antisymm h (hj i hm)
        rw [mono_cons x hj, ← mul_assoc, hsq i hb.1, zero_mul]
      · rfl
    · have hle : ∀ l ∈ i ::ₘ b, j ≤ l := fun l hl => by
        rcases Multiset.mem_cons.mp hl with rfl | hl
        · exact h.le
        · exact hj l hl
      rw [mono_cons x hj, ← mul_assoc, hcomm i j, smul_mul_assoc, mul_assoc, ih,
        if_congr (blocked_cons ω h.ne' b) rfl rfl, moveSign_cons, if_pos h, Multiset.cons_swap,
        mono_cons x hle]
      split_ifs
      · rw [mul_zero, smul_zero]
      · rw [mul_smul_comm, smul_smul]

/-- The ordered good monomials span. -/
theorem span_mono (hcomm : ∀ i j, x i * x j = sgn k ω i j • (x j * x i))
    (hsq : ∀ i, Odd (ω i) → x i * x i = 0) (hgen : Algebra.adjoin k (Set.range x) = ⊤) :
    ⊤ ≤ Submodule.span k (Set.range fun b : {b // Good ω b} => mono x b.1) := by
  set W := Submodule.span k (Set.range fun b : {b // Good ω b} => mono x b.1) with hW
  have hx : ∀ i, ∀ w ∈ W, x i * w ∈ W := fun i w hw => by
    induction hw using Submodule.span_induction with
    | mem w hw =>
      obtain ⟨⟨b, hb⟩, rfl⟩ := hw
      dsimp only
      rw [mul_mono hcomm hsq]
      split_ifs with h
      · exact W.zero_mem
      · exact W.smul_mem _ (Submodule.subset_span ⟨⟨_, (good_cons ω).mpr ⟨hb, h⟩⟩, rfl⟩)
    | zero => rw [mul_zero]; exact W.zero_mem
    | add a b _ _ ha hb => rw [mul_add]; exact W.add_mem ha hb
    | smul c a _ ha => rw [mul_smul_comm]; exact W.smul_mem _ ha
  have ha : ∀ a ∈ Algebra.adjoin k (Set.range x), ∀ w ∈ W, a * w ∈ W := fun a ha => by
    induction ha using Algebra.adjoin_induction with
    | mem a ha => obtain ⟨i, rfl⟩ := ha; exact hx i
    | algebraMap r => intro w hw; rw [← Algebra.smul_def]; exact W.smul_mem _ hw
    | add a b _ _ ha hb => intro w hw; rw [add_mul]; exact W.add_mem (ha w hw) (hb w hw)
    | mul a b _ _ ha hb => intro w hw; rw [mul_assoc]; exact ha _ (hb w hw)
  intro a _
  have h1 : (1 : A) ∈ W := Submodule.subset_span ⟨⟨0, good_zero ω⟩, mono_zero x⟩
  have := ha a (hgen ▸ Algebra.mem_top) 1 h1
  rwa [mul_one] at this

/-- An ordered good monomial acts on the empty multiset by creating itself. -/
theorem apply_mono (φ : A →ₐ[k] Module.End k (Multiset σ →₀ k)) (hφ : ∀ i, φ (x i) = shift k ω i)
    (b : Multiset σ) (hb : Good ω b) :
    φ (mono x b) (Finsupp.single 0 1) = Finsupp.single b 1 := by
  induction b using induction_min with
  | h0 => rw [mono_zero, map_one, Module.End.one_apply]
  | h1 i b hi ih =>
    obtain ⟨hb, h⟩ := (good_cons ω).mp hb
    rw [mono_cons x hi, map_mul, Module.End.mul_apply, ih hb, hφ, shift_single, if_neg h,
      moveSign_of_le ω hi, one_mul]

theorem linearIndependent_mono (φ : A →ₐ[k] Module.End k (Multiset σ →₀ k))
    (hφ : ∀ i, φ (x i) = shift k ω i) :
    LinearIndependent k fun b : {b // Good ω b} => mono x b.1 := by
  refine LinearIndependent.of_comp
    ((LinearMap.applyₗ (Finsupp.single 0 1)) ∘ₗ φ.toLinearMap) ?_
  have : (((LinearMap.applyₗ (Finsupp.single 0 1)) ∘ₗ φ.toLinearMap) ∘
      fun b : {b // Good ω b} => mono x b.1) =
        (fun b : Multiset σ => (Finsupp.single b 1 : Multiset σ →₀ k)) ∘ Subtype.val :=
    funext fun b => apply_mono φ hφ b.1 b.2
  rw [this]
  exact (Finsupp.basisSingleOne (R := k) (ι := Multiset σ)).linearIndependent.comp _ Subtype.val_injective

/-- **The monomial basis.** -/
noncomputable def basis (hcomm : ∀ i j, x i * x j = sgn k ω i j • (x j * x i))
    (hsq : ∀ i, Odd (ω i) → x i * x i = 0) (hgen : Algebra.adjoin k (Set.range x) = ⊤)
    (φ : A →ₐ[k] Module.End k (Multiset σ →₀ k)) (hφ : ∀ i, φ (x i) = shift k ω i) :
    Module.Basis {b // Good ω b} k A :=
  Module.Basis.mk (linearIndependent_mono φ hφ) (span_mono hcomm hsq hgen)

theorem basis_apply (hcomm : ∀ i j, x i * x j = sgn k ω i j • (x j * x i))
    (hsq : ∀ i, Odd (ω i) → x i * x i = 0) (hgen : Algebra.adjoin k (Set.range x) = ⊤)
    (φ : A →ₐ[k] Module.End k (Multiset σ →₀ k)) (hφ : ∀ i, φ (x i) = shift k ω i)
    (b : {b // Good ω b}) : basis hcomm hsq hgen φ hφ b = mono x b.1 :=
  Module.Basis.mk_apply _ _ b

end SignedMonomial
