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

universe u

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

/-! ## The group of signed permutations that are automorphisms -/

/-- The unit `e_a` of the octonions that belongs to `a : V`; `e_0 = 1`. -/
def e (R : Type*) [CommRing R] (a : V) : Octonion8 R := toOct (unit R a)

/-- `φ` is an automorphism of the octonion algebra. -/
def IsAut (φ : Octonion8 R → Octonion8 R) : Prop :=
  Function.Bijective φ ∧ φ Octonion8.one = Octonion8.one ∧
    (∀ z w, φ (Octonion8.add z w) = Octonion8.add (φ z) (φ w)) ∧
    (∀ r z, φ (Octonion8.smul r z) = Octonion8.smul r (φ z)) ∧
    ∀ z w, φ (Octonion8.mul z w) = Octonion8.mul (φ z) (φ w)

/-- `φ` sends every `e_a` to `e_{g a}` or to `-e_{g a}`. -/
def Lifts (g : V → V) (φ : Octonion8 R → Octonion8 R) : Prop :=
  ∀ a, φ (e R a) = e R (g a) ∨ φ (e R a) = Octonion8.neg (e R (g a))

theorem toOct_add (x y : V → R) : toOct (fun c => x c + y c) = Octonion8.add (toOct x) (toOct y) :=
  rfl

theorem toOct_smul (r : R) (x : V → R) : toOct (fun c => r * x c) = Octonion8.smul r (toOct x) :=
  rfl

theorem octLift_e (g : V ≃+ V) (s : V → ZMod 2) (a : V) :
    octLift g s (e R a) = Octonion8.smul (sg R (s a)) (e R (g a)) := by
  rw [e, octLift_toOct, act_unit]; rfl

theorem isAut_octLift (g : V ≃+ V) {s : V → ZMod 2} (hs : IsSign g s) :
    IsAut (octLift (R := R) g s) := by
  refine ⟨toOct_bijective.comp ((act_bijective _ s).comp (Equiv.bijective _)), ?_,
    fun z w => ?_, fun r z => ?_, fun z w => ?_⟩
  · rw [← toOct_one, octLift_toOct, act_one g hs]
  · obtain ⟨x, rfl⟩ := toOct_bijective.2 z
    obtain ⟨y, rfl⟩ := toOct_bijective.2 w
    rw [← toOct_add, octLift_toOct, octLift_toOct, octLift_toOct, ← toOct_add]
    congr 1; funext c; simp only [act]; ring
  · obtain ⟨x, rfl⟩ := toOct_bijective.2 z
    rw [← toOct_smul, octLift_toOct, octLift_toOct, ← toOct_smul]
    congr 1; funext c; simp only [act]; ring
  · obtain ⟨x, rfl⟩ := toOct_bijective.2 z
    obtain ⟨y, rfl⟩ := toOct_bijective.2 w
    rw [← toOct_omul, octLift_toOct, octLift_toOct, octLift_toOct, act_omul g hs, toOct_omul]

theorem isSign_of_isAut (h2 : (2 : R) ≠ 0) {g : V ≃+ V} {s : V → ZMod 2}
    (h : IsAut (octLift (R := R) g s)) : IsSign g s :=
  (isSign_of_multiplicative h2 g.toEquiv s fun x y => toOct_bijective.1 (by
    rw [toOct_omul, ← octLift_toOct, ← octLift_toOct, ← octLift_toOct, toOct_omul]
    exact h.2.2.2.2 _ _)).2

/-- Signs work over every ring exactly when they satisfy the sign equation. -/
theorem forall_isAut_iff (g : V ≃+ V) (s : V → ZMod 2) :
    (∀ (S : Type u) [CommRing S], IsAut (octLift (R := S) g s)) ↔ IsSign g s :=
  ⟨fun h => isSign_of_isAut (R := ULift.{u} ℤ)
    (fun h0 => by simpa using congrArg ULift.down h0) (h _), fun h _ _ => isAut_octLift g h⟩

theorem sg_smul_eq (t : ZMod 2) (z : Octonion8 R) :
    Octonion8.smul (sg R t) z = z ∨ Octonion8.smul (sg R t) z = Octonion8.neg z := by
  have : ∀ t : ZMod 2, t = 0 ∨ t = 1 := by decide
  rcases this t with rfl | rfl
  · left; rw [sg_zero]; cases z; simp [Octonion8.smul]
  · right; rw [sg_one]; cases z; simp [Octonion8.smul, Octonion8.neg]

theorem lifts_octLift (g : V ≃+ V) (s : V → ZMod 2) : Lifts g (octLift (R := R) g s) := fun a => by
  rw [octLift_e]; exact sg_smul_eq _ _

theorem sg_e_inj (h2 : (2 : R) ≠ 0) {s t : ZMod 2} {a b : V}
    (h : Octonion8.smul (sg R s) (e R a) = Octonion8.smul (sg R t) (e R b)) : a = b ∧ s = t := by
  have h' := toOct_bijective.1 (show toOct (fun c => sg R s * unit R a c) =
    toOct (fun c => sg R t * unit R b c) from h)
  have hc := congrFun h' a
  have nz : sg R s ≠ 0 := fun h0 => h2 (by
    have : sg R s * sg R s = 1 := by rw [← sg_add, add_self_two, sg_zero]
    rw [h0] at this
    linear_combination -2 * this)
  by_cases hab : a = b
  · subst hab
    simp only [unit, if_true, mul_one] at hc
    exact ⟨rfl, sg_inj h2 hc⟩
  · simp only [unit, if_true, mul_one, if_neg hab, mul_zero] at hc
    exact absurd hc nz

/-- An additive and homogeneous map with `e_a ↦ ± e_{ρ a}` is the signed permutation. -/
theorem eq_act {φ : Octonion8 R → Octonion8 R} (hφ : IsAut φ) (ρ : V ≃ V) (s : V → ZMod 2)
    (h : ∀ a, φ (e R a) = Octonion8.smul (sg R (s a)) (e R (ρ a))) (x : V → R) :
    φ (toOct x) = toOct (act ρ s x) := by
  let T := Equiv.ofBijective _ (toOct_bijective (R := R))
  have hT : ∀ y, toOct (T.symm y) = y := T.apply_symm_apply
  have h0 : φ (toOct 0) = toOct 0 := by
    have h' := hφ.2.2.2.1 0 (toOct 0)
    have k : ∀ z : Octonion8 R, Octonion8.smul 0 z = toOct 0 := fun z => by
      cases z; simp [Octonion8.smul, toOct]
    rwa [k, k] at h'
  let f : (V → R) →+ (V → R) :=
    { toFun := fun y => T.symm (φ (toOct y))
      map_zero' := by rw [h0]; exact T.symm_apply_apply 0
      map_add' := fun y z => toOct_bijective.1 (by
        rw [hT]
        change φ (toOct fun c => y c + z c) = toOct (fun c => _ + _)
        rw [toOct_add, hφ.2.2.1, toOct_add, hT, hT]) }
  have hx : x = ∑ a, fun c => x a * unit R a c := by
    funext c; simp [Finset.sum_apply, unit]
  have hf : f x = act ρ s x := by
    conv_lhs => rw [hx]
    rw [map_sum]
    funext c
    rw [Finset.sum_apply]
    have : ∀ a, f (fun c => x a * unit R a c) = fun c => x a * (sg R (s a) * unit R (ρ a) c) :=
      fun a => toOct_bijective.1 (by
        change toOct (T.symm _) = _
        rw [hT, toOct_smul, hφ.2.2.2.1, show toOct (unit R a) = e R a from rfl, h]
        rfl)
    simp only [this]
    simp only [unit, act]
    rw [Finset.sum_eq_single (ρ.symm c)]
    · simp [mul_comm]
    · intro b _ hb
      rw [if_neg fun hc => hb (by rw [hc, ρ.symm_apply_apply])]; ring
    · intro h; exact absurd (Finset.mem_univ _) h
  rw [← hf]; exact (hT _).symm

/-- Every automorphism that permutes the units up to sign is one of the lifts. -/
theorem exists_eq_octLift (h2 : (2 : R) ≠ 0) {φ : Octonion8 R → Octonion8 R} (hφ : IsAut φ)
    {ρ : V → V} (hρ : Lifts ρ φ) :
    ∃ (g : V ≃+ V) (s : V → ZMod 2), IsSign g s ∧ φ = octLift g s ∧ ∀ a, ρ a = g a := by
  have hs : ∀ a, ∃ t : ZMod 2, φ (e R a) = Octonion8.smul (sg R t) (e R (ρ a)) := fun a => by
    rcases hρ a with h | h
    · refine ⟨0, h.trans ?_⟩
      rw [sg_zero]; generalize e R (ρ a) = z; cases z; simp [Octonion8.smul]
    · refine ⟨1, h.trans ?_⟩
      rw [sg_one]; generalize e R (ρ a) = z; cases z; simp [Octonion8.smul, Octonion8.neg]
  choose s hs using hs
  have hinj : Function.Injective ρ := fun a b hab => by
    have k : Octonion8.smul (sg R (s b)) (e R a) = Octonion8.smul (sg R (s a)) (e R b) :=
      hφ.1.1 (by
        rw [hφ.2.2.2.1, hφ.2.2.2.1, hs, hs, hab]
        generalize e R (ρ b) = z
        cases z
        simp only [Octonion8.smul, Octonion8.mk.injEq]
        refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ring)
    exact (sg_e_inj h2 k).1
  let ρ' : V ≃ V := Equiv.ofBijective ρ (Finite.injective_iff_bijective.1 hinj)
  have ha := eq_act hφ ρ' s hs
  obtain ⟨hadd, hsign⟩ := isSign_of_multiplicative h2 ρ' s fun x y => toOct_bijective.1 (by
    rw [← ha, toOct_omul, hφ.2.2.2.2, ha, ha, toOct_omul])
  refine ⟨{ ρ' with map_add' := hadd }, s, hsign, funext fun z => ?_, fun _ => rfl⟩
  obtain ⟨x, rfl⟩ := toOct_bijective.2 z
  rw [ha, octLift_toOct]

theorem octLift_inj (h2 : (2 : R) ≠ 0) {g h : V ≃+ V} {s t : V → ZMod 2}
    (H : octLift (R := R) g s = octLift h t) : g = h ∧ s = t := by
  have k : ∀ a, g a = h a ∧ s a = t a := fun a =>
    sg_e_inj h2 (by rw [← octLift_e, ← octLift_e, H])
  exact ⟨AddEquiv.ext fun a => (k a).1, funext fun a => (k a).2⟩

theorem IsAut.comp {φ ψ : Octonion8 R → Octonion8 R} (hφ : IsAut φ) (hψ : IsAut ψ) :
    IsAut (φ ∘ ψ) :=
  ⟨hφ.1.comp hψ.1, by simp only [Function.comp, hψ.2.1, hφ.2.1],
    fun z w => by simp only [Function.comp, hψ.2.2.1, hφ.2.2.1],
    fun r z => by simp only [Function.comp, hψ.2.2.2.1, hφ.2.2.2.1],
    fun z w => by simp only [Function.comp, hψ.2.2.2.2, hφ.2.2.2.2]⟩

theorem IsAut.symm {φ : Equiv.Perm (Octonion8 R)} (hφ : IsAut φ) : IsAut φ.symm := by
  refine ⟨φ.symm.bijective, ?_, fun z w => ?_, fun r z => ?_, fun z w => ?_⟩ <;>
    rw [Equiv.symm_apply_eq]
  · exact hφ.2.1.symm
  · rw [hφ.2.2.1, φ.apply_symm_apply, φ.apply_symm_apply]
  · rw [hφ.2.2.2.1, φ.apply_symm_apply]
  · rw [hφ.2.2.2.2, φ.apply_symm_apply, φ.apply_symm_apply]

theorem neg_eq_smul (z : Octonion8 R) : Octonion8.neg z = Octonion8.smul (-1) z := by
  cases z; simp [Octonion8.smul, Octonion8.neg]

theorem neg_neg' (z : Octonion8 R) : Octonion8.neg (Octonion8.neg z) = z := by
  cases z; simp [Octonion8.neg]

theorem IsAut.map_neg {φ : Octonion8 R → Octonion8 R} (hφ : IsAut φ) (z : Octonion8 R) :
    φ (Octonion8.neg z) = Octonion8.neg (φ z) := by
  rw [neg_eq_smul, hφ.2.2.2.1, neg_eq_smul]

theorem Lifts.comp {φ ψ : Octonion8 R → Octonion8 R} (hφ : IsAut φ) {g h : V → V}
    (hg : Lifts g φ) (hh : Lifts h ψ) : Lifts (g ∘ h) (φ ∘ ψ) := fun a => by
  simp only [Function.comp]
  rcases hh a with k | k <;> rcases hg (h a) with l | l <;> rw [k]
  · exact .inl l
  · exact .inr l
  · rw [hφ.map_neg, l]; exact .inr rfl
  · rw [hφ.map_neg, l, neg_neg']; exact .inl rfl

/-- The automorphisms that permute the units up to sign, as a group. -/
def signedGroup (R : Type*) [CommRing R] : Subgroup (Equiv.Perm (Octonion8 R)) where
  carrier := {φ | IsAut φ ∧ ∃ g : V ≃+ V, Lifts g φ}
  one_mem' := ⟨⟨Function.bijective_id, rfl, fun _ _ => rfl, fun _ _ => rfl, fun _ _ => rfl⟩,
    AddEquiv.refl V, fun _ => .inl rfl⟩
  mul_mem' := by
    rintro φ ψ ⟨hφ, g, hg⟩ ⟨hψ, h, hh⟩
    exact ⟨hφ.comp hψ, h.trans g, show Lifts (g ∘ h) (φ ∘ ψ) from Lifts.comp hφ hg hh⟩
  inv_mem' := by
    rintro φ ⟨hφ, g, hg⟩
    refine ⟨hφ.symm, g.symm, fun a => ?_⟩
    change φ.symm _ = _ ∨ φ.symm _ = _
    rw [Equiv.symm_apply_eq, Equiv.symm_apply_eq, hφ.map_neg]
    have h := hg (g.symm a)
    rw [g.apply_symm_apply] at h
    exact h.imp Eq.symm fun k => by rw [k, neg_neg']

/-- A signed lift determines its symmetry when `2 ≠ 0`. -/
theorem Lifts.unique (h2 : (2 : R) ≠ 0) {φ : Octonion8 R → Octonion8 R} {g h : V → V}
    (hg : Lifts g φ) (hh : Lifts h φ) (a : V) : g a = h a := by
  have key : ∀ g : V → V, Lifts g φ → ∃ t : ZMod 2,
      φ (e R a) = Octonion8.smul (sg R t) (e R (g a)) := fun g hg => by
    rcases hg a with h | h
    · refine ⟨0, h.trans ?_⟩
      rw [sg_zero]; generalize e R (g a) = z; cases z; simp [Octonion8.smul]
    · refine ⟨1, h.trans ?_⟩
      rw [sg_one, neg_eq_smul]
  obtain ⟨t, ht⟩ := key g hg
  obtain ⟨t', ht'⟩ := key h hh
  exact (sg_e_inj h2 (ht.symm.trans ht')).1

/-- Lean 4.35 port: Mathlib now writes `AddAut` as an additive group. This file uses the
composition group `g * h = h.trans g` on `AddAut V`, which is the one Mathlib used before. -/
instance addAutCompGroup : Group (AddAut V) where
  mul g h := h.trans g
  one := AddEquiv.refl V
  inv := AddEquiv.symm
  mul_assoc _ _ _ := rfl
  one_mul _ := rfl
  mul_one _ := rfl
  inv_mul_cancel := AddEquiv.self_trans_symm

theorem addAut_mul_apply (g h : AddAut V) (v : V) : (g * h) v = g (h v) := rfl

theorem addAut_one_apply (v : V) : (1 : AddAut V) v = v := rfl

/-- The symmetry of the plane under a signed automorphism. -/
noncomputable def toSymm (h2 : (2 : R) ≠ 0) : signedGroup R →* AddAut V where
  toFun φ := φ.2.2.choose
  map_one' := AddEquiv.ext fun a =>
    Lifts.unique h2 (1 : signedGroup R).2.2.choose_spec (h := id) (fun _ => .inl rfl) a
  map_mul' φ ψ := AddEquiv.ext fun a => Lifts.unique h2 (φ * ψ).2.2.choose_spec
    (Lifts.comp φ.2.1 φ.2.2.choose_spec ψ.2.2.choose_spec) a

theorem lifts_toSymm (h2 : (2 : R) ≠ 0) (φ : signedGroup R) : Lifts (toSymm h2 φ) (φ : Equiv.Perm (Octonion8 R)) :=
  φ.2.2.choose_spec

/-- A symmetry with a system of signs, as an element of the group. -/
noncomputable def ofSign (R : Type*) [CommRing R] (g : V ≃+ V) (s : V → ZMod 2)
    (hs : IsSign g s) : signedGroup R :=
  ⟨Equiv.ofBijective _ (isAut_octLift (R := R) g hs).1, isAut_octLift g hs, g, lifts_octLift g s⟩

theorem toSymm_ofSign (h2 : (2 : R) ≠ 0) (g : V ≃+ V) (s : V → ZMod 2) (hs : IsSign g s) :
    toSymm h2 (ofSign R g s hs) = g :=
  AddEquiv.ext fun a => Lifts.unique h2 (lifts_toSymm h2 _) (lifts_octLift g s) a

/-- When `2 ≠ 0` the group is in bijection with the symmetries with their signs. -/
theorem ofSign_bijective (h2 : (2 : R) ≠ 0) : Function.Bijective
    fun x : Σ g : V ≃+ V, {t : V → ZMod 2 // IsSign g t} => ofSign R x.1 x.2.1 x.2.2 := by
  constructor
  · rintro ⟨g, s, hs⟩ ⟨h, t, ht⟩ H
    obtain ⟨rfl, rfl⟩ := octLift_inj h2 (congrArg (fun φ : signedGroup R => ⇑(φ : Equiv.Perm (Octonion8 R))) H)
    rfl
  · rintro ⟨φ, hφ, g, hg⟩
    obtain ⟨g', s, hs, h, -⟩ := exists_eq_octLift h2 hφ hg
    exact ⟨⟨g', s, hs⟩, Subtype.ext (Equiv.ext fun z => (congrFun h z).symm)⟩

theorem fourth_power {g : V ≃+ V} {s : V → ZMod 2} (hs : IsSign g s) (a : V)
    (hli : ∀ x y z : ZMod 2, x • a + y • g a + z • g (g a) = 0 → x = 0 ∧ y = 0 ∧ z = 0)
    (h3 : g (g (g a)) = a + g a + g (g a)) :
    (octLift (R := R) g s)^[4] (e R a) = Octonion8.neg (e R a) := by
  have z0 : ∀ v : V, (0 : ZMod 2) • v = 0 := by decide
  have z1 : ∀ v : V, (1 : ZMod 2) • v = v := by decide
  have hd : det3 a (g a) (g (g a)) = 1 := by
    rw [det3_eq, if_neg]
    rintro (h | h | h | h | h | h | h)
    · exact absurd (hli 1 0 0 (by simp only [z0, z1, h, add_zero])).1 (by decide)
    · exact absurd (hli 0 1 0 (by simp only [z0, z1, h, add_zero])).2.1 (by decide)
    · exact absurd (hli 0 0 1 (by simp only [z0, z1, h, add_zero])).2.2 (by decide)
    · exact absurd (hli 1 1 0 (by simpa only [z0, z1, add_zero, zero_add] using h)).1 (by decide)
    · exact absurd (hli 0 1 1 (by simpa only [z0, z1, add_zero, zero_add] using h)).2.1 (by decide)
    · exact absurd (hli 1 0 1 (by simpa only [z0, z1, add_zero, zero_add] using h)).1 (by decide)
    · exact absurd (hli 1 1 1 (by simpa only [z0, z1, add_zero, zero_add] using h)).1 (by decide)
  have h4 : g (g (g (g a))) = a := by
    rw [h3, map_add, map_add, h3]
    linear_combination (norm := abel_nf) add_self_V (g a) + add_self_V (g (g a))
  have hq := quarter_sum g hs a hd h3
  have A := isAut_octLift (R := R) g hs
  simp only [Function.iterate_succ, Function.iterate_zero, Function.comp, id]
  simp only [octLift_e, A.2.2.2.1, h4]
  rw [neg_eq_smul, ← sg_one, ← hq, sg_add, sg_add, sg_add]
  generalize e R a = z
  cases z
  simp only [Octonion8.smul, Octonion8.mk.injEq]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ring

theorem no_splitting (h2 : (2 : R) ≠ 0) :
    ¬ ∃ σ : AddAut V →* signedGroup R, ∀ g, toSymm h2 (σ g) = g := by
  rintro ⟨σ, hσ⟩
  have H : ∀ g : V ≃+ V, ∃ s, IsSign g s ∧ (⇑(σ g : Equiv.Perm (Octonion8 R))) = octLift g s := by
    intro g
    obtain ⟨g', s, hs, h, hg⟩ := exists_eq_octLift h2 (σ g).2.1 (lifts_toSymm h2 (σ g))
    obtain rfl : g' = g := AddEquiv.ext fun a => by rw [← hg, hσ]
    exact ⟨s, hs, h⟩
  choose S hS hS' using H
  refine no_section S hS fun g h a => ?_
  have k : octLift (R := R) (h.trans g) (S (h.trans g)) = octLift g (S g) ∘ octLift h (S h) := by
    rw [← hS', ← hS', ← hS', ← Equiv.Perm.coe_mul, ← Subgroup.coe_mul, ← map_mul]
    rfl
  have k' := congrFun k (e R a)
  rw [Function.comp, octLift_e, octLift_e, (isAut_octLift g (hS g)).2.2.2.1, octLift_e] at k'
  refine (sg_e_inj h2 (a := g (h a)) (b := g (h a)) (k'.trans ?_)).2
  rw [sg_add]
  generalize e R (g (h a)) = z
  cases z
  simp only [Octonion8.smul, Octonion8.mk.injEq]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ring

theorem card_ker (h2 : (2 : R) ≠ 0) : Nat.card (toSymm h2).ker = 8 ∧
    ∀ φ ∈ (toSymm h2).ker, φ * φ = 1 := by
  have hk : ∀ φ ∈ (toSymm h2).ker, ∃ t : {t : V → ZMod 2 // IsSign (AddEquiv.refl V) t},
      ofSign R (AddEquiv.refl V) t.1 t.2 = φ := fun φ hφ => by
    obtain ⟨⟨g, s, hs⟩, rfl⟩ := (ofSign_bijective h2).2 φ
    have : g = AddEquiv.refl V := (toSymm_ofSign h2 g s hs).symm.trans hφ
    subst this
    exact ⟨⟨s, hs⟩, rfl⟩
  constructor
  · rw [← card_signs (AddEquiv.refl V)]
    refine (Nat.card_eq_of_bijective (fun t : {t : V → ZMod 2 // IsSign (AddEquiv.refl V) t} =>
      (⟨ofSign R (AddEquiv.refl V) t.1 t.2, toSymm_ofSign h2 _ _ _⟩ : (toSymm h2).ker)) ⟨?_, ?_⟩).symm
    · intro s t H
      have := (ofSign_bijective h2).1 (a₁ := ⟨_, s⟩) (a₂ := ⟨_, t⟩) (congrArg Subtype.val H)
      simp at this
      exact eq_of_heq this
    · rintro ⟨φ, hφ⟩
      obtain ⟨t, rfl⟩ := hk φ hφ
      exact ⟨t, rfl⟩
  · intro φ hφ
    obtain ⟨t, rfl⟩ := hk φ hφ
    refine Subtype.ext (Equiv.ext fun z => ?_)
    obtain ⟨x, rfl⟩ := toOct_bijective.2 z
    change octLift (AddEquiv.refl V) t.1 (octLift (AddEquiv.refl V) t.1 (toOct x)) = toOct x
    rw [octLift_toOct, octLift_toOct, act_comp]
    congr 1
    funext c
    change sg R (t.1 c + t.1 c) * x c = x c
    rw [add_self_two, sg_zero, one_mul]

theorem dot_sep : ∀ p : V, p ≠ 0 → ∀ x y : V, (∀ w, dot w p = 1 → dot w x = dot w y) → x = y := by
  decide +kernel

/-- **The stabiliser of a point is the full symmetric group of the four lines that miss it.** -/
theorem stab_lines (p : V) (hp : p ≠ 0) (σ : Equiv.Perm {w : V // dot w p = 1}) :
    ∃! g : V ≃+ V, g p = p ∧ ∀ w x, dot (σ w).1 (g x) = dot w.1 x := by
  let c : (V ≃+ V) → V → V := fun g w =>
    (dot w (g.symm (1, 0, 0)), dot w (g.symm (0, 1, 0)), dot w (g.symm (0, 0, 1)))
  have hc : ∀ g w x, dot (c g w) (g x) = dot w x := fun g w x => by
    rw [← additive_eq_dot (fun y => dot w (g.symm y)) (fun a b => by simp only [map_add, dot_add]),
      g.symm_apply_apply]
  have hL : ∀ g : {g : V ≃+ V // g p = p}, ∀ w : {w : V // dot w p = 1}, dot (c g.1 w.1) p = 1 :=
    fun g w => by
      have := hc g.1 w.1 p
      rw [g.2] at this; exact this.trans w.2
  have uniq : ∀ (τ : {w : V // dot w p = 1} → {w : V // dot w p = 1}), Function.Surjective τ →
      ∀ g h : V ≃+ V, (∀ w x, dot (τ w).1 (g x) = dot w.1 x) →
        (∀ w x, dot (τ w).1 (h x) = dot w.1 x) → g = h := fun τ hτ g h hg hh =>
    AddEquiv.ext fun x => dot_sep p hp _ _ fun w hw => by
      obtain ⟨v, hv⟩ := hτ ⟨w, hw⟩
      have hv' : (τ v).1 = w := congrArg Subtype.val hv
      rw [← hv', hg, hh]
  let Φ : {g : V ≃+ V // g p = p} → Equiv.Perm {w : V // dot w p = 1} := fun g =>
    Equiv.ofBijective (fun w => ⟨c g.1 w.1, hL g w⟩) (Finite.injective_iff_bijective.1
      fun v w h => Subtype.ext (dot_inj _ _ fun x => by
        have h' : c g.1 v.1 = c g.1 w.1 := congrArg Subtype.val h
        rw [← hc g.1 v.1, ← hc g.1 w.1, h']))
  have hΦ : Function.Injective Φ := fun g h H => Subtype.ext (uniq (Φ g) (Φ g).surjective g.1 h.1
    (fun w x => hc g.1 w.1 x) fun w x => by rw [H]; exact hc h.1 w.1 x)
  have h4 : Fintype.card {w : V // dot w p = 1} = 4 := by
    rw [Fintype.card_subtype]; exact card_lines_off p hp
  have hb : Function.Bijective Φ := hΦ.bijective_of_nat_card_le (by
    rw [card_stab p hp, Nat.card_eq_fintype_card, Fintype.card_perm, h4]; decide)
  obtain ⟨g, rfl⟩ := hb.2 σ
  exact ⟨g.1, ⟨g.2, fun w x => hc g.1 w.1 x⟩, fun h hh =>
    uniq (Φ g) (Φ g).surjective h g.1 hh.2 fun w x => hc g.1 w.1 x⟩

/-! ### `GL(3, 𝔽₂)` and `PSL(2, 7)`

`SL(2, 𝔽₇)` is the set of quadruples `(a, b, c, d)` over `ZMod 7` with `a d - b c = 1`, multiplied as
`2 × 2` arrays. It is generated by `(1, 1, 0, 1)` and `(0, -1, 1, 0)`. -/

/-- Quadruples over the field with seven elements, read as `2 × 2` arrays. -/
abbrev Quad := ZMod 7 × ZMod 7 × ZMod 7 × ZMod 7

/-- The product of `2 × 2` arrays. -/
def qmul (M N : Quad) : Quad :=
  (M.1 * N.1 + M.2.1 * N.2.2.1, M.1 * N.2.1 + M.2.1 * N.2.2.2,
    M.2.2.1 * N.1 + M.2.2.2 * N.2.2.1, M.2.2.1 * N.2.1 + M.2.2.2 * N.2.2.2)

/-- The determinant. -/
def qdet (M : Quad) : ZMod 7 := M.1 * M.2.2.2 - M.2.1 * M.2.2.1

theorem qmul_assoc (M N K : Quad) : qmul (qmul M N) K = qmul M (qmul N K) := by
  simp only [qmul, Prod.mk.injEq]; refine ⟨?_, ?_, ?_, ?_⟩ <;> ring

theorem qdet_mul (M N : Quad) : qdet (qmul M N) = qdet M * qdet N := by
  simp only [qmul, qdet]; ring

/-- The symmetry of order seven that `(1, 1, 0, 1)` goes to. -/
def symX : AddAut V where
  toFun v := (v.2.2, v.2.1 + v.2.2, v.1 + v.2.1)
  invFun v := (v.1 + v.2.1 + v.2.2, v.1 + v.2.1, v.1)
  left_inv := by decide +kernel
  right_inv := by decide +kernel
  map_add' := by decide +kernel

/-- The symmetry of order seven that `(1, 0, 1, 1)` goes to. -/
def symY : AddAut V where
  toFun v := (v.2.1, v.2.2, v.1 + v.2.1)
  invFun v := (v.1 + v.2.2, v.1, v.2.1)
  left_inv := by decide +kernel
  right_inv := by decide +kernel
  map_add' := by decide +kernel

/-- `(a, b, c, d) = U^{(a-1)/c} L^c U^{(d-1)/c}` for `c ≠ 0`, with `U`, `L` the two unipotent
generators; `c⁻¹ = c⁵`. -/
def bigCell (M : Quad) : AddAut V :=
  symX ^ ((M.1 - 1) * M.2.2.1 ^ 5).val * symY ^ M.2.2.1.val *
    symX ^ ((M.2.2.2 - 1) * M.2.2.1 ^ 5).val

/-- The Weyl element `(0, -1, 1, 0)`. -/
def weyl : Quad := (0, -1, 1, 0)

/-- The map `SL(2, 𝔽₇) → GL(3, 𝔽₂)`. -/
def toFano (M : Quad) : AddAut V :=
  if M.2.2.1 = 0 then bigCell (qmul M weyl) * bigCell weyl else bigCell M

/-- `toFano` on points, in a form that computes. -/
def fanoFun (M : Quad) (v : V) : V :=
  let X : V → V := fun v => (v.2.2, v.2.1 + v.2.2, v.1 + v.2.1)
  let Y : V → V := fun v => (v.2.1, v.2.2, v.1 + v.2.1)
  let big : Quad → V → V := fun M v => X^[((M.1 - 1) * M.2.2.1 ^ 5).val]
    (Y^[M.2.2.1.val] (X^[((M.2.2.2 - 1) * M.2.2.1 ^ 5).val] v))
  if M.2.2.1 = 0 then big (qmul M weyl) (big weyl v) else big M v

theorem toFano_apply (M : Quad) (v : V) : toFano M v = fanoFun M v := by
  have hp : ∀ (g : AddAut V) (n : ℕ) (w : V), (g ^ n) w = (⇑g)^[n] w := fun g n w => by
    induction n generalizing w with
    | zero => rfl
    | succ n ih => rw [pow_succ, addAut_mul_apply, ih, Function.iterate_succ_apply]
  unfold toFano fanoFun
  split_ifs <;> simp only [bigCell, addAut_mul_apply, hp] <;> rfl

theorem fanoFun_gen : ∀ a b c d : ZMod 7, a * d - b * c = 1 → ∀ v : V,
    fanoFun (qmul (1, 1, 0, 1) (a, b, c, d)) v = fanoFun (1, 1, 0, 1) (fanoFun (a, b, c, d) v) ∧
    fanoFun (qmul weyl (a, b, c, d)) v = fanoFun weyl (fanoFun (a, b, c, d) v) := by
  decide +kernel

theorem fanoFun_ker : ∀ a b c d : ZMod 7, a * d - b * c = 1 →
    (∀ v : V, fanoFun (a, b, c, d) v = v) → (a, b, c, d) = (1, 0, 0, 1) ∨
      (a, b, c, d) = (-1, 0, 0, -1) := by
  decide +kernel

theorem toFano_mul {M N : Quad} (hM : qdet M = 1) (hN : qdet N = 1) :
    toFano (qmul M N) = toFano M * toFano N := by
  let P : Quad → Prop := fun M => qdet M = 1 ∧
    ∀ N, qdet N = 1 → toFano (qmul M N) = toFano M * toFano N
  have hT : P (1, 1, 0, 1) := ⟨by decide, fun N hN => AddEquiv.ext fun v => by
    rw [addAut_mul_apply, toFano_apply, toFano_apply, toFano_apply]
    exact (fanoFun_gen N.1 N.2.1 N.2.2.1 N.2.2.2 hN v).1⟩
  have hS : P weyl := ⟨by decide, fun N hN => AddEquiv.ext fun v => by
    rw [addAut_mul_apply, toFano_apply, toFano_apply, toFano_apply]
    exact (fanoFun_gen N.1 N.2.1 N.2.2.1 N.2.2.2 hN v).2⟩
  have hmul : ∀ {A B}, P A → P B → P (qmul A B) := fun {A B} hA hB =>
    ⟨by rw [qdet_mul, hA.1, hB.1, one_mul], fun N hN => by
      rw [qmul_assoc, hA.2 _ (by rw [qdet_mul, hB.1, hN, one_mul]), hB.2 N hN, hA.2 B hB.1,
        mul_assoc]⟩
  have hTn : ∀ n : ℕ, P (1, ((n + 1 : ℕ) : ZMod 7), 0, 1) := fun n => by
    induction n with
    | zero => simpa using hT
    | succ n ih =>
      have := hmul hT ih
      rwa [show qmul (1, 1, 0, 1) (1, ((n + 1 : ℕ) : ZMod 7), 0, 1)
        = (1, ((n + 1 + 1 : ℕ) : ZMod 7), 0, 1) by
          simp only [qmul, Prod.mk.injEq]; push_cast
          refine ⟨?_, ?_, ?_, ?_⟩ <;> ring] at this
  have hTx : ∀ x : ZMod 7, P (1, x, 0, 1) := fun x => by
    have := hTn (x.val + 6)
    rwa [show ((x.val + 6 + 1 : ℕ) : ZMod 7) = x by
      have h7 : (7 : ZMod 7) = 0 := by decide
      push_cast; rw [ZMod.natCast_zmod_val]
      linear_combination h7] at this
  have hS3 : P (qmul weyl (qmul weyl weyl)) := hmul hS (hmul hS hS)
  have word : ∀ a b c d : ZMod 7, a * d - b * c = 1 → c ≠ 0 →
      qmul (1, (a - 1) * c ^ 5, 0, 1) (qmul weyl (qmul (1, -c, 0, 1)
        (qmul (qmul weyl (qmul weyl weyl)) (1, (d - 1) * c ^ 5, 0, 1)))) = (a, b, c, d) := by
    decide +kernel
  have hbig : ∀ K : Quad, qdet K = 1 → K.2.2.1 ≠ 0 → P K := fun ⟨a, b, c, d⟩ h hc => by
    rw [← word a b c d h hc]
    exact hmul (hTx _) (hmul hS (hmul (hTx _) (hmul hS3 (hTx _))))
  have hw : ∀ K : Quad, qmul (qmul K weyl) (qmul weyl (qmul weyl weyl)) = K := fun K => by
    have h7 : (7 : ZMod 7) = 0 := by decide
    ext <;> simp only [qmul, weyl] <;> ring
  have hall : P M := by
    by_cases hc : M.2.2.1 = 0
    · rw [← hw M]
      refine hmul (hbig _ (by rw [qdet_mul, hM]; decide) fun h => ?_) hS3
      have hd : M.2.2.2 = 0 := by
        have h' : M.2.2.1 * 0 + M.2.2.2 * 1 = 0 := h
        linear_combination h'
      have hM' : M.1 * M.2.2.2 - M.2.1 * M.2.2.1 = 1 := hM
      rw [hc, hd, mul_zero, mul_zero, sub_zero] at hM'
      exact absurd hM' (by decide)
    · exact hbig M hM hc
  exact hall.2 N hN

/-- One of each pair `±M` in `SL(2, 𝔽₇)`. -/
def half (M : Quad) : Prop :=
  qdet M = 1 ∧ (M.2.2.1.val ∈ [1, 2, 3] ∨ M.2.2.1 = 0 ∧ M.1.val ∈ [1, 2, 3])

instance : DecidablePred half := fun _ => inferInstanceAs (Decidable (_ ∧ _))

theorem card_half : Fintype.card {M : Quad // half M} = 168 := by decide +kernel

theorem half_neg : ∀ a c : ZMod 7, (c.val ∈ [1, 2, 3] ∨ c = 0 ∧ a.val ∈ [1, 2, 3]) →
    ¬ ((-c).val ∈ [1, 2, 3] ∨ -c = 0 ∧ (-a).val ∈ [1, 2, 3]) := by decide +kernel

theorem toFano_eq_iff {M N : Quad} (hM : qdet M = 1) (hN : qdet N = 1) :
    toFano M = toFano N ↔ N = M ∨ N = -M := by
  let M' : Quad := (M.2.2.2, -M.2.1, -M.2.2.1, M.1)
  have hdet : M.1 * M.2.2.2 - M.2.1 * M.2.2.1 = 1 := hM
  have hM' : qdet M' = 1 := by simp only [qdet, M']; linear_combination hdet
  have h1 : toFano (1, 0, 0, 1) = 1 := AddEquiv.ext fun v => by
    rw [toFano_apply]; revert v; decide +kernel
  have hinv : toFano M' * toFano M = 1 := by
    rw [← toFano_mul hM' hM, ← h1]; congr 1
    ext <;> simp only [qmul, M'] <;> first | linear_combination hdet | ring
  have hback : ∀ K : Quad, qmul M (qmul M' K) = K := fun K => by
    ext <;> simp only [qmul, M']
    · linear_combination K.1 * hdet
    · linear_combination K.2.1 * hdet
    · linear_combination K.2.2.1 * hdet
    · linear_combination K.2.2.2 * hdet
  constructor
  · intro h
    have h2 : toFano (qmul M' N) = 1 := by rw [toFano_mul hM' hN, ← h, hinv]
    have hd : qdet (qmul M' N) = 1 := by rw [qdet_mul, hM', hN, one_mul]
    rcases fanoFun_ker _ _ _ _ hd fun v => by
        rw [← toFano_apply, show ((qmul M' N).1, (qmul M' N).2.1, (qmul M' N).2.2.1,
          (qmul M' N).2.2.2) = qmul M' N from rfl, h2]; rfl with h3 | h3
    · left
      rw [← hback N, show qmul M' N = (1, 0, 0, 1) from h3]
      ext <;> simp only [qmul] <;> ring
    · right
      rw [← hback N, show qmul M' N = (-1, 0, 0, -1) from h3]
      ext <;> simp only [qmul, Prod.fst_neg, Prod.snd_neg] <;> ring
  · rintro (rfl | rfl)
    · rfl
    · have hn : toFano (-1, 0, 0, -1) = 1 := AddEquiv.ext fun v => by
        rw [toFano_apply]; revert v; decide +kernel
      have : -M = qmul (-1, 0, 0, -1) M := by
        ext <;> simp only [qmul, Prod.fst_neg, Prod.snd_neg] <;> ring
      rw [this, toFano_mul (by decide) hM, hn, one_mul]

theorem toFano_surjective (g : AddAut V) : ∃ M, qdet M = 1 ∧ toFano M = g := by
  let f : {M : Quad // half M} → (V ≃+ V) := fun M => toFano M.1
  have hf : Function.Injective f := fun M N h => by
    rcases (toFano_eq_iff M.2.1 N.2.1).1 h with h | h
    · exact Subtype.ext h.symm
    · have hN := N.2.2
      rw [h] at hN
      exact absurd hN (half_neg _ _ M.2.2)
  have hb := hf.bijective_of_nat_card_le (by
    rw [card_symm, Nat.card_eq_fintype_card, card_half])
  obtain ⟨M, hM⟩ := hb.2 g
  exact ⟨M.1, M.2.1, hM⟩

/-- **Fano symmetries and the octonions.** Part 1: there are `168` symmetries; each has a system
of signs that works over every ring; the systems of one symmetry form a coset of the additive
functions, `8` for each and `1344` in all; when `2 ≠ 0` they are `1344` different automorphisms, and
they are all the automorphisms that permute the units up to sign. Part 2: the fourth power of a lift.
Part 3: the lifts are an extension of the symmetries by eight elements of order at most two, and it
does not split; and the group of symmetries is the quotient of `SL(2, 𝔽₇)` by `±1`, which is
`PSL(2, 7)`. Part 4: the stabiliser of a point. -/
theorem fano_symmetries_lift :
    (Nat.card (V ≃+ V) = 168 ∧
      (∀ g : V ≃+ V,
        (∃ s : V → ZMod 2, ∀ (S : Type u) [CommRing S], IsAut (octLift (R := S) g s) ∧
          ∀ a, octLift g s (e S a) = Octonion8.smul (sg S (s a)) (e S (g a))) ∧
        (∀ s t : V → ZMod 2, (∀ (S : Type u) [CommRing S], IsAut (octLift (R := S) g s)) →
          ((∀ (S : Type u) [CommRing S], IsAut (octLift (R := S) g t)) ↔
            ∃ χ : V → ZMod 2, (∀ a b, χ (a + b) = χ a + χ b) ∧ t = s + χ)) ∧
        Nat.card {s : V → ZMod 2 // ∀ (S : Type u) [CommRing S],
          IsAut (octLift (R := S) g s)} = 8) ∧
      Nat.card (Σ g : V ≃+ V, {s : V → ZMod 2 // ∀ (S : Type u) [CommRing S],
        IsAut (octLift (R := S) g s)}) = 1344 ∧
      ((2 : R) ≠ 0 → Nat.card {φ : Octonion8 R → Octonion8 R // IsAut φ ∧ ∃ ρ, Lifts ρ φ} = 1344 ∧
        ∀ (φ : Octonion8 R → Octonion8 R) (ρ : V → V), IsAut φ → Lifts ρ φ →
          ∃ (g : V ≃+ V) (s : V → ZMod 2), (∀ (S : Type u) [CommRing S],
            IsAut (octLift (R := S) g s)) ∧ φ = octLift g s ∧ ∀ a, ρ a = g a)) ∧
    (∀ (g : V ≃+ V) (s : V → ZMod 2) (a : V),
      (∀ (S : Type u) [CommRing S], IsAut (octLift (R := S) g s)) →
      (∀ x y z : ZMod 2, x • a + y • g a + z • g (g a) = 0 → x = 0 ∧ y = 0 ∧ z = 0) →
      g (g (g a)) = a + g a + g (g a) →
        (octLift (R := R) g s)^[4] (e R a) = Octonion8.neg (e R a)) ∧
    ((2 : R) ≠ 0 → ∃ (H : Subgroup (Equiv.Perm (Octonion8 R))) (π : H →* AddAut V),
      (∀ φ : Equiv.Perm (Octonion8 R), φ ∈ H ↔ IsAut φ ∧ ∃ ρ, Lifts ρ φ) ∧
      (∀ φ : H, Lifts (π φ) (φ : Equiv.Perm (Octonion8 R))) ∧ Function.Surjective π ∧
      Nat.card H = 1344 ∧ Nat.card π.ker = 8 ∧ (∀ φ ∈ π.ker, φ * φ = 1) ∧
      ¬ ∃ σ : AddAut V →* H, ∀ g, π (σ g) = g) ∧
    (∃ θ : Quad → AddAut V, (∀ M N, qdet M = 1 → qdet N = 1 → θ (qmul M N) = θ M * θ N) ∧
      (∀ g, ∃ M, qdet M = 1 ∧ θ M = g) ∧
      ∀ M N, qdet M = 1 → qdet N = 1 → (θ M = θ N ↔ N = M ∨ N = -M)) ∧
    ∀ p : V, p ≠ 0 → Nat.card {g : V ≃+ V // g p = p} = 24 ∧
      Nat.card {w : V // dot w p = 1} = 4 ∧
      (∀ σ : Equiv.Perm {w : V // dot w p = 1},
        ∃! g : V ≃+ V, g p = p ∧ ∀ w x, dot (σ w).1 (g x) = dot w.1 x) ∧
      ∀ b b' : V, b ≠ 0 → b' ≠ 0 → p ≠ b → p ≠ b' →
        ∃ g : V ≃+ V, g p = p ∧ g b = b' ∧ g (p + b) = p + b' := by
  have hall : (2 : R) ≠ 0 → ∀ φ : Octonion8 R → Octonion8 R, (IsAut φ ∧ ∃ ρ, Lifts ρ φ) ↔
      IsAut φ ∧ ∃ g : V ≃+ V, Lifts g φ := fun h2 φ => and_congr_right fun hφ =>
    ⟨fun ⟨ρ, hρ⟩ => by
      obtain ⟨g, s, -, rfl, -⟩ := exists_eq_octLift h2 hφ hρ
      exact ⟨g, lifts_octLift g s⟩, fun ⟨g, hg⟩ => ⟨g, hg⟩⟩
  have hcard : (2 : R) ≠ 0 → Nat.card (signedGroup R) = 1344 := fun h2 => by
    rw [← card_lifts]; exact (Nat.card_eq_of_bijective _ (ofSign_bijective h2)).symm
  refine ⟨⟨card_symm, fun g => ⟨?_, fun s t hs => ?_, ?_⟩, ?_, fun h2 => ⟨?_, fun φ ρ hφ hρ => ?_⟩⟩,
    fun g s a hs hli h3 => fourth_power ((forall_isAut_iff g s).1 hs) a hli h3,
    fun h2 => ⟨signedGroup R, toSymm h2, fun φ => (hall h2 φ).symm, lifts_toSymm h2, fun g => ?_,
      hcard h2, (card_ker h2).1, (card_ker h2).2, no_splitting h2⟩,
    ⟨toFano, fun _ _ => toFano_mul, toFano_surjective, fun _ _ => toFano_eq_iff⟩,
    fun p hp => ⟨card_stab p hp, ?_, stab_lines p hp, fun b b' hb hb' h h' => ?_⟩⟩
  · obtain ⟨s, hs⟩ := exists_isSign g
    exact ⟨s, fun S _ => ⟨isAut_octLift g hs, octLift_e g s⟩⟩
  · rw [forall_isAut_iff, isSign_iff ((forall_isAut_iff g s).1 hs)]
    refine ⟨fun h => ⟨t + s, h, funext fun a => ?_⟩, ?_⟩
    · change t a = s a + (t a + s a); linear_combination -add_self_two (s a)
    · rintro ⟨χ, hχ, rfl⟩ a b
      have k : ∀ a, (s + χ + s) a = χ a := fun a => by
        change s a + χ a + s a = χ a; linear_combination add_self_two (s a)
      rw [k, k, k, hχ]
  · simp only [forall_isAut_iff]; exact card_signs g
  · simp only [forall_isAut_iff]; exact card_lifts
  · rw [← hcard h2]
    refine Nat.card_eq_of_bijective (fun φ => (⟨Equiv.ofBijective φ.1 φ.2.1.1,
      (hall h2 φ.1).1 φ.2⟩ : signedGroup R)) ⟨fun φ ψ h => Subtype.ext ?_, fun φ =>
        ⟨⟨φ.1, (hall h2 φ.1).2 φ.2⟩, Subtype.ext (Equiv.ext fun _ => rfl)⟩⟩
    exact congrArg (fun φ : signedGroup R => ⇑(φ : Equiv.Perm (Octonion8 R))) h
  · obtain ⟨g, s, hs, h, hg⟩ := exists_eq_octLift h2 hφ hρ
    exact ⟨g, s, (forall_isAut_iff g s).2 hs, h, hg⟩
  · obtain ⟨s, hs⟩ := exists_isSign g
    exact ⟨ofSign R g s hs, toSymm_ofSign h2 g s hs⟩
  · rw [Nat.card_eq_fintype_card, Fintype.card_subtype]; exact card_lines_off p hp
  · obtain ⟨g, h1, h2⟩ := stab_transitive p b b' hp hb hb' h h'
    exact ⟨g, h1, h2, by rw [map_add, h1, h2]⟩

end QOU.EightfoldWay.FanoOctonionLift
