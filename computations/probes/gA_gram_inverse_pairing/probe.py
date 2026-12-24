"""g_A as a Gram-inverse dual pairing on H_3(q). Preregistration: PREREGISTRATION.md beside this file.

Exact throughout: identities in Q(q) with sympy, numbers in Q at the proton pin taken as the exact
rational of its 50-digit decimal string (qou_substrate.constants.Q_50_DIGIT_STR). Decimal display is a
closed-form cut at the very end. Comparison values sit in the labelled COMPARISON table and never
enter a computation.
"""
import itertools, json, os
import sympy as sp
from qou_substrate.constants import Q_50_DIGIT_STR

HERE = os.path.dirname(os.path.abspath(__file__))
DIGITS = 40  # display only

# Comparison side only (PDG 2024 lambda; FLAG 2024 lattice g_A average and its error).
COMPARISON = {"PDG_lambda": sp.Rational("12754/10000"),
              "FLAG_gA": sp.Rational("1246/1000"), "FLAG_sigma": sp.Rational("28/1000")}

q = sp.symbols("q", positive=True)
h = q - 1 / q
z = q**3 / (q**2 + 1)
NF = [(), (0,), (1,), (0, 1), (1, 0), (0, 1, 0)]
NAMES = ["γ", "σ0", "σ1", "σ0σ1", "σ1σ0", "σ0σ1σ0"]
TR = [sp.Integer(1), z, z, z**2, z**2, h * z**2 + z]

# right multiplication by σ_gen on the NF basis (same tables as pyhecke.gram.hm with c = 1, d = 0)
RIGHT = {
    0: {0: [(1, 1)], 1: [(1, h), (0, 1)], 2: [(3, 1)], 3: [(3, h), (2, 1)], 4: [(5, 1)], 5: [(5, h), (4, 1)]},
    1: {0: [(2, 1)], 1: [(4, 1)], 2: [(2, h), (0, 1)], 3: [(5, 1)], 4: [(4, h), (1, 1)], 5: [(5, h), (3, 1)]},
}


def times_word(v, w):
    for g in w:
        r = [sp.Integer(0)] * 6
        for i, c in enumerate(v):
            if c != 0:
                for t, co in RIGHT[g][i]:
                    r[t] += c * co
        v = r
    return v


def unit(i):
    return [sp.Integer(int(k == i)) for k in range(6)]


G = sp.Matrix(6, 6, lambda i, j: sp.simplify(sum(c * t for c, t in zip(times_word(unit(i), NF[j]), TR))))
chiV = sp.Matrix([q ** len(w) for w in NF])
chiA = sp.Matrix([(-1 / q) ** len(w) for w in NF])

exact = {
    "det_G_is_zero": sp.simplify(G.det()) == 0,
    "G_chiA_is_zero": all(sp.simplify(x) == 0 for x in G * chiA),
    "G_chiV_is_nonzero": any(sp.simplify(x) != 0 for x in G * chiV),
    "R1_ratio_on_gamma": str(sp.simplify(chiA[0] / chiV[0])),
}

# exact rational evaluation at the pin
q0 = sp.Rational(Q_50_DIGIT_STR)
Gq = G.subs(q, q0)
cV = chiV.subs(q, q0)
cA = chiA.subs(q, q0)
trv = sp.Matrix([t.subs(q, q0) for t in TR])
exact["rank_G_at_pin"] = Gq.rank()

# exact Moore-Penrose inverse of a symmetric matrix whose kernel is span(v): G+ = (G + P)^-1 - P, P = v v^T / |v|^2
P = cA * cA.T / (cA.T * cA)[0]
Gp = (Gq + P).inv() - P
exact["pinv_checks"] = (Gq * Gp * Gq - Gq).is_zero_matrix and (Gp * Gq * Gp - Gp).is_zero_matrix


def pair(u, M, c):
    return (u.T * M * c)[0]


def show(x):
    return str(sp.N(x, DIGITS))


R = {"R1_lp_active_gamma": str(cA[0] / cV[0])}
uG = sp.Matrix(unit(0))
for name, u in (("R2_full_pinv_u_gamma", uG), ("R3_full_pinv_u_trM", trv)):
    a, v = pair(u, Gp, cA), pair(u, Gp, cV)
    R[name] = {"axial_exact": str(a), "vector": show(v), "g_A": show(abs(a) / abs(v))}

census = []
for r in range(1, 7):
    for A in itertools.combinations(range(6), r):
        GA = Gq.extract(list(A), list(A))
        if GA.det() == 0:
            continue
        inv = GA.inv()
        u = sp.Matrix([1 if i == 0 else 0 for i in A]) if 0 in A else trv.extract(list(A), [0])
        a, v = pair(u, inv, cA.extract(list(A), [0])), pair(u, inv, cV.extract(list(A), [0]))
        if v != 0:
            census.append((",".join(NAMES[i] for i in A), abs(a) / abs(v)))
census.sort(key=lambda t: t[1])
PDG, FLAG, FS = COMPARISON["PDG_lambda"], COMPARISON["FLAG_gA"], COMPARISON["FLAG_sigma"]


def passes(x):
    return bool(abs(x / PDG - 1) <= sp.Rational(1, 100) or abs(x - FLAG) <= FS)


R["R4_census"] = {
    "n_subsets": len(census), "min": show(census[0][1]), "max": show(census[-1][1]),
    "n_within_1pct_PDG": sum(1 for _, x in census if abs(x / PDG - 1) <= sp.Rational(1, 100)),
    "n_within_FLAG_band": sum(1 for _, x in census if abs(x - FLAG) <= FS),
    "values": [[k, str(sp.N(x, 12))] for k, x in census],
}
R["reference_corpus_5_3_form"] = show(sp.Rational(5, 3) * (q0**2 + 1 + q0**-2) / (q0 + 1 / q0) ** 2)
v1 = passes(sp.Integer(1))
v2 = passes(abs(pair(uG, Gp, cA)) / abs(pair(uG, Gp, cV)))
v3 = passes(abs(pair(trv, Gp, cA)) / abs(pair(trv, Gp, cV)))
R["verdict"] = {"R1_pass": v1, "R2_pass": v2, "R3_pass": v3,
                "lead_1C": "positive" if (v1 or v2 or v3) else "scope-(a) negative"}

out = {"preregistration": "PREREGISTRATION.md", "issue": 12598, "q_pin": Q_50_DIGIT_STR,
       "comparison": {k: str(v) for k, v in COMPARISON.items()}, "exact": exact, "results": R}
with open(os.path.join(HERE, "result.json"), "w") as f:
    json.dump(out, f, indent=1, ensure_ascii=False)
print(json.dumps({k: v for k, v in out.items() if k != "results"}, indent=1, ensure_ascii=False))
print(json.dumps({k: v for k, v in R.items() if k != "R4_census"}, indent=1, ensure_ascii=False))
print({k: v for k, v in R["R4_census"].items() if k != "values"})
