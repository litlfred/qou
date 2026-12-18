"""Centre chart E_Z against the trace (herm) chart on the production words (gap B1/B5, 2026-12-07).

Preregistered in PREREGISTRATION.md (same directory), committed before this run. Same words, q0, engine and
slot function as computations/mtower_colour_fidelity.py. For each piece and colour k:

    Rc_k = [k+1]^n Sum_J [J+1] t_J^2/d_J / J_k(W)^2          (production centre chart)
    Rh_k = [k+1]^n J_k(W^+ W) / J_k(W)^2                    (trace chart, W^+ the reversed word)
    O_k  = Sum_J [J+1] A^2n |M_J - (tr M_J/d_J) 1|_F^2       (off-centre energy)

and checks the Pythagoras identity J_k(W^+ W) = J_k(E_Z W^+ E_Z W) + O_k (Lean
QOU/MassTheory/MTower/CentreTraceChart.lean, `pythagoras`). Arithmetic: python-flint arb (360 bits) and
mpmath at 90 digits; no floating point, no fitting. No measured value is used.
"""
from __future__ import annotations

import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[3]
for _p in (str(REPO / "computations"), str(REPO / "computations" / "substrate"), str(REPO / "computations" / "qbeta"),
           str(REPO / "computations" / "probes" / "mtower"), str(REPO / "tools" / "qou-substrate" / "python")):
    if _p not in sys.path:
        sys.path.insert(0, _p)

import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402

import f2c_gg_bond_links_probe as F2C  # noqa: E402
import mtower_fusion_engine as E  # noqa: E402
from flint import arb  # noqa: E402
from _divided_power_commring import colour_weight_ladder_mpf, qi_ladder_mpf, slot_f_commring_mpf  # noqa: E402
from _li_2_q_util import load_q_50dps  # noqa: E402
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[4] / "tools" / "qou-substrate" / "python"))
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)

WORK_DPS = 90
set_compute_dps(WORK_DPS)  # canonical precision setter (qou_substrate.precision)
K = int(sys.argv[1]) if len(sys.argv) > 1 else 6
X = F2C.X
NUCLEI = tuple((_lab, *_nuclide(_lab).zn) for _lab in ("2H", "3H", "3He", "4He"))


def to_mp(a):
    return mp.mpf(a.mid().str(WORK_DPS, radius=False))


def rad(a):
    return mp.mpf(a.rad().str(5, radius=False))


def channels(word, k, n, h):
    """{J: (d_J, t_J, frob_J)} with t_J = A^n tr M_J and frob_J = A^2n tr(M_J^T M_J), M_J = rho_J(W)."""
    A, B = E.framing(k)
    letters = [(g, (1 + d / h) * B, (-d / h) / B) for c, d, g in word]
    out = {}
    for J, plist in E._paths(k, n).items():
        dJ = len(plist)
        P = None
        for g, cp, cm in letters:
            L = E._ops(k, n, g, 1)[J] * cp + E._ops(k, n, g, -1)[J] * cm
            P = L if P is None else P * L
        if P is None:
            tr, fr = arb(dJ), arb(dJ)
        else:
            tr = sum((P[i, i] for i in range(dJ)), arb(0))
            fr = sum((P[i, j] * P[i, j] for i in range(dJ) for j in range(dJ)), arb(0))
        out[J] = (dJ, A ** n * tr, A ** (2 * n) * fr)
    return out


def main():
    q = load_q_50dps()[0]
    E.set_q(mp.nstr(q, WORK_DPS))
    H = E.Q() - 1 / E.Q()
    h = q - 1 / q
    qis = qi_ladder_mpf(q + 1 / q, K + 2)
    tau = colour_weight_ladder_mpf(q, K)

    def f(x):
        return slot_f_commring_mpf(x, q, 1 / q, eps=mp.mpf(10) ** -(WORK_DPS + 5))

    f1 = f(mp.mpf(1))

    def conv(w):
        return [(1, arb(mp.nstr(d, WORK_DPS)), g) for c, d, g in X.shift(w)[0]]

    pieces = {"p": F2C.WP, "n": F2C.WN, "G": F2C.WG,
              "bond.p": F2C.bond(0) + F2C.shifted(F2C.WP, 1),
              "bond.n": F2C.bond(0) + F2C.shifted(F2C.WN, 1),
              "bond.G": F2C.bond(0) + F2C.shifted(F2C.WG, 1)}
    words = {}
    for nm, w in pieces.items():
        words[nm] = (conv(w), conv(X.dag(w) + w), X.strands(X.shift(w)[0]))
    for Y in ("p", "n", "G"):
        sw = F2C.shifted(X.shift(pieces[Y])[0], 1)
        cw = [(1, arb(mp.nstr(d, WORK_DPS)), g) for c, d, g in sw]
        words["spect." + Y] = (cw, None, X.strands(sw))

    print(f"q0 = {mp.nstr(q, 30)}   K = {K}")
    print("piece    n  k   Rc_k (centre)              Rh_k (trace)               Rh/Rc - 1        "
          "pyth. residual  radius")
    Mc, Mh, worst = {}, {}, mp.mpf(0)
    for nm, (cw, cdw, n) in words.items():
        tc, th = mp.mpf(0), mp.mpf(0)
        for k in range(1, K + 1):
            ch = channels(cw, k, n, H)
            j = sum((E.qint(J + 1) * t for J, (d, t, fr) in ch.items()), arb(0))
            cen = sum((E.qint(J + 1) * t * t / d for J, (d, t, fr) in ch.items()), arb(0))
            off = sum((E.qint(J + 1) * (fr - t * t / d) for J, (d, t, fr) in ch.items()), arb(0))
            herm = sum((E.qint(J + 1) * fr for J, (d, t, fr) in ch.items()), arb(0))
            if cdw is not None:   # independent check: the production herm route J_k(W^+ W) on the doubled word
                herm_word = E.J_hecke(cdw, k, n, H)
                ra = herm_word - cen - off          # in arb: the identity holds iff this ball contains 0
                res, rr = to_mp(ra), rad(ra)
                worst = max(worst, abs(res) - rr)
            else:
                res, rr = mp.mpf(0), mp.mpf(0)
            jm = to_mp(j)
            nk = (qis[k + 1] if k + 1 < len(qis) else (q ** (k + 1) - q ** -(k + 1)) / h) ** n
            Rc = nk * to_mp(cen) / jm ** 2
            Rh = nk * to_mp(herm) / jm ** 2
            tc += tau[k] * (f(1 / Rc) - f1)
            th += tau[k] * (f(1 / Rh) - f1)
            print(f"{nm:>8} {n}  {k}   {mp.nstr(Rc, 22):>24}   {mp.nstr(Rh, 22):>24}   "
                  f"{mp.nstr(Rh / Rc - 1, 10):>14}   {mp.nstr(res, 3):>10}  {mp.nstr(rr, 3)}", flush=True)
        Mc[nm], Mh[nm] = tc, th
    print(f"Pythagoras: max(|residual| - radius) = {mp.nstr(worst, 5)} (<= 0 means the identity holds within the balls)")
    print(f"\nTower partial sums M_K (K = {K}) and dimensionless bindings B (common strand space), both charts")
    for nm in words:
        print(f"  M[{nm:>8}]  centre {mp.nstr(Mc[nm], 20):>26}   trace {mp.nstr(Mh[nm], 20):>26}")
    for cell in ("P", "G"):
        for nuc, Z, N in NUCLEI:
            order = F2C.flavours(Z, N)
            bc, bh = mp.mpf(0), mp.mpf(0)
            for Y in order[1:]:
                YY = "G" if cell == "G" else Y
                bc += Mc["spect." + YY] - Mc["bond." + YY]
                bh += Mh[YY] - Mh["bond." + YY]   # trace chart: idle strand is invisible (Markov), spect = bare
            print(f"  B({nuc:>3}, {cell})  centre {mp.nstr(bc, 15):>22}   trace {mp.nstr(bh, 15):>22}   "
                  f"trace/centre {mp.nstr(bh / bc, 10)}")
    # Markov check for the trace chart: the spectator word's trace chart equals the bare piece's.
    print("\nIdle-strand check (Lean `traceChart_idle`): trace chart of spect.Y vs Y, k = 1..K")
    for Y in ("p", "n", "G"):
        cw, _, n = words[Y]
        sw, _, n1 = words["spect." + Y]
        dev = mp.mpf(0)
        for k in range(1, K + 1):
            a, b = channels(cw, k, n, H), channels(sw, k, n1, H)
            ja = to_mp(sum((E.qint(J + 1) * t for J, (d, t, fr) in a.items()), arb(0)))
            jb = to_mp(sum((E.qint(J + 1) * t for J, (d, t, fr) in b.items()), arb(0)))
            ha = to_mp(sum((E.qint(J + 1) * fr for J, (d, t, fr) in a.items()), arb(0)))
            hb = to_mp(sum((E.qint(J + 1) * fr for J, (d, t, fr) in b.items()), arb(0)))
            br = qis[k + 1]
            dev = max(dev, abs(br ** n1 * hb / jb ** 2 / (br ** n * ha / ja ** 2) - 1))
        print(f"  {Y}: max |Rh(spect)/Rh(bare) - 1| = {mp.nstr(dev, 5)}")
    # Not preregistered (context for N23, added after the preregistered run): braid-class invariance.
    # Conjugate by sigma_0: letters (1, 0, 0) = sigma_0 and (1, -h, 0) = sigma_0^-1 (J_hecke: d = 0 -> sigma,
    # d = -h -> sigma^-1). The centre chart is a class function; the trace chart need not be.
    print("\nNOT PREREGISTERED: conjugation by sigma_0, max over k = 1..3 of |R(g W g^-1)/R(W) - 1|")
    for Y in ("p", "n", "G"):
        cw, _, n = words[Y]
        conj = [(1, arb(0), 0)] + cw + [(1, -H, 0)]
        dc, dh = mp.mpf(0), mp.mpf(0)
        for k in range(1, 4):
            vals = []
            for ww in (cw, conj):
                ch = channels(ww, k, n, H)
                j = to_mp(sum((E.qint(J + 1) * t for J, (d, t, fr) in ch.items()), arb(0)))
                cen = to_mp(sum((E.qint(J + 1) * t * t / d for J, (d, t, fr) in ch.items()), arb(0)))
                her = to_mp(sum((E.qint(J + 1) * fr for J, (d, t, fr) in ch.items()), arb(0)))
                vals.append((cen / j ** 2, her / j ** 2))
            dc = max(dc, abs(vals[1][0] / vals[0][0] - 1))
            dh = max(dh, abs(vals[1][1] / vals[0][1] - 1))
        print(f"  {Y}: centre chart {mp.nstr(dc, 5)}   trace chart {mp.nstr(dh, 5)}")


if __name__ == "__main__":
    main()
