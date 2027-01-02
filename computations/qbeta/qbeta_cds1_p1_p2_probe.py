#!/usr/bin/env python3
"""qou-cds1 probes P1 and P2, as preregistered in
docs/audits/2026-12-22-cds1-preregistration-p1-p2.md (committed before this file).

P1  symmetrising trace tau_0 on H_3 (Geck-Pfeiffer ch. 7-8): y = tau_0(J).
P2  U_q(sl2) Clebsch-Gordan path n -> isospin J -> p: W_J, W_{3/2} scored.

Label-C reading: Q_beta = (h[2]/2) * y * E0, J = (s1 + s1^-1)/[2].
Exact over Q(q) (sympy); evaluated at the proton pin at 50 digits (mpmath).
Q_beta^CODATA is comparison only. Selects nothing; forms no combination.
"""
from __future__ import annotations

import itertools
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import _path_bridge  # noqa: E402,F401

import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import atomic_write_json, WitnessBuilder as _WB  # noqa: E402
from codata_constants import M_E_MEV, Q_BETA_MEV  # noqa: E402
from _precision import set_compute_dps  # noqa: E402

q = sp.symbols("q", positive=True)
h = q - 1 / q
b2 = q + 1 / q
CHECKS: list[tuple[str, bool]] = []


def check(name: str, ok: bool) -> None:
    CHECKS.append((name, bool(ok)))


# ---------------------------------------------------------------- P1
def perm_mul(a, b):  # (a*b)(i) = a(b(i))
    return tuple(a[b[i]] for i in range(3))


def length(w):
    return sum(1 for i in range(3) for j in range(i + 1, 3) if w[i] > w[j])


S3 = list(itertools.permutations(range(3)))
IDX = {w: k for k, w in enumerate(S3)}
GEN = [(1, 0, 2), (0, 2, 1)]
E1 = (0, 1, 2)


def left_mult(i: int) -> sp.Matrix:
    """Matrix of x -> s_i x on the basis T_w (s_i^2 = h s_i + 1)."""
    M = sp.zeros(6, 6)
    for w in S3:
        sw = perm_mul(GEN[i], w)
        if length(sw) > length(w):
            M[IDX[sw], IDX[w]] += 1
        else:  # T_w = s_i T_sw, so s_i T_w = h T_w + T_sw
            M[IDX[w], IDX[w]] += h
            M[IDX[sw], IDX[w]] += 1
    return M


def p1() -> dict:
    s1, s2 = left_mult(0), left_mult(1)
    I6 = sp.eye(6)
    check("P1 Hecke relation (regular rep)", sp.simplify(s1 * s1 - h * s1 - I6) == sp.zeros(6))
    check("P1 braid relation (regular rep)", sp.simplify(s1 * s2 * s1 - s2 * s1 * s2) == sp.zeros(6))
    e = sp.zeros(6, 1)
    e[IDX[E1]] = 1

    def tau0(X: sp.Matrix) -> sp.Expr:
        return sp.simplify((X * e)[IDX[E1]])

    # T_w via reduced words
    words = {E1: I6}
    frontier = [E1]
    while frontier:
        nxt = []
        for w in frontier:
            for i in range(2):
                sw = perm_mul(GEN[i], w)
                if sw not in words and length(sw) > length(w):
                    words[sw] = (s1 if i == 0 else s2) * words[w]
                    nxt.append(sw)
        frontier = nxt
    check("P1 tau_0(T_w) = 0 for all w != 1",
          all(tau0(words[w]) == 0 for w in S3 if w != E1))
    D2 = (s1 * s2 * s1) ** 2
    c = {"3": q**6, "21": sp.Integer(1), "111": q**-6}
    d = {"3": 1, "21": 2, "111": 1}
    y = {}
    for lam in c:
        E = I6
        for mu in c:
            if mu != lam:
                E = E * (D2 - c[mu] * I6) / (c[lam] - c[mu])
        # tau_0(E_l) = y_l d_l (chi_mu(E_l) = delta d_l), so y_l = tau_0(E_l)/d_l = 1/s_l.
        # The preregistration wrote /d_l^2; its own check tau_0(1) = 1 caught it (see result audit).
        y[lam] = sp.factor(tau0(sp.simplify(E)) / d[lam])
    check("P1 tau_0(1) = sum d_l y_l = 1", sp.simplify(sum(d[l] * y[l] for l in y) - 1) == 0)
    J = (s1 + (s1 - h * I6)) / b2
    yJ = sp.factor(tau0(J))
    check("P1 tau_0(J) = y3 - y111", sp.simplify(yJ - (y["3"] - y["111"])) == 0)
    check("P1 q=1: y_l = d_l/6", all(sp.simplify(y[l].subs(q, 1) - sp.Rational(d[l], 6)) == 0 for l in y))
    return {"y_lambda_exact": {k: str(v) for k, v in y.items()}, "y_exact": str(yJ), "y_expr": yJ}


# ---------------------------------------------------------------- P2
def qn(n) -> sp.Expr:
    return (q**n - q**-n) / (q - 1 / q)


def irrep(j: sp.Rational):
    ms = [j - k for k in range(int(2 * j) + 1)]  # m = j, j-1, ..., -j
    n = len(ms)
    E, F, K = sp.zeros(n), sp.zeros(n), sp.zeros(n)  # K = q^{H/2}, H = 2m
    for a, m in enumerate(ms):
        K[a, a] = q**m
        if a > 0:  # E|m> = sqrt([j-m][j+m+1]) |m+1>
            E[a - 1, a] = sp.sqrt(qn(j - m) * qn(j + m + 1))
            F[a, a - 1] = E[a - 1, a]
    return ms, E, F, K


def coupled(j1, j2):
    m1s, E1_, F1_, K1 = irrep(j1)
    m2s, E2_, F2_, K2 = irrep(j2)
    kp = sp.kronecker_product
    Ki1, Ki2 = K1.inv(), K2.inv()
    DE = kp(E1_, K2) + kp(Ki1, E2_)
    DF = kp(F1_, K2) + kp(Ki1, F2_)
    DK = kp(K1, K2)
    basis = [(a, b) for a in m1s for b in m2s]
    # U_q(sl2): K E K^-1 = q E, [E,F] = (K^2 - K^-2)/(q - q^-1)
    check(f"P2 coproduct relations on V_{j1} x V_{j2}",
          sp.simplify(DK * DE * DK.inv() - q * DE) == sp.zeros(len(basis))
          and sp.simplify(DE * DF - DF * DE - (DK**2 - DK.inv() ** 2) / (q - 1 / q)) == sp.zeros(len(basis)))
    states = {}
    for J in [j1 + j2 - k for k in range(int(2 * min(j1, j2)) + 1)]:
        # highest weight: kernel of DE inside the M = J weight space
        idx = [k for k, (a, b) in enumerate(basis) if a + b == J]
        sub = DE[:, idx]
        ns = sp.Matrix(sub).nullspace(simplify=True)
        assert len(ns) == 1, (J, len(ns))
        v = sp.zeros(len(basis), 1)
        for t, k in enumerate(idx):
            v[k] = ns[0][t]
        # Only squared coefficients are used, so the overall sign (Condon-Shortley) is not fixed here.
        v = v / sp.sqrt(sp.simplify((v.T * v)[0]))
        v = sp.simplify(v)
        M = J
        states[(J, M)] = v
        while M > -J:
            w = DF * v
            w = sp.simplify(w / sp.sqrt(sp.simplify((w.T * w)[0])))
            M -= 1
            states[(J, M)] = w
            v = w
    return basis, states


def cg2(basis, states, m1, m2, J, M) -> sp.Expr:
    v = states.get((J, M))
    if v is None or m1 + m2 != M:
        return sp.Integer(0)
    return sp.factor(sp.simplify(v[basis.index((m1, m2))] ** 2))


def p2() -> dict:
    half, one = sp.Rational(1, 2), sp.Integer(1)
    basis, states = coupled(half, one)
    Js = [sp.Rational(3, 2), half]
    step1 = {J: cg2(basis, states, -half, one, J, half) for J in Js}
    step2 = {J: cg2(basis, states, half, 0, J, half) for J in Js}
    check("P2 step-1 completeness sum_J |C|^2 = 1", sp.simplify(sum(step1.values()) - 1) == 0)
    check("P2 step-2 completeness sum_J |C|^2 = 1", sp.simplify(sum(step2.values()) - 1) == 0)
    classical = {(sp.Rational(3, 2), 1): sp.Rational(1, 3), (half, 1): sp.Rational(2, 3),
                 (sp.Rational(3, 2), 2): sp.Rational(2, 3), (half, 2): sp.Rational(1, 3)}
    check("P2 q=1 equals classical SU(2) CG squares",
          all(sp.simplify((step1 if s == 1 else step2)[J].subs(q, 1) - val) == 0 for (J, s), val in classical.items()))
    W = {J: sp.factor(step1[J] * step2[J]) for J in Js}
    return {"step1_sq": {str(J): str(step1[J]) for J in Js}, "step2_sq": {str(J): str(step2[J]) for J in Js},
            "W_exact": {str(J): str(W[J]) for J in Js}, "y_expr": W[sp.Rational(3, 2)],
            "W_half_expr": W[half]}


def main() -> int:
    set_compute_dps(50)
    r1, r2 = p1(), p2()
    q0 = mp.mpf(q_at())
    me = mp.mpf(str(M_E_MEV))
    QC = mp.mpf(str(Q_BETA_MEV))
    hq, b2q = q0 - 1 / q0, q0 + 1 / q0
    hbar = 1 - 1 / q0
    E0 = {"production": me / (q0 * (q0 - 1)) / (1 - hbar**2), "order_zero": me / (q0 * (q0 - 1))}
    u2 = mp.mpf("7.3e-5")
    q0r = sp.Float(mp.nstr(q0, 50), 50)

    def ev(expr):
        return mp.mpf(str(sp.N(expr.subs(q, q0r), 50)))

    out = {"bean": "qou-cds1", "preregistration": "docs/audits/2026-12-22-cds1-preregistration-p1-p2.md",
           "q0": mp.nstr(q0, 30), "Q_beta_CODATA_MeV": mp.nstr(QC, 12), "pass_bar": "7.3e-5",
           "y_needed": {k: mp.nstr(QC / (hq * b2q / 2 * v), 15) for k, v in E0.items()}}
    for name, r in (("P1", r1), ("P2", r2)):
        y = ev(r["y_expr"])
        row = {k: v for k, v in r.items() if not k.endswith("_expr")}
        row["y_at_q0"] = mp.nstr(y, 20)
        for col, e0 in E0.items():
            qb = hq * b2q / 2 * y * e0
            rel = qb / QC - 1
            row[col] = {"Q_beta_MeV": mp.nstr(qb, 15), "rel": mp.nstr(rel, 10),
                        "within_1pct": bool(abs(rel) <= mp.mpf("0.01"))}
        row["primary_pass"] = bool(abs(mp.mpf(row["production"]["rel"])) <= u2)
        if name == "P2":
            row["W_half_at_q0_reported_not_scored"] = mp.nstr(ev(r["W_half_expr"]), 20)
        out[name] = row
    out["checks"] = {n: ok for n, ok in CHECKS}
    out["allChecksPass"] = all(ok for _, ok in CHECKS)
    for n, ok in CHECKS:
        print(f"[{'PASS' if ok else 'FAIL'}] {n}")
    for n in ("P1", "P2"):
        print(n, out[n]["y_exact"] if n == "P1" else out[n]["W_exact"], "y(q0) =", out[n]["y_at_q0"],
              "prod rel =", out[n]["production"]["rel"], "order0 rel =", out[n]["order_zero"]["rel"],
              "PASS" if out[n]["primary_pass"] else "miss")
    print("y needed:", out["y_needed"])
    from qou_substrate.witness import q0_stamped
    atomic_write_json(Path(__file__).resolve().parent / "qbeta-cds1-p1-p2.witness.json", _WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine="mpmath", q0_anchor="proton"), indent=2)
    return 0 if out["allChecksPass"] else 1


if __name__ == "__main__":
    raise SystemExit(main())
