import P6.L_F1_0
import P6.L_F1_1
import P6.L_F1_2
import P6.L_F1_3
import P6.L_F1_4
import P6.L_F1_5
import P6.L_F1_6
import P6.L_F1_7
import P6.L_E1e
import P6.Defs
open QOU.BraidsAndKnots.RationalAssociator.U4NF P6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace P6
theorem col1 : norm (decP (F1_0 ++ F1_1 ++ F1_2 ++ F1_3 ++ F1_4 ++ F1_5 ++ F1_6 ++ F1_7)) = decP E1e := by decide +kernel
end P6
