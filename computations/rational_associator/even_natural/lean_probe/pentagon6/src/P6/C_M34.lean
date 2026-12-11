import P6.L_E2e
import P6.L_E3e
import P6.L_E34e
import P6.Defs
open QOU.BraidsAndKnots.RationalAssociator.U4NF P6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace P6
theorem m34 : mulN 7 (decP E2e) (decP E3e) = decP E34e := by decide +kernel
end P6
