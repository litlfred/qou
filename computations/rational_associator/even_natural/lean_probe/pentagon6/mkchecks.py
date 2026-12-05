import os
hdr=lambda imps: "".join(f"import P6.L_{m}\n" for m in imps)+"import P6.Defs\nopen QOU.BraidsAndKnots.RationalAssociator.U4NF P6\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\nnamespace P6\n"
checks={}
for i in range(5):
    for k in range(8):
        checks[f"Pin{i}_{k}"]=([f"F{i}_{k}"],f"theorem pin{i}_{k} : norm (evalPoly 7 (subs {i}).1 (subs {i}).2 (chunk 10 {k} Lall)) = decP F{i}_{k} := by decide +kernel")
    Fs=[f"F{i}_{k}" for k in range(8)]
    checks[f"Col{i}"]=(Fs+[f"E{i}e"],f"theorem col{i} : norm (decP ({' ++ '.join(Fs)})) = decP E{i}e := by decide +kernel")
checks["M34"]=(["E2e","E3e","E34e"],"theorem m34 : mulN 7 (decP E2e) (decP E3e) = decP E34e := by decide +kernel")
for j in range(28):
    checks[f"MQ{j}"]=(["E0e","E1e",f"Q{j}e"],f"theorem mq{j} : mulN 7 (decP (chunk 30 {j} E0e)) (decP E1e) = decP Q{j}e := by decide +kernel")
checks["M345"]=(["E34e","E4e","R345e"],"theorem m345 : mulN 7 (decP E34e) (decP E4e) = decP R345e := by decide +kernel")
Qs=[f"Q{j}e" for j in range(28)]
checks["Fin"]=(Qs+["R345e"],f"theorem fin : norm (scaleP 2903040 (decP ({' ++ '.join(Qs)})) ++ negP (decP R345e)) = [] := by decide +kernel")
for n,(imps,stmt) in checks.items():
    open(f"src/P6/C_{n}.lean","w").write(hdr(imps)+stmt+"\nend P6\n")
open("checks.txt","w").write("\n".join(checks))
