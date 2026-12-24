"""Front F2c (epic qou-mtwr): do the gamma-gamma bond letters link the nucleons?

Owner 2026-11-30, card "What next for the bond words?": "Check gg bond letters (Recommended)".
F6b proved J_k(nucleus) = J_p^Z J_n^N / [k+1]^(A-1) for SINGLE-CROSSING bonds (connected
sums), so every link invariant sees pp = pn = nn. This probe swaps in the ruled gg bond.

Pre-registered (posted to the owner before computing; nothing tuned; AME never used):
  Bond: V(s)^3 = (s_s s_{s+1}^-1)^3 at s = 3j+2 (owner card 1 of 2026-11-25: cheapest
  passing pure-junction gg word, rulings row 238; site from the 2026-11-22 ruling "a bond
  enters the newer nucleon").  Cell P (primary): production nucleons p, n of
  atom_braid_word_3A (F6b's J_p, J_n, sign-weighted lift), nucleon order from that word.
  Cell G (secondary): gg nucleons V^3 (x) V^3 (p = n), the selected deuteron cell.
  Colour engine: F6b's framed coloured trace J(terms, n, k) (U_q(sl2), convention D).
  P1.1 cut at strand s survives; closure = a #_s (bond . b).  Test J_k(full) vs
       Prod J_k(pieces)/[k+1]^cuts; direct H_6 at colour 1 for 2H, both cells.
  P1.2 does (bond . b) factor as b # (bond closure)?  Prediction: no.
       Test J_k(bond . b) [k+1] vs J_k(b) J_k(bond closure), k = 1..3.
  P1.3 pairwise linking numbers of the bond: prediction 0 (Borromean).
  P2   colour tower S_K = Sum_{k<=K} f(J_k/J_{k-1}), F6b's atom/free conventions
       (free = split union, J = Prod J), (free - atom)/A for 2H, 3H, 3He, 4He, K = 1..3;
       bond factors beta_XY(k) = J_k(bond . Y)/J_k(Y); prediction: depends on Y only.

Run from the repository root:
    python3 computations/probes/mtower/f2c_gg_bond_links_probe.py [KMAX]
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f6b_colour_tower_probe as T  # noqa: E402  (F6b engine; sets COMPUTE_DPS)
import f6b_colored_trace_probe as C  # noqa: E402
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[3] / "tools" / "qou-substrate" / "python"))
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)

mp, X, M = T.mp, T.X, T.M
q, h = T.q, T.h
ONE = mp.mpf(1)
ZERO_ = mp.mpf(0)
f = M.tower_term_li2q
KMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 3


def e(v, d=16):
    return mp.nstr(v, d)


def br(k):
    return (q ** k - q ** -k) / h


SIG = lambda g: (ONE, mp.mpf(0), g)          # sigma_g as a Hecke letter c s + d
SINV = lambda g: (ONE, -h, g)                # sigma_g^-1 = sigma_g - h


def bond(s):
    return [SIG(s), SINV(s + 1)] * 3          # V(s)^3


def shifted(word, m):
    return [(c, d, g + m) for c, d, g in word]


WP = M.atom_braid_word_3A(1, 0, q=q)
WN = M.atom_braid_word_3A(0, 1, q=q)
WG = [SIG(0), SINV(1)] * 3                   # gg nucleon V^3 = beta_Bor


def flavours(Z, N):
    w = M.atom_braid_word_3A(Z, N, q=q, include_inter=False)
    out = []
    for p in X.pieces(w):
        s, _ = X.shift(p)
        key = [(mp.nstr(d / h, 6), g) for _, d, g in s]
        fp = [(mp.nstr(d / h, 6), g) for _, d, g in WP]
        fn = [(mp.nstr(d / h, 6), g) for _, d, g in WN]
        out.append("p" if key == fp else "n" if key == fn else "?")
    assert "?" not in out
    return out


def nucleus_word(order, cell="P"):
    w = []
    for j, fl in enumerate(order):
        base = WG if cell == "G" else (WP if fl == "p" else WN)
        if j > 0:
            w += bond(3 * j - 1)
        w += shifted(base, 3 * j)
    return w


_JC = {}


def Jw(word, k, n=None):
    s, _ = X.shift(word)
    n = X.strands(s) if n is None else n
    key = (tuple((mp.nstr(c, 40), mp.nstr(d, 40), g) for c, d, g in s), n, k)
    if key not in _JC:
        _JC[key] = T.J(C.lift(s), n, k)
    return _JC[key]


def J_pieces(word, k):
    ps = X.pieces(word)
    tot = ONE
    for p in ps:
        tot *= Jw(p, k)
    return tot / br(k + 1) ** (len(ps) - 1), len(ps)


def linking_pairs(letters, n):
    """Sum of crossing signs per pair of strand labels for a braid [(g, sign)] on n strands."""
    pos = list(range(n))
    lk = {}
    for g, sg in letters:
        a, b = pos[g], pos[g + 1]
        key = tuple(sorted((a, b)))
        lk[key] = lk.get(key, 0) + sg
        pos[g], pos[g + 1] = b, a
    return lk, pos


def main():
    print(f"q0 = {e(q, 25)}  dps = {mp.mp.dps}  KMAX = {KMAX}")
    print("\n== P1.3: the bond V(s)^3 as a braid on its 3 strands ==")
    lk, perm = linking_pairs([(0, 1), (1, -1)] * 3, 3)
    print(f"  permutation after V^3: {perm} (pure: {perm == [0, 1, 2]});"
          f" crossing-sign sums per strand pair: {lk} -> pairwise linking numbers "
          f"{ {k: v / 2 for k, v in lk.items()} }")

    print("\n== P1.1: cut structure; J_k(full) vs Prod J_k(pieces)/[k+1]^cuts ==")
    for cell in ("P", "G"):
        w = nucleus_word(["p", "n"], cell)
        ps = X.pieces(w)
        print(f"  cell {cell} 2H: pieces (lowest gen, #letters, strands): "
              f"{[(X.shift(p)[1], len(p), X.strands(X.shift(p)[0])) for p in ps]}")
        Jd = Jw(w, 1, 6)
        Jpc, _ = J_pieces(w, 1)
        print(f"    colour 1: J(full, H_6 direct) = {e(Jd, 22)}  pieces = {e(Jpc, 22)}  dev {e(abs(Jd - Jpc), 3)}")

    print("\n== P1.2: does (bond . b) factor as b # (bond closure)?  J(bond.b)[k+1] vs J(b) J(bond) ==")
    Jbond = {k: Jw([SIG(0), SINV(1)] * 3, k) for k in range(1, KMAX + 1)}
    for k in range(1, KMAX + 1):
        print(f"  k = {k}: J(bond closure = Borromean rings) = {e(Jbond[k], 20)}")
    piece = {}
    for nm, base in (("p", WP), ("n", WN), ("G", WG)):
        bw = bond(0) + shifted(base, 1)       # bond on strands 0..2, nucleon on 1..3
        for k in range(1, KMAX + 1):
            Jb = Jw(base, k)
            Jbb = Jw(bw, k)
            piece[(nm, k)] = (Jb, Jbb)
            lhs, rhs = Jbb * br(k + 1), Jb * Jbond[k]
            print(f"  Y = {nm}, k = {k}: J(Y) = {e(Jb, 16):>22}  J(bond.Y) = {e(Jbb, 16):>22}"
                  f"  J(bond.Y)[k+1] / (J(Y) J(bond)) = {e(lhs / rhs, 16)}")

    print("\n== P2a: bond factors beta_XY(k) = J_k(bond . Y) / J_k(Y), every ordered pair X-Y ==")
    for X_, Y in (("p", "p"), ("p", "n"), ("n", "p"), ("n", "n")):
        w = nucleus_word([X_, Y], "P")
        vals = []
        for k in range(1, KMAX + 1):
            Jfull, npc = J_pieces(w, k)
            JX, JY = piece[(X_, k)][0], piece[(Y, k)][0]
            beta = Jfull * br(k + 1) / JX / JY
            vals.append(beta)
        print(f"  {X_}{Y}: " + "  ".join(f"k={k}: {e(v, 16)}" for k, v in zip(range(1, KMAX + 1), vals))
              + f"   (single-crossing bond: beta = 1 exactly, F6b)")

    print("\n== P2b: colour-tower binding (free - atom)/A, F6b conventions, gg bonds V(s)^3 ==")
    print("  atom = gg-bonded word; S_K = Sum_{k<=K} f(J_k/J_{k-1}); free = split union (Prod J_k) for"
          " 'gg' and '1x', free = separate nucleon towers for 'gg,sep'")
    rows = [(_lab, *_nuclide(_lab).zn) for _lab in ("2H", "3H", "3He", "4He")]
    for nm, Z, N in rows:
        A = Z + N
        order = flavours(Z, N)
        for cell in ("P", "G"):
            wa = nucleus_word(order, cell)
            Ja = [ONE] + [J_pieces(wa, k)[0] for k in range(1, KMAX + 1)]
            base = lambda fl: WG if cell == "G" else (WP if fl == "p" else WN)
            Jf = [ONE] + [mp.fprod(Jw(base(fl), k) for fl in order) for k in range(1, KMAX + 1)]
            # F6b single-crossing reference: Prod J / [k+1]^(A-1)
            Js = [ONE] + [Jf[k] / br(k + 1) ** (A - 1) for k in range(1, KMAX + 1)]
            out = []
            for lab, Jat in (("gg", Ja), ("1x", Js)):
                Sa = Sf = mp.mpf(0); row = []
                for k in range(1, KMAX + 1):
                    Sa += f(abs(Jat[k] / Jat[k - 1])); Sf += f(abs(Jf[k] / Jf[k - 1]))
                    row.append((Sf - Sa) / A)
                out.append((lab, row))
            # free = separate nucleon towers (adopted by F6b after F2b's check)
            Ssep = [mp.fsum(mp.fsum(f(abs(Jw(base(fl), kk) / (Jw(base(fl), kk - 1) if kk > 1 else ONE)))
                                    for kk in range(1, K + 1)) for fl in order) for K in range(1, KMAX + 1)]
            Sa = mp.mpf(0); row = []
            for k in range(1, KMAX + 1):
                Sa += f(abs(Ja[k] / Ja[k - 1])); row.append((Ssep[k - 1] - Sa) / A)
            out.append(("gg,sep", row))
            print(f"  {nm:>4} [{''.join(order)}] cell {cell}: "
                  + " | ".join(f"{lab}: " + " ".join(e(v, 10) for v in row) for lab, row in out))
    print("  (columns K = 1.." + str(KMAX) + "; '1x' = F6b single-crossing connected sum, for comparison;"
          " cell G has p = n)")


# ------------------------------------------------------------ P3: ribbon raw chart (owner ruling)

def Jfr_w(word, k, n=None):
    """Ribbon value, blackboard framing: J^fr_k = [2]^(kn) W_k (F6b f6b_framed_mass_probe.Jfr)."""
    s, _ = X.shift(word)
    n = X.strands(s) if n is None else n
    key = ("fr", tuple((mp.nstr(c, 40), mp.nstr(d, 40), g) for c, d, g in s), n, k)
    if key not in _JC:
        _JC[key] = (q + 1 / q) ** (k * n) * T.Wk(C.lift(s), n, k)
    return _JC[key]


def Jfr_pieces(word, k):
    ps = X.pieces(word)
    tot = ONE
    for p in ps:
        tot *= Jfr_w(p, k)
    return tot / br(k + 1) ** (len(ps) - 1)


def theta(k):
    return q ** (k * (k + 1))


def ribbon_section():
    print("\n== P3: RIBBON RAW chart (owner ruling 'Ribbon, raw'): M = Sum_k f(1/r_k), r_k = J^fr_k/J^fr_(k-1) ==")
    print("  J^fr_k = [2]^(kn) W_k (blackboard framing). Free = separate nucleon towers:"
          " B/A = (Z S_p + N S_n - S_atom)/A (F6b tower_variants convention).")
    for k in range(1, KMAX + 1):
        print(f"  k = {k}: J^fr(p) = {e(Jfr_w(WP, k), 18)}  J^fr(n) = {e(Jfr_w(WN, k), 18)}"
              f"  J^fr(gg nucleon V^3) = {e(Jfr_w(WG, k), 18)}")
    print("  (F6b out: J^fr(p) = 5.1173688896462558, 31.7044222499692229, 518.572803659039887)")
    w2 = nucleus_word(["p", "n"], "P")
    d1 = Jfr_w(w2, 1, 6); p1 = Jfr_pieces(w2, 1)
    print(f"  2H cell P colour 1: J^fr(full, H_6 direct) = {e(d1, 20)}  pieces = {e(p1, 20)}  dev {e(abs(d1 - p1), 3)}")
    print("\n  ribbon bond factors beta^fr_XY(k) = J^fr(bond.Y)/J^fr(Y)  vs single-crossing a theta_k + b/theta_k:")
    for Y, base in (("p", WP), ("n", WN), ("G", WG)):
        bw = bond(0) + shifted(base, 1)
        print(f"    Y = {Y}: " + "  ".join(f"k={k}: {e(Jfr_w(bw, k) / Jfr_w(base, k), 14)}" for k in range(1, KMAX + 1)))
    pn = M.atom_braid_word_3A(1, 1, q=q, include_inter=True)
    dpn = [L for L in pn if L[2] == 2][0][1]
    for nm, d in (("pp s", mp.mpf(0)), ("nn s^-1", -h), ("pn avg", dpn)):
        a_, b_ = 1 + d / h, -d / h
        print(f"    single-crossing {nm:<8}: " + "  ".join(f"k={k}: {e(a_ * theta(k) + b_ / theta(k), 14)}" for k in range(1, KMAX + 1)))
    TF = {"1/r f": lambda r: f(1 / r), "1/r g": lambda r: f(1 / r) - f(ONE),
          "r f": lambda r: f(r), "r g": lambda r: f(r) - f(ONE)}
    LAB = {"1/r f": "ruled form", "1/r g": "g = f - f(1)",
           "r f": "direct reading (owner: revisit orientation)", "r g": "direct, g = f - f(1)"}
    for orient in ("1/r f", "1/r g", "r f", "r g"):
        print(f"\n  orientation {orient} ({LAB[orient]}): B/A per K = 1..{KMAX}")
        tf = TF[orient]

        def S_of(Js):
            tot = ZERO_; out = []
            for k in range(1, KMAX + 1):
                tot += tf(abs(Js[k] / Js[k - 1])); out.append(tot)
            return out
        for nm, Z, N in (("2H", 1, 1), ("3H", 1, 2), ("3He", 2, 1), ("4He", 2, 2), ("12C", 6, 6)):
            A = Z + N
            order = flavours(Z, N)
            for cell in ("P", "G"):
                base = (lambda fl: WG) if cell == "G" else (lambda fl: WP if fl == "p" else WN)
                Sp = S_of([ONE] + [Jfr_w(base("p"), k) for k in range(1, KMAX + 1)])
                Sn = S_of([ONE] + [Jfr_w(base("n"), k) for k in range(1, KMAX + 1)])
                wa = nucleus_word(order, cell)
                Sgg = S_of([ONE] + [Jfr_pieces(wa, k) for k in range(1, KMAX + 1)])
                # F6b single-crossing reference (production bonds of atom_braid_word_3A)
                wpr = M.atom_braid_word_3A(Z, N, q=q, include_inter=True)
                bnds = [(c, d) for c, d, g in wpr if g % 3 == 2]
                J1 = [ONE]
                for k in range(1, KMAX + 1):
                    v = mp.fprod(Jfr_w(base(fl), k) for fl in order) / br(k + 1) ** (A - 1)
                    for c, d in bnds:
                        v *= (1 + d / h) * theta(k) + (-d / h) / theta(k)
                    J1.append(v)
                S1 = S_of(J1)
                Bgg = [(Z * a + N * b - c) / A for a, b, c in zip(Sp, Sn, Sgg)]
                B1 = [(Z * a + N * b - c) / A for a, b, c in zip(Sp, Sn, S1)]
                print(f"    {nm:>4} [{''.join(order)}] cell {cell}: gg " + " ".join(e(v, 10) for v in Bgg)
                      + " | single-crossing " + " ".join(e(v, 10) for v in B1))
                print(f"         split: nucleon share (Z S_p + N S_n)/A = "
                      + " ".join(e((Z * a + N * b) / A, 10) for a, b in zip(Sp, Sn))
                      + "   S_atom/A gg = " + " ".join(e(c / A, 10) for c in Sgg)
                      + "   single = " + " ".join(e(c / A, 10) for c in S1))


def piece_local_section():
    print("\n== P4: PIECE-BY-PIECE ribbon mass (owner 'Piece by piece'): M = Sum_pieces Sum_k f(t(Jhat_k/Jhat_(k-1))) ==")
    print("  Jhat(piece) = J^fr(piece)/[k+1]^c, c = cut strands shared with an earlier piece (Prod Jhat = J^fr(atom));"
          " free = separate nucleon towers; B/A = (Sum_free - Sum_atom)/A.")
    TF = {"1/r f": lambda r: f(1 / r), "1/r g": lambda r: f(1 / r) - f(ONE),
          "r f": lambda r: f(r), "r g": lambda r: f(r) - f(ONE)}

    def tower(Js, tf):
        tot = ZERO_; out = []
        for k in range(1, KMAX + 1):
            tot += tf(abs(Js[k] / Js[k - 1])); out.append(tot)
        return out

    def piece_masses(word, tf):
        ps = X.pieces(word)
        tot = [ZERO_] * KMAX
        seen = set()
        for p in ps:
            gens = sorted({t[2] for t in p})
            lo = gens[0]
            c = 1 if lo in seen or (lo > 0 and any(g + 1 == lo for g in seen)) else 0
            seen.update(gens)
            Js = [ONE] + [Jfr_w(p, k) / br(k + 1) ** c for k in range(1, KMAX + 1)]
            tot = [a + b for a, b in zip(tot, tower(Js, tf))]
        return tot, len(ps)

    for orient, tf in TF.items():
        print(f"\n  reading {orient}: per-bond b(Y) and B/A, K = 1..{KMAX}")
        Sn = {fl: tower([ONE] + [Jfr_w(WP if fl == 'p' else WN, k) for k in range(1, KMAX + 1)], tf) for fl in "pn"}
        SG = tower([ONE] + [Jfr_w(WG, k) for k in range(1, KMAX + 1)], tf)
        for Y, base in (("p", WP), ("n", WN), ("G", WG)):
            bw = bond(0) + shifted(base, 1)
            Sbb = tower([ONE] + [Jfr_w(bw, k) / br(k + 1) for k in range(1, KMAX + 1)], tf)
            Sy = SG if Y == "G" else Sn[Y]
            print(f"    gg bond into {Y}: b = S(Y) - S(Jhat(bond.Y)) = " + " ".join(e(a - b, 12) for a, b in zip(Sy, Sbb)))
        pn = M.atom_braid_word_3A(1, 1, q=q, include_inter=True)
        dpn = [L for L in pn if L[2] == 2][0][1]
        for nm, d in (("pp s", mp.mpf(0)), ("nn s^-1", -h), ("pn avg", dpn)):
            a_, b_ = 1 + d / h, -d / h
            Sl = tower([ONE] + [a_ * theta(k) + b_ / theta(k) for k in range(1, KMAX + 1)], tf)
            print(f"    single-crossing {nm:<8}: b = -S(beta_k) = " + " ".join(e(-v, 12) for v in Sl))
        for nm, Z, N in (("2H", 1, 1), ("3H", 1, 2), ("3He", 2, 1), ("4He", 2, 2), ("12C", 6, 6)):
            A = Z + N
            order = flavours(Z, N)
            for cell in ("P", "G"):
                free = [ZERO_] * KMAX
                for fl in order:
                    free = [a + b for a, b in zip(free, SG if cell == "G" else Sn[fl])]
                atom, npc = piece_masses(nucleus_word(order, cell), tf)
                B = [(a - b) / A for a, b in zip(free, atom)]
                line = f"    {nm:>4} [{''.join(order)}] cell {cell} (pieces {npc}): gg B/A " + " ".join(e(v, 10) for v in B)
                if cell == "P":
                    wpr = M.atom_braid_word_3A(Z, N, q=q, include_inter=True)
                    atom1, _ = piece_masses(wpr, tf)
                    # single-crossing: the bond letter is its own 2-strand piece
                    B1 = [(a - b) / A for a, b in zip(free, atom1)]
                    line += " | single-crossing " + " ".join(e(v, 10) for v in B1)
                print(line)


def extensivity_and_framing_section():
    print("\n== P5: extensivity M(X u Y) - M(X) - M(Y), split 2H (p, n on 6 strands, no bond), ribbon chart ==")
    split = WP + shifted(WN, 3)
    TF = {"1/r f": lambda r: f(1 / r), "1/r g": lambda r: f(1 / r) - f(ONE),
          "r f": lambda r: f(r), "r g": lambda r: f(r) - f(ONE)}
    Jsp = [ONE] + [Jfr_w(split, k, 6) if k == 1 else Jfr_w(WP, k) * Jfr_w(WN, k) for k in range(1, KMAX + 1)]
    print(f"  check colour 1: J^fr(split, H_6 direct) = {e(Jsp[1], 20)}  J^fr(p) J^fr(n) = "
          f"{e(Jfr_w(WP, 1) * Jfr_w(WN, 1), 20)}  dev {e(abs(Jsp[1] - Jfr_w(WP, 1) * Jfr_w(WN, 1)), 3)}")
    Jp = [ONE] + [Jfr_w(WP, k) for k in range(1, KMAX + 1)]
    Jn = [ONE] + [Jfr_w(WN, k) for k in range(1, KMAX + 1)]
    for orient, tf in TF.items():
        def S(Js):
            tot = ZERO_; out = []
            for k in range(1, KMAX + 1):
                tot += tf(abs(Js[k] / Js[k - 1])); out.append(tot)
            return out
        ex = [a - b - c for a, b, c in zip(S(Jsp), S(Jp), S(Jn))]
        print(f"  {orient:<6}: M(p u n) - M(p) - M(n) = " + " ".join(e(v, 12) for v in ex)
              + "   (0 = extensive)")
    lnS = lambda Js: [h * mp.log(abs(Js[k])) for k in range(1, KMAX + 1)]
    ex = [a - b - c for a, b, c in zip(lnS(Jsp), lnS(Jp), lnS(Jn))]
    print(f"  h ln J (log chart): " + " ".join(e(v, 3) for v in ex) + "   (extensive by construction)")

    print("\n== P6: is the ribbon framing the definition's framing? (def:mass-identity, mass-identity.md:31-36) ==")
    print("  def value: (1+q^2)^n q^(-n-2w) tau = [2]^n q^(-2w) tau.  Ribbon J^fr_1 = [2]^n tau (blackboard).")
    print("  So def = theta_1^(-w) J^fr_1 with theta_1 = q^2: the def REMOVES the ribbon twist (link chart at k = 1).")
    for nm, base in (("p", WP), ("n", WN)):
        terms = C.lift(base)
        dval = mp.fsum(c * br(2) ** 3 * q ** (-2 * sum(sg for _, sg in w)) * X.tr_word([C.s(g, sg) for g, sg in w], 3)
                       for c, w in terms)
        link = T.J(terms, 3, 1)
        fr = Jfr_w(base, 1)
        print(f"  {nm}: def value = {e(dval, 20)}  link-chart J_1 = {e(link, 20)} (dev {e(abs(dval - link), 3)})"
              f"   ribbon J^fr_1 = {e(fr, 20)}")
    print(f"  theta_1 = q^2 = {e(theta(1), 20)}; def per-writhe factor q^-2 = {e(q ** -2, 20)} = 1/theta_1")


if __name__ == "__main__":
    main()
    ribbon_section()
    piece_local_section()
    extensivity_and_framing_section()
