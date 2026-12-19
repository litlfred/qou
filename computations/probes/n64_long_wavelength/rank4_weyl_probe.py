"""T16: invariant quadratics and quartics for the rank-4 Weyl groups A4, B4, D4, F4 (exact)."""
import itertools
import json
import sys
from pathlib import Path

import sympy as sp

sys.path.insert(0, str(Path(__file__).resolve().parent))

from point_group_backup_probe import invariant_dim, s5_on_a4  # noqa: E402

R = sp.Rational


def signed_perms(even_only):
    out = []
    for perm in itertools.permutations(range(4)):
        for signs in itertools.product([1, -1], repeat=4):
            if even_only and sp.prod(signs) != 1:
                continue
            M = sp.zeros(4, 4)
            for i in range(4):
                M[i, perm[i]] = signs[i]
            out.append(sp.ImmutableMatrix(M))
    return out


def closure(gens):
    seen = {sp.ImmutableMatrix(sp.eye(4))}
    frontier = list(seen)
    while frontier:
        new = []
        for a in frontier:
            for g in gens:
                b = sp.ImmutableMatrix(g * a)
                if b not in seen:
                    seen.add(b)
                    new.append(b)
        frontier = new
    return list(seen)


def f4():
    # hypercubic group plus the reflection in (1,1,1,1)/2: x -> x - (x.r) r, r = (1,1,1,1)/2
    r = sp.Matrix([R(1, 2)] * 4)
    refl = sp.ImmutableMatrix(sp.eye(4) - 2 * r * r.T / (r.T * r)[0])
    gens = signed_perms(False)
    return closure([refl] + gens[:])


res = {}
for name, mats in [("A4", s5_on_a4(False)), ("B4", signed_perms(False)),
                   ("D4", signed_perms(True)), ("F4", f4())]:
    res[name] = {"order": len(mats), "deg2_dim": invariant_dim(mats, 2),
                 "deg4_dim": invariant_dim(mats, 4)}
    print(name, res[name], flush=True)
json.dump(res, open("rank4_weyl_results.json", "w"), indent=1)
