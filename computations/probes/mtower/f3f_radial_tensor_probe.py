"""Front F3f: the radial tensor tower. Does a twist-graded tower over radial levels m follow
from def:mass-identity?

Bean qou-mfx2. Owner, 2026-11-30, card "Where should the radial pexp go next?":
"Radial tensor front (Recommended)". Research only; no content changes; no fitting.

E(x) = prod_{m>=0} (1 + x q^{-(2m+1)}),  f = h ln E = -Li_2^q(-x).

PRE-REGISTERED (posted to the owner before computing):
R1  Framing. q^{-(2m+1)} = theta_1^{-(m+1/2)}, theta_1 = sigma^2|P+ = q^2 (= F6b theta_k =
    q^{k(k+1)} at k = 1). Radial step constant; the colour ladder theta_k/theta_{k-1} = q^{2k}
    is not. Added after reading the def: def:mass-identity's framing-corrected braid-class
    mass carries q^{-n-2w(beta)}; at n = 1 strand, writhe w = m this is exactly q^{-(2m+1)}.
R2  Fermionic form: E(x) = Sum_n x^n q^{-n^2}/(q^{-2};q^{-2})_n = det_{M(-rho)}(1 + xK),
    weights of the Verma module M(-1) of U_q(sl2) are q^{-1-2m}; f = h Tr ln(1 + xK).
R3  Does the def's strand tower supply it? tau of the q-antisymmetriser A_n (n = 1..5) at
    convention D: predicted 0 for n >= 3 (weights with >= 3 rows vanish), so the exterior
    sector is truncated. The symmetric colour sum Sum x^n tau(S_n) predicted rational,
    1/((1 - x/(1+q^2))(1 - x q^2/(1+q^2))), not E.
R4  Chirality: for q > 1 the product converges only with the negative twist on P+ (sigma^-1,
    equivalently sigma on P-); the opposite twist (bar dual, Faddeev numerator) diverges.

Run from the repository root:
    python3 computations/probes/mtower/f3f_radial_tensor_probe.py
"""
import sys
from itertools import permutations
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import f3d_slot_transport_probe as D  # noqa: E402

mp, X = D.mp, D.X
q, h, z, f, E = D.q, D.h, D.z, D.f, D.E


def e(v, d=20):
    return mp.nstr(v, d)


def idem(n, c):
    """Sum_w c^{l(w)} T_w normalised to an idempotent (c = q: symmetriser, c = -1/q: antisym.)."""
    x = {w: c ** X.inv(w) for w in permutations(range(n))}
    norm = mp.fsum((c * (q if c > 0 else -q)) ** X.inv(w) for w in permutations(range(n)))
    return {w: v / norm for w, v in x.items()}, c


def main():
    print(f"q = {e(q, 25)}  h = {e(h, 25)}  z = {e(z, 25)}  dps = {mp.mp.dps}")

    print("\n== R1: radial weights as framing factors ==")
    th1 = q ** 2
    worst = max(abs(q ** -(2 * m + 1) - th1 ** -(m + mp.mpf(1) / 2)) for m in range(50))
    worst_def = max(abs(q ** -(2 * m + 1) - q ** (-1 - 2 * m)) for m in range(50))
    print(f"  max_m<50 |q^-(2m+1) - theta_1^-(m+1/2)| = {e(worst, 3)}  (theta_1 = q^2 = sigma^2 on P+)")
    print(f"  def:mass-identity framing factor q^(-n-2w) at n = 1, w = m: max diff = {e(worst_def, 3)}")
    print("  colour ladder theta_k/theta_(k-1) = q^(2k):",
          ", ".join(e(q ** (k * (k + 1)) / q ** ((k - 1) * k), 8) for k in range(1, 5)),
          f"  vs constant radial step q^2 = {e(q * q, 8)}")
    print("  (also exact, as a rewriting: q^-(2m+1) = q * theta_m/theta_(m+1); numerology unless constructed)")

    print("\n== R2: fermionic / Verma form ==")
    p = q ** -2
    for x in (mp.mpf("0.3"), mp.mpf(1), mp.mpf("2.5")):
        s = mp.mpf(0); poch = mp.mpf(1)
        for n in range(0, 400):
            if n > 0:
                poch *= 1 - p ** n
            s += x ** n * q ** (-n * n) / poch
        print(f"  x = {x}: Sum x^n q^-n^2/(q^-2;q^-2)_n = {e(s)}   E(x) = {e(E(x))}   diff {e(s - E(x), 3)}")
    print("  => E(x) = det(1 + xK) on M(-1) (weights q^(-1-2m)); f = h Tr_{M(-1)} ln(1 + xK). Euler (1748).")

    print("\n== R3: does the def's strand tower (H_n, tau at convention D) supply the exterior sector? ==")
    tA, tS = {}, {}
    for n in range(1, 6):
        A, cA = idem(n, -1 / q)
        S, cS = idem(n, q)
        # idempotent check: A s_g = -A/q, S s_g = q S
        chkA = max(abs(v + A.get(w, 0) / q) for w, v in X.rmul_gen(A, 0).items()) if n > 1 else mp.mpf(0)
        chkS = max(abs(v - q * S.get(w, 0)) for w, v in X.rmul_gen(S, 0).items()) if n > 1 else mp.mpf(0)
        tA[n], tS[n] = X.tau(A), X.tau(S)
        print(f"  n = {n}: tau(A_n) = {e(tA[n], 18):>24}   tau(S_n) = {e(tS[n], 18):>22}"
              f"   (eigen checks {e(chkA, 2)}, {e(chkS, 2)})")
    print("  tau(A_n) = 0 for n >= 3 -> the exterior sector of the strand tower stops at n = 2.")
    dev = max(abs(tS[n] - mp.fsum(q ** (2 * j) for j in range(n + 1)) / (1 + q * q) ** n) for n in tS)
    print(f"  tau(S_n) = h_n(1, q^2)/(1+q^2)^n for n <= 5: max diff {e(dev, 3)}; so Sum_n x^n tau(S_n)"
          " is the rational function below (partial sums to n = 5 shown, ratio q^2/(1+q^2) per order).")
    for x in (mp.mpf("0.3"), mp.mpf(1)):
        y = x / (1 + q * q)
        rat = 1 / ((1 - y) * (1 - q * q * y))
        part = mp.fsum(x ** n * tS[n] for n in range(1, 6)) + 1
        ext = 1 + mp.fsum(x ** n * tA[n] for n in range(1, 6))
        print(f"  x = {x}: 1+Sum_(n<=5) x^n tau(S_n) = {e(part, 14)}  (rational prediction {e(rat, 14)});"
              f"  1+Sum x^n tau(A_n) = {e(ext, 14)};  E(x) = {e(E(x), 14)}")

    print("\n== R4: chirality ==")
    x = mp.mpf("0.5")
    for L in (20, 40, 80):
        neg = mp.fprod(1 + x * q ** -(2 * m + 1) for m in range(L))
        pos = mp.fprod(1 + x * q ** (2 * m + 1) for m in range(L))
        print(f"  L = {L}: prod (1 + x q^-(2m+1)) = {e(neg, 14)}   prod (1 + x q^+(2m+1)) = {e(pos, 6)}")
    print("  q > 1 forces the negative twist on P+ (sigma^-1), i.e. the def's framing correction"
          " direction q^(-2w); the bar-dual twist diverges.")

    print("\n== R5 (F6b request): F3d C1 = Sum_i h ln tau E(X_i) under the braid relation ==")
    one, zero = mp.mpf(1), mp.mpf(0)
    sg = lambda g: (one, zero, g)
    sgi = lambda g: (one, -h, g)          # sigma^-1 = sigma - h
    C1 = lambda w: mp.fsum(h * mp.log(D.tau2(D.transport(*sl)[:2])) for sl in D.slots(w, 3))
    for ctx in ([], [sg(0)], [sgi(1)], [sg(0), sg(1)], [sgi(0), sg(1)]):
        a = ctx + [sg(0), sg(1), sg(0)]
        b = ctx + [sg(1), sg(0), sg(1)]
        print(f"  prefix {[(e(c, 3), e(d, 3), g) for c, d, g in ctx]}: tau diff "
              f"{e(D.tr_fact(a)[0] - D.tr_fact(b)[0], 3)}   C1 diff {e(C1(a) - C1(b), 12)}")
    print("  => C1 is invariant for the bare rewrite but not in context: per-generator grouping is"
          " not defined on braid classes (as for S). C1 is not a link invariant.")

    print("\n== verdicts ==")
    print("  R1 exact: offset q^-1 and step q^-2 are the def's own framing-correction exponents"
          " (n = 1 strand, writhe m); radial m is the framing of one strand, not the colour index k.")
    print("  R2 exact (classical): E = det(1 + xK) on M(-1); f = h Tr ln(1 + xK).")
    print("  R3 refuted-(a): the def's strand tower truncates the exterior sector (tau(A_n) = 0, n >= 3)"
          " and its symmetric colour sum is rational; the infinite product over m is not produced.")
    print("  R4 exact: q > 1 fixes the twist direction (sigma^-1 on P+) = the def's framing sign.")
    print("  R5 exact negative: C1 is not presentation-invariant (braid relation in context moves it by 0.027-0.082), so not a link invariant.")
    print("  Open: why a product over framings m >= 0 with exclusion (each framing used once), and the"
          " prefactor h, from def:mass-identity. Owner call on adoption.")


if __name__ == "__main__":
    main()
