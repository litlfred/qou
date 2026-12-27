import BraidKnotOctonion.ClosureComponentsSignInvariant
import HeckeTemperleyLieb.BraidedStrandAction
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.RingTheory.GradedAlgebra.Basic
import QOU.BraidsAndKnots.ComponentCountSelectivity

/-!
# QOU.BraidsAndKnots.ClosureReebWeight — the torus weight of a closed braid

`conj:fermion-boson-weight` says that `T(2,n)` is a fermion (non-zero torus weight) for odd `n`
and a boson (weight zero) for even `n`. The weight of a closure depends on how a form is attached
to it. This file computes it for the two readings that the paper names.

**Winding.** Orient each component of the closure of a braid on `m` strands. A component winds
around the braid axis once for each of its strands, with the sign of its orientation, so the total
winding is the sum over strands of the sign of their component (`winding`).

* It has the parity of `m` (`winding_emod_two`). So for an odd number of strands it is never
  zero, whatever the braid and the orientation.
* If the closure is a knot it is `m` or `-m` (`winding_of_knot`).
* Two strands: an orientation with total winding zero exists exactly when the closure has two
  components, and it is then the antiparallel one (`exists_winding_eq_zero_iff`,
  `winding_eq_zero_iff`).

If a form is a product over the strands of factors whose weights are these signs, then its
non-zero-weight part vanishes exactly when the winding is zero (`neZeroPart_prod_eq_zero_iff`).
This is the conjecture with the two hypotheses it needs: weights are windings and add up, and the
two components of the link are antiparallel.

**Trace.** The categorical Reeb generator acts by the adjoint coaction, for which the matrix
coefficient `t i j` has weight `w i - w j`. The closure of a braid with permutation `π` is then
a sum of products of the `t (c k) (c (π k))`, and each has weight zero (`trace_weight`), for every
braid. So in the adjoint reading every closure is a boson, and the conjecture fails for odd `n`.

**Spin.** Finkelstein (arXiv:hep-th/0602098, equation 1.1) labels a knot with `N` crossings by the
representation of spin `j = N/2` of `SU_q(2)`. The sign of a full turn is then `(-1)^N`, and for
`T(2,n)` it is `-1` exactly for knots (`turn_sign_iff_knot`). This is the parity of the conjecture,
but as a rule about spin, not about weight zero.

`closure_winding_weight` collects the statements.
-/

namespace QOU.BraidsAndKnots.ClosureReebWeight

open Equiv Finset

section Winding

variable {m : ℕ} (π : Perm (Fin m))

/-- The components of the closure of a braid with strand permutation `π`. -/
abbrev Component : Type := MulAction.orbitRel.Quotient (Subgroup.zpowers π) (Fin m)

/-- The component that contains a strand. -/
def comp (i : Fin m) : Component π := Quotient.mk _ i

/-- The total winding of the closure around the braid axis, for an orientation `o` of its
components: each strand contributes the sign of its component. -/
def winding (o : Component π → ℤˣ) : ℤ := ∑ i, ((o (comp π i) : ℤˣ) : ℤ)

/-- The winding has the parity of the number of strands. -/
theorem winding_emod_two (o : Component π → ℤˣ) : winding π o % 2 = (m : ℤ) % 2 := by
  have h : ∀ u : ℤˣ, ((u : ℤˣ) : ℤ) % 2 = 1 := fun u => by
    rcases Int.units_eq_one_or u with rfl | rfl <;> rfl
  rw [winding, Finset.sum_int_mod, Finset.sum_congr rfl fun i _ => h _]
  simp

/-- **For an odd number of strands the winding is not zero**, for every braid and every
orientation. -/
theorem winding_ne_zero_of_odd (hm : m % 2 = 1) (o : Component π → ℤˣ) : winding π o ≠ 0 := by
  intro h
  have := winding_emod_two π o
  omega

/-- If the closure is a knot, the winding is the number of strands up to sign. -/
theorem winding_of_knot (h : closureComponents π = 1) (o : Component π → ℤˣ) :
    winding π o = m ∨ winding π o = -m := by
  obtain ⟨hs, ⟨c⟩⟩ := Nat.card_eq_one_iff_unique.mp h
  have hc : winding π o = m * ((o c : ℤˣ) : ℤ) := by
    rw [winding, Finset.sum_congr rfl fun i _ => by rw [hs.elim (comp π i) c]]
    simp
  rcases Int.units_eq_one_or (o c) with h1 | h1 <;> rw [hc, h1] <;> simp

end Winding

section TwoStrands

variable (π : Perm (Fin 2))

/-- On two strands the winding vanishes exactly when the two strands run antiparallel. -/
theorem winding_eq_zero_iff (o : Component π → ℤˣ) :
    winding π o = 0 ↔ o (comp π 0) = -o (comp π 1) := by
  rw [winding, Fin.sum_univ_two]
  generalize o (comp π 0) = a
  generalize o (comp π 1) = b
  rcases Int.units_eq_one_or a with rfl | rfl <;> rcases Int.units_eq_one_or b with rfl | rfl <;>
    simp

/-- **On two strands an orientation with winding zero exists exactly when the closure has two
components.** -/
theorem exists_winding_eq_zero_iff :
    (∃ o : Component π → ℤˣ, winding π o = 0) ↔ closureComponents π = 2 := by
  have hs : Function.Surjective (comp π) := Quotient.mk_surjective
  constructor
  · rintro ⟨o, ho⟩
    rw [winding_eq_zero_iff] at ho
    have h01 : comp π 0 ≠ comp π 1 := fun h => by
      rw [h] at ho
      rcases Int.units_eq_one_or (o (comp π 1)) with h1 | h1 <;> rw [h1] at ho <;>
        exact absurd ho (by decide)
    have hi : Function.Injective (comp π) := fun i j hij => by
      fin_cases i <;> fin_cases j <;> first | rfl | exact absurd hij h01 | exact absurd hij.symm h01
    exact (Nat.card_congr (Equiv.ofBijective _ ⟨hi, hs⟩)).symm.trans (Nat.card_fin 2)
  · intro h
    have hb : Function.Bijective (comp π) :=
      hs.bijective_of_nat_card_le (le_of_eq ((Nat.card_fin 2).trans h.symm))
    let e := Equiv.ofBijective _ hb
    have he : ∀ i, e.symm (comp π i) = i := e.symm_apply_apply
    refine ⟨fun c => if e.symm c = 0 then 1 else -1, (winding_eq_zero_iff π _).mpr ?_⟩
    simp only [he]
    decide

open QOU.MathlibExt.Braid QOU.HeckeTemperleyLieb.BraidedStrandAction

/-- The strand permutation of `σ₀ⁿ ∈ B₂`, whose closure is `T(2,n)`. -/
abbrev t2Perm (n : ℕ) : Perm (Fin 2) := braidPerm 1 (σ 0 ^ n : BraidGroup 1)

theorem t2Perm_eq (n : ℕ) : t2Perm n = swap 0 1 ^ n := by
  simp [t2Perm, map_pow, braidPerm_σ]

/-- `T(2,n)` has two components for even `n` and one for odd `n`. -/
theorem t2_components (n : ℕ) :
    closureComponents (t2Perm n) = if n % 2 = 0 then 2 else 1 := by
  rw [t2Perm_eq]
  obtain ⟨k, rfl | rfl⟩ := Nat.even_or_odd' n
  · rw [pow_mul, sq, swap_mul_self, one_pow, ComponentCountSelectivity.closureComponents_one,
      if_pos (Nat.mul_mod_right 2 k)]
  · rw [pow_succ, pow_mul, sq, swap_mul_self, one_pow, one_mul, if_neg (by omega)]
    refine Nat.card_eq_one_iff_unique.mpr ⟨⟨fun x y => ?_⟩, ⟨Quotient.mk _ 0⟩⟩
    have h01 : comp (swap (0 : Fin 2) 1) 1 = comp (swap 0 1) 0 :=
      Quotient.sound ⟨⟨swap 0 1, Subgroup.mem_zpowers _⟩, swap_apply_left 0 1⟩
    have h : ∀ i, comp (swap (0 : Fin 2) 1) i = comp (swap 0 1) 0 := fun i => by
      fin_cases i
      · rfl
      · exact h01
    induction x using Quotient.inductionOn with
    | h a =>
      induction y using Quotient.inductionOn with
      | h b => exact (h a).trans (h b).symm

/-- **The sign of a full turn.** With spin `n/2` for `n` crossings, `T(2,n)` changes sign under a
full turn exactly when it is a knot. -/
-- Ref: [finkelstein2007]
theorem turn_sign_iff_knot (n : ℕ) :
    (-1 : ℤ) ^ n = -1 ↔ closureComponents (t2Perm n) = 1 := by
  rw [t2_components]
  obtain ⟨k, rfl | rfl⟩ := Nat.even_or_odd' n
  · rw [if_pos (Nat.mul_mod_right 2 k), pow_mul]; norm_num
  · rw [if_neg (by omega), pow_succ, pow_mul]; norm_num

/-- **The winding of `T(2,n)`.** For odd `n` the winding is not zero for any orientation. For even
`n` it is zero for the antiparallel orientations and for no others. -/
-- Ref: [leitner2026]
theorem t2_weight (n : ℕ) :
    (n % 2 = 1 → ∀ o, winding (t2Perm n) o ≠ 0) ∧
    (n % 2 = 0 → ∃ o, winding (t2Perm n) o = 0) ∧
    ∀ o, winding (t2Perm n) o = 0 ↔ o (comp _ 0) = -o (comp _ 1) := by
  have h := (exists_winding_eq_zero_iff (t2Perm n)).trans
    (iff_of_eq (congrArg (· = 2) (t2_components n)))
  refine ⟨fun hn o ho => ?_, fun hn => h.mpr (if_pos hn), winding_eq_zero_iff _⟩
  have h2 := h.mp ⟨o, ho⟩
  rw [if_neg (by omega)] at h2
  omega

end TwoStrands

section Graded

variable {A R : Type*} [Ring R] [SetLike A R] [AddSubgroupClass A R] (𝒜 : ℤ → A) [GradedRing 𝒜]

/-- The non-zero-weight part `α_{≠0} = α - α₀` of a form. -/
def neZeroPart (α : R) : R := α - (DirectSum.decompose 𝒜 α 0 : R)

/-- A non-zero form of weight `w` has no non-zero-weight part exactly when `w = 0`. -/
theorem neZeroPart_eq_zero_iff {α : R} {w : ℤ} (hα : α ∈ 𝒜 w) (h0 : α ≠ 0) :
    neZeroPart 𝒜 α = 0 ↔ w = 0 := by
  constructor
  · intro h
    by_contra hw
    rw [neZeroPart, DirectSum.decompose_of_mem_ne 𝒜 hα hw, sub_zero] at h
    exact h0 h
  · rintro rfl
    rw [neZeroPart, DirectSum.decompose_of_mem_same 𝒜 hα, sub_self]

/-- **The weight criterion.** Attach to each strand a factor whose weight is the sign of its
component. If the product `α` is not zero, then `α_{≠0} = 0` exactly when the winding is zero. -/
theorem neZeroPart_prod_eq_zero_iff {m : ℕ} (π : Perm (Fin m)) (o : Component π → ℤˣ)
    (x : Fin m → R) (hx : ∀ i, x i ∈ 𝒜 ((o (comp π i) : ℤˣ) : ℤ))
    (h0 : (List.ofFn x).prod ≠ 0) :
    neZeroPart 𝒜 (List.ofFn x).prod = 0 ↔ winding π o = 0 := by
  have h := SetLike.list_prod_ofFn_mem_graded (A := 𝒜) _ x hx
  rw [List.sum_ofFn] at h
  exact neZeroPart_eq_zero_iff 𝒜 h h0

/-- **In the adjoint reading every closure has weight zero.** If `t i j` has weight `w i - w j`,
the product of the `t (c k) (c (π k))` over the strands has weight zero, for every
permutation `π` and every labelling `c`. -/
theorem trace_weight {ι : Type*} (w : ι → ℤ) (t : ι → ι → R)
    (ht : ∀ i j, t i j ∈ 𝒜 (w i - w j)) {m : ℕ} (π : Perm (Fin m)) (c : Fin m → ι) :
    neZeroPart 𝒜 (List.ofFn fun k => t (c k) (c (π k))).prod = 0 := by
  have h := SetLike.list_prod_ofFn_mem_graded (A := 𝒜) _ (fun k => t (c k) (c (π k)))
    fun k => ht _ _
  rw [List.sum_ofFn, Finset.sum_sub_distrib, Equiv.sum_comp π fun k => w (c k), sub_self] at h
  rw [neZeroPart, DirectSum.decompose_of_mem_same 𝒜 h, sub_self]

/-- **The torus weight of a closed braid** (`prop:closure-winding-weight`). Let `π` be the strand
permutation of a braid on `m` strands, and let `o` orient the components of its closure.

1. The total winding has the parity of `m`, so it is not zero when `m` is odd.
2. A non-zero product over the strands of factors whose weights are the signs of their components
   has no non-zero-weight part exactly when the winding is zero.
3. For `T(2,n)`, the closure of `σ₀ⁿ`, an orientation with winding zero exists exactly when `n`
   is even, and then it is one of the two antiparallel ones.
4. If `t i j` has weight `w i - w j`, every product of the `t (c k) (c (π k))` over the strands has
   weight zero. -/
-- Ref: [leitner2026]
theorem closure_winding_weight :
    (∀ {m : ℕ} (π : Perm (Fin m)) (o : Component π → ℤˣ),
      winding π o % 2 = (m : ℤ) % 2 ∧ (m % 2 = 1 → winding π o ≠ 0)) ∧
    (∀ {m : ℕ} (π : Perm (Fin m)) (o : Component π → ℤˣ) (x : Fin m → R),
      (∀ i, x i ∈ 𝒜 ((o (comp π i) : ℤˣ) : ℤ)) → (List.ofFn x).prod ≠ 0 →
        (neZeroPart 𝒜 (List.ofFn x).prod = 0 ↔ winding π o = 0)) ∧
    (∀ n : ℕ, ((∃ o, winding (t2Perm n) o = 0) ↔ n % 2 = 0) ∧
      ∀ o, winding (t2Perm n) o = 0 ↔ o (comp _ 0) = -o (comp _ 1)) ∧
    (∀ {m : ℕ} (π : Perm (Fin m)) {ι : Type} (w : ι → ℤ) (t : ι → ι → R),
      (∀ i j, t i j ∈ 𝒜 (w i - w j)) → ∀ c : Fin m → ι,
        neZeroPart 𝒜 (List.ofFn fun k => t (c k) (c (π k))).prod = 0) := by
  refine ⟨fun π o => ⟨winding_emod_two π o, fun hm => winding_ne_zero_of_odd π hm o⟩,
    fun π o x hx h0 => neZeroPart_prod_eq_zero_iff 𝒜 π o x hx h0,
    fun n => ⟨⟨fun ⟨o, ho⟩ => ?_, fun hn => (t2_weight n).2.1 hn⟩, (t2_weight n).2.2⟩,
    fun π _ w t ht c => trace_weight 𝒜 w t ht π c⟩
  by_contra hn
  exact (t2_weight n).1 (by omega) o ho

end Graded

end QOU.BraidsAndKnots.ClosureReebWeight
