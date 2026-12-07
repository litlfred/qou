import QOU.Transcendental.MassTheory.CatalanClausenBridge.CosNatMulPiPrime

/-!
# `CatalanClausenBridge`, step 2 of 3: `summable_catalan_summand`

Split from `QOU.Transcendental.MassTheory.CatalanClausenBridge` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CatalanClausenBridge.lean`.

Archimedean step: T2 summable_catalan_summand
-/

open Real QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky
open _root_.ClausenFunctionMathlibFiller
namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.DilogReflection _root_.ConstantOffOnePoint
open _root_.ClausenFunctionMathlibFiller

-- summability of the Catalan summand, as its own step
theorem summable_catalan_summand :
    Summable (fun k : Nat => (-1 : Real)^k / (2*(k : Real)+1)^2) := by
  have hbase : Summable (fun n : Nat => 1 / ((n + 1 : Nat) : Real) ^ 2) :=
    (summable_nat_add_iff 1).mpr (Real.summable_one_div_nat_pow.mpr one_lt_two)
  refine Summable.of_abs ?_
  refine Summable.of_nonneg_of_le (fun k => abs_nonneg _) (fun k => ?_) hbase
  have hk : (0 : Real) <= (k : Real) := k.cast_nonneg
  have hpos : (0 : Real) < ((k : Real) + 1)^2 := by positivity
  have h1 : |(-1 : Real)^k / (2*(k : Real)+1)^2| = 1 / (2*(k : Real)+1)^2 := by
    rw [abs_div, abs_pow, abs_neg, abs_one, one_pow,
        abs_of_nonneg (by positivity : (0:Real) <= (2*(k : Real)+1)^2)]
  rw [h1]
  have h2 : (1 : Real) / (((k : Nat) + 1 : Nat) : Real)^2 = 1 / ((k : Real)+1)^2 := by
    push_cast; ring
  rw [h2]
  apply one_div_le_one_div_of_le hpos
  nlinarith [hk]

end QOU.Archimedean
