"""F3c leg 4: Boutillier-de Tiliere-Raschel's massive Laplacian vs the slot polylog.

Library: arxiv-1504.00792v2 (commit 2d4e7aa33; NB the arXiv id is 1504.00792, not 1504.05176).
BdTR (47): H(4K theta/pi) = theta/pi - (2/pi) log q Sum_{s>=1} q^s sin(2 s theta)/(1 - q^{2s}),
q = exp(-pi K'/K) the elliptic nome; 2H(2 theta) replaces Kenyon's 2 theta/pi in dF/dt (44).
Pre-registered (exact; the nome identification q_ell = Q = 1/q0 is a CHOICE, not derived):
M1  Sum_s Q^s sin(2 s th)/(1 - Q^{2s}) = Sum_{m>=0} Im[w_m/(1 - w_m)],  w_m = Q^{2m+1} e^{2 i th}
    (expand 1/(1-Q^{2s}); odd levels 2m+1 = our radial levels).
M2  = (1/2h) d/dth Re f_q(-e^{2 i th}),  f_q(x) = h Sum_m ln(1 + x q^{-(2m+1)}): BdTR's elliptic
    edge correction is the theta-derivative of our slot polylog at unit-modulus fugacity -e^{2i th}.
M3  The elliptic modulus that nome Q = 1/q0 corresponds to (k, k'), for the record.

Run from the repository root:
    python3 computations/probes/mtower/f3c_massive_laplacian_probe.py
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import f3_presentation_invariance_probe as F3  # noqa: E402

mp, X = F3.mp, F3.X
q0, h = X.q, X.h
Q = 1 / q0


def lam(th):
    tot = mp.mpf(0); s = 1
    while True:
        t = Q ** s * mp.sin(2 * s * th) / (1 - Q ** (2 * s))
        tot += t
        if Q ** s < mp.mpf(10) ** (-mp.mp.dps - 5):
            return tot
        s += 1


def occ(th):
    tot = mp.mpf(0); m = 0
    while True:
        w = Q ** (2 * m + 1) * mp.expjpi(2 * th / mp.pi)
        tot += mp.im(w / (1 - w))
        if abs(w) < mp.mpf(10) ** (-mp.mp.dps - 5):
            return tot
        m += 1


def ref(th):
    tot = mp.mpf(0); m = 0
    while True:
        w = Q ** (2 * m + 1) * mp.expjpi(2 * th / mp.pi)
        tot += mp.re(mp.log(1 - w))
        if abs(w) < mp.mpf(10) ** (-mp.mp.dps - 5):
            return h * tot
        m += 1


def main():
    print(f"q0 = {mp.nstr(q0, 25)}  Q = 1/q0 = {mp.nstr(Q, 25)}  dps = {mp.mp.dps}")
    w1 = w2 = mp.mpf(0)
    for th in (mp.mpf("0.2"), mp.pi / 5, mp.mpf("1.1")):
        a, b = lam(th), occ(th)
        d = mp.diff(ref, th) / (2 * h)
        w1 = max(w1, abs(a - b)); w2 = max(w2, abs(b - d))
        print(f"  theta = {mp.nstr(th, 8)}: Lambert = {mp.nstr(a, 20)}  Sum Im[w/(1-w)] = {mp.nstr(b, 20)}"
              f"  (1/2h) d/dth Re f_q(-e^2ith) = {mp.nstr(d, 20)}")
    print(f"  M1 max dev = {mp.nstr(w1, 3)};  M2 max dev = {mp.nstr(w2, 3)}")
    # M3: modulus with nome Q: k = theta_2^2/theta_3^2 (Jacobi)
    k = (mp.jtheta(2, 0, Q) / mp.jtheta(3, 0, Q)) ** 2
    print(f"  M3: nome Q = {mp.nstr(Q, 12)} <-> k = {mp.nstr(k, 20)}, k' = {mp.nstr(mp.sqrt(1 - k * k), 6)}"
          f"  (near k -> 1: far from Kenyon's critical k = 0)")


if __name__ == "__main__":
    main()
