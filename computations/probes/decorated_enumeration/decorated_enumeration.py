"""Decorated finite enumeration at D = 4 against the 27 SM rows.

Preregistration: PREREGISTRATION.md in this directory (committed before this script ran).
Exact integer arithmetic only. Invariants counted by n0 = sum_w eps(w) m(rho - w rho)
on weight multisets of SU(2)_L x SU(2)_R (Lorentz) x SU(3) x SU(2), hypercharge 6Y summed to 0.
"""
from __future__ import annotations
import itertools, json, sys
from collections import Counter
from fractions import Fraction

# ---------- group data in the epsilon basis ----------
FACTORS = [("LL", 2), ("LR", 2), ("C", 3), ("W", 2)]

def eps_states(n, kind):
    I = [tuple(1 if j == i else 0 for j in range(n)) for i in range(n)]
    if kind == "1":
        return [tuple([0] * n)]
    if kind == "f":
        return I
    if kind == "fb":
        return [tuple(-x for x in v) for v in I]
    if kind == "adj":  # f x fb minus one zero weight
        out = [tuple(a - b for a, b in zip(u, v)) for u in I for v in I]
        out.remove(tuple([0] * n))
        return out
    if kind == "sym2":  # spin 1 of SU(2): weights e_i+e_j, i<=j
        return [tuple(a + b for a, b in zip(I[i], I[j])) for i in range(n) for j in range(i, n)]
    raise ValueError(kind)

def dynkin(v):
    return tuple(v[i] - v[i + 1] for i in range(len(v) - 1))

def perm_sign(p):
    s, p = 1, list(p)
    for i in range(len(p)):
        while p[i] != i:
            j = p[i]; p[i], p[j] = p[j], p[i]; s = -s
    return s

RHO = [tuple(range(n - 1, -1, -1)) for _, n in FACTORS]
WEYL = []
for ps in itertools.product(*[list(itertools.permutations(range(n))) for _, n in FACTORS]):
    sign, targ = 1, []
    for p, rho in zip(ps, RHO):
        sign *= perm_sign(p)
        wr = tuple(rho[p[i]] for i in range(len(rho)))
        targ.append(dynkin(tuple(a - b for a, b in zip(rho, wr))))
    WEYL.append((sign, tuple(targ)))

def n0(states):
    """states: list of (tuple of per-factor eps vectors, y6). Multiplicity of the trivial rep."""
    m = Counter((tuple(dynkin(v) for v in s), y) for s, y in states)
    return sum(sign * m.get((targ, 0), 0) for sign, targ in WEYL)

def tensor(a, b):
    return [(tuple(tuple(x + y for x, y in zip(u, v)) for u, v in zip(sa, sb)), ya + yb)
            for sa, ya in a for sb, yb in b]

def power(states, k, fermionic):
    """Sym^k (bosonic) or Lambda^k (fermionic) of a state list (states are distinct basis vectors)."""
    idx = range(len(states))
    combos = itertools.combinations(idx, k) if fermionic else itertools.combinations_with_replacement(idx, k)
    out = []
    for c in combos:
        s = [tuple([0] * n) for _, n in FACTORS]; y = 0
        for i in c:
            st, yy = states[i]
            s = [tuple(a + b for a, b in zip(u, v)) for u, v in zip(s, st)]; y += yy
        out.append((tuple(s), y))
    return out

def rep(LL="1", LR="1", C="1", W="1", y6=0):
    lists = [eps_states(2, LL), eps_states(2, LR), eps_states(3, C), eps_states(2, W)]
    return [(tuple(t), y6) for t in itertools.product(*lists)]

# ---------- premises P1-P3: decorated fields ----------
# P1: Lambda^even(colour + weak*), a colour strands, b weak strands, 6Y = 3b - 2a
MATTER = {}
for a in range(4):
    for b in range(3):
        if (a + b) % 2:
            continue
        colour = {0: "1", 1: "f", 2: "fb", 3: "1"}[a]   # Lambda^2 of 3 = 3bar, Lambda^3 = 1
        weak = {0: "1", 1: "f", 2: "1"}[b]              # weak* doublet ~ doublet for SU(2)
        MATTER[(a, b)] = (colour, weak, 3 * b - 2 * a)
NAMES = {(1, 1): "Q", (2, 0): "uc", (2, 2): "dc", (3, 1): "L", (0, 2): "ec", (0, 0): "nuc"}
BLOCKS = {}  # name -> (states, dim2, fermionic, conj_name, kind)
for ab, (c, w, y) in MATTER.items():
    nm = NAMES[ab]
    cb = {"1": "1", "f": "fb", "fb": "f"}[c]; wb = {"1": "1", "f": "fb"}[w]
    BLOCKS[nm] = (rep(LL="f", C=c, W=w, y6=y), 3, True, nm + "+", "psi")
    BLOCKS[nm + "+"] = (rep(LR="f", C=cb, W=wb, y6=-y), 3, True, nm, "psi")
# P3: one scalar doublet on one weak strand, 6Y = 3
BLOCKS["H"] = (rep(W="f", y6=3), 2, False, "H+", "H")
BLOCKS["H+"] = (rep(W="fb", y6=-3), 2, False, "H", "H")
import os
if os.environ.get("NH") == "2":  # relaxed P3: second doublet with the same labels (corpus row 28)
    BLOCKS["H2"] = (rep(W="f", y6=3), 2, False, "H2+", "H")
    BLOCKS["H2+"] = (rep(W="fb", y6=-3), 2, False, "H2", "H")
# P2: field strengths
for g, (C, W) in {"G": ("adj", "1"), "Wb": ("1", "adj"), "B": ("1", "1")}.items():
    BLOCKS["FL_" + g] = (rep(LL="sym2", C=C, W=W), 4, False, "FR_" + g, "F")
    BLOCKS["FR_" + g] = (rep(LR="sym2", C=C, W=W), 4, False, "FL_" + g, "F")
DVEC = rep(LL="f", LR="f")

def with_derivs(states, d):
    out = states
    for _ in range(d):
        out = tensor(out, DVEC)
    # derivatives on one field commute up to field strengths (higher order): symmetrise
    return out if d < 2 else None

def block_with_d(name, d):
    st = BLOCKS[name][0]
    if d == 0:
        return st
    dsym = power(DVEC, d, False)
    return tensor(st, dsym)

# ---------- enumerate classes ----------
NAMESL = sorted(BLOCKS)
MAXD2 = int(sys.argv[2]) if len(sys.argv) > 2 else 8  # P4: dimension <= 4, in half units

def classes():
    out = []
    def rec(i, cur, dim2):
        if i == len(NAMESL):
            out.append((tuple(cur), dim2)); return
        nm = NAMESL[i]; bd = BLOCKS[nm][1]
        k = 0
        while dim2 + k * bd <= MAXD2:
            rec(i + 1, cur + [nm] * k, dim2 + k * bd); k += 1
    rec(0, [], 0)
    return out

def count_with_d(fields, d, extra_vec=False):
    """Invariants of the field multiset with d derivatives distributed over occurrences."""
    occ = list(fields); total = 0
    seen = set()
    for dist in itertools.product(range(d + 1), repeat=len(occ)):
        if sum(dist) != d:
            continue
        key = tuple(sorted(zip(occ, dist)))
        if key in seen:
            continue
        seen.add(key)
        grp = Counter(key)
        states = [((tuple(tuple([0] * n) for _, n in FACTORS)), 0)]
        for (nm, dd), k in grp.items():
            st = block_with_d(nm, dd)
            states = tensor(states, power(st, k, BLOCKS[nm][2]))
        if extra_vec:
            states = tensor(states, DVEC)
        total += n0(states)
    return total

def ibp_count(fields, d):
    if d == 0:
        return count_with_d(fields, 0)
    return count_with_d(fields, d) - count_with_d(fields, d - 1, extra_vec=True)

def conj(fields):
    return tuple(sorted(BLOCKS[f][3] for f in fields))

results = {}
for fields, dim2 in classes():
    for d in range(0, (MAXD2 - dim2) // 2 + 1):
        c = ibp_count(fields, d)
        if c > 0:
            key = " ".join(fields) + (" D^%d" % d if d else "")
            results[key] = {"fields": list(fields), "derivs": d, "dim": Fraction(dim2 + 2 * d, 2), "count": c,
                            "conj": " ".join(conj(fields)) + (" D^%d" % d if d else "")}

# pair with hermitian conjugates
classes_hc, done = [], set()
for k, v in sorted(results.items()):
    if k in done:
        continue
    done.add(k); done.add(v["conj"])
    classes_hc.append({"class": k, "conj": v["conj"], "self_conj": k == v["conj"],
                       "count": v["count"], "dim": str(v["dim"])})

# ---------- map to the 27 rows (map fixed in the preregistration) ----------
def charged(nm):
    st = BLOCKS[nm][0]
    c = any(any(x for x in s[2]) for s, _ in st)
    w = any(any(x for x in s[3]) for s, _ in st) and nm in ("Q", "L")
    y = st[0][1] != 0
    return {"G": c, "Wb": w, "B": y}

ROW_OF = {}
for i, g in enumerate(["B", "Wb", "G"], start=1):
    ROW_OF["FL_%s FL_%s" % (g, g)] = ["row %d" % i] + (["row 4"] if g == "G" else ["EXTRA theta_%s" % g])
for i, nm in enumerate(["Q", "uc", "dc", "L", "ec", "nuc"], start=5):
    ROW_OF[" ".join(sorted([nm, nm + "+"])) + " D^1"] = ["row %d" % i]
ROW_OF["H H+ D^2"] = ["row 21"]; ROW_OF["H H+"] = ["row 22"]; ROW_OF["H H H+ H+"] = ["row 23"]
for cls, row in {("H", "Q", "uc"): 24, ("H+", "Q", "dc"): 25, ("H+", "L", "ec"): 26,
                 ("H", "L", "nuc"): 27, ("nuc", "nuc"): 27}.items():
    ROW_OF[" ".join(sorted(cls))] = ["row %d" % row]
ROW_OF[""] = ["EXTRA constant"]

produced, unmapped = Counter(), []
for c in classes_hc:
    key = c["class"] if c["class"] in ROW_OF else c["conj"]
    if key in ROW_OF:
        c["rows"] = ROW_OF[key]
        for r in ROW_OF[key]:
            produced[r] += 1
    else:
        c["rows"] = ["UNMAPPED"]; unmapped.append(c["class"])

# gauge-current rows 11-20: one per (field, group) under which the field is charged
cur = []
for nm in ["Q", "uc", "dc", "L", "ec", "nuc"]:
    ch = charged(nm)
    for g in ["G", "Wb", "B"]:
        if ch[g]:
            cur.append((nm, g))
order = {"G": 0, "Wb": 1, "B": 2}
cur.sort(key=lambda t: (order[t[1]], ["Q", "uc", "dc", "L", "ec", "nuc"].index(t[0])))
for i, t in enumerate(cur, start=11):
    produced["row %d" % i] += 1

rows = ["row %d" % i for i in range(1, 28)]
misses = [r for r in rows if produced[r] == 0]
extras = sorted(k for k in produced if k.startswith("EXTRA"))
out = {"premises": "P1-P5 of PREREGISTRATION.md", "n_classes": len(classes_hc), "classes": classes_hc,
       "current_rows": [{"row": 11 + i, "field": f, "group": g} for i, (f, g) in enumerate(cur)],
       "n_current_rows": len(cur), "misses": misses, "extras": extras, "unmapped": unmapped,
       "pass": not misses}
json.dump(out, open(sys.argv[1] if len(sys.argv) > 1 else "decorated_enumeration_results.json", "w"), indent=1)
for c in classes_hc:
    print(c["dim"], c["class"], "x%d" % c["count"], c["rows"])
print("current rows:", cur)
print("misses:", misses, "extras:", extras, "unmapped:", unmapped)
