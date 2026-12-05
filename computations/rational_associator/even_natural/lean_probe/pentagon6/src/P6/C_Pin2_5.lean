import P6.L_F2_5
import P6.Defs
open QOU.BraidsAndKnots.RationalAssociator.U4NF P6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace P6
theorem pin2_5 : norm (evalPoly 7 (subs 2).1 (subs 2).2 (chunk 10 5 Lall)) = decP F2_5 := by decide +kernel
end P6
