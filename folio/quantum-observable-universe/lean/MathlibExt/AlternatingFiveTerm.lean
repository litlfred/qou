import Mathlib.Algebra.Group.Hom.Basic
import Mathlib.Algebra.Module.Basic
import Mathlib.LinearAlgebra.ExteriorPower.Basic
import Mathlib.Tactic.Abel

/-!
# Alternating biadditive forms and the five-term relation

* `AddMonoidHom.alternating_fiveTerm`: the five-term relation in logarithmic coordinates holds for
  every alternating biadditive form.
* `exteriorPower.wedge`: the form `u ∧ v` on an abelian group, with values in its second exterior power
  over the integers.
-/

set_option autoImplicit false

namespace AddMonoidHom

variable {V A : Type*} [AddCommGroup V] [AddCommGroup A]

/-- An alternating form is antisymmetric. -/
theorem alternating_add_swap (B : V →+ V →+ A) (hB : ∀ v, B v v = 0) (u v : V) :
    B u v + B v u = 0 := by
  have := hB (u + v)
  simpa only [map_add, add_apply, hB, zero_add, add_zero, add_comm] using this

/-- **The five-term relation** for an alternating form. The five relations between the coordinates
`aᵢ`, `bᵢ` are the linear relations between the logarithms of `x`, `y`, `y/x`, `(1−x⁻¹)/(1−y⁻¹)`,
`(1−x)/(1−y)` and of their complements. -/
theorem alternating_fiveTerm (B : V →+ V →+ A) (hB : ∀ v, B v v = 0) {a b : Fin 5 → V}
    (h2 : a 2 = a 1 - a 0) (h3 : a 3 = a 1 - a 0 + b 1 - b 0) (h3' : b 3 = b 2 - b 1)
    (h4 : a 4 = b 1 - b 0) (h4' : b 4 = b 2 - b 1 - a 0) :
    ∑ i : Fin 5, (-1 : ℤ) ^ (i : ℕ) • B (a i) (b i) = 0 := by
  have e0 := B.alternating_add_swap hB (a 0) (b 0)
  have e1 := B.alternating_add_swap hB (a 0) (b 1)
  rw [Fin.sum_univ_five, h2, h3, h3', h4, h4']
  simp only [map_add, map_sub, add_apply, sub_apply, hB]
  refine Eq.trans ?_ ((congrArg₂ (· - ·) e0 e1).trans (sub_zero 0))
  simp only [Fin.val_zero, Fin.val_one, Fin.val_two, pow_zero, one_smul]
  norm_num [show ((3 : Fin 5) : ℕ) = 3 from rfl, show ((4 : Fin 5) : ℕ) = 4 from rfl]
  abel

end AddMonoidHom

namespace exteriorPower

variable {V : Type*} [AddCommGroup V]

/-- **The form `u ∧ v`**, with values in the second exterior power over the integers. -/
noncomputable def wedge : V →+ V →+ ⋀[ℤ]^2 V :=
  AddMonoidHom.mk' (fun u => AddMonoidHom.mk' (fun v => ιMulti ℤ 2 ![u, v]) fun v v' => by
    have := (ιMulti ℤ 2 (M := V)).map_update_add ![u, 0] 1 v v'
    have e : ∀ w, Function.update ![u, 0] 1 w = ![u, w] := fun w => by
      funext i
      fin_cases i <;> rfl
    rwa [e, e, e] at this) fun u u' => by
    ext1 v
    have := (ιMulti ℤ 2 (M := V)).map_update_add ![0, v] 0 u u'
    have e : ∀ w, Function.update ![0, v] 0 w = ![w, v] := fun w => by
      funext i
      fin_cases i <;> rfl
    rwa [e, e, e] at this

theorem wedge_apply (u v : V) : wedge u v = ιMulti ℤ 2 ![u, v] := rfl

theorem wedge_self (v : V) : wedge v v = 0 :=
  (ιMulti ℤ 2 (M := V)).map_eq_zero_of_eq ![v, v] (i := 0) (j := 1) rfl (by decide)

end exteriorPower
