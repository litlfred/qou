import QOU.BraidsAndKnots.RationalAssociator.U4NormalFormProduct
open QOU.BraidsAndKnots.RationalAssociator.U4NF
def gSum : Poly := [(([0],[]),1), (([1],[]),1), (([2],[]),1), (([],[0]),1), (([],[1]),1), (([],[2]),1)]
def p3 : Poly := mulP (mulP gSum gSum) gSum
def q3 : Poly := mulP gSum (mulP gSum gSum)
set_option maxRecDepth 100000 in
theorem t3 : collect (p3 ++ negP q3) = [] := by decide +kernel
def p4 : Poly := mulP p3 gSum
def q4 : Poly := mulP gSum q3
set_option maxRecDepth 100000 in
theorem t4 : collect (p4 ++ negP q4) = [] := by decide +kernel
