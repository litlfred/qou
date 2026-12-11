import re
import math
csz=[2,3,10,2,10]; NL=77; NE0=837; QS=6
NQ=math.ceil(NE0/QS)
hdr=lambda imps: "".join(f"import P6.L_{m}\n" for m in imps)+"import P6.Defs\nopen QOU.BraidsAndKnots.RationalAssociator.U4NF P6\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\nnamespace P6\n"
checks={}
for i in range(5):
    K=math.ceil(NL/csz[i])
    for k in range(K):
        checks[f"Pin{i}_{k}"]=([f"F{i}_{k}"],f"theorem pin{i}_{k} : norm (evalPoly 7 (subs {i}).1 (subs {i}).2 (chunk {csz[i]} {k} Lall)) = decP F{i}_{k} := by decide +kernel")
    Fs=[f"F{i}_{k}" for k in range(K)]
    checks[f"Col{i}"]=(Fs+[f"E{i}e"],f"theorem col{i} : norm (decP ({' ++ '.join(Fs)})) = decP E{i}e := by decide +kernel")
checks["M34"]=(["E2e","E3e","E34e"],"theorem m34 : mulN 7 (decP E2e) (decP E3e) = decP E34e := by decide +kernel")
for j in range(NQ):
    checks[f"MQ{j}"]=(["E0e","E1e",f"Q{j}e"],f"theorem mq{j} : mulN 7 (decP (chunk {QS} {j} E0e)) (decP E1e) = decP Q{j}e := by decide +kernel")
checks["M345"]=(["E34e","E4e","R345e"],"theorem m345 : mulN 7 (decP E34e) (decP E4e) = decP R345e := by decide +kernel")
Qs=[f"Q{j}e" for j in range(NQ)]
checks["Fin"]=(Qs+["R345e"],f"theorem fin : norm (scaleP 2903040 (decP ({' ++ '.join(Qs)})) ++ negP (decP R345e)) = [] := by decide +kernel")
for n,(imps,stmt) in checks.items():
    open(f"src/P6/C_{n}.lean","w").write(hdr(imps)+stmt+"\nend P6\n")
open("checks.txt","w").write("\n".join(checks))
# assembly
A=open("src/P6/Assemble.lean").read()
pre=A.split("include hc in\ntheorem phi_eq")[0]
post="/-- The value of"+A.split("/-- The value of")[1]
pre=re.sub(r"(import P6\.C_\w+\n)+","".join(f"import P6.C_{c}\n" for c in checks),pre) if False else "".join(f"import P6.C_{c}\n" for c in checks)+"import Mathlib.Tactic\n"+pre.split("import Mathlib.Tactic\n")[1]
phis=""
for i in range(5):
    K=math.ceil(NL/csz[i]); cs=csz[i]
    rw=", ".join(f"← ev_norm hc (evalPoly 7 (subs {i}).1 (subs {i}).2 (chunk {cs} {k} Lall)), pin{i}_{k}" for k in range(K))
    phis+=f'''include hc in
theorem phi{i}_eq : ev A T (evalPoly 7 (subs {i}).1 (subs {i}).2 Lall) = ev A T (decP E{i}e) := by
  have hl : Lall.length ≤ {cs} * {K} := Nat.le_of_ble_eq_true (by decide +kernel)
  rw [sum_chunks (fun L => ev A T (evalPoly 7 (subs {i}).1 (subs {i}).2 L)) (by simp [evalPoly, ev])
    (fun a b => by simp only [evalPoly_append, ev_append]) {cs} {K} Lall hl]
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add]
  rw [{rw}, ← col{i}, ev_norm hc]
  simp only [ev_decP_append]

'''
post=re.sub(r"  have h0 :.*?col4\n", "".join(f"  have h{i} : Φv (A := A) (T := T) {i} = ev A T (decP E{i}e) := phi{i}_eq hc\n" for i in range(5)), post, flags=re.S)
post=post.replace("E0e.length ≤ 30 * 28","E0e.length ≤ %d * %d"%(QS,NQ)).replace("\n    30 28 E0e hl","\n    %d %d E0e hl"%(QS,NQ))
post=re.sub(r"rw \[mq0.*?mq27\]", "rw ["+", ".join(f"mq{j}" for j in range(NQ))+"]", post, flags=re.S)
open("src/P6/Assemble.lean","w").write(pre+phis+post)
open("mkchecks.py.done","w").write("ok")
