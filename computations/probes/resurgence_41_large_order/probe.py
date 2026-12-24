"""Large-order (resurgence) test on the exact 4₁ coefficients D_1..D_9.

Preregistered in PREREGISTRATION.md. Inputs are exact rationals; the only
transcendental is Vol(4₁) = 2 Im Li₂(e^{iπ/3}), evaluated in a local workdps.
"""
from fractions import Fraction as Fr
import mpmath as mp

D = [Fr(1), Fr(11, 72), Fr(697, 10368), Fr(724351, 11197440),
     Fr(278392949, 3224862720), Fr(244284791741, 1625330810880),
     Fr(1140363907117019, 3510714551500800),
     Fr(212114205337147471, 252771447708057600),
     Fr(367362844229968131557, 145596353879841177600),
     Fr(44921192873529779078383921, 5189054052277539569664000)]

if __name__ == "__main__":
 with mp.workdps(60):
     vol = 2 * mp.im(mp.polylog(2, mp.expjpi(mp.mpf(1) / 3)))
     Ax = 2 * vol / mp.sqrt(3)
     Dm = [mp.mpf(d.numerator) / d.denominator for d in D]
     print(f"Vol(4_1) = {mp.nstr(vol, 30)}")
     print(f"A_x = 2 Vol/sqrt3 = {mp.nstr(Ax, 30)};  1/A_x = {mp.nstr(1/Ax, 20)}")

     # P1: rho_k = D_{k+1}/(k D_k), exact rationals; polynomial-in-1/k extrapolation solved
     # exactly over Q (Gaussian elimination on Fractions), compared with 1/A_x at the end.
     rho_q = {k: D[k + 1] / (k * D[k]) for k in range(1, 9)}
     print("\nP1  rho_k = D_{k+1}/(k D_k):")
     for k, r in rho_q.items():
         print(f"  k={k}: {mp.nstr(mp.mpf(r.numerator) / r.denominator, 15)}")
     def extrapolate_inv_k(seq, order):
         ks = sorted(seq)[-(order + 1):]
         M = [[Fr(1, k ** j) for j in range(order + 1)] + [seq[k]] for k in ks]
         n = order + 1
         for c in range(n):
             piv = next(r for r in range(c, n) if M[r][c] != 0)
             M[c], M[piv] = M[piv], M[c]
             for r in range(n):
                 if r != c and M[r][c] != 0:
                     f = M[r][c] / M[c][c]
                     M[r] = [a - f * b for a, b in zip(M[r], M[c])]
         return M[0][n] / M[0][0]
     def as_mpf(x):
         return mp.mpf(x.numerator) / x.denominator
     for o in range(1, 5):
         r_inf = as_mpf(extrapolate_inv_k(rho_q, o))
         print(f"  Extrapolation order {o}: rho_inf = {mp.nstr(r_inf, 15)}  rel.err vs 1/A_x = "
               f"{mp.nstr(abs(r_inf * Ax - 1), 6)}")
     p1 = abs(as_mpf(extrapolate_inv_k(rho_q, 2)) * Ax - 1) < mp.mpf("1e-2")

     def K_seq(sign):
         out = {}
         for k in range(1, 10):
             s = mp.fsum(sign ** m * Dm[m] * mp.gamma(k - m) * Ax ** (-(k - m)) for m in range(k))
             out[k] = Dm[k] / s
         return out

     for label, sg in (("P2  conjugate series (-1)^m D_m", -1), ("P2' control +D_m", 1)):
         K = K_seq(sg)
         print(f"\n{label}:  K_k")
         for k in range(1, 10):
             print(f"  k={k}: K={mp.nstr(K[k], 15)}  |K_k-K_9|/K_9={mp.nstr(abs(K[k]-K[9])/K[9], 6)}")
         if sg == -1:
             dev = [abs(K[k] - K[9]) / K[9] for k in range(5, 9)]
             p2 = all(dev[i] > dev[i + 1] for i in range(len(dev) - 1)) and dev[-1] < mp.mpf("1e-2")
             K9, d8 = K[9], dev[-1]
         else:
             d8c = abs(K[8] - K[9]) / K[9]
     print(f"\nP1 pass: {p1}")
     print(f"P2 pass: {p2}   (|K_8-K_9|/K_9 = {mp.nstr(d8, 6)})")
     print(f"P2' control |K_8-K_9|/K_9 = {mp.nstr(d8c, 6)}  -> P2 informative: {d8 < d8c}")
     print(f"\nP3  K_9 = {mp.nstr(K9, 15)}   2*pi*K_9 = {mp.nstr(2*mp.pi*K9, 15)}"
           f"   2*pi*K_9/sqrt3 = {mp.nstr(2*mp.pi*K9/mp.sqrt(3), 15)}")
