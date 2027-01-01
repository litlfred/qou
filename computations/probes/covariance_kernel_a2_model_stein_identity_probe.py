"""Exact reformulation of the large-gap model (bean qou-ogrk). Exact rationals only.

Model (covariance_kernel_a2_large_gap_limit_probe.py): runners at p = (0, a, a+b), runner 1 in
the middle. f = binom(w; n) prod f_{lam^r} prod g_r^{n_r}, mu ~ f^2, D = sum n_r u_r.

1. g_mid = g_a + g_b. With P(t) = prod (t - p_r), 1/g_r = |P'(p_r)|; P' > 0 at the outer
   roots and < 0 at the middle one, and sum_r 1/P'(p_r) = 0 (partial fractions of 1/P).
2. u_r = (e + eps_r / g_r) / 3 with eps = +1 on the outer runners and -1 on the middle
   (P'(p_r) = 3 u_r - e). So D = (w e + Y) / 3 with Y = n_a/g_a + n_b/g_b - n_mid/g_mid,
   and E Y = 0.
3. Size bias by one bead (the f^2-measure is "beads i.i.d. on runners with pi_r ~ g_r^2,
   then Plancherel growth on each runner"): E_w[n_r H] = w pi_r E_{w-1}[ sum_L rho H(new) ],
   rho = f_L / ((|lam^r|+1) f_{lam^r}) the Plancherel growth step, f(new) = w g_r rho f(s).

Together, for h = min(., t):
   G(t) = sum_i f_i^2 (D_i - Dbar) h(f_i)
        = Z_w * (w / (3 S)) * E_{s ~ mu_{w-1}} [ A_a(s) + A_b(s) - A_mid(s) ],
   A_r(s) = sum_L x_L h(w f(s) x_L),   x_L = g_r rho_r(L),   sum_L x_L = g_r,
with Z_w = sum f^2 at weight w and S = sum g_r^2. So the model claim G <= 0 says: one
Plancherel growth step on the middle runner beats the two outer runners together, on
average over the weight-(w-1) state, where the masses satisfy g_mid = g_a + g_b. Since
Phi(x) = x h(c x) is superadditive, the claim would follow state by state if the middle
step's masses were coarser than the outer ones; they are not always (one corner on each
outer runner against three on the middle one breaks it), so the average over states is
essential.

EXPLORATORY (run once before this file was written): the averaged inequality held for
w = 2..5, a, b <= 7; conditional on the bead counts n of the weight-(w-1) state it fails in
42/801, 217/3414, 821/11350, 1935/31290 (state, t) cells. So the multinomial average over
n is needed, not only the Plancherel average.

H13 (PREREGISTERED; committed before the run): the identity above holds exactly (as
rationals, not only in sign) for every 2 <= w <= 6, a, b in 1..8 and every threshold t in
the set of weight-w dimensions. Expectation: PASS.
  RESULT: H13 PASS (exact equality of rationals in every case).
"""
import sys
from fractions import Fraction as Fr

from covariance_kernel_a2_large_gap_limit_probe import flam, members


def addable(lam):
    lam = list(lam)
    out = []
    for i in range(len(lam) + 1):
        prev = lam[i - 1] if i > 0 else None
        cur = lam[i] if i < len(lam) else 0
        if prev is not None and cur >= prev:
            continue
        m = lam[:]
        if i < len(lam):
            m[i] += 1
        else:
            m.append(1)
        out.append(tuple(m))
    return out


def gvec(a, b):
    P = [0, a, a + b]
    return [Fr(1, abs((P[r] - P[(r + 1) % 3]) * (P[r] - P[(r + 2) % 3]))) for r in range(3)]


def check(w, a, b):
    g = gvec(a, b)
    assert g[1] == g[0] + g[2]
    S = sum(v * v for v in g)
    cur = members(w, a, b)
    prev = members(w - 1, a, b)
    Zw = sum(f * f for f, *_ in cur)
    Zp = sum(f * f for f, *_ in prev)
    Db = sum(f * f * D for f, D, *_ in cur) / Zw
    for t in set(m[0] for m in cur):
        G = sum(f * f * (D - Db) * min(f, t) for f, D, *_ in cur)
        E = 0
        for f, D, n, lam in prev:
            A = []
            for r in range(3):
                s = 0
                for L in addable(lam[r]):
                    x = g[r] * Fr(flam(L), (n[r] + 1) * flam(lam[r]))
                    s += x * min(w * f * x, t)
                A.append(s)
            E += f * f * (A[0] + A[2] - A[1])
        E /= Zp
        if G != Zw * Fr(w) / (3 * S) * E:
            return False
    return True


def main(wmax=6, gmax=8):
    ok = True
    for w in range(2, wmax + 1):
        okw = all(check(w, a, b) for a in range(1, gmax + 1) for b in range(1, gmax + 1))
        ok &= okw
        print("w", w, "identity exact:", okw, flush=True)
    print("H13", "PASS" if ok else "FAIL")


if __name__ == "__main__":
    main(*(int(v) for v in sys.argv[1:]))
