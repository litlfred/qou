"""F6b feasibility: the colour-(2) (2-cabled, q-symmetrised) Markov trace as a link-level slot.

Owner 2026-11-30: character route for full Markov invariance; on H_n only the linear tau is Markov
and conjugation invariant (f6b_spectral_slot_probe), so the characters must be the quantum-group
colours of the closure. Colour (2): cable each strand into 2 (sigma_i -> s_{2i+1} s_{2i} s_{2i+2} s_{2i+1},
inverse reversed and inverted), insert P_+ = (sigma + q^-1)/[2] on every cable, take the Ocneanu tau on
H_{2n}: W_2(beta) = tau(cable(beta) prod_j P_+^{(2j)}).
Tests: (1) S+-: W_2(beta s_n^{+-1}) / W_2(beta) is ONE constant kappa_+- for all beta (then the
framed W_2 is a link invariant; conjugation is automatic for a trace of a cabled braid: cabling is a
group homomorphism and P_+ commutes with cabled braids). (2) lift dependence: sigma - h/2 as
(sigma + sigma^-1)/2 versus sigma - (h/2) 1 (equal in H_n, different in C[B_n]).

Run from the repository root:
    python3 computations/probes/mtower/f6b_colored_trace_probe.py
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f3_presentation_invariance_probe as F  # noqa: E402
import f3b_slot_sum_variants_probe as B  # noqa: E402

mp, X, M = F.mp, F.X, F.M
q, h, z = X.q, X.h, X.z
br2 = q + 1 / q
ONE, ZERO = mp.mpf(1), mp.mpf(0)
PP = (1 / br2, (1 / q) / br2)                     # P_+ = (sigma + q^-1)/[2]


def s(g, sign):
    return (ONE, ZERO if sign > 0 else -h, g)


def cable_letter(i, sign):
    gs = [2 * i + 1, 2 * i, 2 * i + 2, 2 * i + 1]
    return [s(g, 1) for g in gs] if sign > 0 else [s(g, -1) for g in reversed(gs)]


def W2(terms, n):
    """terms: list of (coeff, braid word as [(i, sign)]) -> Sum coeff * tau(cable(word) P_+^{(x)n})."""
    tot = ZERO
    for c, word in terms:
        lets = []
        for i, sg in word:
            lets += cable_letter(i, sg)
        lets += [(PP[0], PP[1], 2 * j) for j in range(n)]
        tot += c * X.tr_word(lets, 2 * n)
    return tot


def main():
    print(f"q0 = {mp.nstr(q, 25)}  dps = {mp.mp.dps}")
    print(f"check P_+^2 = P_+: tau-free identity (sigma + q^-1)^2/[2]^2 = (sigma + q^-1)/[2] on H_2: "
          f"{mp.nstr(abs(X.tr_word([(PP[0], PP[1], 0)] * 2, 2) - X.tr_word([(PP[0], PP[1], 0)], 2)), 3)}")
    betas = {"1": [], "s0": [(0, 1)], "s0^-1": [(0, -1)], "s0^3": [(0, 1)] * 3, "s0^2 s0^-1... s0^-2": [(0, -1)] * 2}
    print("\n== (1) Markov moves on the colour-(2) trace: beta in B_2 -> beta s_1^{+-1} in B_3 (H_4 -> H_6) ==")
    kp, km = [], []
    for nm, b in betas.items():
        w0 = W2([(ONE, b)], 2)
        wp = W2([(ONE, b + [(1, 1)])], 3)
        wm = W2([(ONE, b + [(1, -1)])], 3)
        kp.append(wp / w0); km.append(wm / w0)
        print(f"  beta = {nm:<20} W_2 = {mp.nstr(w0, 16):>22}   S+ ratio {mp.nstr(wp / w0, 16)}   S- ratio {mp.nstr(wm / w0, 16)}")
    print(f"  spread S+ ratio {mp.nstr(max(kp) - min(kp), 3)}   spread S- ratio {mp.nstr(max(km) - min(km), 3)}")
    print("\n== (2) lift dependence of the letter sigma - h/2 (equal in H_n) ==")
    a = W2([(mp.mpf(1) / 2, [(0, 1)]), (mp.mpf(1) / 2, [(0, -1)])], 2)
    b = W2([(ONE, [(0, 1)]), (-h / 2, [])], 2)
    print(f"  (sigma + sigma^-1)/2 : W_2 = {mp.nstr(a, 20)}")
    print(f"  sigma - (h/2) 1      : W_2 = {mp.nstr(b, 20)}   difference {mp.nstr(a - b, 6)}")
    print(f"  colour-(1) (Ocneanu) check, both lifts: {mp.nstr((z + (z - h)) / 2 - (z - h / 2), 3)} (equal)")


if __name__ == "__main__":
    main()


# ------------------------------------------------------------------ nucleon colour values ---------
PM = (-1 / br2, q / br2)                          # P_- = (q - sigma)/[2]  (colour (1,1))
PROJ = {"(2)": PP, "(1,1)": PM}


def lift(word):
    """Hecke letters c s + d (c = 1) -> sign-weighted braid letters, mass_at_3A_proper.py:605-608:
    s + d = a s + b s^-1 with a + b = 1, b = -d/h. Returns [(coeff, [(g, sign)])]."""
    terms = [(ONE, [])]
    for c, d, g in word:
        assert abs(c - 1) < mp.mpf(10) ** -60
        b = -d / h; a = 1 - b
        new = []
        for co, w in terms:
            if abs(a) > mp.mpf(10) ** -60:
                new.append((co * a, w + [(g, 1)]))
            if abs(b) > mp.mpf(10) ** -60:
                new.append((co * b, w + [(g, -1)]))
        terms = new
    return terms


def Wl(terms, n, lam):
    if lam == "(1)":
        return mp.fsum(c * X.tr_word([s(g, sg) for g, sg in w], n) for c, w in terms)
    P = PROJ[lam]
    tot = ZERO
    for c, word in terms:
        lets = []
        for i, sg in word:
            lets += cable_letter(i, sg)
        lets += [(P[0], P[1], 2 * j) for j in range(n)]
        tot += c * X.tr_word(lets, 2 * n)
    return tot


def framing(lam):
    """a, b with W(beta s^{+-1}) = a^-1 b^{-+1} W(beta): from beta = 1 on B_1 -> B_2."""
    w1 = Wl([(ONE, [])], 1, lam)
    kp = Wl([(ONE, [(0, 1)])], 2, lam) / w1
    km = Wl([(ONE, [(0, -1)])], 2, lam) / w1
    return 1 / mp.sqrt(kp * km), mp.sqrt(km / kp), kp, km


def framed(terms, n, lam, a, b):
    """Sum_beta c_beta a^n b^{wr(beta)} W_lam(beta): link invariant per braid term."""
    return mp.fsum(c * a ** n * b ** sum(sg for _, sg in w) * Wl([(ONE, w)], n, lam) for c, w in terms)


def nucleon_colours():
    print("\n== (3) framing per colour (from B_1 -> B_2), and checks ==")
    FR = {}
    for lam in ("(1)", "(2)", "(1,1)"):
        a, b, kp, km = framing(lam)
        FR[lam] = (a, b)
        print(f"  {lam:<6} kappa+ = {mp.nstr(kp, 16)}  kappa- = {mp.nstr(km, 16)}  a = {mp.nstr(a, 16)}  "
              f"b = q^{mp.nstr(mp.log(b) / mp.log(q), 12)}   a/[2]^|lam| = {mp.nstr(a / br2 ** (1 if lam == '(1)' else 2), 12)}")
    print("\n== (4) framed colour values of the nucleon elements (sign-weighted lift) ==")
    for nm, Z, N in (("p", 1, 0), ("n", 0, 1)):
        w = M.atom_braid_word_3A(Z, N, q=q)
        T = lift(w)
        assert abs(mp.fsum(c for c, _ in T) - 1) < mp.mpf(10) ** -60
        hk = mp.fsum(c * X.tr_word([s(g, sg) for g, sg in ww], 3) for c, ww in T) - X.tr_word(w, 3)
        print(f"  {nm}: {len(T)} braid terms; colour-(1) lift check |tau(lift) - tau(x)| = {mp.nstr(abs(hk), 3)}")
        for lam in ("(1)", "(2)", "(1,1)"):
            a, b = FR[lam]
            v = framed(T, 3, lam, a, b)
            # conjugation by s_1 (as braid words), and one S+ / S- stabilisation, colour (1) and (2) only
            Tc = [(c, [(1, 1)] + ww + [(1, -1)]) for c, ww in T]
            vc = framed(Tc, 3, lam, a, b)
            msg = f"conj s1: {mp.nstr(abs(vc - v), 3)}"
            if lam == "(1)":
                vp = framed([(c, ww + [(2, 1)]) for c, ww in T], 4, lam, a, b)
                vm = framed([(c, ww + [(2, -1)]) for c, ww in T], 4, lam, a, b)
                msg += f"  S+: {mp.nstr(abs(vp - v), 3)}  S-: {mp.nstr(abs(vm - v), 3)}"
            print(f"    {lam:<6} framed value = {mp.nstr(v, 20):>26}   {msg}")


if __name__ == "__main__":
    nucleon_colours()
