"""Ground-state term symbols Z = 1..36 from Madelung filling + Hund's rules by exact microstate enumeration,
scored against the NIST neutral-atom ground levels (fetched after the preregistration was pushed).
Preregistered: docs/audits/diatomic/2026-12-19-ground-state-terms-preregistration.md. Scope (a), bean qou-zf2b."""
import csv, itertools, json, re, sys
from fractions import Fraction as Fr

ORDER = [("1s", 0, 2), ("2s", 0, 2), ("2p", 1, 6), ("3s", 0, 2), ("3p", 1, 6), ("4s", 0, 2), ("3d", 2, 10), ("4p", 1, 6)]
LET = "SPDFGH"

def config(Z):
    out, left = [], Z
    for name, l, cap in ORDER:
        k = min(cap, left); out.append((name, l, k)); left -= k
        if not left: break
    return out

def hund(l, k):
    """Ground (S, L) of l^k by maximising S then L over microstates; J by the shell-filling rule."""
    if k == 0: return Fr(0), 0, Fr(0)
    orbs = [(m, s) for m in range(-l, l + 1) for s in (Fr(1, 2), Fr(-1, 2))]
    best = None
    for occ in itertools.combinations(range(len(orbs)), k):
        MS = sum(orbs[i][1] for i in occ); ML = sum(orbs[i][0] for i in occ)
        if MS < 0: continue
        key = (MS, ML)
        if best is None or key > best: best = key   # max M_S, then max M_L with that M_S
    S, L = best
    # NOTE: max M_L among states of maximal M_S equals L of the Hund term (S fixed by max M_S)
    if 2 * l + 1 and k <= 2 * l + 1: pass
    J = abs(L - S) if k <= (2 * (2 * l + 1)) // 2 else L + S
    return S, L, J

def term(Z):
    S, L, J = Fr(0), 0, Fr(0)
    cfg = config(Z)
    open_ = [(n, l, k) for n, l, k in cfg if 0 < k < 2 * (2 * l + 1)]
    # closed subshells contribute nothing; with at most one open subshell here, except 4s/3d both partial never occurs by Madelung
    assert len(open_) <= 1, (Z, open_)
    if open_:
        n, l, k = open_[0]; S, L, J = hund(l, k)
    return int(2 * S + 1), L, J, cfg

rows = list(csv.reader(open("computations/data/nist-ground-levels/neutral-ground-levels.tsv"), delimiter="\t"))
nist = {}
for r in rows[1:]:
    if len(r) > 8 and r[2].strip('"') == "0" and r[0].strip('"').isdigit():
        z = int(r[0].strip('"'))
        if z <= 36: nist[z] = r[7].strip('"')
res, bad = [], []
for Z in range(1, 37):
    m, L, J, cfg = term(Z)
    pred = f"{m}{LET[L]}"; predJ = str(J)
    lv = nist[Z]; mm = re.match(r"(\d)([A-Z])\*?(\d+(?:/2)?)?", lv)
    nterm = f"{mm.group(1)}{mm.group(2)}"; nJ = mm.group(3)
    okT = pred == nterm
    okJ = (nJ is None) or (str(Fr(nJ)) == predJ)
    res.append({"Z": Z, "config": "".join(f"{n}{k}" for n, _, k in cfg), "pred": f"{pred}{predJ}", "nist": lv, "term_match": okT, "J_match": okJ})
    if not (okT and okJ): bad.append(Z)
print("match", 36 - len(bad), "of 36; misses Z =", bad)
for r in res:
    if not (r["term_match"] and r["J_match"]): print(r)
json.dump({"matches": 36 - len(bad), "misses": bad, "rows": res}, open(sys.argv[1], "w"), indent=1)
