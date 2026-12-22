import QOU.BringsSurface.BringTripleSelection
import QOU.BringsSurface.S5CharacterDerivation

/-!
# The triple character sums of `S₅` (`prop:bring-spectral-sunset-selection`)

Bean `qou-vyjx`. The multiplicity `N(a, b, c)` is a sum over the seven classes with their sizes.
Here it is identified with the sum over the `120` permutations, which is the form in which the
trace of an average over the group appears.

* `sum_class_function`: a sum over the `120` permutations of a function of the class is the
  class-size-weighted sum over the seven classes.
* `sum_triple_character`: `Σ_g χ_a(g) χ_b(g) χ_c(g) = 120 N(a, b, c)`.
-/

namespace QOU.Core.BringSunsetCharacter

open Equiv QOU.Brings.S5Char QOU.Brings.HarmonicTypes QOU.Brings.S5CharacterDerivation
  QOU.Brings.TripleSelection

/-- The classes, counted by the class function `classOf`. -/
theorem card_class : ∀ i : Fin 7,
    ((Finset.univ.filter fun g : Perm (Fin 5) => classOf g = i).card : ℤ) = classSize i := by
  decide +kernel

/-- **Sum over the group = weighted sum over the classes.** -/
theorem sum_class_function (f : Fin 7 → ℤ) :
    ∑ g : Perm (Fin 5), f (classOf g) = ∑ i : Fin 7, classSize i * f i := by
  rw [← Finset.sum_fiberwise (s := Finset.univ) (g := classOf)]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Finset.sum_congr rfl (g := fun _ => f i) fun g hg => by rw [(Finset.mem_filter.1 hg).2],
    Finset.sum_const, nsmul_eq_mul, card_class]

/-- **`Σ_g χ_a χ_b χ_c = 120 N(a, b, c)`.** -/
theorem sum_triple_character (a b c : Fin 7) :
    ∑ g : Perm (Fin 5), irr a (classOf g) * (irr b (classOf g) * irr c (classOf g)) =
      120 * tripleMult a b c := by
  rw [sum_class_function fun i => irr a i * (irr b i * irr c i), tripleMult,
    Int.mul_ediv_cancel' (tripleSum_divisible a b c)]
  simp only [tripleSum, QOU.Brings.S5Char.inner, Fin.sum_univ_seven]
  ring

end QOU.Core.BringSunsetCharacter
