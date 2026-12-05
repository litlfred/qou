import P6.L_F3_0
import P6.L_F3_1
import P6.L_F3_2
import P6.L_F3_3
import P6.L_F3_4
import P6.L_F3_5
import P6.L_F3_6
import P6.L_F3_7
import P6.L_E3e
import P6.Defs
open QOU.BraidsAndKnots.RationalAssociator.U4NF P6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace P6
theorem col3 : norm (decP (F3_0 ++ F3_1 ++ F3_2 ++ F3_3 ++ F3_4 ++ F3_5 ++ F3_6 ++ F3_7)) = decP E3e := by decide +kernel
end P6
