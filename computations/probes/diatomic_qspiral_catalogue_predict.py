"""Preregistered predictions of the q-spiral step rule for NEW diatomics (issue 13793).
Prereg: docs/audits/diatomic/2026-12-12-qspiral-catalogue-preregistration.md. Predictions only; no data read.
r_e = a0 (|Q|/alpha)(1 + (pbar-1)/r), r^2 = q+1+1/q, pbar = mean period. Nothing fitted."""
import json, sys, os
import sympy as sp
# Named inputs, exact decimal strings (never float literals).
INPUTS = {
    # q0, the proton-pin cut (corpus Q0_PROTON_PIN, scripts/drain-literals-to-named-inputs.py)
    "q0": "1.1099785827513808075916690956107688798744991218736",
    # 1/alpha, CODATA 2018 137.035999084(21); value as preregistered
    "alpha_inv": "137.035999177",
    # Bohr radius in Angstrom, CODATA 2018 0.529177210903(80)
    "a0_A": "0.529177210903",
}
X = {k: sp.Rational(v) for k, v in INPUTS.items()}
q = X["q0"]; alpha = 1/X["alpha_inv"]; a0 = X["a0_A"]
r = sp.sqrt(q+1+1/q); base = a0*(q-1)**2/q/alpha      # exact: r a surd, base rational
PER = dict(H=1,Li=2,B=2,C=2,N=2,O=2,F=2,Na=3,Si=3,P=3,S=3,Cl=3,K=4,Se=4,Br=4,Te=5,I=5)
A_SET = {"H","C","N","O","F","P","S","Cl","Se","Br","Te","I"}
MOLS = ["HF","OH","NH","CH","BH","LiH","NaH","NaCl","CS","SiO","SO","PN","CN","C2","B2","BF","LiF","P2","S2","Si2","KCl","KBr","Se2","Te2","IBr","BrCl","ClF"]
import re
out = {}
for m in MOLS:
    atoms = re.findall(r"[A-Z][a-z]?\d?", m); es = []
    for a in atoms:
        e = re.match(r"[A-Z][a-z]?", a).group(0); n = int(a[len(e):] or 1); es += [e]*n
    assert len(es) == 2, m
    pb = sp.Rational(PER[es[0]]+PER[es[1]], 2)
    out[m] = dict(pbar=float(pb), pred_A=float(sp.N(base*(1+(pb-1)/r), 60)), stratum="A" if all(e in A_SET for e in es) else "B")
    print(m, out[m])
json.dump(out, open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "docs", "audits", "diatomic", "2026-12-12-qspiral-catalogue-predictions.json"), "w"), indent=1)
