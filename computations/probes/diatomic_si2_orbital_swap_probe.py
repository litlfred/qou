#!/usr/bin/env python3
"""Si2 orbital-swap test, preregistered in docs/audits/diatomic/2026-12-19-si2-orbital-swap-preregistration.md.
Order II for pbar>=t or for O,F,Ne; else order I. Hund-1 fill; compare to NIST multiplicities (zf1d witness)."""
import json
mols = [("Li2",2,1,2),("Be2",4,1,2),("B2",6,2,2),("C2",8,2,2),("N2",10,2,2),("O2",12,2,2),("F2",14,2,2),("Ne2",16,2,2),
        ("Na2",2,3,3),("Mg2",4,3,3),("Al2",6,3,3),("Si2",8,3,3),("P2",10,3,3),("S2",12,3,3),("Cl2",14,3,3),("Ar2",16,3,3)]
# (name, valence electrons, pbar(=period of atom, homonuclear), period)
I  = [("sg",2),("su",2),("pu",4),("sg'",2),("pg",4),("su'",2)]
II = [("sg",2),("su",2),("sg'",2),("pu",4),("pg",4),("su'",2)]
orderII_atoms = {"O2","F2","Ne2","S2","Cl2","Ar2"}
tgt = {r["molecule"]: r["nist_2S1"] for r in json.load(open("computations/data/zf1d-targets.json"))["rows"]}
def mult(n, order):
    for _, cap in order:
        k = min(n, cap)
        n -= k
        if k and k < cap:
            g = cap // 2
            return min(k, 2*g - k) + 1
        if n == 0: return 1
    return 1
for t in (2,3,4):
    hit = 0; miss = []; rows = []
    for name, ne, pb, per in mols:
        o = II if (pb >= t or name in orderII_atoms) else I
        m = mult(ne, o); ok = m == tgt[name]; hit += ok
        if not ok: miss.append(name)
    print(f"t={t}: {hit}/16 match; misses {miss}")
