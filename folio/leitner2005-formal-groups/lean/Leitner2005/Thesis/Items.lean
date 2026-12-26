import Batteries.Tactic.Alias
import Leitner2005.Algebra.Lie.SkewedPoisson
import Leitner2005.RingTheory.FormalGroup.CartierDuality
import Leitner2005.RingTheory.FormalGroup.DistPowCoeff
import Leitner2005.RingTheory.FormalGroup.DualNumberLaws
import Leitner2005.RingTheory.GroebnerShirshov.BuchbergerCriterion
import Leitner2005.RingTheory.GroebnerShirshov.LiePBW
import Leitner2005.RingTheory.GroebnerShirshov.PBW

/-!
# Thesis items as names

The numbered results of F. C. Leitner's 2005 thesis that are proved by the general files of this
package, under names that carry the thesis numbering. Each is an `alias` of the general
statement; the folio's blocks point at these names.

| Thesis item | Alias | General statement |
|---|---|---|
| Prop. 2.2.3 | `prop_2_2_3_left`, `prop_2_2_3_right` | `PoissonAlgebra.skewedBracket_mul_left`, `_mul_right` |
| Lemma 2.2.4 | `lem_2_2_4` | `PoissonAlgebra.skewedBracket_cohomologous` |
| Prop. 3.2.1 | `prop_3_2_1` | `GroebnerShirshov.PBW.prop_3_2_1` |
| Prop. 3.2.1 ("if", finite basis) | `prop_3_2_1_of_jacobi` | `GroebnerShirshov.lie_isGrobnerShirshovBasis` |
| Cor. 3.2.2 | `cor_3_2_2` | `GroebnerShirshov.PBW.cor_3_2_2` |
| Cor. 3.2.2 (finite basis) | `cor_3_2_2_pbw`, `lie_normalForm_iff_sorted` | `GroebnerShirshov.lie_normalFormBasis_sorted`, `GroebnerShirshov.lie_normalForm_iff_sorted` |
| Rmk. 5.1.1.3 (E5.1) | `coeff_mul_factorial_pow`, `coeff_zero`, `coeff_cast_eq_zero` | `FormalGroup.distPowCoeff_*` |
| Ch. 7 (E7.4) | `padicValNat_coeff` | `FormalGroup.padicValNat_distPowCoeff` |
| Ch. 7 examples | `Concluding.F_assoc`, `F'_assoc`, `F'_eq_F_swap`, `H_assoc`, `H_iso_additive` | `FormalGroup.DualNumber.*` |

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005.
-/

namespace Leitner2005.Thesis

alias prop_2_2_3_left := PoissonAlgebra.skewedBracket_mul_left
alias prop_2_2_3_right := PoissonAlgebra.skewedBracket_mul_right
alias prop_2_2_3 := PoissonAlgebra.skewedBracket_biderivation
alias lem_2_2_4 := PoissonAlgebra.skewedBracket_cohomologous
alias thm_3_1_3_buchberger := GroebnerShirshov.buchberger_criterion_unital
alias prop_3_1_6_gs_criterion := GroebnerShirshov.isGroebnerBasis_iff_LM_divides_unital
alias prop_3_2_1 := GroebnerShirshov.PBW.prop_3_2_1
alias cor_3_2_2 := GroebnerShirshov.PBW.cor_3_2_2
alias prop_3_2_1_of_jacobi := GroebnerShirshov.lie_isGrobnerShirshovBasis
alias lie_normalForm_iff_sorted := GroebnerShirshov.lie_normalForm_iff_sorted
alias cor_3_2_2_pbw := GroebnerShirshov.lie_normalFormBasis_sorted
alias prop_4_2_7_cartier_duality := FormalGroup.CartierDuality.cartierDualityEquivalence
alias coeff_mul_factorial_pow := FormalGroup.distPowCoeff_mul_factorial_pow
alias coeff_zero := FormalGroup.distPowCoeff_zero
alias coeff_cast_eq_zero := FormalGroup.distPowCoeff_cast_eq_zero
alias padicValNat_coeff := FormalGroup.padicValNat_distPowCoeff

namespace Concluding

alias F_assoc := FormalGroup.DualNumber.F_assoc
alias F'_assoc := FormalGroup.DualNumber.F'_assoc
alias F'_eq_F_swap := FormalGroup.DualNumber.F'_eq_F_swap
alias H_assoc := FormalGroup.DualNumber.H_assoc
alias H_iso_additive := FormalGroup.DualNumber.H_iso_additive

end Concluding

end Leitner2005.Thesis
