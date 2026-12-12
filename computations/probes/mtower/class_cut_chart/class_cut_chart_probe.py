"""Class-invariant AND cut-law chart search on the production words (2026-12-07).

Preregistered in PREREGISTRATION.md (same directory), committed before this script was written.
Candidates (Rhat_k = [k+1]^n Q_k / J_k^2):
    Z      Q = Sum_J [J+1] t_J^2/d_J              (production centre chart)
    h      Q = J_k(W^+ W),  W^+ reversed word      (trace chart, QOU_MTOWER_CHART=herm)
    sq     Q = J_k(W W)
    iota   Q = J_k(W^* W),  sigma -> sigma^-1, reversed (group-algebra star = bar dagger on these words)
    omega  Q = J_k(W^w W),  sigma -> -sigma^-1, reversed (Hecke sign twist s -> h - s)
Checks: (i) conjugation, (ii) cut law on two-piece chains, (iii) idle strand, N1-N3 non-degeneracy,
(iv) bindings, (v) word vs operator. Lean: QOU/MassTheory/MTower/ClassCutChart.lean.
Arithmetic: python-flint arb (360 bits) for every identity check; mpmath at 90 digits (set_compute_dps)
only for the slot function f. No floating point, no fitting, no measured value.
Run: python3 computations/probes/mtower/class_cut_chart/class_cut_chart_probe.py [K]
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
from _divided_power_commring import colour_weight_ladder_mpf, slot_f_commring_mpf  # noqa: E402
from _li_2_q_util import load_q_50dps  # noqa: E402
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[4] / "tools" / "qou-substrate" / "python"))
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)

WORK_DPS = 90
set_compute_dps(WORK_DPS)
K = int(sys.argv[1]) if len(sys.argv) > 1 else 6
KC = 3                      # colours for the conjugation and cut-law checks
X = F2C.X
NUCLEI = tuple((_lab, *_nuclide(_lab).zn) for _lab in ("2H", "3H", "3He", "4He"))
CANDS = ("Z", "h", "sq", "iota", "omega")


def to_mp(a):
    return mp.mpf(a.mid().str(WORK_DPS, radius=False))


def framed(word, k, H):
    """Hecke letters (c, d, g) -> engine letters (g, alpha B, beta / B)."""
    _, B = E.framing(k)
    out = []
    for c, d, g in word:
        beta = -d / H
        out.append((g, (1 - beta) * B, beta / B))
    return out


def dagger(name, L, k):
    """Dagger of a framed letter list (an element of the braid group algebra, framed by phi_B)."""
    _, B = E.framing(k)
    B2 = B * B
    if name == "h":
        return list(reversed(L))
    if name == "sq":
        return list(L)
    if name == "iota":   # alpha sigma + beta sigma^-1 -> alpha sigma^-1 + beta sigma, framed
        return [(g, cm * B2, cp / B2) for g, cp, cm in reversed(L)]
    if name == "omega":
        return [(g, -cm * B2, -cp / B2) for g, cp, cm in reversed(L)]
    raise ValueError(name)


def rhat(name, word, k, n, H):
    """arb ball of Rhat_k for candidate `name` on a Hecke word."""
    L = framed(word, k, H)
    if name == "Z":
        j, num = E.centre_fidelity(word, k, n, H)
    else:
        j = E.qtrace(k, n, L)
        num = E.qtrace(k, n, dagger(name, L, k) + L)
    return E.qint(k + 1) ** n * num / (j * j)


def ok(ball):
    return ball.contains(0)


def worst(balls):
    """max |mid| and max radius over a list of arb balls, and whether every ball contains 0."""
    m = max(abs(to_mp(b)) for b in balls)
    r = max(mp.mpf(b.rad().str(5, radius=False)) for b in balls)
    return m, r, all(ok(b) for b in balls)


def main():
    q = load_q_50dps()[0]
    E.set_q(mp.nstr(q, WORK_DPS))
    H = E.Q() - 1 / E.Q()
    tau = colour_weight_ladder_mpf(q, K)

    def f(x):
        return slot_f_commring_mpf(x, q, 1 / q, eps=mp.mpf(10) ** -(WORK_DPS + 5))

    f1 = f(mp.mpf(1))

    def conv(w):
        return [(1, arb(mp.nstr(d, WORK_DPS)), g) for c, d, g in X.shift(w)[0]]

    base = {"p": F2C.WP, "n": F2C.WN, "G": F2C.WG}
    bonds = {"bond." + Y: F2C.bond(0) + F2C.shifted(w, 1) for Y, w in base.items()}
    words = {}
    for nm, w in list(base.items()) + list(bonds.items()):
        cw = conv(w)
        words[nm] = (cw, X.strands(X.shift(w)[0]))
    for Y in ("p", "n", "G"):
        sw = F2C.shifted(X.shift(base[Y])[0], 1)
        words["spect." + Y] = ([(1, arb(mp.nstr(d, WORK_DPS)), g) for c, d, g in sw], X.strands(sw))
    print(f"q0 = {mp.nstr(q, 30)}   K = {K}   KC = {KC}")
    print("letters per piece:", {nm: len(w) for nm, (w, n) in words.items()})

    sig = lambda g: (1, arb(0), g)          # sigma_g      (d = 0)
    sinv = lambda g: (1, -H, g)             # sigma_g^-1   (d = -h)
    conjs = {"s0": ([sig(0)], [sinv(0)]), "s0^-1": ([sinv(0)], [sig(0)]), "s1": ([sig(1)], [sinv(1)]),
             "s0 s1^-1": ([sig(0), sinv(1)], [sig(1), sinv(0)])}

    # (i) class invariance
    print("\n(i) class invariance: Rhat(y W y^-1) - Rhat(W), pieces p n G bond.*, y in", list(conjs), f"k = 1..{KC}")
    res_i = {}
    for c in CANDS:
        balls, rel = [], mp.mpf(0)
        for nm in ("p", "n", "G", "bond.p", "bond.n", "bond.G"):
            cw, n = words[nm]
            for k in range(1, KC + 1):
                r0 = rhat(c, cw, k, n, H)
                for yn, (y, yi) in conjs.items():
                    r1 = rhat(c, y + cw + yi, k, n, H)
                    balls.append(r1 - r0)
                    rel = max(rel, abs(to_mp(r1) / to_mp(r0) - 1))
        m, r, allok = worst(balls)
        res_i[c] = allok
        print(f"  {c:>5}: {'PASS' if allok else 'FAIL'}   max|diff| = {mp.nstr(m, 4)}  max radius = {mp.nstr(r, 3)}"
              f"   max relative move = {mp.nstr(rel, 4)}", flush=True)

    # (ii) cut law on two-piece chains x = Y1 . shift(bond.Y2, 2) (one shared strand)
    print(f"\n(ii) cut law on x = Y1 . shift(bond.Y2, 2), k = 1..{KC}")
    res_ii = {}
    pairs = (("p", "n"), ("n", "p"), ("G", "G"))
    chains = {}
    for Y1, Y2 in pairs:
        xw = X.shift(base[Y1])[0] + F2C.shifted(X.shift(bonds["bond." + Y2])[0], 2)
        chains[(Y1, Y2)] = ([(1, arb(mp.nstr(d, WORK_DPS)), g) for c, d, g in xw], X.strands(xw))
    # Normalisation: Rhat = [k+1]^n Q / J^2 is the ratio of the NORMALISED Markov trace tau = J/[k+1]^n, for which
    # chain_tr / chain_paired_tr give tau(x) = tau(Y1) tau(bond.Y2): so Rhat(x) = Rhat(Y1) Rhat(bond.Y2) with NO
    # interface factor. The preregistered bar carried the factor [k+1] of chart_chain_normalised, which applies
    # to c^N times the normalised ratio, not to Rhat. Both are printed; the gate uses the normalised form, and
    # the preregistered form is reported as preregistered (its defect is exactly [k+1] - 1 when (ii) holds).
    res_ii_pre = {}
    for c in CANDS:
        balls, balls_pre, rel = [], [], mp.mpf(0)
        for (Y1, Y2), (xw, nx) in chains.items():
            for k in range(1, KC + 1):
                a = rhat(c, words[Y1][0], k, words[Y1][1], H)
                b = rhat(c, words["bond." + Y2][0], k, words["bond." + Y2][1], H)
                x = rhat(c, xw, k, nx, H)
                balls.append(x - a * b)
                balls_pre.append(E.qint(k + 1) * x - a * b)
                rel = max(rel, abs(to_mp(x) / to_mp(a * b) - 1))
        m, r, allok = worst(balls)
        mp_, _, okpre = worst(balls_pre)
        res_ii[c] = allok
        res_ii_pre[c] = okpre
        print(f"  {c:>5}: Rhat(x) = Rhat(Y1) Rhat(bond.Y2): {'PASS' if allok else 'FAIL'}   max|diff| = {mp.nstr(m, 4)}"
              f"  max radius = {mp.nstr(r, 3)}   max relative defect = {mp.nstr(rel, 4)}   "
              f"| preregistered [k+1]-form: {'PASS' if okpre else 'FAIL'} (max|diff| {mp.nstr(mp_, 4)})", flush=True)

    # (iii) idle strand, and the full chart table for N1-N3 and (iv)
    print(f"\n(iii) idle strand: Rhat(spect.Y) - Rhat(Y), Y in p n G, k = 1..{K}")
    R = {c: {} for c in CANDS}
    for c in CANDS:
        for nm, (cw, n) in words.items():
            R[c][nm] = [rhat(c, cw, k, n, H) for k in range(1, K + 1)]
    res_iii = {}
    for c in CANDS:
        balls = [R[c]["spect." + Y][i] - R[c][Y][i] for Y in ("p", "n", "G") for i in range(K)]
        m, r, allok = worst(balls)
        res_iii[c] = allok
        print(f"  {c:>5}: {'PASS' if allok else 'FAIL'}   max|diff| = {mp.nstr(m, 4)}  max radius = {mp.nstr(r, 3)}")

    print(f"\nNon-degeneracy over the 9 pieces, k = 1..{K}: N1 not constant, N2 Rhat > 0, N3 Rhat >= 1; "
          f"x = 1/Rhat in the disc |x| < q0")
    res_n = {}
    for c in CANDS:
        vals = [(nm, i + 1, to_mp(R[c][nm][i])) for nm in words for i in range(K)]
        n1 = len({mp.nstr(v, 20) for _, _, v in vals}) > 1
        neg = [(nm, k) for nm, k, v in vals if v <= 0]
        below = [(nm, k) for nm, k, v in vals if v < 1]
        outdisc = [(nm, k) for nm, k, v in vals if v <= 0 or 1 / v >= q]
        res_n[c] = (n1, not neg, not below, not outdisc)
        print(f"  {c:>5}: N1 {'PASS' if n1 else 'FAIL'}  N2 {'PASS' if not neg else 'FAIL'}"
              f"  N3 {'PASS' if not below else 'FAIL'}  disc {'ok' if not outdisc else 'out'}")
        if neg:
            print(f"         Rhat <= 0 at {neg}")
        if below and not neg:
            print(f"         Rhat < 1 at {below}")
        elif below:
            print(f"         Rhat < 1 at {len(below)} (piece, k)")
        if outdisc:
            print(f"         x outside the disc at {outdisc}")
    print("\nChart values Rhat_k (k = 1..3) on the bare pieces")
    for nm in ("p", "n", "G", "bond.p", "bond.n", "bond.G"):
        print(f"  {nm:>7}: " + "   ".join(f"{c} " + ", ".join(mp.nstr(to_mp(R[c][nm][i]), 8) for i in range(3))
                                     for c in CANDS))

    # (iv) bindings (reported, not gated), for every candidate with x in the disc on every piece
    print(f"\n(iv) dimensionless bindings B (K = {K} partial sums), cells P and G")
    M = {}
    for c in CANDS:
        if not res_n[c][3]:
            print(f"  {c:>5}: not computed (x leaves the disc of f; listed above)")
            continue
        M[c] = {nm: sum((tau[i + 1] * (f(1 / to_mp(R[c][nm][i])) - f1) for i in range(K)), mp.mpf(0))
                for nm in words}
    for cell in ("P", "G"):
        for nuc, Zn, Nn in NUCLEI:
            order = F2C.flavours(Zn, Nn)
            row = []
            for c in M:
                b = mp.mpf(0)
                for Y in order[1:]:
                    YY = "G" if cell == "G" else Y
                    b += M[c]["spect." + YY] - M[c]["bond." + YY]
                row.append(f"{c} {mp.nstr(b, 10)}")
            print(f"  B({nuc:>3}, {cell})  " + "   ".join(row))

    # (v) word vs operator: colour 1, n = 3, W = sigma_1, r in ker rho_1 phi_B
    print("\n(v) word vs operator: Q(W + r) - Q(W) at colour 1, n = 3, W = sigma_1, rho_1(phi_B r) = 0")
    k, n = 1, 3
    _, B = E.framing(k)
    l1, l2 = B * E.lam(k, 0, 1), B * E.lam(k, 2, 1)

    def tau_el(el):     # el = [(coef, [(g, +-1), ...])] in the unframed group algebra
        tot = arb(0)
        for cf, w in el:
            L = [(g, B, arb(0)) if e == 1 else (g, arb(0), 1 / B) for g, e in w]
            tot += cf * E.qtrace(k, n, L)
        return tot

    def mul(x, y):
        return [(a * b, u + v) for a, u in x for b, v in y]

    def dag(name, el):
        if name == "h":
            return [(cf, list(reversed(w))) for cf, w in el]
        z = 1 if name == "iota" else -1
        return [(cf * z ** len(w), [(g, -e) for g, e in reversed(w)]) for cf, w in el]

    # r = sigma_0^2 - (l1 + l2) sigma_0 + l1 l2, so phi_B(r) = (B sigma_0 - l1)(B sigma_0 - l2) and rho_1(phi_B r) = 0.
    # (PREREGISTRATION.md wrote (sigma_0 - l1/B)(sigma_0 - l2/B); that does not meet its own stated condition
    # rho_1(phi_B r) = 0. The stated condition is what is implemented; the check line below verifies it.)
    r = [(arb(1), [(0, 1), (0, 1)]), (-(l1 + l2), [(0, 1)]), (l1 * l2, [])]
    W = [(arb(1), [(1, 1)])]
    print(f"  check rho(r) = 0: tau(r) = {tau_el(r).str(5)}, tau(r sigma_1) = {tau_el(mul(r, W)).str(5)}")
    for name in ("h", "iota", "omega"):
        Wr = W + r
        dq = tau_el(mul(dag(name, Wr), Wr)) - tau_el(mul(dag(name, W), W))
        print(f"  {name:>5}: Q(W + r) - Q(W) = {dq.str(12)}   {'operator-level' if ok(dq) else 'word-level'}")

    print("\nSummary (preregistered gate: (i), (ii), (iii), N1, N2)")
    for c in CANDS:
        n1, n2, n3, disc = res_n[c]
        gate = res_i[c] and res_ii[c] and res_iii[c] and n1 and n2
        print(f"  {c:>5}: (i) {res_i[c]!s:>5}  (ii) {res_ii[c]!s:>5}  (iii) {res_iii[c]!s:>5}  N1 {n1!s:>5}  "
              f"N2 {n2!s:>5}  N3 {n3!s:>5}  -> {'answers the question' if gate else 'does not'}")


if __name__ == "__main__":
    main()
