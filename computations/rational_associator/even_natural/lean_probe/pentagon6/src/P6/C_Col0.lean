import P6.L_F0_0
import P6.L_F0_1
import P6.L_F0_2
import P6.L_F0_3
import P6.L_F0_4
import P6.L_F0_5
import P6.L_F0_6
import P6.L_F0_7
import P6.L_E0e
import P6.Defs
open QOU.BraidsAndKnots.RationalAssociator.U4NF P6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace P6
theorem col0 : norm (decP (F0_0 ++ F0_1 ++ F0_2 ++ F0_3 ++ F0_4 ++ F0_5 ++ F0_6 ++ F0_7)) = decP E0e := by decide +kernel
end P6
