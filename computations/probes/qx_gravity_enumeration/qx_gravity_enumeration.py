"""Decorated enumeration with q(x) (dimensionless phi, power <= K) and curvature blocks. Exact."""
import sys, json, itertools, importlib.util, io, contextlib
from collections import Counter
spec = importlib.util.spec_from_file_location("de", "../decorated_enumeration/decorated_enumeration.py")
de = importlib.util.module_from_spec(spec); sys.argv = ["x", "/dev/null"]
with contextlib.redirect_stdout(io.StringIO()):
    spec.loader.exec_module(de)
K = 2
def lor(nL, nR):  # SU(2)_L x SU(2)_R spins nL/2, nR/2 as Sym^n of fundamentals
    L = [tuple((a, nL - a)) for a in range(nL + 1)]; R = [tuple((a, nR - a)) for a in range(nR + 1)]
    return [((l, r, (0, 0, 0), (0, 0)), 0) for l in L for r in R]
B = de.BLOCKS
B["phi"] = (lor(0, 0), 0, False, "phi", "phi")
B["R"] = (lor(0, 0), 4, False, "R", "grav")
B["Ric0"] = (lor(2, 2), 4, False, "Ric0", "grav")
B["CL"] = (lor(4, 0), 4, False, "CR", "grav")
B["CR"] = (lor(0, 4), 4, False, "CL", "grav")
names = sorted(B)
classes = []
def rec(i, cur, dim2):
    if i == len(names):
        classes.append((tuple(cur), dim2)); return
    nm = names[i]; bd = B[nm][1]; k = 0
    while dim2 + k * bd <= 8 and (nm != "phi" or k <= K):
        rec(i + 1, cur + [nm] * k, dim2 + k * bd); k += 1
rec(0, [], 0)
res = {}
for fields, dim2 in classes:
    for d in range(0, (8 - dim2) // 2 + 1):
        c = de.ibp_count(fields, d)
        if c > 0:
            key = " ".join(fields) + (" D^%d" % d if d else "")
            conj = " ".join(sorted(B[f][3] for f in fields)) + (" D^%d" % d if d else "")
            res[key] = (c, conj, (dim2 + 2 * d) / 2)
paired, done = [], set()
for k, (c, conj, dim) in sorted(res.items()):
    if k in done: continue
    done |= {k, conj}
    paired.append({"class": k, "count": c, "dim": dim})
def has(cls, *xs): return all(x in cls["class"].split() for x in xs)
grav = [c for c in paired if any(g in c["class"].split() for g in ("R", "Ric0", "CL", "CR"))]
phi_only = [c for c in paired if set(c["class"].replace(" D^1", "").replace(" D^2", "").split()) <= {"phi"}]
sm = [c for c in paired if not any(t in c["class"].split() for t in ("phi", "R", "Ric0", "CL", "CR"))]
out = {"K": K, "n_classes": len(paired), "n_sm_classes": len(sm),
       "n_phi_dressed": len([c for c in paired if "phi" in c["class"].split()]),
       "gravity_classes": grav, "phi_only_classes": phi_only,
       "row34_gradient": [c for c in phi_only if "D^2" in c["class"]],
       "row33_einstein_hilbert": [c for c in grav if c["class"] == "R"],
       "classes": paired}
json.dump(out, open("qx_gravity_results.json", "w"), indent=1)
print("total", len(paired), "SM-only", len(sm), "phi-dressed", out["n_phi_dressed"])
print("gravity:", [(c["class"], c["count"]) for c in grav])
print("phi only:", [(c["class"], c["count"]) for c in phi_only])
