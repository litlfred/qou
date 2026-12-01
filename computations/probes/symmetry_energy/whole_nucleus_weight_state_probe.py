#!/usr/bin/env python3
"""
whole_nucleus_weight_state_probe.py -- does a T dependence survive outside cluster
decomposition? Whole-nucleus gamma-gamma words at A <= 4, fundamental slot k = 1.

Owner 2026-12-01 (F7 card on #10773), verbatim "1 3": option 1 is this test.

WHAT IS COMPUTED (no fitted constant)
-------------------------------------
W_A = nucleus_word(order, cell) from f2c_gg_bond_links_probe: nucleons at strands 3j..3j+2,
bond V^3 on strands 3j-1..3j+1 (the corpus's own word; 3A strands). At slot k = 1,
V_1^{(x)n} = (+)_J V_J (x) M_J, and the engine's coloured trace is Sum_J w_J tr_{M_J}(.).

  Markov state      w_J = [J+1]                    (production; control)
  weight-space state w_J = 1 if J >= |w| and J = w (mod 2), else 0, with w = Z - N

The weight-space state is the trace over the T_z = w/2 weight space: each V_J holds the
weight w exactly once when J >= |w| and J = w mod 2 (IsospinWeightMultiplicity.sum_twoRowDim).

NAMED CHOICE (owner card): strand weight u = +1, d = -1, so a proton (uud) has w = +1, a
neutron (udd) w = -1, and the nucleus w = #u - #d = Z - N. The weight state is defined only at
the fundamental slot; higher slots would need a further choice and are not used.

  R^_1(W) = phi(1) J(W^dag W) / J(W)^2   (the production normalisation, state phi)
  M_1(W)  = tau(P_1) [f(1/R^_1) - f(1)]  (slot-1 term of the scored form S)
  B_1     = Sum_i M_1(nucleon_i) - M_1(W_A)

Free nucleons are evaluated in the same state (p: w = +1, n: w = -1). Cells: G (bare V^3
nucleons, p = n, so the ONLY flavour dependence is the state) and P (typed words).
AME is a comparison only.
"""
from __future__ import annotations

import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parent.parent
REPO = COMP.parent
for _p in (str(COMP), str(COMP / "substrate"), str(COMP / "qbeta"), str(COMP / "probes" / "mtower"),
           str(REPO / "tools" / "qou-substrate" / "python")):
    if _p not in sys.path:
        sys.path.insert(0, _p)

import mpmath as mp  # noqa: E402

WORK_DPS = 90
import f2c_gg_bond_links_probe as F2C  # noqa: E402
mp.mp.dps = WORK_DPS
import codata_2022_source as CODATA  # noqa: E402
import mtower_fusion_engine as E  # noqa: E402
from flint import arb  # noqa: E402
from _li_2_q_util import load_q_50dps  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

X = F2C.X
ISOBARS = {2: (0, 1, 2), 3: (0, 1, 2, 3), 4: (0, 1, 2, 3, 4)}


def to_mp(a):
    return mp.mpf(a.mid().str(WORK_DPS, radius=False))


def qtrace_w(k, n, letters, weight):
    tot = arb(0)
    for J, plist in E._paths(k, n).items():
        wJ = weight(J)
        if wJ == 0:
            continue
        d = len(plist)
        P = None
        for g, cp, cm in letters:
            L = E._ops(k, n, g, 1)[J] * cp + E._ops(k, n, g, -1)[J] * cm
            P = L if P is None else P * L
        tr = arb(d) if P is None else sum((P[i, i] for i in range(d)), arb(0))
        tot += wJ * tr
    return tot


def J_w(word, n, H, weight):
    A, B = E.framing(1)
    letters = []
    for c, d, g in word:
        beta = -d / H
        letters.append((g, (1 - beta) * B, beta / B))
    return A ** n * qtrace_w(1, n, letters, weight)


def main() -> int:
    q = load_q_50dps()[0]
    h = q - 1 / q
    E.set_q(mp.nstr(q, WORK_DPS))
    H = E.Q() - 1 / E.Q()

    def f(x):
        tot, t, step = mp.mpf(0), x / q, q ** -2
        while True:
            term = mp.log1p(t)
            tot += term
            if term < mp.mpf(10) ** (-(WORK_DPS + 5)):
                break
            t *= step
        return h * tot

    tau1 = (q ** 2 - q ** -2) / (q - 1 / q) / ((q ** 2 - q ** -2) / (q - 1 / q))  # [2]/[2] = 1
    f1 = f(mp.mpf(1))

    def conv(w):
        return [(1, arb(mp.nstr(d, WORK_DPS)), g) for c, d, g in X.shift(w)[0]]

    def markov(J):
        return E.qint(J + 1)

    def wstate(w):
        return lambda J: arb(1) if (J >= abs(w) and (J - w) % 2 == 0) else arb(0)

    cache = {}

    def M1(word, weight, key):
        if key in cache:
            return cache[key]
        n = X.strands(X.shift(word)[0])
        a = J_w(conv(word), n, H, weight)
        b = J_w(conv(X.dag(word) + word), n, H, weight)
        one = qtrace_w(1, n, [], weight)
        r = to_mp(one * b / a ** 2)
        v = tau1 * (f(1 / r) - f1), r
        cache[key] = v
        return v

    qbeta = mp.mpf(str(CODATA.Q_BETA_MEV_DERIVED_FROM_AME))
    rows = []
    # control: Markov whole-nucleus slot-1 R^ for the single-nucleon G piece equals the production engine value
    for A, zs in ISOBARS.items():
        for Z in zs:
            N = A - Z
            w = Z - N
            order = ["p"] * Z + ["n"] * N
            for cell in ("G", "P"):
                W = F2C.nucleus_word(order, cell)
                out = {}
                for sname, sw, nucw in (("markov", markov, None), ("weight", wstate(w), None)):
                    Mb, Rb = M1(W, sw, (cell, A, Z, sname, "W"))
                    free = mp.mpf(0)
                    for fl in order:
                        base = F2C.WG if cell == "G" else (F2C.WP if fl == "p" else F2C.WN)
                        ws = markov if sname == "markov" else wstate(1 if fl == "p" else -1)
                        free += M1(base, ws, (cell, fl, sname, "free"))[0]
                    B = free - Mb
                    out[sname] = {"B1_dimensionless": mp.nstr(B, 20), "B1_MeV_Q_beta(n)": mp.nstr(B * qbeta, 12),
                                  "R1_whole": mp.nstr(Rb, 20)}
                rows.append({"A": A, "Z": Z, "N": N, "w": w, "T": mp.nstr(mp.mpf(abs(w)) / 2, 3), "cell": cell,
                             "order": "".join(order), **out})
                print(f"A={A} Z={Z} N={N} w={w:+d} cell {cell}: B1 markov {mp.nstr(B and mp.mpf(out['markov']['B1_MeV_Q_beta(n)']), 8):>14}"
                      f"   B1 weight {mp.nstr(mp.mpf(out['weight']['B1_MeV_Q_beta(n)']), 8):>14} MeV", flush=True)

    # T dependence at fixed A, weight state, per cell: B1(T) - B1(T_min)
    sym = {}
    for cell in ("G", "P"):
        for A in ISOBARS:
            rs = [r for r in rows if r["A"] == A and r["cell"] == cell]
            bmin = max(rs, key=lambda r: -int(abs(r["w"])))
            b0 = mp.mpf(bmin["weight"]["B1_MeV_Q_beta(n)"])
            sym[f"{cell}{A}"] = {f"Z={r['Z']}": mp.nstr(mp.mpf(r["weight"]["B1_MeV_Q_beta(n)"]) - b0, 10) for r in rs}
    print("weight-state B1(T) - B1(T_min) [MeV, Q_beta(n)]:", sym)

    wb = WitnessBuilder("whole-nucleus-weight-state", engine="python-flint arb + mpmath")
    wb.set_description("Whole-nucleus gamma-gamma words at A <= 4, slot k = 1: Markov state vs the T_z weight-space "
                       "state (named choice u = +1, d = -1). Diagnostic only; nothing scored.")
    wb.add_assertion("rows_computed", computed=str(len(rows)), expected=str(2 * sum(len(z) for z in ISOBARS.values())),
                     tolerance="0")
    for k, v in {"rows": rows, "weight_state_B1_minus_Tmin_MeV": sym, "unit": "Q_beta(n) (scored unit)",
                 "named_choice": "strand weight u = +1, d = -1 at the fundamental slot (owner card option 1)",
                 "scope": "slot k = 1 only; whole-nucleus words (no cluster decomposition); A <= 4"}.items():
        wb.add_data(k, v)
    from q_parameter import Q_50_DIGIT_STR
    wb.save({"q0Anchor": "proton", "q0Value": Q_50_DIGIT_STR})
    return 0


if __name__ == "__main__":
    sys.exit(main())
