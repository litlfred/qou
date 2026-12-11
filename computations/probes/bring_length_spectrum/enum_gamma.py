"""Enumerate Gamma = O^1(sqrt5) = {g in O : nrd g = 1, g = +-1 mod sqrt5 O} by displacement.

O = Z[phi]<e, i, j, k>, e = (1 + i + phi j + phi k)/2 (order.py).
For g = a + b i + c j + d k the real matrix (identity embedding, j -> diag(sqrt phi, -sqrt phi))
is [[a + c s, -b + d s], [b + d s, a - c s]], s = sqrt(phi), and
cosh d(i, g.i) = a^2 + b^2 + phi (c^2 + d^2).
Under sigma the norm form is definite: a'^2 + b'^2 + (c'^2 + d'^2)/phi = 1.
"""
import math, sys, json
from fractions import Fraction as Fr
from q5 import *

PHIv = PHI.val()
PHIs = PHI.sval()  # -1/phi
R5 = math.sqrt(5)
EPS = 1e-9


def zphi_in_box(L1, U1, L2, U2):
    """All y = m + n phi in Z[phi] with L1 <= y <= U1 and L2 <= y' <= U2."""
    out = []
    nlo = math.ceil((L1 - U2) / R5 - EPS)
    nhi = math.floor((U1 - L2) / R5 + EPS)
    for n in range(nlo, nhi + 1):
        lo = max(L1 - n * PHIv, L2 - n * PHIs)
        hi = min(U1 - n * PHIv, U2 - n * PHIs)
        for m in range(math.ceil(lo - EPS), math.floor(hi + EPS) + 1):
            out.append(K(m) + n * PHI)
    return out


def sqrt_K(v):
    """Exact square roots of v in Q(sqrt5) (list, possibly empty)."""
    x, xs = v.val(), v.sval()
    if x < -EPS or xs < -EPS:
        return []
    r, rs = math.sqrt(max(x, 0)), math.sqrt(max(xs, 0))
    out = []
    for sg in (1, -1):
        # candidate w with w = r, w' = sg*rs  => w = p + q sqrt5
        p = (r + sg * rs) / 2
        q = (r - sg * rs) / (2 * R5)
        # rationals with small denominators
        P = Fr(p).limit_denominator(10 ** 6)
        Q = Fr(q).limit_denominator(10 ** 6)
        w = K(P, Q)
        if w * w == v:
            out.append(w)
            out.append(-w)
    res = []
    for w in out:
        if w not in res:
            res.append(w)
    return res


def enumerate_gamma(C):
    """All g in Gamma with cosh(displacement of i) <= C, up to sign."""
    sC = math.sqrt(C)
    found = {}
    s = ONE  # g = 1 + sqrt5 mu ; -g covers the other sign class
    half = F(1, 2)
    # a = 1 + sqrt5 mu_e/2, |a| <= sC, |a'| <= 1
    # mu_e = 2(a-1)/sqrt5 ; mu_e' = -2(a'-1)/sqrt5
    for mu_e in zphi_in_box(2 * (-sC - 1) / R5, 2 * (sC - 1) / R5, 0 - EPS, 2 * 2 / R5):
        a = s + SQRT5 * mu_e * half
        av, avs = a.val(), a.sval()
        if av * av > C + EPS or avs * avs > 1 + EPS:
            continue
        # b = sqrt5 (mu_e/2 + mu_i) => mu_i = b/sqrt5 - mu_e/2
        rb = math.sqrt(max(C - av * av, 0)); rbs = math.sqrt(max(1 - avs * avs, 0))
        me2, me2s = (mu_e * half).val(), (mu_e * half).sval()
        for mu_i in zphi_in_box(-rb / R5 - me2, rb / R5 - me2, -rbs / R5 - me2s, rbs / R5 - me2s):
            # note: sigma(sqrt5) = -sqrt5, so b' = -sqrt5 (mu_e'/2 + mu_i')
            b = SQRT5 * (mu_e * half + mu_i)
            bv, bvs = b.val(), b.sval()
            rem = C - av * av - bv * bv
            rems = 1 - avs * avs - bvs * bvs
            if rem < -EPS or rems < -EPS:
                continue
            # c = sqrt5 (phi mu_e/2 + mu_j), phi c^2 <= rem, c'^2/phi... (c'^2 / phi) <= rems
            rc = math.sqrt(max(rem / PHIv, 0)); rcs = math.sqrt(max(rems * PHIv, 0))
            pe = (PHI * mu_e * half)
            pv, pvs = pe.val(), pe.sval()
            for mu_j in zphi_in_box(-rc / R5 - pv, rc / R5 - pv, -rcs / R5 - pvs, rcs / R5 - pvs):
                c = SQRT5 * (pe + mu_j)
                # nrd = a^2 + b^2 - phi c^2 - phi d^2 = 1
                d2 = (a * a + b * b - PHI * c * c - ONE) / PHI
                for d in sqrt_K(d2):
                    mu_k = d / SQRT5 - pe
                    if not mu_k.is_int():
                        continue
                    g = (a, b, c, d)
                    assert nrd(g) == ONE
                    key = qkey(g)
                    nk = qkey(qscale(-1, g))
                    if nk in found:
                        continue
                    found[key] = g
    return list(found.values())


if __name__ == "__main__":
    C = float(sys.argv[1]) if len(sys.argv) > 1 else 200
    gs = enumerate_gamma(C)
    print("elements (mod sign):", len(gs))
    traces = {}
    for g in gs:
        t = trd(g)
        tv = abs(t.val())
        key = (t.a, t.b) if t.val() >= 0 else (-t.a, -t.b)
        traces[key] = traces.get(key, 0) + 1
    for key in sorted(traces, key=lambda kk: K(*kk).val()):
        t = K(*key)
        print(f"t = {t!r:>14}  = {float(t.a):g} + {float(t.b):g}√5  ≈ {t.val():.6f}  t' ≈ {t.sval():+.6f}  count {traces[key]}"
              + (f"  ℓ = {2*math.acosh(t.val()/2):.6f}" if t.val() > 2 else ""))
