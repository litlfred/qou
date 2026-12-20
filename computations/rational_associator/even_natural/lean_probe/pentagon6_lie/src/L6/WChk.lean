import L6.Words
open QOU.BraidsAndKnots.RationalAssociator.U4NF QOU.BraidsAndKnots.RationalAssociator.Natural
set_option maxRecDepth 100000
namespace L6
theorem w2_check : normS (toP (wS numDeg2)) = normS (toP (wL B2T)) := by decide +kernel
theorem w4_check : normS (toP (wS numDeg4)) =
    normS (toP (wL B4T ++ wscale 5 (wmul (wL B2T) (wL B2T)))) := by decide +kernel
theorem w6_check : normS (toP (wscale 2 (wS numDeg6))) =
    normS (toP (wL B6T ++ wscale 21 (wmul (wL B2T) (wL B4T)) ++ wscale 21 (wmul (wL B4T) (wL B2T)) ++
      wscale 70 (wmul (wmul (wL B2T) (wL B2T)) (wL B2T)))) := by decide +kernel

end L6
