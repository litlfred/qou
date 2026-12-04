"""G5: does the maximal-stabilizer (Michel) argument fix the isospin state? (issue #11207)

Preregistration: docs/audits/2026-12-04-g5-isospin-stabilizer-preregistration.md
Exact symbolic arithmetic only (sympy); no floats, no measured values in the computation.
The observed-T column (T = |T_z| for every p-shell ground state) is comparison only.
"""
import json, sys
from fractions import Fraction as Fr
from itertools import product
import sympy as sp

u, v = sp.symbols("u v")
X = [u * v, u / v, v / u, 1 / (u * v)]  # SU(4) fundamental = (S=1/2) x (T=1/2)


def schur(lam):
    lam = list(lam) + [0] * (4 - len(lam))
    num = sp.Matrix(4, 4, lambda i, j: X[i] ** (lam[j] + 3 - j)).det()
    den = sp.Matrix(4, 4, lambda i, j: X[i] ** (3 - j)).det()
    return sp.expand(sp.cancel(num / den))


def st_content(lam):
    """Multiplicities m[(2S, 2T)] of SU(2)xSU(2) irreps in SU(4) irrep lam."""
    p = sp.Poly(sp.expand(schur(lam) * (u * v) ** 50), u, v)
    c = {}
    for (a, b), k in p.terms():
        c[(a - 50, b - 50)] = int(k)
    m = {}
    for (a, b) in c:
        if a < 0 or b < 0:
            continue
        val = c.get((a, b), 0) - c.get((a + 2, b), 0) - c.get((a, b + 2), 0) + c.get((a + 2, b + 2), 0)
        if val:
            m[(a, b)] = val
    return m


def conj(f):
    return [sum(1 for r in f if r > i) for i in range(f[0])] if f else []


def partitions(n, maxpart, maxrows):
    if n == 0:
        yield []
        return
    if maxrows == 0:
        return
    for k in range(min(n, maxpart), 0, -1):
        for rest in partitions(n - k, k, maxrows - 1):
            yield [k] + rest


def stab(two_j, two_m):
    """Projective stabilizer of |j,m> in P(V_j) under SU(2): (dim, components, name)."""
    if two_j == 0:
        return (3, 1, "SU(2)")
    if two_m == 0:
        return (1, 2, "N(U1)")
    return (1, 1, "U(1)")


def analyse(A, two_Tz):
    """Return the record for isobar (A, T_z)."""
    if A == 2:
        n, fs = 2, [[2], [1, 1]]  # s-wave pair; [2] symmetric space first
    elif A == 4:
        n, fs = 4, [[4]]
    else:
        n = A - 4
        fs = list(partitions(n, 4, 3))  # 0p: <=3 rows (orbitals), <=4 columns (Pauli)
    for f in fs:  # lexicographic decreasing = most symmetric first (Wigner's ordering)
        lamST = conj(f) if A not in (4,) else [1, 1, 1, 1]
        m = st_content(lamST if A != 4 else [1, 1, 1, 1])
        allowed = sorted((a, b) for (a, b) in m if b >= abs(two_Tz) and (b - abs(two_Tz)) % 2 == 0)
        if allowed:
            break
    else:
        return None
    rows = []
    for (a, b) in allowed:
        two_M = 0 if a % 2 == 0 else 1
        sS, sT = stab(a, two_M), stab(b, two_Tz)
        rows.append({"2S": a, "2T": b, "stab_spin": sS[2], "stab_iso": sT[2],
                     "dim": sS[0] + sT[0], "comp": sS[1] * sT[1]})
    best = max((r["dim"], r["comp"]) for r in rows)
    top = [r for r in rows if (r["dim"], r["comp"]) == best]
    Ts = sorted({r["2T"] for r in top})
    # does the stabilizer do any work beyond Wigner's f + Pauli? (allowed set has >1 T and top has 1 T)
    allowed_Ts = sorted({r["2T"] for r in rows})
    # all Pauli-allowed spatial diagrams together (no Wigner ordering)
    allf = []
    for g in fs:
        mg = st_content(conj(g) if A != 4 else [1, 1, 1, 1])
        for (a, b) in mg:
            if b >= abs(two_Tz) and (b - abs(two_Tz)) % 2 == 0:
                sS, sT = stab(a, 0 if a % 2 == 0 else 1), stab(b, two_Tz)
                allf.append((sS[0] + sT[0], sS[1] * sT[1], b, a, g))
    bestall = max((d, c) for d, c, *_ in allf)
    Ts_all = sorted({b for d, c, b, a, g in allf if (d, c) == bestall})
    top_all = sorted({(a, b, tuple(g)) for d, c, b, a, g in allf if (d, c) == bestall})
    return {"A": A, "2Tz": two_Tz, "allowed_2T_in_f": allowed_Ts,
            "stabilizer_does_work": len(allowed_Ts) > 1 and len(Ts) == 1,
            "all_f_selected_2T": Ts_all, "all_f_selected_2S_2T_f": top_all, "all_f_unique_T": len(Ts_all) == 1, "f_spatial": f, "f_spin_isospin": conj(f) if A != 4 else [1, 1, 1, 1],
            "allowed": rows, "max_stab": f"dim {best[0]}, components {best[1]}",
            "selected_2T": Ts, "unique_T": len(Ts) == 1,
            "observed_2T_comparison_only": abs(two_Tz)}


def main():
    out = []
    for A in [2, 4] + list(range(5, 17)):
        nmax = 2 if A == 2 else (2 if A == 4 else 6)
        for N in range(0, A + 1):
            Z = A - N
            if A >= 5 and (N - 2 > 6 or Z - 2 > 6 or N < 2 or Z < 2):
                continue
            if A == 4 and N != 2:
                continue
            if A == 2 and N not in (0, 1, 2):
                continue
            if N < Z:
                continue  # T_z >= 0; mirror is identical
            r = analyse(A, N - Z)
            if r:
                out.append(r)
    # checks against the preregistered predictions
    P1 = all(all(x["stab_iso"] != "SU(2)" for x in r["allowed"]) for r in out if r["2Tz"] != 0)
    odd = [r for r in out if r["A"] % 2]
    P2 = all(len({(x["dim"], x["comp"]) for x in r["allowed"]}) == 1 for r in odd)
    oddodd = [r for r in out if r["A"] % 2 == 0 and r["2Tz"] == 0 and ((r["A"] // 2) % 2 == 1)]
    P3 = all(not r["unique_T"] for r in oddodd)
    eveneven = [r for r in out if r["A"] % 2 == 0 and r["2Tz"] == 0 and ((r["A"] // 2) % 2 == 0)]
    P4 = all(r["unique_T"] and r["selected_2T"] == [0] for r in eveneven)
    p5 = [r for r in out if r["A"] % 2 == 0 and r["2Tz"] != 0]
    p5_unique = [r for r in p5 if r["unique_T"]]
    p5_match = [r for r in p5_unique if r["selected_2T"] == [r["2Tz"]]]
    unique_all = [r for r in out if r["unique_T"]]
    summary = {"isobars": len(out), "unique_T": len(unique_all),
               "unique_and_eq_absTz": sum(1 for r in unique_all if r["selected_2T"] == [abs(r["2Tz"])]),
               "unique_and_ne_absTz": [(r["A"], r["2Tz"], r["selected_2T"]) for r in unique_all
                                       if r["selected_2T"] != [abs(r["2Tz"])]],
               "stabilizer_does_work": sum(1 for r in out if r["stabilizer_does_work"]),
               "single_T_already_in_f": sum(1 for r in out if len(r["allowed_2T_in_f"]) == 1),
               "all_f_unique_T": sum(1 for r in out if r["all_f_unique_T"]),
               "all_f_unique_eq_absTz": sum(1 for r in out if r["all_f_unique_T"] and r["all_f_selected_2T"] == [abs(r["2Tz"])]),
               "all_f_unique_ne_absTz": [(r["A"], r["2Tz"], r["all_f_selected_2T"]) for r in out if r["all_f_unique_T"] and r["all_f_selected_2T"] != [abs(r["2Tz"])]],
               "all_f_NeqZ_oddodd_selected": [(r["A"], r["all_f_selected_2S_2T_f"]) for r in oddodd],
               "P1": P1, "P2": P2, "P3": P3, "P4": P4,
               "P5_even_Tz_nonzero": len(p5), "P5_unique": len(p5_unique), "P5_unique_eq_absTz": len(p5_match)}
    for r in out:
        print(r["A"], "2Tz=", r["2Tz"], "f=", r["f_spatial"], "allowed(2S,2T)=",
              [(x["2S"], x["2T"]) for x in r["allowed"]], "->", r["max_stab"], "sel 2T", r["selected_2T"], "| all-f sel", r["all_f_selected_2T"])
    print(json.dumps(summary, indent=1))
    json.dump({"schema": "probe/v1", "issue": 11207,
               "q0Anchor": "independent",
               "q0AnchorReason": "pure representation theory (SU(4) > SU(2)xSU(2) branching, stabilizers); q never enters",
               "preregistration": "docs/audits/2026-12-04-g5-isospin-stabilizer-preregistration.md",
               "arithmetic": "sympy exact (Schur bialternant, integer multiplicities)",
               "summary": summary, "isobars": out},
              open(__file__.replace("_probe.py", "-probe.witness.json").replace("g5_isospin_stabilizer-", "g5-isospin-stabilizer-"), "w"), indent=1)


if __name__ == "__main__":
    main()
