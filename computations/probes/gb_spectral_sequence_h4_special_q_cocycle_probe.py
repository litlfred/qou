#!/usr/bin/env python3
"""Does the weight -4 class eps of E_1^{*,1}(H_4) lift to an honest Hochschild 1-cocycle at special q?

Bean qou-533j / review lead B2 (Dec 11 2026). PREREGISTERED before first run:
  hypothesis: at h^2 = -2, -3, -4 ([4]_q, [3]_q, [2]_q = 0) there is a 1-cochain c of H_4(q) with
  weight -4 part exactly eps = E_{5,23} + E_{4,23} + E_{1,21}, all other parts of weight > -4,
  and d c = 0 on every entry (so eps survives to E_infinity); at a generic h (random in F_P) there
  is none (consistent with the Lean obstruction a h^18 (h^2+2)(h^2+3)(h^2+4)^5 = 0).
  Falsified if a special point has no such cocycle or the generic point has one.
Method: one global linear system over F_P (P = 1000081, -1,-2,-3 squares), unknowns every
c(w, z) with len w - len z > -4, equations every (x, y, v). Exact modular arithmetic, no floats.
Run: python3 -u <this>
"""
import sys
from pathlib import Path
from flint import nmod_mat
from sympy.ntheory import sqrt_mod
sys.path.insert(0, str(Path(__file__).parent))
import gb_spectral_sequence_generic_exact_probe as P

PR = 1_000_081
n = 4
W, L, mult = P.structure(n)
N = len(W)
EPS = {(5, 23): 1, (4, 23): 1, (1, 21): 1}


def ev(pp, hv):
    return sum(cf * pow(hv, k, PR) for k, cf in pp.items()) % PR


def solve(hv):
    T = [[{v: ev(pp, hv) for v, pp in mult[x][y].items()} for y in range(N)] for x in range(N)]
    var = [(w, z) for w in range(N) for z in range(N) if L[w] - L[z] > -4]
    col = {vz: i for i, vz in enumerate(var)}
    rows = []
    for x in range(N):
        for y in range(N):
            for v in range(N):
                row = [0] * (len(var) + 1)
                def add(key, coef):
                    if key in col:
                        row[col[key]] = (row[col[key]] + coef) % PR
                    elif key in EPS:
                        row[-1] = (row[-1] - coef * EPS[key]) % PR
                for z in range(N):
                    if v in T[x][z]:
                        add((y, z), T[x][z][v])
                    if v in T[z][y]:
                        add((x, z), T[z][y][v])
                for u, cf in T[x][y].items():
                    add((u, v), -cf)
                if any(row):
                    rows.append(row)
    A = nmod_mat(len(rows), len(var) + 1, [a for r in rows for a in r], PR)
    Ab = nmod_mat(len(rows), len(var), [a for r in rows for a in r[:-1]], PR)
    return Ab.rank(), A.rank(), len(var), len(rows)


if __name__ == "__main__":
    pts = {f"h^2={c}": sqrt_mod(c % PR, PR, all_roots=True)[0] for c in (-2, -3, -4)}
    pts["generic h=12345"] = 12345
    pts["h=0 (q=+-1)"] = 0
    for name, hv in pts.items():
        r0, r1, nv, ne = solve(hv)
        print(f"{name}: rank A={r0}, rank [A|b]={r1} ({nv} unknowns, {ne} equations) ->",
              "cocycle lift EXISTS" if r0 == r1 else "no cocycle lift", flush=True)
