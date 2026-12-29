import QOU.InformationTheory.ToffoliHadamardUniversality
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Pi

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Pauli strings on `n` wires

Over a commutative ring in which `2` is a unit, the skew kernels on `n ≥ 2` wires are the
combinations of the skew Pauli strings, and brackets of strings on two wires give all the others.
The multiplication rule of the strings carries the whole argument.

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.
-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.InformationTheory.ToffoliHadamard.Universal

variable {R : Type*} [CommRing R] {n : ℕ}

/-- The sign `-1` for `true` and `1` for `false`. -/
def sgn (b : Bool) : R := if b then -1 else 1

lemma sgn_mul_self (b : Bool) : (sgn b : R) * sgn b = 1 := by cases b <;> simp [sgn]

/-- The kernel of `κ` after `κ'`. -/
def kmul {k : ℕ} (κ κ' : BitVec k → BitVec k → R) : BitVec k → BitVec k → R :=
  fun x z => ∑ y, κ x y * κ' y z

/-- The Pauli string with bit flips at the wires `a` after sign changes at the wires `b`. It is
skew exactly when `a` and `b` share an odd number of wires. -/
def pauli (a b : BitVec n) : BitVec n → BitVec n → R :=
  fun x y => ∏ i, if x i = xor (y i) (a i) then sgn (b i && y i) else 0

/-- Wire by wire sum of two bit strings. -/
def bxor (a a' : BitVec n) : BitVec n := fun i => xor (a i) (a' i)

/-- The parity of the number of wires at which `a` and `b` are both set. -/
def dot (a b : BitVec n) : ZMod 2 := ∑ i, if a i && b i then 1 else 0

/-- The sign `(-1) ^ (a · b)`. -/
def sdot (a b : BitVec n) : R := ∏ i, sgn (a i && b i)

lemma pauli_mul (a b a' b' : BitVec n) :
    kmul (pauli a b) (pauli a' b') =
      ((sdot b a' : R) • pauli (bxor a a') (bxor b b') : BitVec n → BitVec n → R) := by
  funext x z
  simp only [kmul, pauli, ← Finset.prod_mul_distrib, Pi.smul_apply, smul_eq_mul, sdot]
  have h := (Finset.prod_univ_sum (fun _ : Fin n => (Finset.univ : Finset Bool))
    fun i t => (if x i = xor t (a i) then (sgn (b i && t) : R) else 0) *
      if t = xor (z i) (a' i) then sgn (b' i && z i) else 0).symm
  rw [Fintype.piFinset_univ] at h
  rw [h]
  refine Finset.prod_congr rfl fun i _ => ?_
  simp only [bxor, Fintype.sum_bool]
  cases x i <;> cases z i <;> cases a i <;> cases a' i <;> cases b i <;> cases b' i <;> simp [sgn]

lemma sdot_eq (a b : BitVec n) : (sdot a b : R) = if dot a b = 1 then -1 else 1 := by
  have key : ∀ s : Finset (Fin n), (∏ i ∈ s, (sgn (a i && b i) : R)) =
      if (∑ i ∈ s, if a i && b i then (1 : ZMod 2) else 0) = 1 then -1 else 1 := by
    intro s
    induction s using Finset.induction_on with
    | empty => simp
    | insert i s hi ih =>
      rw [Finset.prod_insert hi, Finset.sum_insert hi, ih]
      generalize (∑ i ∈ s, if a i && b i then (1 : ZMod 2) else 0) = t
      cases (a i && b i) <;> fin_cases t <;> simp [sgn]
  exact key Finset.univ

/-- **Pauli strings on two wires generate all of them.** A property of pairs `(a, b)` that holds for
the skew strings on two wires, and passes from two anticommuting strings to their product, holds for
every skew string. -/
theorem skew_induction {V : BitVec n → BitVec n → Prop}
    (h2 : ∀ i j a b, i ≠ j → (∀ k, k ≠ i → k ≠ j → a k = false ∧ b k = false) → dot a b = 1 → V a b)
    (hn : 2 ≤ n)
    (hbr : ∀ a b a' b', V a b → V a' b' → dot a b' + dot b a' = 1 → V (bxor a a') (bxor b b')) :
    ∀ a b, dot a b = 1 → V a b := by
  have := Fin.nontrivial_iff_two_le.2 hn
  intro a b hab
  induction hm : (Finset.univ.filter fun i => (a i || b i) = true).card
    using Nat.strong_induction_on
    generalizing a b with
  | _ m ih =>
  obtain ⟨i, hi⟩ : ∃ i, (a i && b i) = true := by
    by_contra h
    push_neg at h
    have : dot a b = 0 := Finset.sum_eq_zero fun i _ => by simp [Bool.eq_false_iff.2 (h i)]
    rw [this] at hab; exact absurd hab (by decide)
  by_cases hj : ∃ j, j ≠ i ∧ (a j || b j) = true
  · obtain ⟨j, hji, hj⟩ := hj
    simp only [Bool.and_eq_true] at hi
    -- a string at `j` that anticommutes with the one there and is not skew
    set p : Bool := !(a j) || b j with hp
    set q : Bool := !p with hq
    let a' : BitVec n := fun k => if k = i then true else if k = j then p else false
    let b' : BitVec n := fun k => if k = i then true else if k = j then q else false
    have hV1 : V a' b' := h2 i j a' b' hji.symm (fun k h1 h2 => by simp [a', b', h1, h2]) (by
      have : ∀ k, (if a' k && b' k then (1 : ZMod 2) else 0) = if k = i then 1 else 0 := by
        intro k
        by_cases h1 : k = i
        · simp [a', b', h1]
        · by_cases h2 : k = j
          · subst h2; simp [a', b', h1, hq]
          · simp [a', b', h1, h2]
      rw [dot, Finset.sum_congr rfl fun k _ => this k]; simp)
    have hsum : ∀ f : Fin n → ZMod 2,
        (∀ k, f k = (if k = i then 1 else 0) + if k = j then 1 else 0) →
        ∑ k, f k = 0 := by
      intro f hf
      rw [Finset.sum_congr rfl fun k _ => hf k, Finset.sum_add_distrib]; simp; decide
    have hd : dot (bxor a a') (bxor b b') = 1 := by
      have : dot (bxor a a') (bxor b b') - dot a b = 0 := by
        rw [dot, dot, ← Finset.sum_sub_distrib]
        refine hsum _ fun k => ?_
        by_cases h1 : k = i
        · subst h1; simp [bxor, a', b', hi.1, hi.2, hji.symm]
        · by_cases h2 : k = j
          · subst h2
            simp only [bxor, a', b', h1, if_false, if_true, hq, hp]
            revert hj; cases a k <;> cases b k <;> simp
          · simp [bxor, a', b', h1, h2]
      rw [sub_eq_zero.1 this, hab]
    have hV2 : V (bxor a a') (bxor b b') := by
      refine ih _ ?_ _ _ hd rfl
      rw [← hm]
      refine Finset.card_lt_card ⟨fun k hk => ?_, fun h => ?_⟩
      · simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hk ⊢
        by_cases h1 : k = i
        · subst h1; simp [hi.1]
        · by_cases h2 : k = j
          · subst h2; exact hj
          · simpa [bxor, a', b', h1, h2] using hk
      · have := h (show i ∈ _ by simp [hi.1])
        simp [bxor, a', b', hi.1, hi.2] at this
    have hs : dot (bxor a a') b' + dot (bxor b b') a' = 1 := by
      have h1 : ∀ k, ((if (bxor a a') k && b' k then (1 : ZMod 2) else 0) +
          if (bxor b b') k && a' k then 1 else 0) = if k = j then 1 else 0 := by
        intro k
        by_cases h1 : k = i
        · subst h1; simp [bxor, a', b', hi.1, hi.2, hji.symm]
        · by_cases h2 : k = j
          · subst h2
            simp only [bxor, a', b', h1, if_false, if_true, hq, hp]
            revert hj; cases a k <;> cases b k <;> simp
          · simp [bxor, a', b', h1, h2]
      rw [dot, dot, ← Finset.sum_add_distrib, Finset.sum_congr rfl fun k _ => h1 k]; simp
    have := hbr _ _ _ _ hV2 hV1 hs
    have e : ∀ u v : BitVec n, bxor (bxor u v) v = u := fun u v => by funext k; simp [bxor]
    rwa [e, e] at this
  · push_neg at hj
    obtain ⟨j, hj'⟩ := exists_ne i
    exact h2 i j a b hj'.symm (fun k h1 _ => by simpa using hj k h1) hab

lemma pauli_apply (a b x y : BitVec n) :
    (pauli a b x y : R) = if a = bxor x y then sdot b y else 0 := by
  unfold pauli sdot
  split_ifs with h
  · subst h
    refine Finset.prod_congr rfl fun i _ => ?_
    simp only [bxor]
    rw [if_pos (by cases x i <;> cases y i <;> rfl)]
  · obtain ⟨i, hi⟩ : ∃ i, a i ≠ xor (x i) (y i) := by
      by_contra h'; push_neg at h'; exact h (funext h')
    refine Finset.prod_eq_zero (Finset.mem_univ i) (if_neg fun h' => hi ?_)
    rw [h']; cases y i <;> cases a i <;> rfl

lemma sum_sdot (w y : BitVec n) :
    ∑ b : BitVec n, (sdot b w : R) * sdot b y = if w = y then 2 ^ n else 0 := by
  simp only [sdot, ← Finset.prod_mul_distrib]
  have h := (Finset.prod_univ_sum (fun _ : Fin n => (Finset.univ : Finset Bool))
    fun i t => (sgn (t && w i) : R) * sgn (t && y i)).symm
  rw [Fintype.piFinset_univ] at h
  rw [h]
  split_ifs with e
  · subst e
    simp only [sgn_mul_self, Finset.sum_const, Finset.card_univ, Fintype.card_bool, nsmul_eq_mul,
      mul_one, Finset.prod_const, Fintype.card_fin, Nat.cast_ofNat]
  · obtain ⟨i, hi⟩ : ∃ i, w i ≠ y i := by
      by_contra h'; push_neg at h'; exact e (funext h')
    refine Finset.prod_eq_zero (Finset.mem_univ i) ?_
    rw [Fintype.sum_bool]
    revert hi; cases w i <;> cases y i <;> simp [sgn]

lemma dot_comm (a b : BitVec n) : dot a b = dot b a := by
  simp only [dot, Bool.and_comm]

lemma sdot_comm (a b : BitVec n) : (sdot a b : R) = sdot b a := by
  rw [sdot_eq, sdot_eq, dot_comm]

lemma sdot_bxor (a b c : BitVec n) : (sdot a (bxor b c) : R) = sdot a b * sdot a c := by
  simp only [sdot, ← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl fun i _ => ?_
  simp only [bxor]; cases a i <;> cases b i <;> cases c i <;> simp [sgn]

/-- Adding a fixed bit string permutes the bit strings. -/
def bxorEquiv (a : BitVec n) : BitVec n ≃ BitVec n where
  toFun y := bxor y a
  invFun y := bxor y a
  left_inv y := by funext i; simp [bxor]
  right_inv y := by funext i; simp [bxor]

/-- **Skew kernels are combinations of skew Pauli strings.** -/
theorem mem_of_pauli_mem {t : R} (ht : 2 * t = 1) (T : AddSubgroup (BitVec n → BitVec n → R))
    (hsmul : ∀ (c : R), ∀ κ ∈ T, c • κ ∈ T) (hT : ∀ a b, dot a b = 1 → pauli a b ∈ T)
    {κ : BitVec n → BitVec n → R} (hκ : ∀ x y, κ x y = -κ y x) : κ ∈ T := by
  let C : BitVec n → BitVec n → R := fun a b => ∑ y, κ (bxor y a) y * sdot b y
  have hC : ∀ a b, dot a b ≠ 1 → C a b = 0 := by
    intro a b hab
    have h1 : C a b = -C a b := by
      conv_lhs => rw [show C a b = ∑ y, κ (bxor y a) y * sdot b y from rfl,
        ← (bxorEquiv a).sum_comp]
      rw [← Finset.sum_neg_distrib]
      refine Finset.sum_congr rfl fun y _ => ?_
      have e : bxor (bxor y a) a = y := by funext i; simp [bxor]
      simp only [bxorEquiv, Equiv.coe_fn_mk]
      rw [e, hκ, sdot_bxor, sdot_comm b a, sdot_eq a b, if_neg hab]; ring
    linear_combination t * h1 - C a b * ht
  have e : κ = ∑ p : BitVec n × BitVec n, (t ^ n * C p.1 p.2) • pauli p.1 p.2 := by
    funext x y
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, pauli_apply]
    rw [Fintype.sum_prod_type]
    rw [Finset.sum_eq_single (bxor x y) (fun a _ ha => by simp [ha]) (by simp)]
    simp only [if_true, C, Finset.mul_sum, Finset.sum_mul]
    rw [Finset.sum_comm]
    have h1 : ∀ w, ∑ b : BitVec n, t ^ n * (κ (bxor w (bxor x y)) w * sdot b w) * sdot b y =
        t ^ n * κ (bxor w (bxor x y)) w * if w = y then 2 ^ n else 0 := by
      intro w
      rw [← sum_sdot, Finset.mul_sum]
      exact Finset.sum_congr rfl fun b _ => by ring
    rw [Finset.sum_congr rfl fun w _ => h1 w, Finset.sum_eq_single y (fun w _ hw => by simp [hw])
      (by simp), if_pos rfl]
    have e : bxor y (bxor x y) = x := by
      funext i; simp only [bxor]; cases x i <;> cases y i <;> rfl
    rw [e, mul_right_comm, ← mul_pow, mul_comm t, ht, one_pow, one_mul]
  rw [e]
  refine T.sum_mem fun p _ => ?_
  by_cases h : dot p.1 p.2 = 1
  · exact hsmul _ _ (hT _ _ h)
  · have h0 : (t ^ n * C p.1 p.2) • pauli p.1 p.2 = (0 : BitVec n → BitVec n → R) := by
      funext x y; simp [hC _ _ h]
    rw [h0]; exact T.zero_mem

/-- **Two wires at a time suffice.** A space of kernels on `n ≥ 2` wires that is closed under
brackets and holds the skew Pauli strings on any two wires holds every skew kernel. -/
theorem mem_of_two_wires {t : R} (ht : 2 * t = 1) (hn : 2 ≤ n)
    (T : AddSubgroup (BitVec n → BitVec n → R)) (hsmul : ∀ (c : R), ∀ κ ∈ T, c • κ ∈ T)
    (hbr : ∀ κ ∈ T, ∀ κ' ∈ T, kmul κ κ' - kmul κ' κ ∈ T)
    (h2 : ∀ i j a b, i ≠ j → (∀ k, k ≠ i → k ≠ j → a k = false ∧ b k = false) → dot a b = 1 →
      pauli a b ∈ T)
    {κ : BitVec n → BitVec n → R} (hκ : ∀ x y, κ x y = -κ y x) : κ ∈ T := by
  refine mem_of_pauli_mem ht T hsmul (skew_induction (V := fun a b => pauli a b ∈ T) h2 hn ?_) hκ
  intro a b a' b' h h' hs
  have h1 := hbr _ h _ h'
  have e1 : bxor a' a = bxor a a' := by funext i; exact Bool.xor_comm _ _
  have e2 : bxor b' b = bxor b b' := by funext i; exact Bool.xor_comm _ _
  have h3 : kmul (pauli a b) (pauli a' b') - kmul (pauli a' b') (pauli a b) =
      ((sdot b a' - sdot a b' : R) • pauli (bxor a a') (bxor b b') : BitVec n → BitVec n → R) := by
    rw [pauli_mul, pauli_mul, e1, e2, sdot_comm b' a]
    funext x y; simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; ring
  rw [h3, sdot_eq, sdot_eq] at h1
  revert hs h1
  have key : ∀ u v : ZMod 2, u + v = 1 → u = 1 ∧ v ≠ 1 ∨ u ≠ 1 ∧ v = 1 := by decide
  intro hs h1
  rcases key _ _ hs with ⟨hu, hv⟩ | ⟨hu, hv⟩
  · rw [if_neg hv, if_pos hu] at h1
    have := hsmul t _ h1
    rwa [smul_smul, show t * (1 - -1 : R) = 1 by linear_combination ht, one_smul] at this
  · rw [if_pos hv, if_neg hu] at h1
    have := hsmul (-t) _ h1
    rwa [smul_smul, show -t * (-1 - 1 : R) = 1 by linear_combination ht, one_smul] at this

end QOU.InformationTheory.ToffoliHadamard.Universal
