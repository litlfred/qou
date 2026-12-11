import P6.L_E34e
import P6.L_E4e
import P6.L_R345e
import P6.Defs
open QOU.BraidsAndKnots.RationalAssociator.U4NF P6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace P6
theorem m345 : mulN 7 (decP E34e) (decP E4e) = decP R345e := by decide +kernel
end P6
