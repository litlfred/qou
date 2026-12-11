import P6.L_Q0e
import P6.L_Q1e
import P6.L_Q2e
import P6.L_Q3e
import P6.L_Q4e
import P6.L_Q5e
import P6.L_Q6e
import P6.L_Q7e
import P6.L_Q8e
import P6.L_Q9e
import P6.L_Q10e
import P6.L_Q11e
import P6.L_Q12e
import P6.L_Q13e
import P6.L_Q14e
import P6.L_Q15e
import P6.L_Q16e
import P6.L_Q17e
import P6.L_Q18e
import P6.L_Q19e
import P6.L_Q20e
import P6.L_Q21e
import P6.L_Q22e
import P6.L_Q23e
import P6.L_Q24e
import P6.L_Q25e
import P6.L_Q26e
import P6.L_Q27e
import P6.L_R345e
import P6.Defs
open QOU.BraidsAndKnots.RationalAssociator.U4NF P6
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace P6
theorem fin : norm (scaleP 2903040 (decP (Q0e ++ Q1e ++ Q2e ++ Q3e ++ Q4e ++ Q5e ++ Q6e ++ Q7e ++ Q8e ++ Q9e ++ Q10e ++ Q11e ++ Q12e ++ Q13e ++ Q14e ++ Q15e ++ Q16e ++ Q17e ++ Q18e ++ Q19e ++ Q20e ++ Q21e ++ Q22e ++ Q23e ++ Q24e ++ Q25e ++ Q26e ++ Q27e)) ++ negP (decP R345e)) = [] := by decide +kernel
end P6
