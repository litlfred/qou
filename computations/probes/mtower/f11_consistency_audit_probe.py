"""F11: consistency audit of the M_tower swarm -- the items a derivation can settle.

Owner, 2026-11-30: "look for inconsitatencies... sources of errors. derive and resolve."
Brief: computations/probes/mtower/briefs/f11_consistency_audit.md (items I1-I11).

This probe settles, by exact identities checked at COMPUTE_DPS:
  I1  the three polylog readings (Verma trace, symmetric Jackson, Haar) and the plain Jackson one.
  I3  the cut-normalisation convention of the piece-by-piece ribbon mass, via the exact
      F6b bond lemma J^fr(A.l.B) = J^fr(A) J^fr(B) beta_k(l)/[k+1] (Lean f6b_ribbon_bond.lean).
  I6  the real domain of f = -Li2^q(-.), and where the probes silently take |.|.
  I7  a tail bound for the colour tower, f(x) <= x on x >= 0.
No fitting, no float64 in reported numbers.

Run from the repository root:
    python3 computations/probes/mtower/f11_consistency_audit_probe.py [KMAX]
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f3_presentation_invariance_probe as F  # noqa: E402
import f6b_colored_trace_probe as C  # noqa: E402
import f6b_growth_probe as G  # noqa: E402

mp, X, M = F.mp, F.X, F.M
q, h = X.q, X.h
ONE, ZERO = mp.mpf(1), mp.mpf(0)
fcode = M.tower_term_li2q            # production f, takes |x|
KMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 6
EN = G.Engine(q)
from qou_substrate.constants import Q_NEUTRON_MEV_STR as _Q_N_STR  # noqa: E402  Q_beta(n) = m_n - m_p - m_e, one source (bean qou-q5pf)
E0 = mp.mpf(_Q_N_STR)         # E_0_CALIBRATION_MEV as binding_3A_tower uses it (f3b probe header)


def e(v, d=12):
    return mp.nstr(v, d)


def br(k):
    return (q ** k - q ** -k) / h


MTERMS = 1700                        # q^-2m < 1e-76 at m = 1700, q = q0


def f_verma(x):
    """(a) Tr_{M(-1)} ln(1 + xK) / qdim M(-1): K = q^(-(2m+1)) on weight -(2m+1), qdim = 1/h."""
    return h * mp.fsum(mp.log(1 + x * q ** (-(2 * m + 1))) for m in range(MTERMS))


def F_symjackson(g, x):
    """(b) symmetric-Jackson antiderivative int_0^x g d_q^sym t := h sum_m x q^-(2m+1) g(x q^-(2m+1))."""
    return h * mp.fsum(x * q ** (-(2 * m + 1)) * g(x * q ** (-(2 * m + 1))) for m in range(MTERMS))


def Dq_sym(Fn, x):
    return (Fn(q * x) - Fn(x / q)) / (h * x)


def f_haar(x):
    """(c) Haar(Jackson base q^-2 on [0,1]) average of ln(1 + x zeta): (1-q^-2) sum_n q^-2n ln(1 + x q^-2n)."""
    return (1 - q ** -2) * mp.fsum(q ** (-2 * n) * mp.log(1 + x * q ** (-2 * n)) for n in range(MTERMS))


def f_plainjackson(x):
    """(d) plain Jackson base q^-2: int_0^x ln(1+t)/t d_{q^-2} t = (1-q^-2) sum_n ln(1 + x q^-2n)."""
    return (1 - q ** -2) * mp.fsum(mp.log(1 + x * q ** (-2 * n)) for n in range(MTERMS))


def series(coef, x, J=400):
    return mp.fsum((-1) ** (j + 1) * coef(j) * x ** j for j in range(1, J))


def section_I1():
    print("== I1: polylog readings ==")
    lng = lambda t: mp.log(1 + t) / t if t != 0 else ONE
    Fb = lambda x: F_symjackson(lng, x)
    worst_ab = worst_code = worst_D = worst_c = worst_d = ZERO
    for xs in ("0.3", "1", "0.5", "1.28242047007"):
        x = mp.mpf(xs)
        a, b, c, d = f_verma(x), Fb(x), f_haar(x), f_plainjackson(x)
        worst_ab = max(worst_ab, abs(a - b)); worst_code = max(worst_code, abs(a - fcode(x)))
        worst_D = max(worst_D, abs(Dq_sym(Fb, x) - lng(x)))
        if x < q / 2:
            sc = series(lambda j: q ** j / (j * br(j + 1)), x)
            worst_c = max(worst_c, abs(c - sc))
        worst_d = max(worst_d, abs(d - f_verma(q * x) / q))
        print(f"  x = {xs:>14}: (a) Verma {e(a, 20)}  (b) sym-Jackson {e(b, 20)}  (c) Haar {e(c, 20)}  (d) plain Jackson {e(d, 20)}")
    print(f"  max |(a) - (b)| = {e(worst_ab, 3)};  max |(a) - production tower_term_li2q| = {e(worst_code, 3)}")
    print(f"  (b) solves D_q^sym F = ln(1+x)/x, F(0) = 0: max residual {e(worst_D, 3)}")
    print("  uniqueness: D_q^sym G = 0 => G(qx) = G(x/q) => G is q^2-multiplicatively periodic; G continuous at 0 with")
    print("  G(0) = 0 forces G = 0. (a) is continuous at 0 with (a)(0) = 0 and D_q^sym (a) = ln(1+x)/x termwise, so (a) = (b).")
    print(f"  (c) coefficients: (1-q^-2)/(1-q^-2(j+1)) / j = q^j/(j [j+1]);  max |(c) - series| (x < q/2) = {e(worst_c, 3)}")
    print("      vs (a) coefficients 1/(j [j]).  j = 1: (a) 1, (c) q/[2] = " + e(q / br(2), 15) + "  -> (c) != (a).")
    print(f"  (d) = (1/q)(a)(q x) exactly (coefficients q^(j-1)/(j [j])): max dev {e(worst_d, 3)}")
    print(f"  at x = 1: (a) - (c) = {e(f_verma(ONE) - f_haar(ONE), 15)}")


def Jfr(word, n, k):
    a = (q + 1 / q) ** k
    return mp.fsum(c * a ** n * EN.W(w, n, k) for c, w in C.lift(word))


def theta(k):
    return q ** (k * (k + 1))


def section_I3_I7():
    print(f"\n== I3: cut normalisation of the piece-by-piece ribbon mass, K = 1..{KMAX} ==")
    Jp = [ONE] + [Jfr(M.atom_braid_word_3A(1, 0, q=q), 3, k) for k in range(1, KMAX + 1)]
    Jn = [ONE] + [Jfr(M.atom_braid_word_3A(0, 1, q=q), 3, k) for k in range(1, KMAX + 1)]
    U = [ONE] + [br(k + 1) for k in range(1, KMAX + 1)]
    pn = M.atom_braid_word_3A(1, 1, q=q, include_inter=True)
    dpn = [L for L in pn if L[2] == 2][0][1]
    dlet = {"pp": ZERO, "nn": -h, "pn": dpn, "np": dpn}
    print(f"  production pn bond letter: sigma + d, d/h = {e(dpn / h, 20)}  (pp: d = 0 -> sigma; nn: d = -h -> sigma^-1)")

    def beta(pair):
        d = dlet[pair]; a_, b_ = 1 + d / h, -d / h
        return [ONE] + [a_ * theta(k) + b_ / theta(k) for k in range(1, KMAX + 1)]

    for pair in ("pp", "nn", "pn"):
        bk = beta(pair)
        print(f"    beta_k({pair}) = " + " ".join(e(v, 10) for v in bk[1:]) + f"   min {e(min(bk[1:]), 6)} (> 0: abs() is inert)")

    def S(Js, t):
        out, tot = [], ZERO
        for k in range(1, KMAX + 1):
            r = Js[k] / Js[k - 1]
            assert r > 0
            tot += t(r); out.append(tot)
        return out

    T = {"1/r f": lambda r: fcode(1 / r), "1/r g": lambda r: fcode(1 / r) - fcode(ONE)}
    mul = lambda *Ls: [mp.fprod(v) for v in zip(*Ls)]
    div = lambda A_, B_: [a / b for a, b in zip(A_, B_)]
    red = lambda Js: div(Js, U)
    print("  conventions (chain in production flavour order, single-crossing bonds; atom by the exact bond lemma):")
    print("    E: earlier piece unreduced, each later piece J(N)beta/[k+1]   (F2c P4)")
    print("    L: each piece J(N)beta/[k+1] with the bond on the EARLIER nucleon; last piece J(N) unreduced")
    print("    R: every nucleon reduced J/[k+1], every bond beta its own piece, one unknot [k+1] per closure"
          " (free nucleons: A unknots); B = (A-1) U_K - sum_bonds S(beta)")
    print("    R0: R with the unknot tower removed (vacuum-normalised per closure); B = - sum_bonds S(beta)")
    for tn, t in T.items():
        SU = S(U, t)
        print(f"\n  orientation {tn}:  unknot tower U_K = sum_k t([k]/[k+1]) = " + " ".join(e(v, 10) for v in SU)
              + f"   (t(1/q) = {e(t(q), 10)} per colour: diverges linearly)")
        for nm, Z_, N_ in (("2H", 1, 1), ("3H", 1, 2), ("3He", 2, 1), ("4He", 2, 2), ("12C", 6, 6)):
            A_ = Z_ + N_
            order = F2C.flavours(Z_, N_)
            Js = {"p": Jp, "n": Jn}
            bonds = [order[i] + order[i + 1] for i in range(A_ - 1)]
            free = [sum(v) for v in zip(*[S(Js[fl], t) for fl in order])]
            # E
            atomE = S(Js[order[0]], t)
            for i in range(1, A_):
                atomE = [a + b for a, b in zip(atomE, S(div(mul(Js[order[i]], beta(bonds[i - 1])), U), t))]
            # L
            atomL = S(Js[order[-1]], t)
            for i in range(A_ - 1):
                atomL = [a + b for a, b in zip(atomL, S(div(mul(Js[order[i]], beta(bonds[i])), U), t))]
            # R and R0
            Sb = [sum(v) for v in zip(*[S(beta(b), t) for b in bonds])]
            BR = [((A_ - 1) * u - s) / A_ for u, s in zip(SU, Sb)]
            BR0 = [-s / A_ for s in Sb]
            BE = [(a - b) / A_ for a, b in zip(free, atomE)]
            BL = [(a - b) / A_ for a, b in zip(free, atomL)]
            # check: whole-nucleus value is the same product for E and L (only the split differs)
            print(f"    {nm:>4} [{''.join(order)}] B/A  E: " + " ".join(e(v, 8) for v in BE))
            print(f"    {'':>4} {'':>{A_ + 2}} B/A  L: " + " ".join(e(v, 8) for v in BL))
            print(f"    {'':>4} {'':>{A_ + 2}} B/A  R: " + " ".join(e(v, 8) for v in BR))
            print(f"    {'':>4} {'':>{A_ + 2}} B/A R0: " + " ".join(e(v, 8) for v in BR0)
                  + f"   (R0 x E0, MeV/A at K={KMAX}: {e(BR0[-1] * E0, 8)})")

    print(f"\n== I7: colour-tower truncation ==")
    xs = [mp.mpf(s) for s in ("1e-6", "0.01", "0.3", "1", "3", "10")]
    print("  f(x) <= x on x >= 0 (ln(1+y) <= y termwise, h sum_m q^-(2m+1) = 1):  x - f(x) = "
          + " ".join(e(x - fcode(x), 6) for x in xs))
    for nm, Js in (("p", Jp), ("n", Jn)):
        r = [Js[k] / Js[k - 1] for k in range(1, KMAX + 1)]
        rho = [r[i + 1] / r[i] for i in range(len(r) - 1)]
        tail_last = fcode(1 / r[-1])
        print(f"  {nm}: r_k = " + " ".join(e(v, 8) for v in r))
        print(f"     r_(k+1)/r_k = " + " ".join(e(v, 6) for v in rho)
              + f"   q^(2k)-type growth check ln(rho)/ln(q) = " + " ".join(e(mp.log(v) / mp.log(q), 5) for v in rho))
        rmin = min(rho[-2:])
        bound = (1 / r[-1]) / rmin / (1 - 1 / rmin)
        print(f"     last term f(1/r_K) = {e(tail_last, 6)};  tail sum_(k>K) f(1/r_k) <= (1/r_K) sum_j rho^-j = {e(bound, 6)}"
              f"  IF r_(k+1)/r_k >= rho = {e(rmin, 6)} for all k >= K (observed, not proved)")
        need = mp.ceil(KMAX + mp.log(mp.mpf(10) ** 15 / r[-1]) / mp.log(rmin))
        print(f"     colours needed for a tail <= 1e-15 at that rho: K ~ {int(need)}  (cabling engine dim 2^K: infeasible;"
              " needs a recoupling / q-holonomic engine)")
    print("  orientation r (not 1/r): f(r_k) ~ (h/4 ln q) ln^2 r_k grows like k^2 -> no K-limit exists (needs the"
          " growth division of the 2026-11-30 'Divide out growth' ruling).")


def section_I6():
    print("\n== I6: domains ==")
    print("  f(x) = h sum_m ln(1 + x q^-(2m+1)) is real-analytic on (-q, oo), with logarithmic branch points at")
    print(f"  x = -q^(2m+1) (first at -q = {e(-q, 15)}). Production tower_term_li2q evaluates f(|x|): the abs is silent.")
    print("  The series sum (-1)^(j+1) x^j/(j[j]) has radius q; the product form is the continuation to (-q, oo).")
    for lam in (mp.mpf("-1.161"), mp.mpf("-1.0"), -q + mp.mpf("1e-30")):
        try:
            val = f_verma(lam)
            print(f"   f({e(lam, 8)}) = {e(val, 12)}")
        except Exception as ex:  # noqa: BLE001
            print(f"   f({e(lam, 8)}) undefined over R ({type(ex).__name__})")
        if lam < -q:
            print(f"   f({e(lam, 8)}) complex: 1 + lam/q = {e(1 + lam / q, 8)} < 0; f_code(|lam|) = {e(fcode(lam), 12)} instead")


import f2c_gg_bond_links_probe as F2C  # noqa: E402  (flavour order only)


AME = {"2H": "2.224566", "3H": "8.481798", "3He": "7.718043", "4He": "28.295673", "12C": "92.161726"}  # AME2020, diagnostic only


def section_I2_I8():
    """Every carried form on the SAME nuclei, the SAME production bond letters, SEPARATE free towers, in MeV."""
    print(f"\n== I2/I8: the forms side by side (production words, production chain order, free = separate towers), MeV ==")
    g = lambda x: fcode(x) - fcode(ONE)
    Rb = {}
    # bond constants: R at the interface slot = R of the single letter on a fresh strand (F1/F8; piece locality)
    # read from the F8 probe output (f8_tower_network_probe.out.txt, R_pp / R_pn / R_nn lines), not retyped
    import re as _re
    _f8 = (HERE / "f8_tower_network_probe.out.txt").read_text()
    for _k in ("pp", "pn", "nn"):
        Rb[_k] = mp.mpf(_re.search(rf"^\s*R_{_k} = (\S+)", _f8, _re.M).group(1))
    print("  bond R (F8 out:20-22, 19 digits): " + "  ".join(f"{k} {e(v, 19)}" for k, v in Rb.items()))
    d = M.atom_braid_word_3A(1, 1, q=q, include_inter=True)
    dpn = [L for L in d if L[2] == 2][0][1]
    ep, em = 1 + dpn / h, -dpn / h          # weights of sigma, sigma^-1 in the averaged pn letter
    cp, cm = g(1 / Rb["pp"]), g(1 / Rb["nn"])
    res_frac = g(1 / Rb["pn"]) - ep * cp - em * cm
    print(f"  writhe-normalised pn residual: g(1/R_pn) - e+ c+ - e- c- with (e+, e-) = ({e(ep, 12)}, {e(em, 12)}) = {e(res_frac, 12)}"
          f"   (pn letter counted as 0 stabilisations: {e(g(1 / Rb['pn']), 12)})")
    Jp = [ONE] + [Jfr(M.atom_braid_word_3A(1, 0, q=q), 3, k) for k in range(1, KMAX + 1)]
    Jn = [ONE] + [Jfr(M.atom_braid_word_3A(0, 1, q=q), 3, k) for k in range(1, KMAX + 1)]
    dlet = {"pp": ZERO, "nn": -h, "pn": dpn, "np": dpn}
    beta = lambda pr, k: (1 + dlet[pr] / h) * theta(k) - dlet[pr] / h / theta(k)
    St = lambda Js: mp.fsum(fcode(Js[k - 1] / Js[k]) for k in range(1, KMAX + 1))
    hdr = ("| nucleus | bonds | AME | Q1 sum g(1/R) | h ln Z (ref) | writhe-norm (e+-) | writhe-norm (pn=0 stab.) |"
           f" ribbon whole 1/r f (K={KMAX}) | ribbon pieces E (K={KMAX}) | Q1 sum g(1/R) / AME |")
    print(hdr); print("|---" * (hdr.count("|") - 1) + "|")
    for nm, Z_, N_ in (("2H", 1, 1), ("3H", 1, 2), ("3He", 2, 1), ("4He", 2, 2), ("12C", 6, 6)):
        A_ = Z_ + N_
        order = F2C.flavours(Z_, N_)
        bonds = ["pn" if set(order[i] + order[i + 1]) == {"p", "n"} else order[i] + order[i + 1] for i in range(A_ - 1)]
        BQ1 = -mp.fsum(g(1 / Rb[b]) for b in bonds)
        BlnZ = h * mp.fsum(mp.log(Rb[b]) for b in bonds)
        Bwn = -res_frac * bonds.count("pn")
        Bwn0 = -g(1 / Rb["pn"]) * bonds.count("pn")
        Js = {"p": Jp, "n": Jn}
        Jat = [mp.fprod([Js[fl][k] for fl in order]) * mp.fprod([beta(b, k) for b in bonds]) / br(k + 1) ** (A_ - 1)
               if k else ONE for k in range(KMAX + 1)]
        Brib = mp.fsum(St(Js[fl]) for fl in order) - St(Jat)
        # pieces, convention E
        atomE = St(Js[order[0]])
        for i in range(1, A_):
            Jpc = [ONE] + [Js[order[i]][k] * beta(bonds[i - 1], k) / br(k + 1) for k in range(1, KMAX + 1)]
            atomE += St(Jpc)
        BE = mp.fsum(St(Js[fl]) for fl in order) - atomE
        print(f"| {nm} | {','.join(bonds)} | {AME[nm]} | {e(BQ1 * E0, 6)} | {e(BlnZ * E0, 6)} | {e(Bwn * E0, 6)} | {e(Bwn0 * E0, 6)} |"
              f" {e(Brib * E0, 6)} | {e(BE * E0, 6)} | {e(BQ1 / mp.mpf(AME[nm]) , 4)} |")
        if nm in ("2H", "4He", "12C"):
            print(f"|  | ribbon whole B/A (tower units) = {e(Brib / A_, 10)} (F6b K6 out quotes 2H 0.4826, 4He 0.5600, 12C 0.5669) |||||||||")


def main():
    print(f"q0 = {e(q, 25)}  h = {e(h, 20)}  dps = {mp.mp.dps}  KMAX = {KMAX}  E0 = {E0} MeV")
    section_I1()
    section_I6()
    section_I3_I7()
    section_I2_I8()


if __name__ == "__main__":
    main()
