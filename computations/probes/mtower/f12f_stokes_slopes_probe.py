"""F12f probe: Newton-polygon slopes of the tower recursions (H6, H7, H9).

Pre-registration: computations/probes/mtower/f12f_stokes_preregistration.md.
Exact arithmetic only: sympy rationals (H6) and GF(P) linear algebra (H7, H9 controls).
No AME value, no fitted parameter.

Run from the repository root (after f12f_jk_table.py has written the J_k tables):
    python3 computations/probes/mtower/f12f_stokes_slopes_probe.py
"""
import json
import sys
from pathlib import Path

import sympy as sp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f12f_guess as G  # noqa: E402
import f12f_jones_modp as J  # noqa: E402

RESULTS = []


def check(name, ok, detail=""):
    RESULTS.append((name, ok))
    print(f"[{'PASS' if ok else 'FAIL'}] {name} {detail}")


def h6():
    print("== H6: F3c colour ladder, raw and pivot-normalised, symbolic q, z = q^k, spectral E ==")
    q, z, E = sp.symbols("q z E", positive=True)
    br2 = q + 1 / q
    r = (q * z - 1 / (q * z)) / (z - 1 / z)                     # [k+1]/[k]
    check("pivot ratio rational in z", sp.simplify(r - (q * z**2 - 1 / q) / (z**2 - 1)) == 0)
    for label, a1 in (("raw", -(br2 - E)), ("pivot-normalised", -(br2 - E * r))):
        den = sp.denom(sp.together(a1))
        co = [sp.expand(sp.cancel(c * den)) for c in (1, a1, 1)]  # a0 y_{k-1} + a1 y_k + a2 y_{k+1}
        polys = [sp.Poly(c, z) for c in co]
        degs = [p.degree() for p in polys]
        vals = [min(m[0] for m in p.monoms()) for p in polys]
        print(f"  {label}: coefficients {[str(sp.factor(c)) for c in co]}")
        print(f"    deg_z = {degs}, val_z = {vals}")
        inf, zero = G.newton([[1 if (d,) in p.monoms() else 0 for d in range(max(degs) + 1)] for p in polys])
        check(f"H6 {label}: single slope 0 at z = inf and z = 0 (Fuchsian, no Stokes data)",
              all(s == 0 for s, _ in inf) and all(s == 0 for s, _ in zero),
              f"slopes inf {[str(s) for s, _ in inf]} 0 {[str(s) for s, _ in zero]}")


def guess_report(label, seq, q, P):
    g = G.guess(seq, q, P)
    if g is None:
        print(f"  {label}: no recursion of order <= 8 within K = {len(seq)} colours "
              f"(so (r+1)(D+1) > K - r - 10 for every order r <= 8)")
        return None
    r, D, co, nul, slack = g
    inf, zero = G.newton(co)
    print(f"  {label}: order {r}, z-degree {D}, nullity {nul}, held-out rows {slack}; "
          f"slopes at inf {[(str(s), m) for s, m in inf]}, at 0 {[(str(s), m) for s, m in zero]}")
    return r, D, inf, zero


def controls(P=1000000007, q=2, K=45):
    print(f"\n== Controls (GF({P}), q = {q}, colours 1..{K}) ==")
    eng = J.Engine(P, q, K)
    un = [eng.qint[k + 1] for k in range(1, K + 1)]
    g = guess_report("unknot [k+1]", un, q, P)
    check("control: unknot has the single slope 0", g and all(s == 0 for s, _ in g[2]))
    words = {"trefoil (s0^3 s1, stabilised)": [(0, 1)] * 3 + [(1, 1)],
             "Hopf (s0^2 s1, stabilised)": [(0, 1), (0, 1), (1, 1)],
             "trefoil # trefoil (s0^3 s1^3)": [(0, 1)] * 3 + [(1, 1)] * 3}
    out = {}
    for nm, w in list(words.items())[:2]:
        seq = [eng.jones_many([w], k)[0] for k in range(1, K + 1)]
        out[nm] = guess_report(nm, seq, q, P)
    # T # T to 120 colours via the 2-strand formula J_k(T) = q^{-3k(k+1)} sum_i [2k-2i+1] lam_i^3
    K2 = 300
    e2 = J.Engine(P, q, K2)

    def jt(k):
        t = sum(e2.qint[2 * k - 2 * i + 1] * pow((-1) ** i * e2.qpow((k - i) ** 2 - i) % P, 3, P) for i in range(k + 1))
        return e2.qpow(-3 * k * (k + 1)) * t % P
    seq = [jt(k) ** 2 * pow(e2.qint[k + 1], P - 2, P) % P for k in range(1, K2 + 1)]
    out["trefoil # trefoil (s0^3 s1^3)"] = guess_report("trefoil # trefoil = J_T^2/[k+1] (300 colours)", seq, q, P)
    check("2-strand trefoil formula = 3-strand engine, k = 1..8",
          all(jt(k) == eng.jones_many([words["trefoil (s0^3 s1, stabilised)"]], k)[0] for k in range(1, 9)))
    t = out["trefoil (s0^3 s1, stabilised)"]
    check("control: trefoil has two slopes {6, 0} at inf", t and sorted(s for s, _ in t[2]) == [0, 6])
    tt = out["trefoil # trefoil (s0^3 s1^3)"]
    # H9 tensor rule: J(T#T) = J(T)^2/[k+1]; slopes of a product module are sums of the pieces' slopes
    check("H9 tensor rule: T#T slopes at inf = {0, 6, 12} = {0,6} + {0,6}, nothing new",
          tt and sorted(set(s for s, _ in tt[2])) == [0, 6, 12])
    # the product identity itself, exactly in GF(P): s0^3 s1 is a Markov stabilisation (closure =
    # trefoil T), s0^3 s1^3 closes to T # T, so J(T#T) [k+1] = J(T)^2.
    tre = [eng.jones_many([words["trefoil (s0^3 s1, stabilised)"]], k)[0] for k in range(1, 9)]
    ttv = [eng.jones_many([words["trefoil # trefoil (s0^3 s1^3)"]], k)[0] for k in range(1, 9)]
    check("connected-sum identity J(T#T)[k+1] = J(T)^2 in GF(P), k = 1..8",
          all(ttv[i] * eng.qint[i + 2] % P == tre[i] * tre[i] % P for i in range(8)))


def h7():
    print("\n== H7: nucleon words p, n and their 6 lift words (q = 2 mod 1000000007; q = 3 mod 998244353) ==")
    for path in ("f12f_jk_table_q2_P1000000007.json", "f12f_jk_table_q3_P998244353.json"):
        f = HERE / path
        if not f.exists():
            print(f"  missing {path}; run f12f_jk_table.py first")
            continue
        T = json.loads(f.read_text())
        q, P = T["q"], T["P"]
        seqs = dict(T["J"])
        L = min(len(v) for v in seqs.values())
        inv4 = pow(4, P - 2, P)
        seqs["p"] = [sum(seqs[c][i] for c in "abcd") * inv4 % P for i in range(L)]
        seqs["n"] = [sum(seqs[c][i] for c in "bdef") * inv4 % P for i in range(L)]
        print(f" {path}: K = {L}")
        found = [guess_report(nm, seqs[nm], q, P) for nm in ("p", "n", "a", "b", "c", "d", "f")]
        check(f"H7 ({path}): recursion found for p and n", all(x is not None for x in found[:2]),
              "(FAIL here = OPEN-with-route: minimal recursion exceeds the colour range)")




def h8_reciprocal(P=1000000007, q=2, K=300):
    """H8 (a): is the orientation-flipped sequence 1/J_k still q-holonomic? Trefoil test."""
    print(f"\n== H8 (a): reciprocal of the trefoil J_k (two slopes {{0, 6}}), colours 1..{K} ==")
    e2 = J.Engine(P, q, K)

    def jt(k):
        t = sum(e2.qint[2 * k - 2 * i + 1] * pow((-1) ** i * e2.qpow((k - i) ** 2 - i) % P, 3, P) for i in range(k + 1))
        return e2.qpow(-3 * k * (k + 1)) * t % P
    seq = [pow(jt(k), P - 2, P) for k in range(1, K + 1)]
    g = guess_report("1/J_k(trefoil)", seq, q, P)
    check("H8 (a): 1/J_k(trefoil) has no recursion of order <= 8 within 300 colours "
          "(the 1/r orientation leaves the module generated by J_k)", g is None)
    # rank-1 contrast: 1/[k+1] is q-hypergeometric, so its reciprocal stays in the class (dual module)
    un = [pow(e2.qint[k + 1], P - 2, P) for k in range(1, 60)]
    g1 = guess_report("1/[k+1] (rank 1)", un, q, P)
    check("H8 (a) contrast: rank-1 reciprocal 1/[k+1] is q-holonomic (dual module, slope 0)", g1 is not None and g1[0] == 1)


if __name__ == "__main__":
    h6()
    controls()
    h7()
    h8_reciprocal()
    npass = sum(ok for _, ok in RESULTS)
    print(f"\n{npass}/{len(RESULTS)} checks pass")
