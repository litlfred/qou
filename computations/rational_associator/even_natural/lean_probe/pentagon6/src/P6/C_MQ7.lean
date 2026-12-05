import P6.L_E0e
import P6.L_E1e
import P6.L_Q7e
import P6.Defs
open QOU.BraidsAndKnots.RationalAssociator.U4NF P6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace P6
theorem mq7 : mulN 7 (decP (chunk 30 7 E0e)) (decP E1e) = decP Q7e := by decide +kernel
end P6
