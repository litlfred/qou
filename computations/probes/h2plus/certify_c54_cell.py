#!/usr/bin/env python3
"""C5.4b step 2 of the certified H2+ chain (issue 14736): every correction term, enclosed for EVERY R in
a cell [R0, R1], on subcells fine enough for the C3 radial certificates.

Exact rational arithmetic. Builds on certified_cell.py (trial family psi(t), R = Rc + hh t, uniform
residual and gap) and reuses, term by term, the point certificates C5.2 (certify_c5_expect.py), C5.3a
(certify_c5_dboc.py), C5.3c (certify_c5_darwin.py) and C5.3b (certify_c5_nonad.py); their docstrings
give the inequalities. What changes:
  * every trial quantity (norms, Rayleigh quotient, <V>, <V^2>, |D psi|^2, responses g, z, y and their
    inner products) is an exact polynomial in t (interval coefficients where a log integral enters),
    and is enclosed on each subcell by re-expanding about the subcell centre;
  * every error radius uses a bound that holds on the whole cell: the Chebyshev-coefficient triangle
    inequality for residuals (|f(t)| <= sum_k |f_k|), suprema of the trial norms, and the gap at
    (p(R0), R1). The responses are interpolated from node solves, so their residuals are measured, not assumed.
"""
from __future__ import annotations

import json
import sys
import time
from fractions import Fraction as F
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import certified_cell as CC  # noqa: E402
import certify_c5_dboc as DB  # noqa: E402
import certify_c5_nonad as NA  # noqa: E402
import certified_logint as LI  # noqa: E402
from certify_c5_expect import sqrt_up, MU, ALPHA  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402

ii, h_apply, pmul, padd, sc, dx, de, W, XI, S2 = DB.ii, DB.h_apply, DB.pmul, DB.padd, DB.sc, DB.dx, DB.de, DB.W, DB.XI, DB.S2
I = LI.I
TPoly = CC.TPoly
R2W = {(2, 0): F(1), (0, 2): F(1), (0, 0): F(-1)}                    # 4 |r|^2 / R^2


# ---------------------------------------------------------------- polynomial-in-t helpers
def lmul(p, q):
    out = [F(0)] * (len(p) + len(q) - 1)
    for i, x in enumerate(p):
        for j, y in enumerate(q):
            out[i + j] += x * y
    return out


def ii_tt(A, B, a, wt=None):
    n = len(A.c) + len(B.c) - 1
    q = [F(0)] * n
    for i, x in enumerate(A.c):
        for j, y in enumerate(B.c):
            P = pmul(x, y)
            q[i + j] += ii(pmul(P, wt) if wt else P, a)
    return q


def iw_tt(A, B, a, wt=None, sym=False):
    n = len(A.c) + len(B.c) - 1
    q = [I(0)] * n
    for i, x in enumerate(A.c):
        for j, y in enumerate(B.c):
            if sym and j < i:
                continue
            if not x or not y:
                continue
            P = pmul(x, y)
            v = CC.inv_w(pmul(P, wt) if wt else P, a)
            q[i + j] = q[i + j] + (v * 2 if (sym and j > i) else v)
    return q


def _abs(x):
    return max(abs(x.lo), abs(x.hi)) if isinstance(x, I) else abs(x)


def prange(c, ta, tb):
    """Enclosure of sum_k c_k t^k for t in [ta, tb] (c_k rational or interval)."""
    m, r = (ta + tb) / 2, (tb - ta) / 2
    n = len(c)
    d = []
    for j in range(n):
        s = I(0)
        for k in range(j, n):
            ck = c[k] if isinstance(c[k], I) else I(c[k])
            s = s + ck * (F(CC.LM._fact(k) // (CC.LM._fact(j) * CC.LM._fact(k - j))) * m ** (k - j))
        d.append(s)
    rad = sum(_abs(d[j]) * r ** j for j in range(1, n))
    return I(d[0].lo - rad, d[0].hi + rad)


def _toI(x):
    return x if isinstance(x, I) else I(x)


def lmulI(p, q):
    out = [I(0)] * (len(p) + len(q) - 1)
    for i, x in enumerate(p):
        for j, y in enumerate(q):
            out[i + j] = out[i + j] + _toI(x) * _toI(y)
    return out


def laddI(*ps):
    n = max(len(p) for p in ps)
    return [sum((_toI(p[k]) for p in ps if k < len(p)), I(0)) for k in range(n)]


def ratio(P, Q, ta, tb):
    """Enclosure of P(t)/Q(t) on [ta, tb], Q > 0, centred: x_m + range(P - x_m Q)/range(Q), x_m exact
    at the midpoint (keeps the correlation between numerator and denominator)."""
    m = (ta + tb) / 2
    pm = prange(P, m, m)
    qm = prange(Q, m, m)
    xm = (pm.lo + pm.hi) / (qm.lo + qm.hi)
    xm = F(round(xm * 2 ** 120), 2 ** 120)
    D = laddI(P, [_toI(c) * (-xm) for c in Q])
    return idiv(prange(D, ta, tb), prange(Q, ta, tb)) + xm


def idiv(x, y):
    assert y.lo > 0, "division by an interval containing 0"
    p = [x.lo / y.lo, x.lo / y.hi, x.hi / y.lo, x.hi / y.hi]
    return I(LI.dn(min(p)), LI.up(max(p)))


def isqrt(x):
    lo = F(0) if x.lo <= 0 else 1 / sqrt_up(1 / x.lo)
    return I(lo, sqrt_up(max(x.hi, F(0))))


def cheb_norm_sum(M, a, wt=None):
    """sum_k |M_k| over the Chebyshev coefficients of a TPoly (a bound on |M(t)| for every t)."""
    tot = F(0)
    for m in CC.mono_to_cheb(M.c):
        if m:
            P = pmul(m, m)
            tot += sqrt_up(CC.inv_w(pmul(P, wt) if wt else P, a).hi)
    return tot


# ---------------------------------------------------------------- R^2 (H - e) in t
def r2He(C, P, e_t, m1=False):
    """TPoly M with R^2 (H - e) (e^{-a xi} P) = e^{-a xi} M / w  (m1: the m = 1 operator on s P)."""
    a, Rt = C["a"], [C["Rc"], C["hh"]]
    R2 = lmul(Rt, Rt)
    app = NA.h1_apply if m1 else h_apply
    kin = P.map(lambda Q: padd(app(F(1), a, Q), sc(pmul(XI, Q), 4)))
    pot = P.map(lambda Q: sc(pmul(XI, Q), -4)).scale_t(Rt)
    epart = P.map(lambda Q: pmul(W, Q)).scale_t([-x for x in lmul(R2, e_t)]) if e_t else TPoly([{}])
    return kin + pot + epart


def tinterp(polys):
    keys = sorted(set().union(*[set(p) for p in polys]))
    coef = {k: CC.interp(CC.NODES, [p.get(k, F(0)) for p in polys]) for k in keys}
    return TPoly([{k: coef[k][n] for k in keys} for n in range(len(CC.NODES))])


# ---------------------------------------------------------------- the cell
def build(R0, R1, beta, I_=13, J_=6, I1=13, J1=6, log=print):
    t0 = time.time()
    C = CC.cell_trial(R0, R1, I_, J_)
    a, Rc, hh = C["a"], C["Rc"], C["hh"]
    psi = C["psi"]
    log("trial", round(time.time() - t0))
    if beta is None:                       # highest beta (largest gap) that certifies on the whole cell
        for beta in BETAS:
            gap = CC.gap_cell(R0, R1, beta)
            if gap is not None:
                break
    else:
        gap = CC.gap_cell(R0, R1, beta)
    assert gap is not None, "gap"
    log("beta", beta)
    # node responses
    gs, gams, zs, gamz, ys = [], [], [], [], []
    for m, tm in enumerate(CC.NODES):
        R = Rc + hh * tm
        pm = {k: v for k, v in _at(psi, tm).items()}
        em = sum(c * tm ** k for k, c in enumerate(C["e"]))
        nrm = ii(pmul(pmul(pm, pm), W), a)
        g = DB.response(R, a, pm, em, I_, J_)
        Ng = padd(h_apply(R, a, g), sc(pmul(W, g), -em), sc(pmul(XI, pm), 4 / R))
        gams.append(ii(pmul(pm, Ng), a) / nrm)
        Fu = padd(DB.d_op(a, pm), pmul(W, g))
        z = DB.response(R, a, pm, em, I_, J_, Fw=Fu)
        Nz = padd(Fu, sc(padd(h_apply(R, a, z), sc(pmul(W, z), -em)), -1))
        gamz.append(ii(pmul(pm, Nz), a) / nrm)
        y = NA.pi_response(R, a, em, DB.theta_op(a, pm), I1, J1)
        gs.append(g), zs.append(z), ys.append(y)
        log("node", m, round(time.time() - t0))
    g_t, z_t, y_t = tinterp(gs), tinterp(zs), tinterp(ys)
    gam_t, gamz_t = CC.interp(CC.NODES, gams), CC.interp(CC.NODES, gamz)
    Rt = [Rc, hh]
    R2 = lmul(Rt, Rt)
    # uniform residual norms (each over R0^2 sqrt(nrm_lo) below)
    M = r2He(C, psi, C["e"])
    PD = psi.map(lambda Q: DB.d_op(a, Q))
    PT = psi.map(lambda Q: DB.theta_op(a, Q))
    Mg = r2He(C, g_t, C["e"]) + psi.map(lambda Q: sc(pmul(XI, Q), 4)).scale_t(Rt) \
        + psi.map(lambda Q: pmul(W, Q)).scale_t([-x for x in lmul(R2, gam_t)])
    Fu_t = PD + g_t.map(lambda Q: pmul(W, Q))
    Mz = Fu_t.scale_t(R2) + r2He(C, z_t, C["e"]).scale_t([F(-1)]) \
        + psi.map(lambda Q: pmul(W, Q)).scale_t([-x for x in lmul(R2, gamz_t)])
    My = PT.scale_t(R2) + r2He(C, y_t, C["e"], m1=True).scale_t([F(-1)])
    res = {"M": cheb_norm_sum(M, a), "Mr": cheb_norm_sum(M, a, R2W), "Mg": cheb_norm_sum(Mg, a),
           "Mz": cheb_norm_sum(Mz, a), "My": cheb_norm_sum(My, a, S2)}
    log("residuals", round(time.time() - t0))
    # value polynomials (ii units; divide by nrm)
    Hpsi0 = r2He(C, psi, None)
    D1 = psi.map(lambda Q: padd(dx(Q), sc(Q, -a)))
    Pe = psi.map(de)
    vals = {
        "nrm": ii_tt(psi, psi, a, W),
        "HH": ii_tt(psi, Hpsi0, a),                                   # R^2 <H> nrm
        "VV": ii_tt(psi, psi, a, {(1, 0): F(-4)}),                    # R <V> nrm
        "V2": [x * 16 for x in iw_tt(psi, psi, a, {(2, 0): F(1)}, sym=True)],   # R^2 <V^2> nrm
        "A3": [x * 16 for x in _addI(iw_tt(D1, D1, a, {(3, 0): F(1), (1, 0): F(-1)}, sym=True),
                                     iw_tt(Pe, Pe, a, {(1, 0): F(1), (1, 2): F(-1)}, sym=True))],  # R^3 <grad,U grad> nrm
        "DD": iw_tt(PD, PD, a, sym=True),
        "Dg": ii_tt(PD, g_t, a),
        "gg": ii_tt(g_t, g_t, a, W),
        "TT": iw_tt(PT, PT, a, S2, sym=True),
        "Wp": ii_tt(psi, psi, a, pmul(W, R2W)),                       # 4 |r psi|^2 nrm / R^2
        "zz": ii_tt(z_t, z_t, a, W), "zu": ii_tt(z_t, Fu_t, a), "zHz": ii_tt(z_t, r2He(C, z_t, C["e"]), a),
        "yy": ii_tt(y_t, y_t, a, pmul(S2, W)), "yf": ii_tt(y_t, PT, a, S2),
        "yHy": ii_tt(y_t, r2He(C, y_t, C["e"], m1=True), a, S2),
        "e": C["e"], "gam": gam_t, "gamz": gamz_t}
    log("values", round(time.time() - t0))
    return {"C": C, "beta": F(beta), "gap": gap, "res": res, "vals": vals}


def run_cell(R0, R1, out_dir):
    """Build the cell, then enclose the corrections on every C2/C3 grid cell inside it; one JSON line each."""
    import certify_c2_envelope as ENV
    R0, R1 = F(R0), F(R1)
    out = Path(out_dir) / f"cell-{R0.numerator}_{R0.denominator}-{R1.numerator}_{R1.denominator}.jsonl"
    if out.exists():
        return str(out)
    B = build(R0, R1, None, log=lambda *a: print(R0, *a, flush=True))
    C = B["C"]
    rnd = lambda x, f: F(f(x * 2 ** 64), 2 ** 64)
    lo_ = lambda x: str(rnd(x, lambda y: y.numerator // y.denominator))
    hi_ = lambda x: str(rnd(x, lambda y: -((-y.numerator) // y.denominator)))
    lines = []
    for a0, a1, _, _ in ENV.cells(ENV.load()):
        if a0 < R0 or a1 > R1:
            continue
        S = subcell(B, (a0 - C["Rc"]) / C["hh"], (a1 - C["Rc"]) / C["hh"])
        lines.append(json.dumps({"R0": str(a0), "R1": str(a1), "dU": [lo_(S["dU"].lo), hi_(S["dU"].hi)],
                                 "W_par": [lo_(S["W_par"].lo), hi_(S["W_par"].hi)],
                                 "W_perp_R2": [lo_(S["W_perp_R2"].lo), hi_(S["W_perp_R2"].hi)],
                                 "beta": str(B["beta"])}, default=_mpf_strict_json_default))
    out.write_text("\n".join(lines) + "\n")
    return str(out)


BETAS = [F(-k, 20) for k in range(5, 30)]


def _addI(p, q):
    n = max(len(p), len(q))
    return [(p[k] if k < len(p) else I(0)) + (q[k] if k < len(q) else I(0)) for k in range(n)]


def _at(P, tm):
    out = {}
    for k, Q in enumerate(P.c):
        for key, v in Q.items():
            out[key] = out.get(key, 0) + v * tm ** k
    return out


# ---------------------------------------------------------------- bounds on one subcell
def subcell(B, ta, tb):
    C, V, res, beta = B["C"], B["vals"], B["res"], B["beta"]
    Rc, hh, R0 = C["Rc"], C["hh"], C["R0"]
    Rr = I(Rc + hh * ta, Rc + hh * tb)
    rg = lambda k: prange(V[k], ta, tb)
    nrm = rg("nrm")
    assert nrm.lo > 0
    sn = 1 / sqrt_up(1 / nrm.lo)                                       # sqrt(nrm) from below
    R2lo = Rr.lo ** 2
    un = lambda x: x / (R2lo * sn)                                     # residual sum -> normalised norm
    v = un(res["M"]) ** 2
    e = rg("e")
    Rp = [Rc, hh]
    R2p = lmul(Rp, Rp)
    N1, N2, N3 = lmul(Rp, V["nrm"]), lmul(R2p, V["nrm"]), lmul(lmul(R2p, Rp), V["nrm"])
    rat = lambda key, Nq: ratio(V[key], Nq, ta, tb)
    eta = rat("HH", N2)
    t = beta - max(eta.hi, e.hi) - sqrt_up(v)
    assert t > 0
    Wb = v / t ** 2
    eps = v / t
    sd, c_lo = sqrt_up(Wb), 1 - Wb
    ge = sqrt_up(4 * (eps + 4 * Wb))
    sv = sqrt_up(v)
    de_ = sv + eps
    lam = I(eta.lo - eps, eta.hi)
    # ---- C5.2: <T>, <V>, <V^2>
    t0_, v0 = F(8), sqrt_up(256)
    tau = 2 * (eps + 4 * Wb)
    Vt = rat("VV", N1)
    Tt = eta - Vt
    V2t = rat("V2", N2)
    errT = 2 * v0 * sd + tau + Wb * t0_
    errV = 2 * v0 * sd + tau / 2 + 4 * Wb + Wb * v0
    errV2 = 2 * v0 * sqrt_up(32 * tau) + 32 * tau + Wb * v0 * v0
    T_I = Tt.widen(errT)
    V_I = Vt.widen(errV)
    V2_I = V2t.widen(errV2)
    EmV2 = lam * lam + (lam * V_I) * (-2) + V2_I
    lap_ad = T_I * (1 / (4 * MU))
    mv = EmV2 * (-ALPHA ** 2 / 2)
    # ---- C5.3c Darwin
    A1 = -Vt
    A3 = rat("A3", N3)
    Qt = lam * A1 * 4 + V2t * 4 - A3 * 2
    Upsi = sqrt_up(V2t.hi)
    L0 = max(abs(lam.lo), abs(lam.hi))
    Tpsi = sv + _abs(e) + Upsi
    Td = sv + de_ + 4 * ge + L0 * sd
    cross = 4 * L0 * Upsi * sd + 4 * Upsi * 4 * ge + 2 * 8 * Tpsi * ge
    second_order = 4 * L0 * 4 * sd * ge + 4 * 16 * ge * ge + 2 * ge * 8 * Td
    errD = 2 * cross + second_order
    Qd = I(Qt.lo - errD, (Qt.hi + errD) / c_lo)
    dar = Qd * (ALPHA ** 2 / 8)
    # ---- C5.3a adiabatic derivative terms
    Wpsi_up = sqrt_up(ratio(lmulI(V["Wp"], R2p), [x * 4 for x in V["nrm"]], ta, tb).hi)
    Wrho = un(res["Mr"]) * (Rr.hi / 2) + de_ * Wpsi_up
    s = Wrho + 3 * ge
    Qz = s / t
    gradQz = sqrt_up(4 * (s * s / t + 4 * Qz * Qz))
    comp = (Wpsi_up + Qz) / (c_lo - sd) * sd
    rgrad_d = gradQz + 4 * comp + sd
    Dd = rgrad_d + F(3, 2) * sd
    gg = rat("gg", V["nrm"])
    g_up = sqrt_up(gg.hi)
    gam = _abs(rg("gam"))
    rho_g = un(res["Mg"])
    resp_err = (rho_g + de_ * g_up + gam * sd) / t
    E_tot = Dd + 4 * ge / t + resp_err + sd * g_up / c_lo
    u2 = ratio(laddI(V["DD"], [_toI(x) * 2 for x in V["Dg"]], V["gg"]), V["nrm"], ta, tb)
    un_ = isqrt(u2)
    dR = I(max(F(0), un_.lo - E_tot) ** 2, ((un_.hi + E_tot) / c_lo) ** 2)
    dR = idiv(dR, Rr * Rr)
    th = isqrt(rat("TT", V["nrm"]))
    L2 = I(max(F(0), th.lo - rgrad_d) ** 2, ((th.hi + rgrad_d) / c_lo) ** 2)
    ad = (dR + idiv(L2, Rr * Rr)) * (1 / (2 * MU))
    # ---- C5.3b nonadiabatic
    zz = rat("zz", V["nrm"])
    zu = rat("zu", V["nrm"])
    zHz = rat("zHz", N2)
    su = sqrt_up(u2.hi)
    rho_z = un(res["Mz"]) + _abs(rg("gamz")) * sd
    crs = (sd * sqrt_up(zz.hi) / c_lo) * (sd * su / c_lo)
    zq = ratio(laddI([x * 2 for x in lmulI(V["zu"], R2p)], [-_toI(x) for x in V["zHz"]]), N2, ta, tb)
    lo = zq.lo - (e.hi - eta.lo + eps) * zz.hi - 2 * crs
    hi = zq.hi - min(F(0), e.lo - eta.hi) * zz.hi + 2 * crs + (rho_z + de_ * sqrt_up(zz.hi)) ** 2 / t
    lo = lo - (2 * su * E_tot + E_tot ** 2) / t
    hi = (hi + (2 * su * E_tot + E_tot ** 2) / t) / c_lo ** 2
    Wpar = idiv(I(lo, hi), Rr * Rr)
    t1 = -F(1, 2) - eta.hi
    assert t1 > 0
    yy = rat("yy", V["nrm"])
    yf = rat("yf", V["nrm"])
    yHy = rat("yHy", N2)
    rho_y = un(res["My"])
    yq = ratio(laddI([_toI(x) * 2 for x in lmulI(V["yf"], R2p)], [-_toI(x) for x in V["yHy"]]), N2, ta, tb)
    lo1 = yq.lo - (e.hi - eta.lo + eps) * yy.hi
    hi1 = yq.hi - min(F(0), e.lo - eta.hi) * yy.hi + (rho_y + de_ * sqrt_up(yy.hi)) ** 2 / t1
    sf = sqrt_up(rat("TT", V["nrm"]).hi)
    lo1 = lo1 - (2 * sf * rgrad_d + rgrad_d ** 2) / t1
    hi1 = (hi1 + (2 * sf * rgrad_d + rgrad_d ** 2) / t1) / c_lo ** 2
    Wperp_R2 = idiv(I(lo1 / 2, hi1 / 2), Rr * Rr)
    dU = lap_ad + ad + mv + dar
    return {"R": Rr, "lambda0": lam, "lap_ad": lap_ad, "ad_deriv": ad, "mv": mv, "darwin": dar, "dU": dU,
            "W_par": Wpar, "W_perp_R2": Wperp_R2, "v": v}


if __name__ == "__main__":
    import mpmath as mp
    q = lambda x: mp.nstr(mp.mpf(x.numerator) / x.denominator, 10)
    R0, R1, beta = F(sys.argv[1]), F(sys.argv[2]), F(sys.argv[3])
    import pickle
    cache = Path(f"/tmp/c54cell-{R0.numerator}_{R0.denominator}-{R1.numerator}_{R1.denominator}.pkl")
    if cache.exists():
        B = pickle.loads(cache.read_bytes())
    else:
        B = build(R0, R1, beta, log=lambda *a: print(*a, flush=True))
        cache.write_bytes(pickle.dumps(B))
    for ta, tb in ((F(-1, 100), F(1, 100)), (F(-1), F(-9, 10)), (F(9, 10), F(1))):
        S = subcell(B, ta, tb)
        print({k: [q(x.lo), q(x.hi)] if isinstance(x, I) else q(x) for k, x in S.items()}, flush=True)
