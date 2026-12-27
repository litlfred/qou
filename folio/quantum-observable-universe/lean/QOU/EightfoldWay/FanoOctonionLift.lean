/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.EightfoldWay.FanoOctonionRestrictionSeibergWittenDiscAndBringSpan
import QOU.EightfoldWay.FanoSignedLifts
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# The symmetries of the Fano plane as signed automorphisms of the octonions

Over every commutative ring `R`, the octonions `Octonion8 R` of the cyclic rule
`e_i e_{i+1} = e_{i+3}` are the functions `V → R`, `V = (ℤ/2)³`, with the twisted product `omul`
(`toOct_omul`), and the unit `e_i` is the point `pt i` (`toOct_unit`).

* `act_omul`, `act_one`: if the signs `s` lift the symmetry `g`, then `e_a ↦ (-1)^{s a} e_{g a}` is
  a unital automorphism of the algebra. With `FanoSignedLifts.exists_isSign` every symmetry lifts.
* `isSign_of_multiplicative`: conversely, if `2 ≠ 0` in `R`, every multiplicative signed permutation
  of the eight units comes from a symmetry of the Fano plane and signs that lift it.
* `octLift_mul`: the same map on `Octonion8 R`.

-- Ref: [baez2002] J. C. Baez, The octonions, Bull. Amer. Math. Soc. 39 (2002), 145-205
-/

namespace QOU.EightfoldWay.FanoOctonionLift

open QOU.BringsSurface.OctonionCocycle FanoSignedLifts
open QOU.EightfoldWay.FanoOctonionRestrictionSeibergWittenDiscAndBringSpan

variable {R : Type*} [CommRing R]

/-- The sign `(-1)^t`. -/
def sg (R : Type*) [CommRing R] (t : ZMod 2) : R := if t = 0 then 1 else -1

theorem sg_zero : sg R 0 = 1 := if_pos rfl

theorem sg_one : sg R 1 = -1 := if_neg (by decide)

theorem sg_add : ∀ s t : ZMod 2, sg R (s + t) = sg R s * sg R t := by
  have two : ∀ t : ZMod 2, t = 0 ∨ t = 1 := by decide
  have h : (1 : ZMod 2) + 1 = 0 := by decide
  intro s t
  rcases two s with rfl | rfl <;> rcases two t with rfl | rfl <;>
    simp [sg_zero, sg_one, h]

theorem sg_inj (h2 : (2 : R) ≠ 0) {s t : ZMod 2} (h : sg R s = sg R t) : s = t := by
  have two : ∀ t : ZMod 2, t = 0 ∨ t = 1 := by decide
  rcases two s with rfl | rfl <;> rcases two t with rfl | rfl <;>
    simp only [sg_zero, sg_one] at h ⊢
  · exact absurd (by linear_combination h) h2
  · exact absurd (by linear_combination -h) h2

/-- The octonion product on functions `V → R`. -/
def omul (x y : V → R) : V → R := fun c => ∑ a, sg R (F a (a + c)) * (x a * y (a + c))

/-- The unit `e_a`. -/
def unit (R : Type*) [CommRing R] (a : V) : V → R := fun c => if c = a then 1 else 0

theorem add_add_self (a c : V) : a + (a + c) = c := by
  rw [← add_assoc, add_self_V, zero_add]

/-- `e_a e_b = (-1)^{F a b} e_{a+b}`. -/
theorem unit_omul (a b : V) : omul (unit R a) (unit R b) = fun c => sg R (F a b) * unit R (a + b) c := by
  funext c
  simp only [omul, unit]
  rw [Finset.sum_eq_single a (fun x _ hx => by rw [if_neg hx]; ring)
    (fun h => absurd (Finset.mem_univ a) h), if_pos rfl]
  by_cases h : c = a + b
  · subst h; rw [add_add_self]; simp
  · rw [if_neg h, if_neg fun h' => h (by rw [← h', add_add_self])]; ring

/-! ## The automorphism -/

/-- `e_a ↦ (-1)^{s a} e_{g a}`. -/
def act (g : V ≃ V) (s : V → ZMod 2) (x : V → R) : V → R :=
  fun c => sg R (s (g.symm c)) * x (g.symm c)

theorem act_unit (g : V ≃ V) (s : V → ZMod 2) (a : V) :
    act g s (unit R a) = fun c => sg R (s a) * unit R (g a) c := by
  funext c
  simp only [act, unit, Equiv.symm_apply_eq]
  by_cases h : c = g a
  · subst h; simp
  · simp [h]

/-- **Signs that lift a symmetry give a multiplicative map**, over every commutative ring. -/
theorem act_omul (g : V ≃+ V) {s : V → ZMod 2} (hs : IsSign g s) (x y : V → R) :
    act g.toEquiv s (omul x y) = omul (act g.toEquiv s x) (act g.toEquiv s y) := by
  funext c
  obtain ⟨d, rfl⟩ := g.surjective c
  change sg R (s (g.symm (g d))) * ∑ a, sg R (F a (a + g.symm (g d))) * (x a * y (a + g.symm (g d)))
    = ∑ a, sg R (F a (a + g d)) * (sg R (s (g.symm a)) * x (g.symm a)
      * (sg R (s (g.symm (a + g d))) * y (g.symm (a + g d))))
  rw [Finset.mul_sum]
  conv_rhs => rw [← Equiv.sum_comp g.toEquiv]
  refine Finset.sum_congr rfl fun a _ => ?_
  change _ = sg R (F (g a) (g a + g d)) * (sg R (s (g.symm (g a))) * x (g.symm (g a))
      * (sg R (s (g.symm (g a + g d))) * y (g.symm (g a + g d))))
  rw [← map_add, g.symm_apply_apply, g.symm_apply_apply, g.symm_apply_apply]
  have h := hs a (a + d)
  rw [add_add_self] at h
  have h' : sg R (F a (a + d)) * sg R (s d)
      = sg R (s a) * sg R (s (a + d)) * sg R (F (g a) (g (a + d))) := by
    rw [← sg_add, ← sg_add, ← sg_add, h]
  linear_combination (x a * y (a + d)) * h'

theorem sign_zero {g : V ≃+ V} {s : V → ZMod 2} (hs : IsSign g s) : s 0 = 0 := by
  have h := hs 0 0
  rw [map_zero, add_zero] at h
  linear_combination -h

/-- The automorphism fixes `1 = e_0`. -/
theorem act_one (g : V ≃+ V) {s : V → ZMod 2} (hs : IsSign g s) :
    act g.toEquiv s (unit R 0) = unit R 0 := by
  rw [act_unit, sign_zero hs]
  funext c
  change sg R 0 * unit R (g 0) c = _
  rw [map_zero, sg_zero, one_mul]

/-- Composition of the maps: the signs add along the orbit. This is the rule in
`FanoSignedLifts.no_section`. -/
theorem act_comp (g h : V ≃ V) (s t : V → ZMod 2) (x : V → R) :
    act g s (act h t x) = act (h.trans g) (fun a => t a + s (h a)) x := by
  funext c
  simp only [act, Equiv.symm_trans_apply, Equiv.apply_symm_apply, sg_add]
  ring

/-- The map is additive and commutes with scalars. -/
theorem act_linear (g : V ≃ V) (s : V → ZMod 2) (r t : R) (x y : V → R) :
    act g s (fun c => r * x c + t * y c) = fun c => r * act g s x c + t * act g s y c := by
  funext c; simp only [act]; ring

theorem act_bijective (g : V ≃ V) (s : V → ZMod 2) :
    Function.Bijective (act (R := R) g s) := by
  have sq : ∀ t : ZMod 2, sg R t * sg R t = 1 := fun t => by
    rw [← sg_add, add_self_two, sg_zero]
  refine Function.bijective_iff_has_inverse.2 ⟨fun y a => sg R (s a) * y (g a), fun x => ?_, fun y => ?_⟩
  · funext a
    simp only [act, Equiv.symm_apply_apply]
    linear_combination x a * sq (s a)
  · funext c
    simp only [act, Equiv.apply_symm_apply]
    linear_combination y c * sq (s (g.symm c))

/-- **Every multiplicative signed permutation of the units is such a lift**, when `2 ≠ 0`. -/
theorem isSign_of_multiplicative (h2 : (2 : R) ≠ 0) (g : V ≃ V) (s : V → ZMod 2)
    (h : ∀ x y : V → R, act g s (omul x y) = omul (act g s x) (act g s y)) :
    (∀ a b, g (a + b) = g a + g b) ∧ IsSign g s := by
  have key : ∀ a b, sg R (F a b + s (a + b)) * unit R (g (a + b)) (g (a + b))
      = sg R (s a + s b + F (g a) (g b)) * unit R (g a + g b) (g (a + b)) := by
    intro a b
    have e := congrFun (h (unit R a) (unit R b)) (g (a + b))
    have e1 : act g s (omul (unit R a) (unit R b)) (g (a + b))
        = sg R (F a b) * (sg R (s (a + b)) * unit R (g (a + b)) (g (a + b))) := by
      rw [unit_omul, ← congrFun (act_unit g s (a + b)) (g (a + b))]
      simp only [act]; ring
    have e2 : omul (act g s (unit R a)) (act g s (unit R b)) (g (a + b))
        = sg R (s a) * sg R (s b) * (sg R (F (g a) (g b)) * unit R (g a + g b) (g (a + b))) := by
      rw [act_unit, act_unit, ← congrFun (unit_omul (g a) (g b)) (g (a + b))]
      simp only [omul, Finset.mul_sum]
      exact Finset.sum_congr rfl fun _ _ => by ring
    rw [e1, e2] at e
    rw [sg_add, sg_add, sg_add]
    linear_combination e
  have nz : ∀ t : ZMod 2, sg R t ≠ 0 := fun t h0 => h2 (by
    have : sg R t * sg R t = 1 := by rw [← sg_add, add_self_two, sg_zero]
    rw [h0] at this
    linear_combination -2 * this)
  have hg : ∀ a b, g (a + b) = g a + g b := by
    intro a b
    by_contra hne
    have k := key a b
    simp only [unit, if_neg hne, if_true, mul_one, mul_zero] at k
    exact nz _ k
  refine ⟨hg, fun a b => sg_inj h2 ?_⟩
  have k := key a b
  rw [hg] at k
  simpa only [unit, if_true, mul_one] using k

/-! ## The octonions of the cyclic rule -/

/-- The point of `V` that belongs to the imaginary unit `e_i`: the powers of a root of
`x³ = x + 1` in the field of eight elements. -/
def pt : Fin 7 → V :=
  ![(1, 0, 0), (0, 1, 0), (0, 0, 1), (1, 1, 0), (0, 1, 1), (1, 1, 1), (1, 0, 1)]

/-- The lines are the triples with sum `0`. -/
theorem pt_line : ∀ i : Fin 7, pt i + pt (i + 1) = pt (i + 3) := by decide

theorem pt_surj : ∀ a : V, a ≠ 0 → ∃ i, pt i = a ∧ ∀ j, pt j = a → j = i := by decide

/-- A function on `V` as an octonion. -/
def toOct {R : Type*} (x : V → R) : Octonion8 R :=
  ⟨x 0, x (pt 0), x (pt 1), x (pt 2), x (pt 3), x (pt 4), x (pt 5), x (pt 6)⟩

theorem toOct_unit (i : Fin 7) : toOct (unit R (pt i)) = Octonion8.imagUnit i := by
  fin_cases i <;> rfl

theorem toOct_one : toOct (unit R 0) = Octonion8.one := rfl

omit [CommRing R] in
theorem toOct_bijective : Function.Bijective (toOct (R := R)) := by
  constructor
  · intro x y h
    funext a
    by_cases ha : a = 0
    · subst ha; exact congrArg Octonion8.c0 h
    · obtain ⟨i, rfl, -⟩ := pt_surj a ha
      fin_cases i
      · exact congrArg Octonion8.c1 h
      · exact congrArg Octonion8.c2 h
      · exact congrArg Octonion8.c3 h
      · exact congrArg Octonion8.c4 h
      · exact congrArg Octonion8.c5 h
      · exact congrArg Octonion8.c6 h
      · exact congrArg Octonion8.c7 h
  · intro z
    refine ⟨fun a => if a = 0 then z.c0 else if a = pt 0 then z.c1 else if a = pt 1 then z.c2 else
      if a = pt 2 then z.c3 else if a = pt 3 then z.c4 else if a = pt 4 then z.c5 else
      if a = pt 5 then z.c6 else z.c7, ?_⟩
    rfl

theorem sum_V (f : V → R) :
    ∑ a, f a = f 0 + f (pt 0) + f (pt 1) + f (pt 2) + f (pt 3) + f (pt 4) + f (pt 5) + f (pt 6) := by
  have : (Finset.univ : Finset V) = {0, pt 0, pt 1, pt 2, pt 3, pt 4, pt 5, pt 6} := by decide
  rw [this]
  iterate 7 rw [Finset.sum_insert (by decide)]
  rw [Finset.sum_singleton]
  ring

/-- **The twisted product is the octonion product.** -/
theorem toOct_omul (x y : V → R) : toOct (omul x y) = Octonion8.mul (toOct x) (toOct y) := by
  have T : ∀ i j : Fin 7, pt i + pt j = if i = j then 0 else
      pt (if j = i + 1 then i + 3 else if j = i + 2 then i + 6 else if j = i + 3 then i + 1 else
        if j = i + 4 then i + 5 else if j = i + 5 then i + 4 else i + 2) := by decide
  ext <;>
    simp only [toOct, omul, sum_V, Octonion8.mul, T, add_zero, zero_add, sg] <;>
    simp (decide := true) only [if_true, if_false, Fin.reduceAdd] <;> ring

/-- The lift as a map of `Octonion8 R`. -/
noncomputable def octLift (g : V ≃+ V) (s : V → ZMod 2) (z : Octonion8 R) : Octonion8 R :=
  toOct (act g.toEquiv s ((Equiv.ofBijective _ toOct_bijective).symm z))

theorem octLift_toOct (g : V ≃+ V) (s : V → ZMod 2) (x : V → R) :
    octLift g s (toOct x) = toOct (act g.toEquiv s x) := by
  unfold octLift
  rw [show (Equiv.ofBijective _ toOct_bijective).symm (toOct x) = x from
    (Equiv.ofBijective _ toOct_bijective).symm_apply_apply x]

/-- **Every symmetry of the Fano plane lifts to an automorphism of the octonions**: there are signs
`s` such that the bijection `octLift g s` respects products and `1`, and sends `e_i` to
`(-1)^{s (pt i)}` times the unit of the point `g (pt i)`. -/
theorem exists_octLift (R : Type*) [CommRing R] (g : V ≃+ V) :
    ∃ s : V → ZMod 2, Function.Bijective (octLift (R := R) g s) ∧
      octLift g s (Octonion8.one : Octonion8 R) = Octonion8.one ∧
      (∀ z w : Octonion8 R, octLift g s (Octonion8.mul z w)
        = Octonion8.mul (octLift g s z) (octLift g s w)) ∧
      ∀ i j, pt j = g (pt i) → octLift g s (Octonion8.imagUnit i : Octonion8 R)
        = Octonion8.smul (sg R (s (pt i))) (Octonion8.imagUnit j) := by
  obtain ⟨s, hs⟩ := exists_isSign g
  refine ⟨s, ?_, ?_, fun z w => ?_, fun i j hj => ?_⟩
  · exact toOct_bijective.comp ((act_bijective _ s).comp (Equiv.bijective _))
  · rw [← toOct_one, octLift_toOct, act_one g hs]
  · obtain ⟨x, rfl⟩ := toOct_bijective.2 z
    obtain ⟨y, rfl⟩ := toOct_bijective.2 w
    rw [← toOct_omul, octLift_toOct, octLift_toOct, octLift_toOct, act_omul g hs, toOct_omul]
  · rw [← toOct_unit, octLift_toOct, act_unit, ← toOct_unit, hj]
    rfl

end QOU.EightfoldWay.FanoOctonionLift
