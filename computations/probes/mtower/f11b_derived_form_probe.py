"""F11b: derive the carried M_tower form from the ruled principles (no selection by binding).

Owner, 2026-11-30 (relayed by the lead): "i thought we had average dual to color character or other
avering..." and "i only want derived. i worried agent it fitting". Card 1 (Q1 carried) revoked: any carried
form must pass the (framed) Markov moves and conjugation.

Steps (each proved / refuted / left as a named choice):
  (i)   invariance  -> coloured RT traces (link chart J_k, writhe-corrected; ribbon chart J^fr_k);
  (ii)  extensivity -> f on canonical connected-sum pieces with the unknot-normalised J~_k = J_k/[k+1];
  (iii) vacuum      -> the unknot has J~ = 1; g = f - f(1) removes it; the global [k+1] is the vacuum;
  (iv)  polylog     -> f = -Li2^q(-.) = Tr_{M(-rho)} ln(1+xK)/qdim (F10, Lean);
  (v)   orientation -> r_k vs 1/r_k: reported, not chosen;
  (vi)  colour sum  -> uniform telescoping sum over k: reported, not chosen.
Evaluated with the gamma-gamma bond V(s)^3 (F2c cells P and G); single-crossing words as a diagnostic.
AME after the fact, diagnostic only.

Run from the repository root:
    python3 computations/probes/mtower/f11b_derived_form_probe.py [KMAX]
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f2c_gg_bond_links_probe as F2C  # noqa: E402  (F6b engine, gg bond, cells)

T, mp, X, M = F2C.T, F2C.mp, F2C.X, F2C.M
q, h = F2C.q, F2C.h
ONE, ZERO = mp.mpf(1), mp.mpf(0)
f = M.tower_term_li2q
KMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 4
from qou_substrate.constants import Q_NEUTRON_MEV_STR as _Q_N_STR  # noqa: E402  Q_beta(n) = m_n - m_p - m_e, one source (bean qou-q5pf)
E0 = mp.mpf(_Q_N_STR)
AME = {"2H": "2.224566", "3H": "8.481798", "3He": "7.718043", "4He": "28.295673", "12C": "92.161726"}
br, Jw, Jfr_w, bond, shifted = F2C.br, F2C.Jw, F2C.Jfr_w, F2C.bond, F2C.shifted
WP, WN, WG = F2C.WP, F2C.WN, F2C.WG


def e(v, d=12):
    return mp.nstr(v, d)


def g(x):
    return f(x) - f(ONE)


def Jt(word, k, chart="link"):
    """Unknot-normalised coloured trace J~_k = J_k / [k+1] (k >= 1), J~_0 = 1."""
    if k == 0:
        return ONE
    return (Jw(word, k) if chart == "link" else Jfr_w(word, k)) / br(k + 1)


def tower(word, t, chart="link"):
    out, tot = [], ZERO
    for k in range(1, KMAX + 1):
        r = Jt(word, k, chart) / Jt(word, k - 1, chart)
        assert r > 0, (k, r)
        tot += t(r); out.append(tot)
    return out


ORIENT = {"1/r": lambda r: g(1 / r), "r": lambda r: g(r)}


def main():
    print(f"q0 = {e(q, 25)}  h = {e(h, 20)}  dps = {mp.mp.dps}  KMAX = {KMAX}  Q_beta(n) = {E0} MeV (CAL-2 unit; not E0)")

    print("\n== (ii) extensivity: J_k(atom) = [k+1] Prod_pieces J~_k(piece) (link chart, cell P, 2H; F2c P1.1 also) ==")
    for nm, Z, N in (("2H", 1, 1),):
        order = F2C.flavours(Z, N)
        w = F2C.nucleus_word(order, "P")
        ps = X.pieces(w)
        print(f"  {nm} [{''.join(order)}] cell P: {len(ps)} pieces, (lowest gen, #letters, strands) = "
              + str([(min(t[2] for t in p), len(p), X.strands(X.shift(p)[0])) for p in ps]))
        for k in (1,):
            full = Jw(w, k)
            prod = br(k + 1) * mp.fprod(Jt(p, k) for p in ps)
            print(f"    k = {k}: J(full) = {e(full, 20)}  [k+1] Prod J~ = {e(prod, 20)}  dev {e(abs(full - prod), 3)}")
    # the pieces of a cell-P nucleus are exactly: first nucleon, then (bond . Y) for each later nucleon Y
    print("  piece types: first nucleon Y_1, then bond.Y_i (bond enters the newer nucleon, 2026-11-22 rule)")

    print("\n== single-crossing bond (diagnostic): its piece is the 2-strand closure of sigma^(+-1) = an unknot ==")
    for sg, nm in ((1, "sigma"), (-1, "sigma^-1")):
        vals = [Jt([(ONE, ZERO if sg == 1 else -h, 0)], k) for k in range(1, KMAX + 1)]
        valsf = [Jt([(ONE, ZERO if sg == 1 else -h, 0)], k, "ribbon") for k in range(1, KMAX + 1)]
        print(f"  {nm:>8}: link J~_k = " + " ".join(e(v, 15) for v in vals)
              + "   ribbon J~^fr_k = " + " ".join(e(v, 10) for v in valsf)
              + "   theta_k^(+-1) = " + " ".join(e(F2C.theta(k) ** sg, 10) for k in range(1, KMAX + 1)))
    print("  => link chart: a single-crossing bond contributes J~ = 1, g(1) = 0: B == 0 for every nucleus, exactly.")
    print("     ribbon chart: the bond is a framing curl theta_k^(+-1); framing is one integer per COMPONENT, and the")
    print("     component runs through both pieces, so J~^fr(A) J~^fr(B) = (J~^fr(A) theta) (J~^fr(B)/theta): the split is")
    print("     not canonical. This is the I3 cut ambiguity (E vs L) in its exact form.")

    print(f"\n== nucleon pieces and bond pieces, link chart, J~ ratios and towers, K = 1..{KMAX} ==")
    pieces = {"p": WP, "n": WN, "G": WG,
              "bond.p": bond(0) + shifted(WP, 1), "bond.n": bond(0) + shifted(WN, 1), "bond.G": bond(0) + shifted(WG, 1)}
    S = {}
    for nm, w in pieces.items():
        rs = [Jt(w, k) / Jt(w, k - 1) for k in range(1, KMAX + 1)]
        print(f"  {nm:>7}: J~_k = " + " ".join(e(Jt(w, k), 12) for k in range(1, KMAX + 1))
              + "   r~_k = " + " ".join(e(r, 10) for r in rs))
        for on, t in ORIENT.items():
            S[(nm, on)] = tower(w, t)
    print("  per-bond binding b(Y) = S(Y) - S(bond.Y), vacuum-subtracted (g), per orientation, K = 1..KMAX:")
    for on in ORIENT:
        for Y in ("p", "n", "G"):
            b = [a - c for a, c in zip(S[(Y, on)], S[("bond." + Y, on)])]
            print(f"    {on:>3}  b({Y}) = " + " ".join(e(v, 12) for v in b))
    print("  nucleon masses S(Y) (vacuum-subtracted, g):")
    for on in ORIENT:
        print(f"    {on:>3}  S(p) = " + " ".join(e(v, 10) for v in S[("p", on)])
              + "   S(n) = " + " ".join(e(v, 10) for v in S[("n", on)]))

    print("\n== (v) orientation identity: g(r) + g(1/r) = (h/(4 ln q)) ln^2 r + O(exp(-pi^2/ln q)) (F3b lemma (b)) ==")
    for rr in (mp.mpf("1.5"), mp.mpf(4), mp.mpf(70)):
        lhs = g(rr) + g(1 / rr); rhs = h / (4 * mp.log(q)) * mp.log(rr) ** 2
        print(f"  r = {e(rr, 6)}: g(r)+g(1/r) = {e(lhs, 20)}  (h/4lnq) ln^2 r = {e(rhs, 20)}  dev {e(abs(lhs - rhs), 3)}")
    print("  so the r column = -(1/r column) + (h/(4 ln q)) Sum_k [ln^2 r~_k(free) - ln^2 r~_k(atom)] per piece.")

    print(f"\n== evaluation: B = Sum_(i>=2) b(Y_i), production nucleon order; MeV with Q_beta(n) (CAL-2 unit; not E0); AME diagnostic ==")
    print("| nucleus | cell | orientation | B (MeV) at K = 1.." + str(KMAX) + " | B/A (MeV) at K=" + str(KMAX) + " | AME B (MeV) |")
    print("|---|---|---|---|---|---|")
    for nm, Z, N in (("2H", 1, 1), ("3H", 1, 2), ("3He", 2, 1), ("4He", 2, 2), ("12C", 6, 6)):
        A = Z + N
        order = F2C.flavours(Z, N)
        for cell in ("P", "G"):
            for on in ORIENT:
                Bk = [ZERO] * KMAX
                for Y in order[1:]:
                    YY = "G" if cell == "G" else Y
                    Bk = [s + a - c for s, a, c in zip(Bk, S[(YY, on)], S[("bond." + YY, on)])]
                print(f"| {nm} | {cell} | {on} | " + " ".join(e(v * E0, 8) for v in Bk)
                      + f" | {e(Bk[-1] * E0 / A, 8)} | {AME[nm]} |")


if __name__ == "__main__":
    main()
