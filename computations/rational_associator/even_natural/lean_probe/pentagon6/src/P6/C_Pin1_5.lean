import P6.L_F1_5
import P6.Defs
open QOU.BraidsAndKnots.RationalAssociator.U4NF P6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace P6
theorem pin1_5 : norm (evalPoly 7 (subs 1).1 (subs 1).2 (chunk 10 5 Lall)) = decP F1_5 := by decide +kernel
end P6
