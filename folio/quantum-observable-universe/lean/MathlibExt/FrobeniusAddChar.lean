import Mathlib.FieldTheory.Finite.Trace
import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar

/-!
# A primitive additive character fixed by Frobenius

`ψ(x) = e(Tr(x)/p)`, with `Tr : F → ZMod p` the trace, is a primitive additive character of the
finite field `F` with `ψ(x^p) = ψ(x)` (`exists_isPrimitive_frob`): the trace is nondegenerate and
invariant under Frobenius.
-/

set_option autoImplicit false
open Finset

namespace FrobeniusAddChar

variable (F : Type*) [inst : CommRing F] [IsDomain F] [Fintype F]

omit [Fintype F] in
theorem exists_field' [Finite F] : ∃ f : Field F, f.toCommRing = inst :=
  ⟨(Finite.isField_of_domain F).toField, rfl⟩

/-- The trace to the prime field is invariant under Frobenius. -/
theorem trace_pow_ringChar [Algebra (ZMod (ringChar F)) F] (x : F) :
    Algebra.trace (ZMod (ringChar F)) F (x ^ ringChar F) = Algebra.trace (ZMod (ringChar F)) F x := by
  obtain ⟨_, rfl⟩ := exists_field' F
  haveI : Fact (ringChar F).Prime := ⟨CharP.char_is_prime F _⟩
  apply (algebraMap (ZMod (ringChar F)) F).injective
  rw [FiniteField.algebraMap_trace_eq_sum_pow, FiniteField.algebraMap_trace_eq_sum_pow,
    Nat.card_zmod]
  have hcard : Fintype.card F = ringChar F ^ Module.finrank (ZMod (ringChar F)) F := by
    rw [Module.card_eq_pow_finrank (K := ZMod (ringChar F)) (V := F), ZMod.card]
  have hx : x ^ ringChar F ^ Module.finrank (ZMod (ringChar F)) F = x := by
    rw [← hcard, FiniteField.pow_card]
  have h1 : ∀ i, (x ^ ringChar F) ^ ringChar F ^ i = x ^ ringChar F ^ (i + 1) := fun i => by
    rw [← pow_mul, pow_succ']
  rw [sum_congr rfl fun i _ => h1 i]
  have h2 := sum_range_succ (fun i => x ^ ringChar F ^ i) (Module.finrank (ZMod (ringChar F)) F)
  have h3 := sum_range_succ' (fun i => x ^ ringChar F ^ i) (Module.finrank (ZMod (ringChar F)) F)
  rw [hx] at h2
  rw [pow_zero, pow_one] at h3
  exact add_right_cancel (h3.symm.trans h2)

/-- **A primitive additive character fixed by Frobenius.** -/
theorem exists_isPrimitive_frob :
    ∃ ψ : AddChar F ℂ, ψ.IsPrimitive ∧ ∀ x, ψ (x ^ ringChar F) = ψ x := by
  obtain ⟨_, rfl⟩ := exists_field' F
  set p := ringChar F
  haveI : Fact p.Prime := ⟨CharP.char_is_prime F p⟩
  letI : Algebra (ZMod p) F := ZMod.algebra F p
  let ψ : AddChar F ℂ :=
    (ZMod.stdAddChar (N := p)).compAddMonoidHom (Algebra.trace (ZMod p) F).toAddMonoidHom
  refine ⟨ψ, fun a ha h => ?_, fun x => ?_⟩
  · obtain ⟨b, hb⟩ := FiniteField.trace_to_zmod_nondegenerate F ha
    have h1 := DFunLike.congr_fun h b
    rw [AddChar.mulShift_apply, AddChar.one_apply] at h1
    refine hb (ZMod.injective_stdAddChar (h1.trans ?_))
    rw [AddChar.map_zero_eq_one]
  · show ZMod.stdAddChar (Algebra.trace (ZMod p) F (x ^ p)) =
      ZMod.stdAddChar (Algebra.trace (ZMod p) F x)
    rw [trace_pow_ringChar]

end FrobeniusAddChar
