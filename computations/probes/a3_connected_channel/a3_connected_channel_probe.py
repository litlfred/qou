#!/usr/bin/env python3
"""a3_connected_channel_probe.py — A >= 3 binding in the connected channel of the convention-D trace.

Bean qou-3q7t.  Preregistration: docs/audits/2026-12-05-a3-connected-channel.md §1 (written before
any A >= 3 number).  AUDIT ONLY, zero fit, nothing wired.  Exact arithmetic in Q(q) (sympy);
numbers at the proton pin with mpmath at 50 dps.

Rule: W_A = c^(A+1), c = s_1...s_{A-1} in H_A(q), s^2 = h s + 1.  P_conn keeps T_w with full
support.  C_A = tr_D(P_conn W_A) / tr_D(T_c), tr_D Ocneanu, tr 1 = 1, tr(a s_n b) = z tr(ab),
z = q^3/(q^2+1).  B_A = E+(A) C_A, E+(A) = m_e [3A/2][3A/2+1] / 3.
"""
from __future__ import annotations

import json
import sys
from functools import lru_cache
from pathlib import Path

import sympy as sp
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default

ROOT = Path(__file__).resolve().parents[3]
sys.path[:0] = [str(ROOT / "computations"), str(ROOT / "qou-mass/src/qou_mass/_internal")]

q = sp.symbols("q", positive=True)
h = q - 1 / q
z = q**3 / (q**2 + 1)


def smul(w, i):
    """Right-multiply permutation (tuple of images) by simple transposition s_i (0-based)."""
    w = list(w)
    w[i], w[i + 1] = w[i + 1], w[i]
    return tuple(w)


def length(w):
    return sum(1 for a in range(len(w)) for b in range(a + 1, len(w)) if w[a] > w[b])


def mul_T(x, i):
    """x * T_{s_i} for x = {perm: coeff}."""
    out = {}
    for w, c in x.items():
        ws = smul(w, i)
        if length(ws) > length(w):
            out[ws] = out.get(ws, 0) + c
        else:
            out[w] = out.get(w, 0) + h * c
            out[ws] = out.get(ws, 0) + c
    return {w: sp.cancel(c) for w, c in out.items() if sp.cancel(c) != 0}


def word_elem(n, letters):
    x = {tuple(range(n)): sp.Integer(1)}
    for i in letters:
        x = mul_T(x, i)
    return x


def reduced_word(w):
    """A reduced word (list of 0-based generator indices) for permutation w (right action)."""
    w, out = list(w), []
    while True:
        for i in range(len(w) - 1):
            if w[i] > w[i + 1]:
                w[i], w[i + 1] = w[i + 1], w[i]
                out.append(i)
                break
        else:
            return out[::-1]


@lru_cache(maxsize=None)
def tr_T(w):
    """Ocneanu trace of T_w, w in S_n (tuple), tr 1 = 1, tr(a T_top b) = z tr(ab), a, b in H_{n-1}.
    Coset form: w = v s_top s_{top-1} ... s_p with v in S_{n-1}, lengths adding."""
    n = len(w)
    if n == 1:
        return sp.Integer(1)
    p = w.index(n - 1)
    if p == n - 1:
        return tr_T(tuple(w[:-1]))
    v = w
    for i in range(p, n - 1):
        v = smul(v, i)
    assert v[-1] == n - 1 and length(w) == length(v) + (n - 1 - p)
    x = {tuple(v[:-1]): sp.Integer(1)}
    for i in range(n - 3, p - 1, -1):
        x = mul_T(x, i)
    return sp.cancel(z * tr_elem(x))


def tr_elem(x):
    return sp.cancel(sum(c * tr_T(w) for w, c in x.items()))


def canon_reduced(w):
    """Reduced word in which the top generator appears at most once (always exists in type A)."""
    return reduced_word(w)


def full_support(w):
    return set(reduced_word(w)) == set(range(len(w) - 1))


def connected(A):
    n = A
    c = list(range(n - 1))
    W = word_elem(n, c * (A + 1))
    conn = {w: v for w, v in W.items() if full_support(w)}
    (wc,) = word_elem(n, c).keys()
    trc = tr_T(wc)
    return sp.cancel(tr_elem(conn) / trc), sp.cancel(tr_elem(W) / trc), W


def qint(x):
    return (q**x - q**(-x)) / (q - 1 / q)


def main() -> int:
    import mpmath as mm
    from qou_substrate.precision import set_compute_dps
    set_compute_dps(50)
    from q_parameter import Q_MP
    from experimental_constants import M_E_MEV
    from codata_constants import (AME_B_DEUTERON_MEV_VALIDATION as BD, AME_B_TRITIUM_MEV_VALIDATION as BT,
                                  AME_B_HE3_MEV_VALIDATION as BH3, AME_B_HE4_MEV_VALIDATION as BH4)
    q0 = mm.mpf(Q_MP)
    me = mm.mpf(str(M_E_MEV))
    ame = {2: [("D", BD)], 3: [("T", BT), ("3He", BH3)], 4: [("4He", BH4)]}
    out = {}
    for A in (2, 3, 4):
        C, tot, W = connected(A)
        if A == 2:
            assert sp.simplify(C - (1 + h**2)) == 0, C
        Ceven = sp.cancel((C + C.subs(q, 1 / q)) / 2)
        J = qint(sp.Rational(3 * A, 2)) * qint(sp.Rational(3 * A, 2) + 1)
        f = lambda e: mm.mpf(str(sp.N(e.subs(q, sp.Float(str(q0), 60)), 55)))  # noqa: E731
        Ep = me * f(J) / 3
        Cv, Cev, totv = f(C), f(Ceven), f(tot)
        row = {"C_A_exact": str(sp.factor(C)), "C_A": mm.nstr(Cv, 15), "C_A_bar_even": mm.nstr(Cev, 15),
               "total_over_trc": mm.nstr(totv, 15), "E_plus_MeV": mm.nstr(Ep, 12),
               "B_primary_MeV": mm.nstr(Ep * Cv, 12), "B_arm_b_MeV": mm.nstr(Ep * Cev, 12),
               "n_terms": len(W), "n_connected_terms": sum(1 for w in W if full_support(w)), "vs_AME": {}}
        for name, B in ame[A]:
            B = mm.mpf(str(B))
            row["vs_AME"][name] = {"AME": mm.nstr(B, 10),
                                   "primary_pct": mm.nstr((Ep * Cv - B) / B * 100, 6),
                                   "arm_b_pct": mm.nstr((Ep * Cev - B) / B * 100, 6)}
        out[A] = row
        print(A, json.dumps(row, indent=1, ensure_ascii=False, default=_mpf_json_default))
    w = {"schema": "witness/v1", "scriptFile": "computations/probes/a3_connected_channel/a3_connected_channel_probe.py",
         "computation": "a3-connected-channel", "audit_only": True, "free_parameters": 0,
         "reads_measured_values": "comparison column only", "q0Anchor": "proton", "convention": "D",
         "result": out}
    from qou_substrate.witness import WitnessBuilder as _WB
    _WB.stamp_staleness_metadata(w, script_path=__file__, engine="mpmath", q0_anchor="proton")
    Path(__file__).with_name("a3_connected_channel_probe.witness.json").write_text(
        json.dumps(w, indent=1, ensure_ascii=False, default=_mpf_json_default) + "\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
