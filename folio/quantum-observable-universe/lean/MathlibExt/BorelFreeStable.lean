import MathlibExt.BlockHomology
import MathlibExt.BorelFreeHomology

/-!
# The rational homology of `GL(R)` is free on its primitive classes

For every ring `R` (`KTheory.isFreeHomology_stableGL`). The bialgebra structure is that of
`KTheory.BlockGroup.product`, from the block sum of matrices.
-/

namespace KTheory

theorem isFreeHomology_stableGL (R : Type) [Ring R] : IsFreeHomology (stableGL R) :=
  let B := stableBlocks R
  IsFreeHomology.of_bialgebra (B.product ℚ).isGradedCocommBialgebra (B.grading_zero_le ℚ)
    (B.mul_comm_sign ℚ) (B.gradingEquiv ℚ) fun n _ x => B.mem_primitive_iff ℚ n x

end KTheory
