import HeckeTemperleyLieb.JonesKnotModEight
import QOU.BraidsAndKnots.HabiroResidueSumEquivalence.protonExample.archimedean_agreement

/-!
# Two ways to evaluate the Jones polynomial agree exactly

Content blocks:
[`conj:gs-archimedean-agreement-trace`](../../../../mass-habiro-plancherel/gs-archimedean-agreement-trace.md)
and [`conj:gs-archimedean-agreement-residue`](../../../../mass-habiro-plancherel/gs-archimedean-agreement-residue.md).

The conjecture compares two numbers for a closed braid `K`. The first is the value at `√q₀` of a
polynomial with integer coefficients that is computed once, with a formal variable. The second is
computed directly over the real numbers, at `q₀`. It asks that the two agree "to machine
precision".

For the Jones polynomial no tolerance is needed. The invariant is determined by its skein
relation, its value on the unknot and its behaviour under stabilisation, over every commutative
ring. Evaluation at `√q₀` is a ring homomorphism, so it carries the invariant over `ℤ[T;T⁻¹]` to
the invariant over `ℝ` (`IsJones.eq_eval`). Hence the class `archimedean_agreement` holds with
tolerance `0` (`jones_archimedean_agreement`).

The class itself does not define its two maps, and it leaves the tolerance free. For any two
numbers some tolerance makes it true (`exists_tolerance`). So the class for one braid is not a
statement until the tolerance is fixed.
-/

namespace QOU.BraidKnot.HabiroResidueSumEquivalence

open QOU.LinkCarrier LaurentPolynomial

-- Ref: [jones1987] (the skein relation determines the invariant)
/-- **The two evaluations agree exactly.** Let `V` be the Jones polynomial over `ℤ[T;T⁻¹]` and
`W` the Jones invariant over `ℝ` at the unit `s = √t`. On every closed braid the value of `V` at
`s` is `W`. -/
theorem jones_archimedean_agreement {V : BraidClosure → ℤ[T;T⁻¹]} (hV : IsJones sqrtT V)
    {s : ℝˣ} {W : BraidClosure → ℝ} (hW : IsJones s W) :
    archimedean_agreement BraidClosure
      (fun K => eval₂ (Int.castRingHom ℝ) s (V K)) W 0 where
  tolerance_nonneg := le_rfl
  agree K := by rw [hV.eq_eval hW K, sub_self, abs_zero]

/-- Both invariants exist, for every unit `s`. -/
theorem exists_jones_archimedean_agreement (s : ℝˣ) :
    ∃ (V : BraidClosure → ℤ[T;T⁻¹]) (W : BraidClosure → ℝ), IsJones sqrtT V ∧ IsJones s W ∧
      archimedean_agreement BraidClosure (fun K => eval₂ (Int.castRingHom ℝ) s (V K)) W 0 := by
  obtain ⟨V, hV⟩ := exists_isJones_laurent
  obtain ⟨W, hW, -⟩ := existsUnique_isJones s
  exact ⟨V, W, hV, hW, jones_archimedean_agreement hV hW⟩

/-- For any two numbers, some tolerance makes the class for one braid true. -/
theorem exists_tolerance (a b : ℝ) : ∃ ε, protonExample.archimedean_agreement a b ε :=
  ⟨|a - b|, abs_nonneg _, le_rfl⟩

end QOU.BraidKnot.HabiroResidueSumEquivalence
