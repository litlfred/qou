import P6.L_E0e
import P6.L_E1e
import P6.L_Q26e
import P6.Defs
open QOU.BraidsAndKnots.RationalAssociator.U4NF P6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace P6
theorem mq26 : mulN 7 (decP (chunk 30 26 E0e)) (decP E1e) = decP Q26e := by decide +kernel
end P6
