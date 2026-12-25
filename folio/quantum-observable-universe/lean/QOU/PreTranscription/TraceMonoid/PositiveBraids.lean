import QOU.PreTranscription.TraceMonoid.NormalForm
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.GroupTheory.Perm.Fin

/-!
# Prefixes in the positive braid monoid

`PosBraid n` is the monoid of positive braids with generators `σ 0, …, σ (n - 1)`, so on `n + 1`
strands: distant generators commute and neighbours satisfy the braid relation.

* `traceToBraid`: the trace monoid of far commutation maps onto it.
* `not_injective_to_trace`: with two or more generators, no homomorphism to a trace monoid is
  injective.
* `trace_normal_form`: the normal form of a trace and the two statements above in one theorem.
* `pre_halfTwist_iff`, `pre_iff_weakLE`: on three strands the prefixes of the half twist are
  six elements, ordered like the weak order of the permutations of three letters.
* `finite_join_cover_not_stable`: on three strands covering by finite joins is not stable under
  passing to a prefix.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.TraceMonoid

universe u v

/-! ## Positive braids -/

/-- Generators at distance two or more are independent. -/
def Far (n : ℕ) (i j : Fin n) : Prop := (i : ℕ) + 2 ≤ j ∨ (j : ℕ) + 2 ≤ i

instance (n : ℕ) : IsSymm (Fin n) (Far n) := ⟨fun _ _ h => h.symm⟩

instance (n : ℕ) : IsIrrefl (Fin n) (Far n) := ⟨fun _ h => by unfold Far at h; omega⟩

/-- The relations between positive braids. -/
inductive BraidRel (n : ℕ) : FreeMonoid (Fin n) → FreeMonoid (Fin n) → Prop
  | far (i j : Fin n) (h : Far n i j) :
      BraidRel n (.of i * .of j) (.of j * .of i)
  | braid (i j : Fin n) (h : (i : ℕ) + 1 = j) :
      BraidRel n (.of i * .of j * .of i) (.of j * .of i * .of j)

/-- Positive braids on `n + 1` strands. -/
abbrev PosBraid (n : ℕ) : Type := PresentedMonoid (BraidRel n)

/-- The crossing of two neighbouring strands. -/
def sig {n : ℕ} (i : Fin n) : PosBraid n := PresentedMonoid.of (BraidRel n) i

theorem sig_braid {n : ℕ} {i j : Fin n} (h : (i : ℕ) + 1 = j) :
    sig i * sig j * sig i = sig j * sig i * sig j :=
  (Con.eq _).mpr (ConGen.Rel.of _ _ (BraidRel.braid i j h))

theorem sig_far {n : ℕ} {i j : Fin n} (h : Far n i j) :
    sig i * sig j = sig j * sig i :=
  (Con.eq _).mpr (ConGen.Rel.of _ _ (BraidRel.far i j h))

/-- Forget the order of independent crossings, then impose the braid relation. -/
def traceToBraid (n : ℕ) : Trace (Far n) →* PosBraid n :=
  Trace.lift sig fun _ _ => sig_far

theorem traceToBraid_surjective (n : ℕ) : Function.Surjective (traceToBraid n) := by
  intro b
  induction b using PresentedMonoid.inductionOn with
  | _ w =>
    induction w using FreeMonoid.inductionOn' with
    | one => exact ⟨1, map_one _⟩
    | mul_of i w ih =>
      obtain ⟨u, hu⟩ := ih
      refine ⟨Trace.mk [i] * u, ?_⟩
      rw [map_mul, hu, map_mul]
      congr 1

/-- The transposition of a crossing. -/
def permOf (n : ℕ) : PosBraid n →* Equiv.Perm (Fin (n + 1)) :=
  PresentedMonoid.lift (fun i : Fin n => Equiv.swap i.castSucc i.succ) (by
    intro a b h
    cases h with
    | far i j h =>
      have h' : (i : ℕ) + 2 ≤ j ∨ (j : ℕ) + 2 ≤ i := h
      simp only [map_mul, FreeMonoid.lift_eval_of]
      refine Equiv.Perm.Disjoint.commute ?_
      rw [Equiv.Perm.disjoint_iff_disjoint_support, Equiv.Perm.support_swap,
        Equiv.Perm.support_swap]
      · simp only [Finset.disjoint_left, Finset.mem_insert, Finset.mem_singleton, Fin.ext_iff,
          Fin.coe_castSucc, Fin.val_succ]
        omega
      · exact (Fin.castSucc_lt_succ (i := _)).ne
      · exact (Fin.castSucc_lt_succ (i := _)).ne
    | braid i j h =>
      simp only [map_mul, FreeMonoid.lift_eval_of]
      have e : j.castSucc = i.succ := Fin.ext (by simp [← h])
      rw [e]
      have h1 : i.castSucc ≠ i.succ := (Fin.castSucc_lt_succ (i := _)).ne
      have h2 : i.succ ≠ j.succ := by rw [Ne, Fin.ext_iff]; simp; omega
      have h3 : i.castSucc ≠ j.succ := by rw [Ne, Fin.ext_iff]; simp; omega
      have l := Equiv.swap_mul_swap_mul_swap (x := j.succ) (y := i.succ) (z := i.castSucc)
        h2.symm h3.symm
      have r := Equiv.swap_mul_swap_mul_swap (x := i.castSucc) (y := i.succ) (z := j.succ) h1 h3
      rw [Equiv.swap_comm i.succ i.castSucc, Equiv.swap_comm j.succ i.succ] at l
      rw [l, r, Equiv.swap_comm])

theorem permOf_sig {n : ℕ} (i : Fin n) : permOf n (sig i) = Equiv.swap i.castSucc i.succ := rfl

theorem sig_injective {n : ℕ} {i j : Fin n} (h : (i : ℕ) + 1 = j) : sig i ≠ sig j := by
  intro e
  have h1 := congrArg (fun p : Equiv.Perm (Fin (n + 1)) => p i.castSucc) (congrArg (permOf n) e)
  simp only [permOf_sig, Equiv.swap_apply_left] at h1
  rw [Equiv.swap_apply_of_ne_of_ne] at h1
  · exact (Fin.castSucc_lt_succ (i := _)).ne h1.symm
  · rw [Ne, Fin.ext_iff]; simp; omega
  · rw [Ne, Fin.ext_iff]; simp; omega

/-- On three or more strands no homomorphism from positive braids to a trace monoid is injective. -/
theorem not_injective_to_trace {n : ℕ} {i j : Fin n} (h : (i : ℕ) + 1 = j) {E : Type u}
    [DecidableEq E] {I : E → E → Prop} [IsSymm E I] [IsIrrefl E I] (f : PosBraid n →* Trace I) :
    ¬ Function.Injective f := fun hf => by
  refine sig_injective h (hf (Trace.eq_of_braid ?_))
  rw [← map_mul, ← map_mul, ← map_mul, ← map_mul, sig_braid h]

/-- **The normal form of a trace**, and why positive braids are not traces.

1. Over any alphabet, every trace is the product of exactly one list of nonempty steps in which
   every letter of a step depends on some letter of the step before it.
2. Two traces that satisfy the braid relation are equal.
3. The trace monoid of far commutation maps onto the positive braids.
4. With two or more generators, no homomorphism from positive braids to a trace monoid is
   injective. -/
theorem trace_normal_form :
    (∀ {E : Type u} [DecidableEq E] {I : E → E → Prop} [IsSymm E I] [IsIrrefl E I],
      (∀ u : Trace I, ∃! L : List (Trace.IndepSet I),
        Trace.IsFoata L ∧ Trace.foataTrace L = u) ∧
      (∀ a b : Trace I, a * b * a = b * a * b → a = b) ∧
      ∀ n, 2 ≤ n → ∀ f : PosBraid n →* Trace I, ¬ Function.Injective f) ∧
    ∀ n, Function.Surjective (traceToBraid n) :=
  ⟨⟨Trace.existsUnique_foata, fun _ _ => Trace.eq_of_braid, fun n hn f =>
    not_injective_to_trace (i := ⟨0, by omega⟩) (j := ⟨1, by omega⟩) rfl f⟩,
    traceToBraid_surjective⟩

/-! ## Three strands -/

/-- The number of inversions of a permutation of three letters. -/
def inv3 (p : Equiv.Perm (Fin 3)) : ℕ :=
  (if p 1 < p 0 then 1 else 0) + (if p 2 < p 0 then 1 else 0) + (if p 2 < p 1 then 1 else 0)

/-- Permutations of three letters and an absorbing element `none`. A product of permutations is kept
when the numbers of inversions add. -/
def Nil3 : Type := Option (Equiv.Perm (Fin 3))

namespace Nil3

instance : DecidableEq Nil3
  | none, none => isTrue rfl
  | none, some _ => isFalse (Option.noConfusion ·)
  | some _, none => isFalse (Option.noConfusion ·)
  | some p, some q => decidable_of_iff (p = q) ⟨congrArg some, Option.some.inj⟩
instance : Fintype Nil3 := inferInstanceAs (Fintype (Option _))

/-- The product. -/
def mul : Nil3 → Nil3 → Nil3
  | some p, some q => if inv3 (p * q) = inv3 p + inv3 q then some (p * q) else none
  | _, _ => none

instance : Monoid Nil3 where
  mul := mul
  one := some 1
  mul_assoc := by decide +kernel
  one_mul := by decide +kernel
  mul_one := by decide +kernel

/-- A permutation as an element. -/
def of (p : Equiv.Perm (Fin 3)) : Nil3 := some p

/-- The absorbing element. -/
def zero : Nil3 := none

theorem zero_mul (x : Nil3) : zero * x = zero := by revert x; decide +kernel

theorem mul_zero (x : Nil3) : x * zero = zero := by revert x; decide +kernel

theorem of_ne_zero (p : Equiv.Perm (Fin 3)) : of p ≠ zero := by revert p; decide +kernel

theorem of_injective : Function.Injective of := fun _ _ h => Option.some.inj h

theorem of_mul_of (p q : Equiv.Perm (Fin 3)) :
    of p * of q = if inv3 (p * q) = inv3 p + inv3 q then of (p * q) else zero := rfl

end Nil3

open Nil3

/-- A positive braid on three strands goes to its permutation when no two strands cross twice, and
to the absorbing element otherwise. -/
def toNil : PosBraid 2 →* Nil3 :=
  PresentedMonoid.lift (fun i : Fin 2 => of (Equiv.swap i.castSucc i.succ)) (by
    intro a b h
    cases h with
    | far i j h =>
      have h' : (i : ℕ) + 2 ≤ j ∨ (j : ℕ) + 2 ≤ i := h
      omega
    | braid i j h =>
      obtain rfl : i = 0 := Fin.ext (by change (i : ℕ) = 0; omega)
      obtain rfl : j = 1 := Fin.ext (by change (j : ℕ) = 1; omega)
      simp only [map_mul, FreeMonoid.lift_eval_of]
      decide +kernel)

/-- The first crossing on three strands. -/
abbrev s₁ : PosBraid 2 := sig 0

/-- The second crossing on three strands. -/
abbrev s₂ : PosBraid 2 := sig 1

/-- The half twist on three strands. -/
def halfTwist : PosBraid 2 := s₁ * s₂ * s₁

theorem halfTwist_eq : halfTwist = s₂ * s₁ * s₂ := sig_braid (i := (0 : Fin 2)) (j := 1) rfl

/-- The six braids in which no two strands cross twice. -/
def six : List (PosBraid 2) := [1, s₁, s₂, s₁ * s₂, s₂ * s₁, halfTwist]

/-- `u` is a prefix of `w`. -/
def Pre (u w : PosBraid 2) : Prop := ∃ v, u * v = w

theorem toNil_s₁ : toNil s₁ = of (Equiv.swap 0 1) := rfl

theorem toNil_s₂ : toNil s₂ = of (Equiv.swap 1 2) := rfl

/-- The images of the six braids. -/
theorem toNil_six : six.map toNil =
    [of 1, of (Equiv.swap 0 1), of (Equiv.swap 1 2), of (Equiv.swap 0 1 * Equiv.swap 1 2),
      of (Equiv.swap 1 2 * Equiv.swap 0 1), of (Equiv.swap 0 2)] := by
  simp only [six, halfTwist, List.map_cons, List.map_nil, map_mul, map_one, toNil_s₁, toNil_s₂,
    List.cons.injEq, and_true]
  decide +kernel

/-- The six braids are distinct, and `toNil` tells them apart. -/
theorem nodup_map_toNil : (six.map toNil).Nodup := by
  rw [toNil_six]; decide +kernel

theorem nodup_six : six.Nodup := nodup_map_toNil.of_map _

theorem toNil_injOn {u w : PosBraid 2} (hu : u ∈ six) (hw : w ∈ six) (h : toNil u = toNil w) :
    u = w :=
  List.inj_on_of_nodup_map nodup_map_toNil hu hw h

/-- A braid in which no two strands cross twice is one of the six. -/
theorem mem_six_of_toNil (u : PosBraid 2) (h : toNil u ≠ zero) : u ∈ six := by
  induction u using PresentedMonoid.inductionOn with
  | _ w =>
    induction w using FreeMonoid.inductionOn' with
    | one => exact List.mem_cons_self
    | mul_of i w ih =>
      set b : PosBraid 2 := PresentedMonoid.mk (BraidRel 2) w with hb
      have e : PresentedMonoid.mk (BraidRel 2) (FreeMonoid.of i * w) = sig i * b := map_mul _ _ _
      rw [e] at h ⊢
      have hbz : toNil b ≠ zero := fun h0 => h (by rw [map_mul, h0, mul_zero])
      have hb6 := ih hbz
      clear_value b
      have hi : i = 0 ∨ i = 1 := by omega
      simp only [six, List.mem_cons, List.not_mem_nil, or_false] at hb6 ⊢
      rcases hi with rfl | rfl <;> rcases hb6 with rfl | rfl | rfl | rfl | rfl | rfl
      · simp
      · exact absurd (by rw [map_mul, toNil_s₁]; decide +kernel) h
      · simp
      · exact absurd (by rw [map_mul, map_mul, toNil_s₁, toNil_s₂]; decide +kernel) h
      · simp [halfTwist, mul_assoc]
      · exact absurd (by
          rw [halfTwist, map_mul, map_mul, map_mul, toNil_s₁, toNil_s₂]; decide +kernel) h
      · simp
      · simp
      · exact absurd (by rw [map_mul, toNil_s₂]; decide +kernel) h
      · simp [halfTwist_eq, mul_assoc]
      · exact absurd (by rw [map_mul, map_mul, toNil_s₁, toNil_s₂]; decide +kernel) h
      · exact absurd (by
          rw [halfTwist, map_mul, map_mul, map_mul, toNil_s₁, toNil_s₂]; decide +kernel) h

theorem toNil_ne_zero {u : PosBraid 2} (h : u ∈ six) : toNil u ≠ zero := by
  have h1 : toNil u ∈ six.map toNil := List.mem_map_of_mem h
  rw [toNil_six] at h1
  intro h0
  rw [h0] at h1
  revert h1
  decide +kernel

/-- Prefixes of one of the six braids are among the six. -/
theorem mem_six_of_pre {u w : PosBraid 2} (hw : w ∈ six) (h : Pre u w) : u ∈ six := by
  obtain ⟨v, rfl⟩ := h
  exact mem_six_of_toNil u fun h0 => toNil_ne_zero hw (by rw [map_mul, h0, zero_mul])

/-- Being a prefix of one of the six braids can be read off the images. -/
theorem pre_iff_toNil {u w : PosBraid 2} (hw : w ∈ six) :
    Pre u w ↔ ∃ x, toNil u * x = toNil w := by
  constructor
  · rintro ⟨v, rfl⟩
    exact ⟨toNil v, (map_mul _ _ _).symm⟩
  · rintro ⟨x, hx⟩
    have hx0 : x ≠ zero := fun h0 => toNil_ne_zero hw (by rw [← hx, h0, mul_zero])
    have hsurj : ∀ x : Nil3, x ≠ zero → x ∈ six.map toNil := by
      rw [toNil_six]; decide +kernel
    obtain ⟨v, -, rfl⟩ := List.mem_map.mp (hsurj x hx0)
    rw [← map_mul] at hx
    exact ⟨v, toNil_injOn (mem_six_of_toNil _ (hx ▸ toNil_ne_zero hw)) hw hx⟩

/-- **The prefixes of the half twist** are the six braids. -/
theorem pre_halfTwist_iff {u : PosBraid 2} : Pre u halfTwist ↔ u ∈ six := by
  have hΔ : halfTwist ∈ six := by simp [six]
  refine ⟨mem_six_of_pre hΔ, fun h => (pre_iff_toNil hΔ).mpr ?_⟩
  have h1 : toNil u ∈ six.map toNil := List.mem_map_of_mem h
  have h2 : toNil halfTwist = of (Equiv.swap 0 2) := by
    rw [halfTwist, map_mul, map_mul, toNil_s₁, toNil_s₂]; decide +kernel
  rw [h2]
  rw [toNil_six] at h1
  generalize toNil u = y at h1
  revert y
  decide +kernel

/-- The weak order: `q` is `p` followed by a permutation, and the numbers of inversions add. -/
def WeakLE (p q : Equiv.Perm (Fin 3)) : Prop := ∃ r, p * r = q ∧ inv3 q = inv3 p + inv3 r

/-- The image of one of the six braids is its permutation. -/
theorem toNil_eq_permOf {u : PosBraid 2} (h : u ∈ six) : toNil u = of (permOf 2 u) := by
  have e1 : permOf 2 s₁ = Equiv.swap 0 1 := rfl
  have e2 : permOf 2 s₂ = Equiv.swap 1 2 := rfl
  simp only [six, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp only [halfTwist, map_mul, map_one, toNil_s₁, toNil_s₂, e1, e2] <;> decide +kernel

/-- Taking permutations is a bijection from the six braids to the permutations of three letters. -/
theorem existsUnique_permOf (p : Equiv.Perm (Fin 3)) : ∃! u, u ∈ six ∧ permOf 2 u = p := by
  have hsurj : ∀ p, of p ∈ six.map toNil := by rw [toNil_six]; decide +kernel
  obtain ⟨u, hu, h⟩ := List.mem_map.mp (hsurj p)
  refine ⟨u, ⟨hu, of_injective ((toNil_eq_permOf hu).symm.trans h)⟩, ?_⟩
  rintro w ⟨hw, hwp⟩
  exact toNil_injOn hw hu (by rw [toNil_eq_permOf hw, hwp, h])

/-- **The hexagon.** The prefixes of the half twist are ordered like the weak order of the
permutations of three letters. -/
theorem pre_iff_weakLE {u w : PosBraid 2} (hu : u ∈ six) (hw : w ∈ six) :
    Pre u w ↔ WeakLE (permOf 2 u) (permOf 2 w) := by
  rw [pre_iff_toNil hw, toNil_eq_permOf hu, toNil_eq_permOf hw]
  generalize permOf 2 u = p
  generalize permOf 2 w = q
  constructor
  · rintro ⟨x, hx⟩
    rcases x with _ | r
    · exact absurd ((mul_zero (of p)).symm.trans hx).symm (of_ne_zero q)
    · have h1 := (of_mul_of p r).symm.trans hx
      split_ifs at h1 with h2
      · have h3 := of_injective h1
        exact ⟨r, h3, h3 ▸ h2⟩
      · exact absurd h1.symm (of_ne_zero q)
  · rintro ⟨r, rfl, h⟩
    exact ⟨of r, by rw [of_mul_of, if_pos h]⟩

/-- `w` is the join of `T` among the prefixes of `w`. -/
def IsJoinBelow (T : Set (PosBraid 2)) (w : PosBraid 2) : Prop :=
  (∀ u ∈ T, Pre u w) ∧ ∀ x, Pre x w → (∀ u ∈ T, Pre u x) → x = w

/-- **Covering by finite joins is not stable for positive braids on three strands.** The two
crossings have the half twist as their join, and `s₂ * s₁` is a prefix of it. The prefixes of
`s₂ * s₁` that lie below one of the crossings are `1` and `s₂`, and their join is not
`s₂ * s₁`. -/
theorem finite_join_cover_not_stable :
    IsJoinBelow {s₁, s₂} halfTwist ∧ Pre (s₂ * s₁) halfTwist ∧
      {u | (Pre u s₁ ∨ Pre u s₂) ∧ Pre u (s₂ * s₁)} = {1, s₂} ∧
      IsJoinBelow {1, s₂} s₂ ∧ ¬ IsJoinBelow {1, s₂} (s₂ * s₁) := by
  have m0 : (1 : PosBraid 2) ∈ six := by simp [six]
  have m1 : s₁ ∈ six := by simp [six]
  have m2 : s₂ ∈ six := by simp [six]
  have m21 : s₂ * s₁ ∈ six := by simp [six]
  have one : ∀ u, Pre 1 u := fun u => ⟨u, one_mul u⟩
  have self : ∀ u, Pre u u := fun u => ⟨1, mul_one u⟩
  -- the prefixes of a single crossing and of `s₂ * s₁`
  have p1 : ∀ u ∈ six, Pre u s₁ → u = 1 ∨ u = s₁ := by
    intro u hu h
    rw [pre_iff_toNil m1] at h
    simp only [six, List.mem_cons, List.not_mem_nil, or_false] at hu
    rcases hu with rfl | rfl | rfl | rfl | rfl | rfl <;> first
      | exact Or.inl rfl
      | exact Or.inr rfl
      | (exfalso; revert h
         simp only [halfTwist, map_mul, toNil_s₁, toNil_s₂]; decide +kernel)
  have p2 : ∀ u ∈ six, Pre u s₂ → u = 1 ∨ u = s₂ := by
    intro u hu h
    rw [pre_iff_toNil m2] at h
    simp only [six, List.mem_cons, List.not_mem_nil, or_false] at hu
    rcases hu with rfl | rfl | rfl | rfl | rfl | rfl <;> first
      | exact Or.inl rfl
      | exact Or.inr rfl
      | (exfalso; revert h
         simp only [halfTwist, map_mul, toNil_s₁, toNil_s₂]; decide +kernel)
  have n1 : ¬ Pre s₁ (s₂ * s₁) := by
    rw [pre_iff_toNil m21, map_mul, toNil_s₁, toNil_s₂]; decide +kernel
  have ne : s₂ ≠ s₂ * s₁ := fun h => by
    have := congrArg toNil h
    rw [map_mul, toNil_s₁, toNil_s₂] at this
    revert this; decide +kernel
  refine ⟨⟨?_, ?_⟩, ⟨s₂, halfTwist_eq.symm⟩, ?_, ⟨?_, ?_⟩, ?_⟩
  · rintro u (rfl | rfl)
    · exact ⟨s₂ * s₁, (mul_assoc _ _ _).symm⟩
    · exact ⟨s₁ * s₂, by rw [halfTwist_eq, mul_assoc]⟩
  · intro x hx h
    have hx6 := pre_halfTwist_iff.mp hx
    have h1 := h s₁ (by simp)
    have h2 := h s₂ (by simp)
    rw [pre_iff_toNil hx6] at h1 h2
    simp only [six, List.mem_cons, List.not_mem_nil, or_false] at hx6
    rcases hx6 with rfl | rfl | rfl | rfl | rfl | rfl
    all_goals first
      | rfl
      | (exfalso; revert h1 h2
         simp only [map_one, map_mul, toNil_s₁, toNil_s₂]; decide +kernel)
  · ext u
    simp only [Set.mem_setOf_eq, Set.mem_insert_iff, Set.mem_singleton_iff]
    constructor
    · rintro ⟨h | h, h'⟩
      · rcases p1 u (mem_six_of_pre m1 h) h with rfl | rfl
        · exact Or.inl rfl
        · exact absurd h' n1
      · exact p2 u (mem_six_of_pre m2 h) h
    · rintro (rfl | rfl)
      · exact ⟨Or.inl (one _), one _⟩
      · exact ⟨Or.inr (self _), ⟨s₁, rfl⟩⟩
  · rintro u (rfl | rfl)
    exacts [one _, self _]
  · intro x hx h
    rcases p2 x (mem_six_of_pre m2 hx) hx with rfl | rfl
    · obtain ⟨v, hv⟩ := h s₂ (by simp)
      have := (pre_iff_toNil m0).mp ⟨v, hv⟩
      rw [map_one, toNil_s₂] at this
      exact absurd this (by decide +kernel)
    · rfl
  · rintro ⟨-, h⟩
    refine ne (h s₂ ⟨s₁, rfl⟩ ?_)
    rintro u (rfl | rfl)
    exacts [one _, self _]

/-- **Prefixes of the half twist on three strands.** They are six distinct braids, in bijection with
the permutations of three letters and ordered like their weak order, and covering by finite joins is
not stable under passing to a prefix. -/
theorem three_strand_prefixes :
    (∀ u, Pre u halfTwist ↔ u ∈ six) ∧ six.Nodup ∧
    (∀ p : Equiv.Perm (Fin 3), ∃! u, u ∈ six ∧ permOf 2 u = p) ∧
    (∀ u ∈ six, ∀ w ∈ six, Pre u w ↔ WeakLE (permOf 2 u) (permOf 2 w)) ∧
    IsJoinBelow {s₁, s₂} halfTwist ∧ Pre (s₂ * s₁) halfTwist ∧
    {u | (Pre u s₁ ∨ Pre u s₂) ∧ Pre u (s₂ * s₁)} = {1, s₂} ∧
    IsJoinBelow {1, s₂} s₂ ∧ ¬ IsJoinBelow {1, s₂} (s₂ * s₁) :=
  ⟨fun _ => pre_halfTwist_iff, nodup_six, existsUnique_permOf,
    fun _ hu _ hw => pre_iff_weakLE hu hw, finite_join_cover_not_stable⟩

end QOU.PreTranscription.TraceMonoid
