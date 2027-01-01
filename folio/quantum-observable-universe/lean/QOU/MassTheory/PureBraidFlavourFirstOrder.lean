import QOU.MassTheory.FlipSymmetryFirstOrder
import Mathlib.Data.Fin.Tuple.Basic

/-!
# The flavour split of a pure braid is the same to first order in `q − 1`

Bean `qou-sbgk`. `V^{⊗n}` is `St n → R`, and a braid word acts by `holEnd`. Close the strands with
the pivotal weight `K` and compare the neutron states with the proton states: this is the flavour
split of the weak-vertex cell. This file proves that, to first order in `q − 1`, the split of a
**pure** braid depends only on the number of strands, not on the braid.

The reason is a symmetry. Let `F` complement every bit. It exchanges the neutron and proton states.

1. A letter is a strand swap plus `(q − 1)` times a diagonal operator. Expand a word to first order:
   each term replaces one swap by its diagonal operator. If the word is pure, such a term has a
   diagonal entry at the state `s` only where the two strands that cross carry equal bits
   (`IsFirstOrder.cons`), and there the entry is unchanged by `F`. So the first-order part of the word
   cancels between neutron and proton (`IsFirstOrder.sub_flip`).
2. What is left is the first-order part of `K`, which the braid does not see. It counts `d` minus
   `u` over the states of the neutron.

Results, over any commutative ring with `q · qi = 1`:

* `flavourSplit_pure`: on `3 + k` strands, the first three being the nucleon, the split of a pure
  braid is `−6 · 2^k · (q − 1)` modulo `(q − 1)²`.
* `flavourSplit_append`: inserting a pure braid into a pure braid does not change the split modulo
  `(q − 1)²`. This is the invariance under the `W*` loop.
* `cell_at_one`: the weak-vertex cell `R`, the solution of
  `R · (q − 1)(2q − 1)[2]^{3+k} = −q · split`, satisfies `(q − 1) ∣ 2^{k+1}(4R − 3)`. So
  `R(1) = 3/4` for every pure braid, whatever strands are coupled to the nucleon.

No measured value enters.
-/

set_option autoImplicit false

namespace QOU.MassTheory.PureBraidFlavourFirstOrder

open QOU.MassTheory.FlipSymmetryAtOne QOU.MassTheory.FlipSymmetryFirstOrder

variable {R : Type*} [CommRing R] {n : ℕ}

/-! ## 1. The first-order part of a word -/

/-- The strand permutation of a word. -/
def wordPerm : List (Fin (n - 1) × Bool) → Equiv.Perm (Fin n)
  | [] => 1
  | l :: w => Equiv.swap (loStrand l.1) (hiStrand l.1) * wordPerm w

/-- A word is a pure braid when every strand returns to its place. -/
def IsPure (w : List (Fin (n - 1) × Bool)) : Prop := wordPerm w = 1

theorem wordPerm_append (w w' : List (Fin (n - 1) × Bool)) :
    wordPerm (w ++ w') = wordPerm w * wordPerm w' := by
  induction w with
  | nil => simp [wordPerm]
  | cons l w ih => simp [wordPerm, ih, mul_assoc]

theorem IsPure.append {w w' : List (Fin (n - 1) × Bool)} (h : IsPure w) (h' : IsPure w') :
    IsPure (w ++ w') := by
  rw [IsPure, wordPerm_append, h, h', one_mul]

/-- `M` is the strand permutation `π`, plus `c` times an operator whose entries along `π` are
unchanged by the flip, plus a multiple of `c²`. -/
def IsFirstOrder (c : R) (π : Equiv.Perm (Fin n)) (M : Module.End R (St n → R)) : Prop :=
  ∃ Y Z : Module.End R (St n → R), (∀ x s, M x s = x (s ∘ π) + c * Y x s + c ^ 2 * Z x s) ∧
    ∀ s : St n, Y (Pi.single (flip s ∘ π) 1) (flip s) = Y (Pi.single (s ∘ π) 1) s

theorem IsFirstOrder.one (c : R) : IsFirstOrder c 1 (1 : Module.End R (St n → R)) :=
  ⟨0, 0, fun x s => by simp, fun s => by simp⟩

/-- Multiplying by a letter `swap + c · diag d`, with `d` unchanged by the flip where the two bits
agree. -/
theorem IsFirstOrder.cons {c : R} {π : Equiv.Perm (Fin n)} {M L : Module.End R (St n → R)}
    (hM : IsFirstOrder c π M) (i j : Fin n) (d : St n → R)
    (hL : ∀ x s, L x s = x (s ∘ Equiv.swap i j) + c * (d s * x s))
    (hd : ∀ s, s i = s j → d (flip s) = d s) :
    IsFirstOrder c (Equiv.swap i j * π) (L * M) := by
  obtain ⟨Y, Z, hYZ, hY⟩ := hM
  refine ⟨swapOp i j * Y + diagOp d * LinearMap.funLeft R R (fun s => s ∘ π),
    swapOp i j * Z + diagOp d * Y + c • (diagOp d * Z), fun x s => ?_, fun s => ?_⟩
  · rw [Module.End.mul_apply, hL, hYZ, hYZ]
    simp only [LinearMap.add_apply, Module.End.mul_apply, LinearMap.smul_apply, Pi.add_apply,
      Pi.smul_apply, smul_eq_mul, swapOp, diagOp, LinearMap.funLeft_apply, LinearMap.coe_mk,
      AddHom.coe_mk, Equiv.Perm.coe_mul, Function.comp_assoc]
    ring
  · have key : ∀ t : St n, (swapOp i j * Y + diagOp d * LinearMap.funLeft R R (fun s => s ∘ π) :
          Module.End R (St n → R)) (Pi.single (t ∘ ⇑(Equiv.swap i j * π)) 1) t =
        Y (Pi.single ((t ∘ Equiv.swap i j) ∘ π) 1) (t ∘ Equiv.swap i j) +
          if t i = t j then d t else 0 := by
      intro t
      simp only [LinearMap.add_apply, Module.End.mul_apply, Pi.add_apply, swapOp, diagOp,
        LinearMap.funLeft_apply, LinearMap.coe_mk, AddHom.coe_mk, Equiv.Perm.coe_mul,
        ← Function.comp_assoc, Pi.single_apply]
      congr 1
      have e : t ∘ ⇑π = (t ∘ Equiv.swap i j) ∘ ⇑π ↔ t i = t j := by
        constructor
        · intro h
          have := congrFun h (π.symm i)
          simpa using this
        · intro h
          rw [comp_swap_of_eq h]
      by_cases h : t i = t j <;> simp [e, h]
    rw [key, key]
    have h1 : flip s ∘ Equiv.swap i j = flip (s ∘ Equiv.swap i j) := rfl
    have h2 : (flip s i = flip s j) ↔ s i = s j := by simp [FlipSymmetryAtOne.flip]
    rw [h1, hY]
    by_cases h : s i = s j
    · rw [if_pos (h2.2 h), if_pos h, hd s h]
    · rw [if_neg fun h' => h (h2.1 h'), if_neg h]

/-- Every braid word is its strand permutation, with a first-order part that the flip preserves. -/
theorem isFirstOrder_holEnd {q qi : R} (hq : q * qi = 1) (w : List (Fin (n - 1) × Bool)) :
    IsFirstOrder (q - 1) (wordPerm w) (holEnd q (q - qi) w) := by
  induction w with
  | nil => exact IsFirstOrder.one _
  | cons l w ih =>
    obtain ⟨a, b⟩ := l
    have hw : holEnd q (q - qi) ((a, b) :: w) = letterEnd q (q - qi) (a, b) * holEnd q (q - qi) w := by
      simp [holEnd]
    rw [hw]
    set i := loStrand a
    set j := hiStrand a
    cases b with
    | true =>
      refine ih.cons i j (fun s => if s i = s j then 1 else if s i = false then 0 else 1 + qi)
        (fun x s => ?_) fun s hs => ?_
      · change x (s ∘ Equiv.swap i j) + (if s i = s j then q - 1 else if s i = false then 0 else
          q - qi) * x s = _
        try dsimp only
        by_cases h1 : s i = s j <;> by_cases h2 : s i = false <;>
          first
          | simp only [if_pos h1]
          | simp only [if_neg h1, if_neg h2]
          | simp only [if_neg h1, if_pos h2]
        all_goals first
          | ring1
          | linear_combination x s * hq
          | linear_combination -x s * hq
      · have e : FlipSymmetryAtOne.flip s i = FlipSymmetryAtOne.flip s j := congrArg Bool.not hs
        simp only [if_pos e, if_pos hs]
    | false =>
      refine ih.cons i j (fun s => if s i = s j then -qi else if s i = false then -(1 + qi) else 0)
        (fun x s => ?_) fun s hs => ?_
      · change x (s ∘ Equiv.swap i j) + (if s i = s j then q - 1 else if s i = false then 0 else
          q - qi) * x s - (q - qi) * x s = _
        try dsimp only
        by_cases h1 : s i = s j <;> by_cases h2 : s i = false <;>
          first
          | simp only [if_pos h1]
          | simp only [if_neg h1, if_neg h2]
          | simp only [if_neg h1, if_pos h2]
        all_goals first
          | ring1
          | linear_combination x s * hq
          | linear_combination -x s * hq
      · have e : FlipSymmetryAtOne.flip s i = FlipSymmetryAtOne.flip s j := congrArg Bool.not hs
        simp only [if_pos e, if_pos hs]

/-- The diagonal entry of a pure braid: `1` modulo `c`, and unchanged by the flip modulo `c²`. -/
theorem IsFirstOrder.sub_flip {c : R} {M : Module.End R (St n → R)} (hM : IsFirstOrder c 1 M)
    (s : St n) : c ∣ M (Pi.single s 1) s - 1 ∧
      c ^ 2 ∣ M (Pi.single (flip s) 1) (flip s) - M (Pi.single s 1) s := by
  obtain ⟨Y, Z, hYZ, hY⟩ := hM
  have hY' := hY s
  simp only [Equiv.Perm.coe_one, Function.comp_id] at hY'
  constructor
  · refine ⟨Y (Pi.single s 1) s + c * Z (Pi.single s 1) s, ?_⟩
    rw [hYZ]; simp; ring
  · refine ⟨Z (Pi.single (flip s) 1) (flip s) - Z (Pi.single s 1) s, ?_⟩
    rw [hYZ, hYZ, hY']; simp; ring

/-! ## 2. The first-order part of the pivotal weight -/

/-- `d` minus `u` of a state. -/
def duCount (s : St n) : ℤ := ∑ i, if s i = false then -1 else 1

theorem duCount_flip (s : St n) : duCount (flip s) = -duCount s := by
  rw [duCount, duCount, ← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  cases h : s i <;> simp [FlipSymmetryAtOne.flip, h]

/-- The pivotal weight of a state, `q` for each `d` and `q⁻¹` for each `u`. -/
def weight (q qi : R) (s : St n) : R := ∏ i, if s i = false then qi else q

theorem weight_first_order {q qi : R} (hq : q * qi = 1) (s : St n) :
    (q - 1) ^ 2 ∣ weight q qi s - 1 - (q - 1) * (duCount s : R) := by
  have key : ∀ T : Finset (Fin n), (q - 1) ^ 2 ∣ (∏ i ∈ T, if s i = false then qi else q) - 1
      - (q - 1) * ((∑ i ∈ T, if s i = false then -1 else 1 : ℤ) : R) := by
    intro T
    induction T using Finset.induction_on with
    | empty => simp
    | insert a T ha ih =>
      obtain ⟨e, he⟩ := ih
      rw [Finset.prod_insert ha, Finset.sum_insert ha]
      have hp := sub_eq_iff_eq_add.1 (sub_eq_iff_eq_add.1 he)
      rw [hp]
      generalize (∑ i ∈ T, if s i = false then -1 else 1 : ℤ) = S
      by_cases h : s a = false
      · rw [if_pos h, if_pos h]
        push_cast
        refine ⟨qi * e + qi - qi * S, ?_⟩
        linear_combination ((q - 1) * S + 2 - q) * hq
      · rw [if_neg h, if_neg h]
        push_cast
        refine ⟨q * e + S, ?_⟩
        ring
  exact key Finset.univ

/-! ## 3. The flavour split -/

/-- The part of the pivotal trace of `M` over the states in `A`, minus the part over their flips. -/
def flipSplit (q qi : R) (A : Finset (St n)) (M : Module.End R (St n → R)) : R :=
  ∑ s ∈ A, (weight q qi s * M (Pi.single s 1) s
    - weight q qi (flip s) * M (Pi.single (flip s) 1) (flip s))

/-- **The split of a pure braid over any set of states and its mirror image.** To first order it is
twice the excess of `d` over `u`, whatever the braid. -/
theorem flipSplit_pure {q qi : R} (hq : q * qi = 1) (A : Finset (St n))
    {w : List (Fin (n - 1) × Bool)} (hw : IsPure w) :
    (q - 1) ^ 2 ∣ flipSplit q qi A (holEnd q (q - qi) w)
      - (q - 1) * ((2 * ∑ s ∈ A, duCount s : ℤ) : R) := by
  have hM := isFirstOrder_holEnd hq w
  rw [show wordPerm w = 1 from hw] at hM
  have h : flipSplit q qi A (holEnd q (q - qi) w) - (q - 1) * ((2 * ∑ s ∈ A, duCount s : ℤ) : R)
      = ∑ s ∈ A, (weight q qi s * holEnd q (q - qi) w (Pi.single s 1) s
        - weight q qi (flip s) * holEnd q (q - qi) w (Pi.single (flip s) 1) (flip s)
        - (q - 1) * (2 * (duCount s : R))) := by
    rw [flipSplit]
    push_cast
    rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]
  rw [h]
  refine Finset.dvd_sum fun s _ => ?_
  obtain ⟨⟨a, ha⟩, b, hb⟩ := hM.sub_flip s
  obtain ⟨e, he⟩ := weight_first_order hq s
  obtain ⟨f, hf⟩ := weight_first_order hq (flip s)
  rw [duCount_flip] at hf
  push_cast at hf
  rw [sub_eq_iff_eq_add.1 hb, sub_eq_iff_eq_add.1 ha, sub_eq_iff_eq_add.1 (sub_eq_iff_eq_add.1 he),
    sub_eq_iff_eq_add.1 (sub_eq_iff_eq_add.1 hf)]
  set D : R := (duCount s : R)
  exact ⟨2 * D * a + e * (1 + (q - 1) * a) - f * (1 + (q - 1) * a)
    - (1 - (q - 1) * D + (q - 1) ^ 2 * f) * b, by ring⟩

/-- The nucleon strands are the first three; a neutron state has one `d` among them. -/
def neutronStates (k : ℕ) : Finset (St (3 + k)) :=
  Finset.univ.filter fun s => (Finset.univ.filter fun i : Fin 3 => s (Fin.castAdd k i) = true).card = 1

/-- The proton states, with two `d`s among the first three strands, are the flips of these. -/
theorem flip_mem_neutronStates {k : ℕ} (s : St (3 + k)) : flip s ∈ neutronStates k ↔
    (Finset.univ.filter fun i : Fin 3 => s (Fin.castAdd k i) = true).card = 2 := by
  simp only [neutronStates, Finset.mem_filter, Finset.mem_univ, true_and, FlipSymmetryAtOne.flip]
  generalize (fun i : Fin 3 => s (Fin.castAdd k i)) = t
  have : ∀ t : Fin 3 → Bool, (Finset.univ.filter fun i => (!t i) = true).card = 1 ↔
    (Finset.univ.filter fun i => t i = true).card = 2 := by decide
  exact this _

/-- The flavour split, neutron minus proton, on `3 + k` strands. -/
def flavourSplit (q qi : R) (k : ℕ) (M : Module.End R (St (3 + k) → R)) : R :=
  flipSplit q qi (neutronStates k) M

theorem sum_duCount_all (k : ℕ) : ∑ s : St k, duCount s = 0 := by
  have h : ∑ s : St k, duCount s = -∑ s : St k, duCount s := by
    conv_lhs => rw [← flipEquiv.sum_comp]
    rw [← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun s _ => duCount_flip s
  omega

/-- The spectator strands cancel, and each neutron state counts `−1`. -/
theorem sum_duCount_neutron (k : ℕ) : ∑ s ∈ neutronStates k, duCount s = -(3 * 2 ^ k) := by
  rw [neutronStates, Finset.sum_filter, ← (Fin.appendEquiv 3 k).sum_comp, Fintype.sum_prod_type]
  have h : ∀ (a : St 3) (b : St k), duCount (Fin.append a b : St (3 + k)) = duCount a + duCount b := by
    intro a b
    simp [duCount, Fin.sum_univ_add]
  simp only [Fin.appendEquiv, Equiv.coe_fn_mk, Fin.append_left, h]
  have h' : ∀ a : St 3, (∑ b : St k, if (Finset.univ.filter fun i => a i = true).card = 1
      then duCount a + duCount b else 0) =
      (if (Finset.univ.filter fun i => a i = true).card = 1 then duCount a else 0) * 2 ^ k := by
    intro a
    split_ifs
    · rw [Finset.sum_add_distrib, sum_duCount_all]
      simp [mul_comm]
    · simp
  rw [Finset.sum_congr rfl fun a _ => h' a, ← Finset.sum_mul]
  have : (∑ a : St 3, if (Finset.univ.filter fun i => a i = true).card = 1 then duCount a else 0)
    = -3 := by decide
  rw [this]; ring

/-- **The flavour split of a pure braid is `−6 · 2^k (q − 1)` to first order**, for every pure braid
on `3 + k` strands. -/
theorem flavourSplit_pure {q qi : R} (hq : q * qi = 1) {k : ℕ}
    {w : List (Fin (3 + k - 1) × Bool)} (hw : IsPure w) :
    (q - 1) ^ 2 ∣ flavourSplit q qi k (holEnd q (q - qi) w) + 6 * 2 ^ k * (q - 1) := by
  have h := flipSplit_pure hq (neutronStates k) hw
  rw [sum_duCount_neutron] at h
  push_cast at h
  convert h using 1
  rw [flavourSplit]; ring

/-- **Invariance under a pure insertion.** Appending a pure braid, such as the `W*` loop, to a pure
braid does not change the flavour split to first order. -/
theorem flavourSplit_append {q qi : R} (hq : q * qi = 1) {k : ℕ}
    {w j : List (Fin (3 + k - 1) × Bool)} (hw : IsPure w) (hj : IsPure j) :
    (q - 1) ^ 2 ∣ flavourSplit q qi k (holEnd q (q - qi) (w ++ j))
      - flavourSplit q qi k (holEnd q (q - qi) w) := by
  have := dvd_sub (flavourSplit_pure hq (hw.append hj)) (flavourSplit_pure hq hw)
  convert this using 1
  ring

/-- `x` is the weak-vertex cell of the split `S` on `N` strands: `x = E₀/m_e · (−S/[2]^N)` with
`E₀/m_e = q/((q − 1)(2q − 1))`, cleared of denominators. -/
def IsCell (q qi : R) (N : ℕ) (S x : R) : Prop :=
  x * ((q - 1) * (2 * q - 1) * (q + qi) ^ N) = -(q * S)

/-- **`R(1) = 3/4` for every pure braid.** If `q − 1` is not a zero divisor, the cell `x` of a pure
braid on `3 + k` strands satisfies `4x ≡ 3` modulo `q − 1`, up to the factor `2^{k+1}`. -/
theorem cell_at_one {q qi : R} (hq : q * qi = 1) (h1 : IsLeftRegular (q - 1)) {k : ℕ}
    {w : List (Fin (3 + k - 1) × Bool)} (hw : IsPure w) {x : R}
    (hx : IsCell q qi (3 + k) (flavourSplit q qi k (holEnd q (q - qi) w)) x) :
    (q - 1) ∣ 2 ^ (k + 1) * (4 * x - 3) := by
  obtain ⟨e, he⟩ := flavourSplit_pure hq hw
  have h2 : (q - 1) ∣ (q + qi) ^ (3 + k) - 2 ^ (3 + k) :=
    (show (q - 1) ∣ q + qi - 2 from ⟨1 - qi, by linear_combination hq⟩).trans
      (sub_dvd_pow_sub_pow _ _ _)
  obtain ⟨f, hf⟩ := h2
  rw [IsCell, eq_sub_of_add_eq he, sub_eq_iff_eq_add.1 hf] at hx
  have h3 : x * ((2 * q - 1) * ((q - 1) * f + 2 ^ (3 + k)))
      = q * (6 * 2 ^ k) - q * ((q - 1) * e) := h1 (by
    change (q - 1) * _ = (q - 1) * _
    linear_combination hx)
  refine ⟨6 * 2 ^ k - q * e - x * (2 * (q - 1) * f + f + 2 * 2 ^ (3 + k)), ?_⟩
  rw [show 3 + k = k + 3 by ring] at h3 ⊢
  simp only [pow_succ] at h3 ⊢
  linear_combination h3

end QOU.MassTheory.PureBraidFlavourFirstOrder
