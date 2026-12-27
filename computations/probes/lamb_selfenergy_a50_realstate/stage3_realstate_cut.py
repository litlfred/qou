"""Stages 2b-ii, 3 and 4 of the real-state route (PREREGISTRATION.md, addendum 2).

The discontinuity of the electron factor R(x) = x L(x) across its cut on x < 0
(x = k^2 = -q^2, Coulomb photon at nu = 0, m = 1) is computed here from REAL
two-particle states only, by Cutkosky cuts of the four O(alpha) insertions in the
Coulomb two-photon electron line (vertex on the left, vertex on the right, the
photon spanning both vertices, and the external self-energy):

  * e + gamma states (all t > 0): on-shell photon l (mass 0) and on-shell electron
    p - l; Im = pi beta <N / D_rest>, beta = 2|k|/sqrt(s), s = 1 + t.
  * e+ e- states (t >= 4): the two electron lines p0 - l and p - l on shell;
    Im = pi beta <N / D_rest>, beta = 2|r|/sqrt(t), the same two-body
    normalisation. The spanning photon carries the line p0 - l twice, so its
    pair cut is d/dM^2 of the single cut with that line at mass M, at M = 1
    (1/((p0-l)^2-1)^2 = d/dM^2 [1/((p0-l)^2-M^2)] at M^2 = 1; numerator M-free).

No literature formula enters g(t). The literature L of hep-ph/9610443 eq. (3)
(taken from stage2b_virtuality_dispersion.py) is used ONLY as a check object.

Then, from g alone:
  P3: R(x)/x = L(x) = -Int_0^inf g(t) / (t (t + x)) dt     (charge condition R(0)=0)
  P4: with gbase(t) = (2/3) t/(1+t) (a subtraction device; any choice with
      g - gbase = O(t^2) works, the algebra below is exact for this one):
        c0 = -Int (g - gbase)/t^2 dt          must equal -5/9 (low-k constant)
        K  =  Int (g - gbase)/t^(5/2) dt
        A50/pi = -(16/pi^2) ((pi/2) K - pi^2/3)   target 139/32 - 2 ln 2.
      Derivation: L - (2/3) ln x - c0 = Int (g-gbase) x/(t^2 (t+x)) dt
      - (2/3) x ln x/(x-1); Int_0^inf dk/k^2 of the first term is (pi/2) K
      (Int_0^inf dk/(t+k^2) = pi/(2 sqrt t)), of the second -(2/3)(pi^2/2).

mpmath only. Usage: python3 stage3_realstate_cut.py [--quick]
"""
import json
import os
import sys
import time

import mpmath as mp
import sympy as sp

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import stage2b_virtuality_dispersion as lit  # noqa: E402  (check object only)

BASE_DPS = 40
mp.mp.dps = BASE_DPS

# ---------------------------------------------------------------- exact traces
l = sp.symbols("l0:4")
A0s, Azs = sp.symbols("A0 Az")
I2, Z2 = sp.eye(2), sp.zeros(2)
sx = sp.Matrix([[0, 1], [1, 0]])
sy = sp.Matrix([[0, -sp.I], [sp.I, 0]])
sz = sp.Matrix([[1, 0], [0, -1]])


def blk(a, b, c, d):
    return sp.Matrix(sp.BlockMatrix([[a, b], [c, d]]))


g0 = blk(I2, Z2, Z2, -I2)
G = [g0] + [blk(Z2, s, -s, Z2) for s in (sx, sy, sz)]
eta = [1, -1, -1, -1]
E = sp.eye(4)


def sl(v):
    return sum((eta[m] * v[m] * G[m] for m in range(4)), sp.zeros(4))


def sub(a, b):
    return [a[i] - b[i] for i in range(4)]


def S(v):
    return sl(v) + E


p0 = [1, 0, 0, 0]
p = [A0s, 0, 0, Azs]
P0 = sl(p0) + E
L_ = list(l)


def proj(M):
    return sp.expand((P0 * M).trace() / 2)


def gl(pre, mid, post):
    return sp.expand(sum(eta[n] * proj(pre * G[n] * mid * G[n] * post) for n in range(4)))


NV = gl(E, S(sub(p0, L_)) * g0 * S(sub(p, L_)), S(p) * g0)          # vertex, left
NVR = gl(g0 * S(p), S(sub(p, L_)) * g0 * S(sub(p0, L_)), E)          # vertex, right
NS = gl(E, S(sub(p0, L_)) * g0 * S(sub(p, L_)) * g0 * S(sub(p0, L_)), E)  # spanning
ImA_s, ImB_s = sp.symbols("ImA ImB")
Sp_ = sl(p) + E
NSE = sp.expand((P0 * g0 * Sp_ * (ImA_s * sl(p) + ImB_s * E) * Sp_ * g0).trace() / 2)

f_NV = sp.lambdify((l, A0s, Azs), NV, "mpmath")
f_NVR = sp.lambdify((l, A0s, Azs), NVR, "mpmath")
f_NS = sp.lambdify((l, A0s, Azs), NS, "mpmath")
f_NSE = sp.lambdify((A0s, Azs, ImA_s, ImB_s), NSE, "mpmath")


def mdot(a, b):
    return a[0] * b[0] - a[1] * b[1] - a[2] * b[2] - a[3] * b[3]


# ---------------------------------------------------------------- real-state cut
def _g_raw(t):
    t = mp.mpf(t)
    s = 1 + t
    rs = mp.sqrt(s)
    az = mp.mpc(0, 1) * mp.sqrt(t)
    one = mp.mpf(1)
    # e + gamma, massless photon, boosted from the p rest frame (gamma = 1/rs, beta*gamma = az/rs)
    om = t / (2 * rs)
    beta = t / s
    gam, bg = one / rs, az / rs

    memo = {}

    def eg(c):
        if c in memo:
            return memo[c]
        sn = mp.sqrt(1 - c * c)
        L = [gam * om + bg * om * c, 0, om * sn, bg * om + gam * om * c]
        Dr = -2 * L[0]
        memo[c] = (f_NV(L, one, az) / Dr, f_NVR(L, one, az) / Dr, f_NS(L, one, az) / Dr**2)
        return memo[c]

    v = mp.quad(lambda c: eg(c)[0], [-1, 0, 1]) / 2
    vr = mp.quad(lambda c: eg(c)[1], [-1, 0, 1]) / 2
    sp_ = mp.quad(lambda c: eg(c)[2], [-1, 0, 1]) / 2
    V, VR, SPN = mp.pi * beta * v, mp.pi * beta * vr, mp.pi * beta * sp_

    if t > 4:
        st = mp.sqrt(t)
        e0 = [0, 0, 0, mp.mpc(0, 1)]
        e2 = [0, 0, 1, 0]
        e3 = [mp.mpc(0, 1), 0, 0, 0]

        def cut(M2, fn):
            r0 = (1 - M2 - t) / (2 * st)
            rr = mp.sqrt(r0**2 - M2)
            ps = mp.pi * 2 * rr / st

            def integ(c):
                sn = mp.sqrt(1 - c * c)
                r = [r0 * e0[m] + rr * (sn * e2[m] + c * e3[m]) for m in range(4)]
                L = [p0[m] - r[m] for m in range(4)]
                return fn(L, one, az) / mdot(L, L)
            return ps * mp.quad(integ, [-1, 0, 1]) / 2

        V += cut(one, f_NV)
        VR += cut(one, f_NVR)
        SPN += mp.diff(lambda M2: cut(M2, f_NS), one)

    # external self-energy, e + gamma (stage 1), massless photon
    ImA = -beta * (s + 1) / (4 * s)
    ImB = beta
    SE = f_NSE(one, az, ImA, ImB) / t**2
    rad = (V / t + VR / t + SPN) / (4 * mp.pi) + SE
    return mp.re(rad / (4 / t))


_cache = {}


def g(t):
    """Real-state discontinuity, normalised so that L(x) = -Int g/(t (t+x)) dt."""
    key = mp.nstr(t, BASE_DPS + 5)
    if key not in _cache:
        extra = 12 + int(max(0, -mp.log10(t))) + int(max(0, mp.log10(t)))  # measured: ~1 digit lost per decade of t
        with mp.workdps(BASE_DPS + extra):
            _cache[key] = +_g_raw(t)
        if len(_cache) % 50 == 0:
            print("  cut points evaluated:", len(_cache), "latest t =", mp.nstr(t, 4), flush=True)
    return _cache[key]


def g_lit(t):
    return -lit.im_cut(t) / mp.pi


def gbase(t):
    return mp.mpf(2) / 3 * t / (1 + t)


T_LO = mp.mpf(10) ** -40


def tint(fun):
    """Int_{T_LO}^inf fun(t) dt; log variable below 4, t = 4 + u^2 above."""
    a = mp.quad(lambda y: fun(mp.exp(y)) * mp.exp(y),
                [mp.log(T_LO), -60, -30, -12, -4, -1, mp.log(4)])
    b = mp.quad(lambda u: 2 * u * fun(4 + u * u), [0, 1, 4, 20, mp.inf])
    return a + b


def main():
    quick = "--quick" in sys.argv
    t0 = time.time()
    out = {"probe": "lamb_selfenergy_a50_realstate/stage3_realstate_cut",
           "dps": BASE_DPS, "photon_mass": "0 (exact; t > 0)"}

    # P2b-ii: real-state cut vs the literature cut (check object)
    rows, worst = [], mp.mpf(0)
    for ts in ["1e-6", "0.01", "0.5", "2", "3.9", "4.001", "6", "20", "100", "1e4"]:
        t = mp.mpf(ts)
        a, b = g(t), g_lit(t)
        gap = abs(a - b) / abs(b)
        worst = max(worst, gap)
        rows.append({"t": ts, "g_realstate": mp.nstr(a, 25), "g_literature": mp.nstr(b, 25),
                     "rel_gap": mp.nstr(gap, 3)})
        print(ts, mp.nstr(gap, 3), round(time.time() - t0), flush=True)
    out["P2b_ii"] = {"rows": rows, "worst_rel_gap": mp.nstr(worst, 3)}
    if quick:
        print(json.dumps(out, indent=1))
        return

    # P4 first (needs the small-t range), then P3
    # below T_LO: g - gbase = a2 t^2 + O(t^3), a2 read off the real-state cut at T_LO
    a2 = (g(T_LO) - gbase(T_LO)) / T_LO**2
    out["small_t_coefficient_a2"] = mp.nstr(a2, 20)
    c0 = -tint(lambda t: (g(t) - gbase(t)) / t**2) - a2 * T_LO
    print("c0", c0, round(time.time() - t0), flush=True)
    K = tint(lambda t: (g(t) - gbase(t)) / t**mp.mpf(2.5)) + 2 * a2 * mp.sqrt(T_LO)
    A = -(16 / mp.pi**2) * ((mp.pi / 2) * K - mp.pi**2 / 3)
    target = mp.mpf(139) / 32 - 2 * mp.log(2)
    out["P4"] = {"c0": mp.nstr(c0, 25), "c0_minus_(-5/9)": mp.nstr(c0 + mp.mpf(5) / 9, 3),
                 "K": mp.nstr(K, 25), "A50_over_pi": mp.nstr(A, 25),
                 "target_139/32-2ln2": mp.nstr(target, 25),
                 "rel_gap": mp.nstr(abs(A - target) / target, 3),
                 "below_t": mp.nstr(T_LO, 3) + " by a2 t^2"}
    print(out["P4"], round(time.time() - t0), flush=True)

    p3 = []
    for ks in ["0.1", "0.5", "1.5", "2", "10"]:
        x = mp.mpf(ks) ** 2
        Lrs = -tint(lambda t: g(t) / (t * (t + x))) - mp.mpf(2) / 3 * mp.log(1 + T_LO / x)
        Llit = lit.R(x) / x
        p3.append({"k": ks, "L_realstate": mp.nstr(Lrs, 25), "L_literature": mp.nstr(Llit, 25),
                   "rel_gap": mp.nstr(abs(Lrs - Llit) / abs(Llit), 3)})
        print(p3[-1], round(time.time() - t0), flush=True)
    out["P3"] = p3
    out["cut_evaluations"] = len(_cache)
    out["wall_seconds"] = round(time.time() - t0)
    with open(__file__.replace(".py", ".witness.json"), "w") as fh:
        json.dump(out, fh, indent=1)
    print(json.dumps(out, indent=1))


if __name__ == "__main__":
    main()
