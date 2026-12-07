"""g_A as a Gram-inverse dual pairing on H_3(q). Preregistration: PREREGISTRATION.md beside this file.

Exact in q with sympy for the identities, mpmath at 80 dps at the proton pin for the numbers.
Comparison values (PDG 2024, FLAG 2024) appear only in the comparison block, never in a computation.
"""
import itertools, json, os, sys
import sympy as sp
from mpmath import mp, mpf

mp.dps = 80
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))

q = sp.symbols("q", positive=True)
h = q - 1 / q
z = q**3 / (q**2 + 1)
NF = [(), (0,), (1,), (0, 1), (1, 0), (0, 1, 0)]
NAMES = ["γ", "σ0", "σ1", "σ0σ1", "σ1σ0", "σ0σ1σ0"]
TR = [sp.Integer(1), z, z, z**2, z**2, h * z**2 + z]

# right multiplication by σ_gen on the NF basis (same tables as pyhecke.gram.hm, with c = 1, d = 0)
RIGHT = {
    0: {0: [(1, 1)], 1: [(1, h), (0, 1)], 2: [(3, 1)], 3: [(3, h), (2, 1)], 4: [(5, 1)], 5: [(5, h), (4, 1)]},
    1: {0: [(2, 1)], 1: [(4, 1)], 2: [(2, h), (0, 1)], 3: [(5, 1)], 4: [(4, h), (1, 1)], 5: [(5, h), (3, 1)]},
}


def times_gen(v, g):
    r = [sp.Integer(0)] * 6
    for i, c in enumerate(v):
        if c == 0:
            continue
        for t, co in RIGHT[g][i]:
            r[t] += c * co
    return r


def times_word(v, w):
    for g in w:
        v = times_gen(v, g)
    return v


def unit(i):
    return [sp.Integer(1) if k == i else sp.Integer(0) for k in range(6)]


def tr(v):
    return sp.simplify(sum(c * t for c, t in zip(v, TR)))


G = sp.Matrix(6, 6, lambda i, j: tr(times_word(unit(i), NF[j])))
chiV = sp.Matrix([q ** len(w) for w in NF])
chiA = sp.Matrix([(-1 / q) ** len(w) for w in NF])

out = {"preregistration": "PREREGISTRATION.md", "issue": 12598}

# exact identities
out["exact"] = {
    "det_G_is_zero": sp.simplify(G.det()) == 0,
    "rank_G_generic": G.subs(q, sp.Rational(111, 100)).rank(),
    "G_chiA_is_zero": all(sp.simplify(x) == 0 for x in G * chiA),
    "G_chiV_is_nonzero": any(sp.simplify(x) != 0 for x in G * chiV),
    "R1_ratio_on_gamma": sp.simplify(chiA[0] / chiV[0]),
}

# numbers at the proton pin, 80 dps
q0 = mpf("1.1099785827513808075916690956107688798744991218736")  # 50-digit proton pin as in the scorecard
Gm = mp.matrix([[mp.mpf(sp.N(G[i, j].subs(q, sp.Rational(str(q0))), 90)) for j in range(6)] for i in range(6)])
cV = [q0 ** len(w) for w in NF]
cA = [(-1 / q0) ** len(w) for w in NF]
trv = [mp.mpf(sp.N(t.subs(q, sp.Rational(str(q0))), 90)) for t in TR]


def pinv(M):
    # Moore-Penrose via eigen-decomposition of the symmetric matrix, dropping the exact radical
    E, Q = mp.eigsy(M)
    n = M.rows
    tol = mpf(10) ** (-60)
    P = mp.matrix(n, n)
    for k in range(n):
        if abs(E[k]) > tol:
            for i in range(n):
                for j in range(n):
                    P[i, j] += Q[i, k] * Q[j, k] / E[k]
    return P, [E[k] for k in range(n)]


P, eig = pinv(Gm)


def pair(u, M, c, idx):
    return sum(u[a] * M[a, b] * c[idx[b]] for a in range(len(idx)) for b in range(len(idx)))


full = list(range(6))
R = {}
R["R1_lp_active_gamma"] = mp.nstr(cA[0] / cV[0], 30)
uG = [mpf(1) if i == 0 else mpf(0) for i in range(6)]
for name, u in (("R2_full_pinv_u_gamma", uG), ("R3_full_pinv_u_trM", trv)):
    a = pair(u, P, cA, full); v = pair(u, P, cV, full)
    R[name] = {"axial": mp.nstr(a, 20), "vector": mp.nstr(v, 30), "g_A": mp.nstr(abs(a) / abs(v), 20)}
R["min_abs_eigenvalue_G"] = mp.nstr(min(abs(e) for e in eig), 5)

# R4 census (decoy)
census = []
for r in range(1, 7):
    for A in itertools.combinations(range(6), r):
        GA = mp.matrix([[Gm[i, j] for j in A] for i in A])
        if abs(mp.det(GA)) < mpf(10) ** (-50):
            continue
        inv = GA ** -1
        u = [mpf(1) if i == 0 else mpf(0) for i in A] if 0 in A else [trv[i] for i in A]
        a = pair(u, inv, cA, A); v = pair(u, inv, cV, A)
        if abs(v) < mpf(10) ** (-50):
            continue
        census.append(("".join(NAMES[i] + "," for i in A).rstrip(","), abs(a) / abs(v)))
vals = sorted(x for _, x in census)
PDG, FLAG, FLAG_S = mpf("1.2754"), mpf("1.246"), mpf("0.028")  # comparison only
R["R4_census"] = {
    "n_subsets": len(census),
    "min": mp.nstr(vals[0], 8), "max": mp.nstr(vals[-1], 8),
    "n_within_1pct_PDG": sum(1 for x in vals if abs(x / PDG - 1) <= mpf("0.01")),
    "n_within_FLAG_band": sum(1 for x in vals if abs(x - FLAG) <= FLAG_S),
    "values": [[k, mp.nstr(x, 12)] for k, x in sorted(census, key=lambda t: t[1])],
}
five_thirds = mpf(5) / 3 * (q0**2 + 1 + q0**-2) / (q0 + q0**-1) ** 2
R["reference_corpus_5_3_form"] = mp.nstr(five_thirds, 20)


def passes(x):
    return abs(x / PDG - 1) <= mpf("0.01") or abs(x - FLAG) <= FLAG_S


R["verdict"] = {
    "R1_pass": passes(mpf(1)),
    "R2_pass": passes(mpf(R["R2_full_pinv_u_gamma"]["g_A"])),
    "R3_pass": passes(mpf(R["R3_full_pinv_u_trM"]["g_A"])),
}
R["verdict"]["lead_1C"] = "positive" if any(R["verdict"].values()) else "scope-(a) negative"
out["results"] = R
out["exact"] = {k: (str(v) if not isinstance(v, (bool, int)) else v) for k, v in out["exact"].items()}
json.dump(out, open(os.path.join(HERE, "result.json"), "w"), indent=1, ensure_ascii=False)
print(json.dumps({k: v for k, v in out.items()}, indent=1, ensure_ascii=False)[:3000])
