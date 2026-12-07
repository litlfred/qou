"""F11c: is the colour measure over k forced? (owner, 2026-11-30: "research and try to derive and figure out")

Carried chart (F11b): unframed link chart, unknot-normalised J~_k = J_k/[k+1] per connected-sum piece,
vacuum-subtracted g = f - f(1), f = -Li2^q(-.) (F10). Form: M_w = Sum_k w_k t(r~_k), r~_k = J~_k/J~_(k-1).
Candidates (each tested as a derivation, never by binding):
  U  uniform w_k = 1                         (ruled, owner-rulings l.325)
  D  quantum dimension w_k = [k+1]           (Plancherel / Verlinde type)
  V  Verma / symmetric-Jackson w_k = h q^-(2k-1), k >= 1 (normalised: Sum = 1), F10's radial measure
  R  bar-invariant summable w_k = 1/[k+1]    (a test case for "bar-invariant AND summable")
  T  Markov-trace colour measure w_k = tau(P_k)/[2]^2 = [k+1]/[2]^(k+2): the trace's own weight of the
     colour-k (Jones-Wenzl) sector; Sum_(k>=0) = 1 (Lean trace_measure_hasSum)
Checks: (a) w-blindness of invariance / extensivity / vacuum; (b) finiteness of vacuum-subtracted masses;
(c) bar behaviour of w; (d) the exact identity q^-(2k+1) = q^-1 theta_(k-1)/theta_k.
gamma-gamma bonds (F2c cell P); AME never used.

Run from the repository root:
    python3 computations/probes/mtower/f11c_colour_measure_probe.py [KMAX]
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f11b_derived_form_probe as B  # noqa: E402

mp, M = B.mp, B.M
q, h = B.q, B.h
ONE, ZERO = mp.mpf(1), mp.mpf(0)
f, g, br = B.f, B.g, B.br
KMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 4
B.KMAX = KMAX
E0 = B.E0


def e(v, d=12):
    return mp.nstr(v, d)


W = {"U": lambda k: ONE, "D": lambda k: br(k + 1), "V": lambda k: h * q ** (-(2 * k - 1)),
     "R": lambda k: 1 / br(k + 1),
     "T": lambda k: br(k + 1) / br(2) ** (k + 2)}
ORIENT = {"1/r": lambda r: g(1 / r), "r": lambda r: g(r)}


def main():
    print(f"q0 = {e(q, 25)}  h = {e(h, 20)}  dps = {mp.mp.dps}  KMAX = {KMAX}")
    print("\n== (c) bar behaviour of the weights, w_k(q^-1) / w_k(q) at k = 1..4 ==")
    qi = 1 / q
    for nm, w in W.items():
        def wq(k, qq):
            hh = qq - 1 / qq
            return {"U": ONE, "D": (qq ** (k + 1) - qq ** (-(k + 1))) / hh,
                    "V": hh * qq ** (-(2 * k - 1)), "R": hh / (qq ** (k + 1) - qq ** (-(k + 1))),
                    "T": ((qq ** (k + 1) - qq ** (-(k + 1))) / hh) / (qq + 1 / qq) ** (k + 2)}[nm]
        print(f"  {nm}: " + " ".join(e(wq(k, qi) / wq(k, q), 10) for k in range(1, 5))
              + f"   partial sum Sum_(k<=60) w_k = {e(mp.fsum(w(k) for k in range(1, 61)), 10)}")
    print("  U, D, R, T are bar-invariant (ratio 1); V is not (ratio -q^(2(2k-1)) incl. h -> -h).")
    print("  Sum w_k < oo: V (= 1 exactly, Lean verma_weights_hasSum), R, T; not U, D.")
    tot = mp.fsum(br(k + 1) / br(2) ** k for k in range(0, 2000))
    print(f"  T check: Sum_(k>=0) [k+1]/[2]^k = {e(tot, 30)}  [2]^2 = {e(br(2) ** 2, 30)}  dev {e(abs(tot - br(2) ** 2), 3)}")
    print(f"  T = Ocneanu weight of the one-row partition: [3]/[2]^2 = {e(br(3) / br(2) ** 2, 15)} (F8 w2 0.752702113252),"
          f" [4]/[2]^3 = {e(br(4) / br(2) ** 3, 15)} (F8 w3 0.505404226504)")

    print("\n== (d) Verma weight vs colour twist: q^-(2k+1) = q^-1 theta_(k-1)/theta_k, theta_k = q^(k(k+1)) ==")
    print("  max dev k = 1..10: " + e(max(abs(q ** (-(2 * k + 1)) - q ** -1 * B.F2C.theta(k - 1) / B.F2C.theta(k))
                                       for k in range(1, 11)), 3)
          + "   (an exact identity; it does not by itself make colour k a Verma level)")

    print(f"\n== J~ data (link chart), K = 1..{KMAX} ==")
    pieces = {"p": B.WP, "n": B.WN, "bond.p": B.bond(0) + B.shifted(B.WP, 1), "bond.n": B.bond(0) + B.shifted(B.WN, 1)}
    R = {nm: [B.Jt(w, k) / B.Jt(w, k - 1) for k in range(1, KMAX + 1)] for nm, w in pieces.items()}
    for nm, rs in R.items():
        print(f"  {nm:>7}: r~_k = " + " ".join(e(r, 12) for r in rs))

    print("\n== (b) vacuum-subtracted masses and bond binding per measure, partial sums K = 1..KMAX ==")
    for on, t in ORIENT.items():
        for wn, w in W.items():
            S = {}
            for nm, rs in R.items():
                tot, out = ZERO, []
                for k, r in enumerate(rs, start=1):
                    tot += w(k) * t(r); out.append(tot)
                S[nm] = out
            bp = [a - c for a, c in zip(S["p"], S["bond.p"])]
            bn = [a - c for a, c in zip(S["n"], S["bond.n"])]
            print(f"  {on:>3} {wn}: m(p) " + " ".join(e(v, 8) for v in S["p"]) + " | m(n) " + " ".join(e(v, 8) for v in S["n"]))
            print(f"         b(p) " + " ".join(e(v, 8) for v in bp) + " | b(n) " + " ".join(e(v, 8) for v in bn)
                  + f" | 2H B (MeV) at K={KMAX}: {e(bn[-1] * E0, 8)}")
    print("  1/r: g(1/r~_k) -> g(0) = -f(1) = " + e(-f(ONE), 12) + " as r~_k -> oo, so m diverges like -f(1) Sum w_k for U, D.")
    print("  r  : g(r~_k) ~ (h/(4 ln q)) ln^2 r~_k grows; m finite iff Sum w_k ln^2 r~_k < oo.")


if __name__ == "__main__":
    main()
