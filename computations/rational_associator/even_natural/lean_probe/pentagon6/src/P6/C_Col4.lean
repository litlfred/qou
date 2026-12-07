import P6.L_F4_0
import P6.L_F4_1
import P6.L_F4_2
import P6.L_F4_3
import P6.L_F4_4
import P6.L_F4_5
import P6.L_F4_6
import P6.L_F4_7
import P6.L_E4e
import P6.Defs
open QOU.BraidsAndKnots.RationalAssociator.U4NF P6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace P6
theorem col4 : norm (decP (F4_0 ++ F4_1 ++ F4_2 ++ F4_3 ++ F4_4 ++ F4_5 ++ F4_6 ++ F4_7)) = decP E4e := by decide +kernel
end P6
