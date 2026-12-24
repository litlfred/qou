"""S0..S6 of PREREGISTRATION.md: size of the Weyl surface term from the FCC cell complex.
arb + mpmath only (no float64, no root-find: levels are read off monotone tables by linear scan / bisect interpolation), scope (a), nothing wired.
Needs /tmp/ddhd_levels.json (discrete_ladder_heavy_drift/levels_probe.py) and binding_error_budget/rows_cache.json.
Usage: python3 weyl_surface_probe.py table | spectrum | score   (stages share /tmp/wss_tables.json and weyl-surface.witness.json)"""
from qou_substrate.witness import q0_stamped
from qou_substrate.witness import _mpf_strict_json_default
import os, sys, json, time

def _upper(xs, x):
    # first index with xs[i] > x (linear scan over a sorted table; table lookup, not a root-find)
    for i, v in enumerate(xs):
        if v > x: return i
    return len(xs)

H = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(H, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate")]
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
import flint
flint.ctx.prec = 80
from flint import arb
T0 = time.time()
half = mp.mpf(1) / 2
PIA = arb.pi()
def tm(x): return mp.mpf(x.str(25, radius=False))
F = lambda x: mp.mpf(str(x))

# ---------- band f(mu), shadow K1, gradient K2 by exact z-integration (b = 1 units; mu = 12 - 4(cxcy+cycz+cxcz), x_i = k_i b / sqrt2) ----------
def pre_tables(Mg):
    c = [((arb(i) + arb(1) / 2) * PIA / Mg).cos() for i in range(Mg)]
    s = [((arb(i) + arb(1) / 2) * PIA / Mg).sin() for i in range(Mg)]
    return c, s
def K_integrals(m, Mg, c, s):
    """Exact z-integration of the filled region {mu(x,y,z) <= m} (mu is linear in cos z): returns (F, K1, K2) with
    F  = filled fraction of the band,
    K1 = int_cube theta(m - mu) |d_n mu| d3x   (n = <110>/sqrt2, x-units),  so I1 = int delta |d_n mu| = dK1/dm,
    K2 = int_cube theta(m - mu) |grad_x mu|^2 d3x,                           so I2 = dK2/dm.
    Midpoint rule in (x, y) over [0, pi]^2 (symmetric half, four sign copies), exact in z; the integrand is continuous in (x, y), so the error is O(h^2)."""
    m4 = arb(m) / 4; Ftot = arb(0); K1 = arb(0); K2 = arb(0); sq2 = arb(2).sqrt()
    for i in range(Mg):
        ci = c[i]; si = s[i]
        for j in range(i, Mg):
            cj = c[j]; sj = s[j]; u = ci + cj; t = 3 - ci * cj - m4; w = 1 if i == j else 2
            if u > 0:
                r = t / u
                if r >= 1: continue
                zc = PIA if r <= -1 else r.acos(); za = arb(0); zb = zc
            elif u < 0:
                r = t / u
                if r <= -1: continue
                zc = arb(0) if r >= 1 else r.acos(); za = zc; zb = PIA
            else:
                if t > 0: continue
                za = arb(0); zb = PIA
            Ftot += w * (zb - za) / PIA
            for s1, s2 in ((1, 1), (1, -1), (-1, 1), (-1, -1)):
                P = s1 * si * cj + s2 * sj * ci; Q = s1 * si + s2 * sj
                pts = [za, zb]
                if Q != 0:
                    q0 = -P / Q
                    if abs(q0) < 1:
                        z0 = q0.acos()
                        if za < z0 < zb: pts = [za, z0, zb]
                tot = arb(0)
                for ka in range(len(pts) - 1):
                    l, r_ = pts[ka], pts[ka + 1]
                    tot += abs(P * (r_ - l) + Q * (r_.sin() - l.sin()))
                K1 += w * 2 * 4 * tot / sq2
            a0 = si ** 2 * cj ** 2 + sj ** 2 * ci ** 2 + u ** 2; a1 = 2 * (si ** 2 * cj + sj ** 2 * ci); a2 = si ** 2 + sj ** 2 - u ** 2
            ints = a0 * (zb - za) + a1 * (zb.sin() - za.sin()) + a2 * ((zb - za) / 2 + ((2 * zb).sin() - (2 * za).sin()) / 4)
            K2 += w * 4 * 2 * 16 * ints
    h2 = (PIA / Mg) ** 2
    return Ftot / (Mg * Mg), K1 * h2, K2 * h2
def build_tables(Mg, mmax, dm):
    """Midpoint table in mu: f(mu_mid) as the mean of the two node fractions, W = (1/2) dK1/dm, G2 = dK2/dm over the interval."""
    c, s = pre_tables(Mg); nodes = []; m = arb(0)
    while m <= mmax + dm / 2:
        nodes.append((m,) + K_integrals(m, Mg, c, s)); m += dm
    rows = []
    for a, b in zip(nodes[:-1], nodes[1:]):
        rows.append({"mu": (a[0] + b[0]) / 2, "f": (a[1] + b[1]) / 2, "W": (b[2] - a[2]) / (2 * dm), "dF": (b[1] - a[1]) / dm, "G2": (b[3] - a[3]) / dm})
    return rows
def lin(xs, ys, x):
    i = max(1, min(len(xs) - 1, _upper(xs, x)))
    t = (x - xs[i - 1]) / (xs[i] - xs[i - 1]); return ys[i - 1] + t * (ys[i] - ys[i - 1])
TAB = "/tmp/wss_tables.json"; WIT = os.path.join(H, "weyl-surface.witness.json")
Vc = 1 / mp.sqrt(2); Fc = mp.sqrt(2) / 4          # b = 1: V_c = b^3/sqrt2, F = b^2 sqrt2/4
def load_tab(key="Mg200"):
    d = json.load(open(TAB))[key]
    return {k: [mp.mpf(x) for x in d[k]] for k in ("mu", "f", "W", "dF", "G2")}

def stage_table():
    out = {}; chk = {}
    for Mg, dm in ((100, "0.1"), (200, "0.1")):
        t0 = time.time(); rows = build_tables(Mg, 14, arb(dm))
        out["Mg%d" % Mg] = {k: [mp.nstr(tm(r[k]), 18) for r in rows] for k in ("mu", "f", "W", "dF", "G2")}
        print("tables Mg=%d done %.0fs" % (Mg, time.time() - t0), flush=True)
    t1 = {k: [mp.mpf(x) for x in v] for k, v in out["Mg100"].items()}; t2 = {k: [mp.mpf(x) for x in v] for k, v in out["Mg200"].items()}
    for mu0 in ("0.25", "0.55", "1.05", "2.05"):
        m_ = mp.mpf(mu0); chk["W/Wpar mu=%s (Mg200)" % mu0] = mp.nstr(lin(t2["mu"], t2["W"], m_) / (mp.pi * m_ / 2), 6)
    chk["max |W(100)/W(200) - 1|, mu in [0.5, 12]"] = mp.nstr(max(abs(t1["W"][i] / t2["W"][i] - 1) for i in range(len(t2["mu"])) if mp.mpf("0.5") <= t2["mu"][i] <= 12), 5)
    chk["max |f(100)/f(200) - 1|, mu in [0.5, 12]"] = mp.nstr(max(abs(t1["f"][i] / t2["f"][i] - 1) for i in range(len(t2["mu"])) if mp.mpf("0.5") <= t2["mu"][i] <= 12), 5)
    out["S0"] = chk; print(chk, flush=True)
    # S3 at filling 1/4
    f4 = mp.mpf(1) / 4; muF = lin(t2["f"], t2["mu"], f4); dF = lin(t2["mu"], t2["dF"], muF); G2 = lin(t2["mu"], t2["G2"], muF)
    kF = (6 * mp.pi ** 2 * f4 / Vc) ** (mp.mpf(1) / 3); muC = 2 * kF ** 2
    v2 = (G2 / ((2 * mp.pi) ** 3 * dF)) / 2                       # <|grad_k mu|^2>_delta, k = sqrt2 x / b, b = 1
    s3 = {"mu_F lattice": mp.nstr(muF, 10), "mu_F continuum": mp.nstr(muC, 10), "k_F equal volume": mp.nstr(kF, 8),
          "m*_DOS/m = (dmu_c/df)/(dmu_lat/df)": mp.nstr(dF * muC * mp.mpf(2) / 3 / f4, 6),
          "<|grad_k mu|^2>_delta^(1/2) / (4 k_F)": mp.nstr(mp.sqrt(v2) / (4 * kF), 6)}
    s3["m*_rms/m = 4 k_F / sqrt<|grad_k mu|^2>_delta"] = mp.nstr(4 * kF / mp.sqrt(v2), 6)
    out["S3"] = s3; print(s3, flush=True)
    json.dump(out, open(TAB, "w"), default=_mpf_strict_json_default); print("tables written %.0fs" % (time.time() - T0), flush=True)

# ---------- arms ----------
def parab_N(A, mu, sig, S):
    k = mp.sqrt(mu / 2)
    return A * Vc * k ** 3 / (6 * mp.pi ** 2) + sig * S * k ** 2 / (16 * mp.pi)
class Arm:
    """counting function N(mu) on the table grid for an arm; levels by first crossing of j + 1/2 (linear interpolation inside the grid cell)."""
    def __init__(s, tab, A, kind, S_exp):
        s.A = A; s.kind = kind; s.mus = [mp.mpf(0)] + list(tab["mu"]); s.N = [mp.mpf(0)]
        sig = {"W0": 0, "W2": 1, "W1": -1, "B0": 0, "B2": 1, "B1": -1, "Bs": 1, "WC2": 1, "BC2": 1, "WE2": 1, "BE2": 1}[kind]
        Req = (3 * A * Vc / (4 * mp.pi)) ** (mp.mpf(1) / 3); S = 4 * mp.pi * Req ** 2 if kind == "Bs" else S_exp
        s.S = S
        for i, mu in enumerate(tab["mu"]):
            if kind[0] == "W": n = parab_N(A, mu, sig, S)
            else: n = A * tab["f"][i] + sig * S / (16 * mp.pi ** 2) * tab["W"][i]
            if kind in ("WC2", "BC2"):   # POST-HOC (not preregistered): third Weyl term k R_eq / (3 pi) of the equal-volume sphere, same for D and N
                k = mp.sqrt(mu / 2) if kind == "WC2" else mp.sqrt(tab["W"][i] / mp.pi)
                n += k * Req / (3 * mp.pi)
            if kind in ("WE2", "BE2"):   # POST-HOC: curvature + wedge (edge) terms of the exposed boundary, exact algebra of the complex (edge_term_probe.py)
                k = mp.sqrt(mu / 2) if kind == "WE2" else mp.sqrt(tab["W"][i] / mp.pi)
                n += k * Req / (3 * mp.pi) + k * EDGE[str(A)]
            s.N.append(n)
    def mu_at(s, c):
        for i in range(1, len(s.N)):
            if s.N[i] >= c and s.N[i] > s.N[i - 1]:
                t = (c - s.N[i - 1]) / (s.N[i] - s.N[i - 1]) if s.N[i - 1] <= c else mp.mpf(0)
                return s.mus[i - 1] + t * (s.mus[i] - s.mus[i - 1])
        return s.mus[-1]
EDGE = {k: mp.mpf(v["C_edge (N_edge = C_edge * k, k in 1/b)"]) for k, v in json.load(open(os.path.join(H, "edge-term.witness.json"))).items() if isinstance(v, dict)}
def groups(lv, tol=mp.mpf(10) ** -12):
    """degenerate groups of sorted eigenvalues -> (mu, staircase midpoint count j0 + m/2)"""
    out = []; i = 0; n = len(lv)
    while i < n:
        j = i
        while j + 1 < n and abs(lv[j + 1] - lv[i]) < tol * max(1, abs(lv[i])): j += 1
        out.append((lv[i], mp.mpf(i) + mp.mpf(j - i + 1) / 2)); i = j + 1
    return out

def stage_spectrum():
    LV = json.load(open("/tmp/ddhd_levels.json")); tab = load_tab(); out = {"S1": {}, "S2": {}}
    # S1 geometry
    for A in (20, 40, 60, 100, 140, 200, 270):
        ne = LV[str(A)]["ne"]; S = (12 * A - 2 * ne) * Fc; Req = (3 * A * Vc / (4 * mp.pi)) ** (mp.mpf(1) / 3)
        out["S1"][A] = {"S_exp": mp.nstr(S, 8), "4 pi R_eq^2": mp.nstr(4 * mp.pi * Req ** 2, 8), "rho_S": mp.nstr(S / (4 * mp.pi * Req ** 2), 6)}
    for A in (20, 30, 40, 60, 80, 100, 140, 200, 270): pass
    print("S1", {k: v["rho_S"] for k, v in out["S1"].items()}, flush=True)
    for A in (20, 40, 60, 100, 140, 200, 270):
        ne = LV[str(A)]["ne"]; S = (12 * A - 2 * ne) * Fc; row = {}
        for op in ("GN", "GD"):
            lv = [mp.mpf(x) for x in LV[str(A)][op]]; assert op == "GD" or abs(lv[0]) < mp.mpf(10) ** -20, "GN lowest not 0"
            gr = [g for g in groups(lv) if g[0] > mp.mpf("1e-12") and g[1] < max(6, A // 4)]
            res = {}
            for kind in ("W0", "W2", "W1", "B0", "B2", "B1", "Bs", "WC2", "BC2", "WE2", "BE2"):
                arm = Arm(tab, A, kind, S); err = []
                for mu, cnt in gr: err.append(abs(arm.mu_at(cnt) - mu) / mu)
                res[kind] = mp.nstr(mp.fsum(err) / len(err), 5)
            # sigma-hat: linear least squares of the counting residual on the shadow shape, parabolic and band
            for shape, volk in (("par", "W0"), ("band", "B0")):
                a0 = Arm(tab, A, volk, S); num = mp.mpf(0); den = mp.mpf(0)
                for mu, cnt in gr:
                    if shape == "par": nv = parab_N(A, mu, 0, S); sh = S * (mu / 2) / (16 * mp.pi)
                    else: i = _upper(tab["mu"], mu); nv = lin(tab["mu"], [A * f for f in tab["f"]], mu); sh = S / (16 * mp.pi ** 2) * lin(tab["mu"], tab["W"], mu)
                    r = cnt - nv; num += r * sh; den += sh * sh
                res["sigma_hat_" + shape] = mp.nstr(num / den, 5)
            Req = (3 * A * Vc / (4 * mp.pi)) ** (mp.mpf(1) / 3)
            for shape in ("par", "band"):     # POST-HOC: same fit with the derived curvature term moved into the volume part
                num = mp.mpf(0); den = mp.mpf(0)
                for mu, cnt in gr:
                    if shape == "par": nv = parab_N(A, mu, 0, S) + mp.sqrt(mu / 2) * Req / (3 * mp.pi); sh = S * (mu / 2) / (16 * mp.pi)
                    else:
                        Wm = lin(tab["mu"], tab["W"], mu); nv = lin(tab["mu"], [A * f for f in tab["f"]], mu) + mp.sqrt(Wm / mp.pi) * Req / (3 * mp.pi); sh = S / (16 * mp.pi ** 2) * Wm
                    r = cnt - nv; num += r * sh; den += sh * sh
                res["sigma_hat_curv_" + shape] = mp.nstr(num / den, 5)
            for shape in ("par", "band"):     # POST-HOC: curvature and edge terms in the volume part
                num = mp.mpf(0); den = mp.mpf(0)
                for mu, cnt in gr:
                    Wm = lin(tab["mu"], tab["W"], mu)
                    if shape == "par": ke = mp.sqrt(mu / 2); nv = parab_N(A, mu, 0, S); sh = S * (mu / 2) / (16 * mp.pi)
                    else: ke = mp.sqrt(Wm / mp.pi); nv = lin(tab["mu"], [A * f for f in tab["f"]], mu); sh = S / (16 * mp.pi ** 2) * Wm
                    nv += ke * Req / (3 * mp.pi) + ke * EDGE[str(A)]
                    r = cnt - nv; num += r * sh; den += sh * sh
                res["sigma_hat_curv_edge_" + shape] = mp.nstr(num / den, 5)
            res["n_groups"] = len(gr); row[op] = res
        out["S2"][A] = row; print("S2", A, {op: row[op] for op in row}, flush=True)
    d = json.load(open(WIT)) if os.path.exists(WIT) else {}
    d["S1"] = out["S1"]; d["S2"] = out["S2"]; json.dump(q0_stamped(d, "proton"), open(WIT, "w"), indent=1, default=_mpf_strict_json_default)

def stage_score():
    import pauli_ladder_conditional as PL
    from coulomb_energy import HBAR_C_MEV_FM, R0_FM
    mt = json.load(open(os.path.join(COMP, "mass-table-comprehensive.witness.json")))["data"]["summ" "ary"]
    mn = (F(mt["m_p_pred_MeV"]) + F(mt["m_n_pred_MeV"])) / 2
    bb = mp.mpf(3) / 2 * R0_FM; r0 = (mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) ** (mp.mpf(1) / 3) * bb
    epsF = (9 * mp.pi / 8) ** (mp.mpf(2) / 3) * HBAR_C_MEV_FM ** 2 / (2 * mn * r0 ** 2); s0 = HBAR_C_MEV_FM ** 2 / (4 * mn * bb ** 2)
    d = json.load(open(os.path.join(COMP, "probes", "binding_error_budget", "rows_cache.json"))); zD = F(d["zD"]); rows = d["rows"]
    LV = json.load(open("/tmp/ddhd_levels.json")); tab = load_tab()
    As = sorted({r["Z"] + r["N"] for r in rows}); ARMS = ("W0", "W2", "W1", "B0", "B2", "B1", "Bs", "WC2", "BC2", "WE2", "BE2")
    GL = {A: {k: [s0 * mp.mpf(x) for x in LV[str(A)][k]] for k in ("GD", "GN")} for A in As}
    def levels(A, kind):
        ne = LV[str(A)]["ne"]; S = (12 * A - 2 * ne) * Fc; arm = Arm(tab, A, kind, S)
        return [s0 * arm.mu_at(mp.mpf(j) + half) for j in range(A // 2 + 2)]
    LVA = {(A, k): levels(A, k) for A in As for k in ARMS}; print("levels done %.0fs" % (time.time() - T0), flush=True)
    def S_lv(lv, m):
        k = int(mp.floor(m)); fr = m - k; return mp.fsum(lv[:k]) + (fr * lv[k] if fr != 0 else 0)
    def Eq(lv, n): return 2 * S_lv(lv, mp.mpf(n // 2)) + (lv[n // 2] if n % 2 else 0)
    def shift_lv(lv, N, Z): A = N + Z; return Eq(lv, N) + Eq(lv, Z) - 4 * S_lv(lv, mp.mpf(A) / 4)
    CL = {"all": lambda r: True, "light A<=20": lambda r: r["Z"] + r["N"] <= 20, "medium 20<A<60": lambda r: 20 < r["Z"] + r["N"] < 60, "heavy A>=60": lambda r: r["Z"] + r["N"] >= 60}
    Eb = []; Bame = [F(r["Bame"]) for r in rows]; SH = {k: [] for k in ("LE", "GD", "GN") + ARMS}
    for r in rows:
        N, Z = r["N"], r["Z"]; A = N + Z
        Eb.append(zD ** (F(r["n_t"]) / F(r["n_e"])) * F(r["edge_unc"]) + F(r["face"]) + F(r["tet"]) + F(r["hinge"]) - F(r["Cc"]) + F(r["shell"]))
        SH["LE"].append(PL.ladder_shift(N, Z, epsF)); SH["GD"].append(shift_lv(GL[A]["GD"], N, Z)); SH["GN"].append(shift_lv(GL[A]["GN"], N, Z))
        for k in ARMS: SH[k].append(shift_lv(LVA[(A, k)], N, Z))
    def stats(shift):
        o = {}
        for cn, f in CL.items():
            ep = []; e = []; bs = []
            for i, r in enumerate(rows):
                if not f(r): continue
                b_ = Eb[i] - (shift[i] if shift is not None else 0); e.append(b_ - Bame[i]); ep.append((b_ - Bame[i]) / Bame[i]); bs.append(Bame[i])
            n = len(ep); sp = sorted(ep)
            o[cn] = {"n": n, "mean_abs_pct": mp.nstr(100 * mp.fsum(abs(x) for x in ep) / n, 4), "weighted_abs_pct": mp.nstr(100 * mp.fsum(abs(x) for x in e) / mp.fsum(bs), 4), "median_signed_pct": mp.nstr(100 * sp[n // 2], 4)}
        return o
    out = {"arms": {"E": stats(None)}}
    for k in SH: out["arms"][k] = stats(SH[k]); print(k, {c: (v["mean_abs_pct"], v["weighted_abs_pct"]) for c, v in out["arms"][k].items()}, flush=True)
    assert abs(mp.mpf(out["arms"]["LE"]["all"]["mean_abs_pct"]) - mp.mpf("3.432")) < 0.002 and abs(mp.mpf(out["arms"]["LE"]["all"]["weighted_abs_pct"]) - mp.mpf("1.975")) < 0.002, "LE does not reproduce PR 12275"
    # S4 asymmetry coefficient a = shift * A / (N - Z)^2 at (N - Z)/A ~ 0.04, bands
    def dNZ(A): return max(4, 4 * int(round(0.01 * A)))      # N - Z a multiple of 4 and A % 4 == 0: N and Z both even (no odd-even staggering), (N - Z)/A ~ 0.04
    def acoef(lv, A):
        d_ = dNZ(A); N = (A + d_) // 2; Z = A - N; return shift_lv(lv, N, Z) * A / mp.mpf(d_) ** 2
    def med(v): v = sorted(v); return v[len(v) // 2]
    s4 = {}
    for lo, hi in ((20, 40), (60, 100), (101, 150), (151, 270)):
        Ab = [A for A in As if lo <= A <= hi and A % 4 == 0]
        row = {}
        for k in ("GN", "GD") + ARMS + ("LE",):
            if k == "LE": vals = [PL.ladder_shift((A + dNZ(A)) // 2, A - (A + dNZ(A)) // 2, epsF) * A / mp.mpf(dNZ(A)) ** 2 for A in Ab]
            elif k in ("GN", "GD"): vals = [acoef(GL[A][k], A) for A in Ab]
            else: vals = [acoef(LVA[(A, k)], A) for A in Ab]
            row[k] = med(vals)
        s4["%d-%d" % (lo, hi)] = {k: mp.nstr(v, 6) for k, v in row.items()}
        def rt(a, b): return mp.nstr(row[a] / row[b], 5) if row[b] != 0 else "n/a(zero denominator)"
        s4["%d-%d" % (lo, hi)].update({"B2/B0": rt("B2", "B0"), "B1/B0": rt("B1", "B0"), "GN/B0": rt("GN", "B0"), "GD/B0": rt("GD", "B0"), "W2/W0": rt("W2", "W0"), "nA": len(Ab)})
        print("S4", lo, hi, s4["%d-%d" % (lo, hi)], flush=True)
    out["S4"] = s4
    d_ = json.load(open(WIT)) if os.path.exists(WIT) else {}; d_.update(out); json.dump(q0_stamped(d_, "proton"), open(WIT, "w"), indent=1, default=_mpf_strict_json_default)

if __name__ == "__main__":
    st = sys.argv[1] if len(sys.argv) > 1 else "table"
    {"table": stage_table, "spectrum": stage_spectrum, "score": stage_score}[st]()
