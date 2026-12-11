import P6.L_F0_2
import P6.Defs
open QOU.BraidsAndKnots.RationalAssociator.U4NF P6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace P6
theorem pin0_2 : norm (evalPoly 7 (subs 0).1 (subs 0).2 (chunk 10 2 Lall)) = decP F0_2 := by decide +kernel
end P6
