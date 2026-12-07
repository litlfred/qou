import P6.L_F3_5
import P6.Defs
open QOU.BraidsAndKnots.RationalAssociator.U4NF P6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace P6
theorem pin3_5 : norm (evalPoly 7 (subs 3).1 (subs 3).2 (chunk 10 5 Lall)) = decP F3_5 := by decide +kernel
end P6
