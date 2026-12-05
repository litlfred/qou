import P6.L_F3_3
import P6.Defs
open QOU.BraidsAndKnots.RationalAssociator.U4NF P6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace P6
theorem pin3_3 : norm (evalPoly 7 (subs 3).1 (subs 3).2 (chunk 10 3 Lall)) = decP F3_3 := by decide +kernel
end P6
