import P6.L_F4_2
import P6.Defs
open QOU.BraidsAndKnots.RationalAssociator.U4NF P6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace P6
theorem pin4_2 : norm (evalPoly 7 (subs 4).1 (subs 4).2 (chunk 10 2 Lall)) = decP F4_2 := by decide +kernel
end P6
