import P6.L_F2_0
import P6.L_F2_1
import P6.L_F2_2
import P6.L_F2_3
import P6.L_F2_4
import P6.L_F2_5
import P6.L_F2_6
import P6.L_F2_7
import P6.L_E2e
import P6.Defs
open QOU.BraidsAndKnots.RationalAssociator.U4NF P6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace P6
theorem col2 : norm (decP (F2_0 ++ F2_1 ++ F2_2 ++ F2_3 ++ F2_4 ++ F2_5 ++ F2_6 ++ F2_7)) = decP E2e := by decide +kernel
end P6
