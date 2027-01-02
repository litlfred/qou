"""Effects of the terms listed in PREREGISTRATION.md on the Davies-Nix decay energies.

Runs the producer read-only up to its half-lives, then adds each term. The producer's witness is never written.
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
NUC = HERE.parents[1] / "nuclear"
PROD = NUC / "davies_nix_droplet_qalpha_slope_probe.py"
for p in (HERE.parents[2] / "tools" / "qou-substrate" / "python", NUC.parent, NUC):
    sys.path.insert(0, str(p))
import mpmath as mp  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

H: dict = {}
src = PROD.read_text(encoding="utf-8")
cut = src.index("    # ── 7. Build & Save")
src = src[:cut] + "    _H.update(locals())\n    return 0\n"
g = {"__name__": "dn_producer", "__file__": str(PROD), "_H": H}
exec(compile(src, str(PROD), "exec"), g)  # noqa: S102
g["main"]()
from _precision import set_compute_dps  # noqa: E402
from shared_alpha_octupole_and_gm_spin_qbeta_probe import octupole_intruder_envelope  # noqa: E402

set_compute_dps(40)
M = mp.mpf
L = H
R0, AD, E2, ALPHA = L["r0_pi_fm"], L["a_diff_fm"], L["e2_mev_fm"], L["alpha_q"]
AK, KAP, AS = L["a_kin_fcc"], L["kappa_ss"], L["a_surf_fcc"]
DN = g["davies_nix_double_fold_factor"]
B04 = 4 * mp.pi / 5
LAM_E = L["hbar_c"] / L["m_e"]
C_FS = M(5) / 4 * (3 / (2 * mp.pi)) ** (M(2) / 3)


def coulomb(z, n, rp, on):
    """Folded Coulomb energy of radius rp, with exchange (B1) and vacuum polarisation (B4) if switched on."""
    if z < 2:
        return M(0)
    cnt = M(z * (z - 1))
    if "B1" in on:
        cnt -= C_FS * (M(z) ** (M(4) / 3) - z)
    e = M(3) / 5 * cnt * E2 / rp * DN(AD / rp)
    if "B4" in on:
        e *= 1 + 2 * ALPHA / (3 * mp.pi) * (mp.log(LAM_E / (2 * rp)) + M(31) / 30 - mp.euler - M(5) / 6)
    return e


def sym_and_coulomb(z, n, on):
    """Symmetry loss + Coulomb energy; with A3 both are minimised together over the volume part x of the excess."""
    a, d = M(z + n), n - z
    u = 1 / mp.cbrt(a)
    wig = AK / (1 + KAP * u) * 2 * abs(d) / a
    r = R0 / u
    if "A3" not in on:
        return wig + AK / (1 + KAP * u) * d * d / a, coulomb(z, n, r, on)
    av, asf = AK / a, AK / KAP * u * u  # costs of x^2 and y^2, with a_s A^(-2/3)

    def ec(x):
        return coulomb(z, n, r * mp.cbrt((1 - M(d) / a) / (1 - x / a)), on)

    x = asf * d / (av + asf)
    h = M(10) ** -10
    for _ in range(60):
        g1 = 2 * av * x - 2 * asf * (d - x) + (ec(x + h) - ec(x - h)) / (2 * h)
        g2 = 2 * (av + asf) + (ec(x + h) - 2 * ec(x) + ec(x - h)) / (h * h)
        dx = g1 / g2
        x -= dx
        if abs(dx) < M(10) ** -12:
            break
    else:
        raise RuntimeError(f"no minimum for {z},{n}")
    return wig + av * x * x + asf * (d - x) ** 2, ec(x)


SH = g["HEAVY_FCC_SHELLS"]
US = [1 / mp.cbrt(M(s)) for s in SH]
GRAM = mp.matrix(3, 3)
for i in range(3):
    for j in range(3):
        GRAM[i, j] = mp.fsum(v ** (i + j) for v in US)
GINV = GRAM ** -1


def strong3(z, n):
    """The bond sum with the A^(1/3) part kept (B2)."""
    a = M(z + n)
    yp = M(min(z, n)) / a
    ys = [(g["eval_poly_continuous"](L["cl_one"][s], yp * s) + L["w_oct"] * L["cl_oct_cap"][s]) / s for s in SH]
    rhs = mp.matrix([mp.fsum(y * v ** i for y, v in zip(ys, US)) for i in range(3)])
    c = GINV * rhs
    u = 1 / mp.cbrt(a)
    return a * (c[0] + c[1] * u + c[2] * u * u)


S3: dict = {}
G = [octupole_intruder_envelope(i) for i in range(215)]
V3 = 7 / (4 * mp.pi) * 3 * L["w_tet"]
D3 = 3 * L["e_td_mev"]


def octupole(z, n):
    if z >= 215 or n >= 215:
        return M(0)
    v = V3 / mp.cbrt(M(z + n)) * G[z] * G[n]
    return (mp.sqrt(D3 ** 2 + 4 * v * v) - D3) / 2


def table(on):
    """Binding energies and the value t = beta_2^2/beta_0^2 that each nucleus takes."""
    b, t = {}, {}
    for (z, n), old_sph in L["b_sph_dn_droplet"].items():
        a = M(z + n)
        u = 1 / mp.cbrt(a)
        if (z, n) == (2, 2):
            b[z, n] = old_sph + coulomb(2, 2, R0 / u, ()) - coulomb(2, 2, R0 / u, on)
            t[z, n] = M(0)
            continue
        es0, ec0 = sym_and_coulomb(z, n, ())
        es, ec = sym_and_coulomb(z, n, on) if on & {"A3", "B1", "B4"} else (es0, ec0)
        base = old_sph + es0 + ec0 - es - ec
        if "B2" in on:
            if (z, n) not in S3:
                S3[z, n] = strong3(z, n)
            base += S3[z, n] - L["strong_cache"][z, n][0]
        if "B3" in on:
            base += octupole(z, n)
        s0 = L["s_td_ms"][z] + L["s_td_ms"][n] if z < 215 and n < 215 else M(0)
        k = M(2) / 5 * AS - ec * u * u / 5
        b2p = L["beta2_fcc_zn"](z, n)
        if "A2" in on:
            if k <= 0:
                raise RuntimeError(f"no stiffness at {z},{n}")
            t[z, n] = mp.log(-s0 / k) if -s0 > k else M(0)
        else:
            tp = b2p ** 2 / (B04 * u * u)
            gain = s0 * (mp.exp(-tp) - 1) - max(k, M(0)) * tp
            t[z, n] = tp if gain > 0 else M(0)
        b[z, n] = base + s0 * (mp.exp(-t[z, n]) - 1) - max(k, M(0)) * t[z, n]
    return b, t


C_TF = M(1225) / (144 * (12 * mp.pi) ** (M(2) / 3))
C_DS = M(22) / (9 * mp.pi ** 2) * mp.cbrt(M(4) / 3)


def b_el(z):
    return L["m_e"] * ALPHA ** 2 * (C_TF * M(z) ** (M(7) / 3) - M(z) ** 2 / 2 + C_DS * M(z) ** (M(5) / 3))


def med(x):
    return g["_med"](x)


def score(on):
    b, t = table(on)
    el = b_el if "A1" in on else (lambda z: M(0))
    q = lambda z, n: b[z - 2, n - 2] + b[2, 2] - b[z, n]  # noqa: E731
    dq = lambda z: el(z - 2) + el(2) - el(z)  # noqa: E731
    al = [(a, abs(q(z, n) + dq(z) - e) / e * 100, q(z, n) + dq(z) - e) for z, n, a, _d, e in L["emitters_1051"]]
    out = {
        "binding_median_pct": med([abs(b[z, n] - e) / e * 100 for z, n, _a, e in L["nuclides_2542"]]),
        "qalpha_median_pct": med([x for _a, x, _s in al]),
        "qalpha_heavy_median_pct": med([x for a, x, _s in al if a >= 150]),
        "qalpha_heavy_signed_median_MeV": med([s for a, _x, s in al if a >= 150]),
        "qbeta_median_pct": med([abs(L["qn_t3_mev"] + b[z + 1, n - 1] - b[z, n] + el(z + 1) - el(z) - e) / e * 100
                                 for z, n, _a, e in L["beta_1009"]]),
        "n_deformed": sum(1 for v in t.values() if v > 0),
    }
    dex = []
    for nuc, row in L["wkb_derived_rows"].items():
        z, n = row["Z"], row["N"]
        zd, nd = z - 2, n - 2
        md = zd * L["m_p_pred"] + nd * L["m_n_pred"] - b[zd, nd]
        ma = 2 * L["m_p_pred"] + 2 * L["m_n_pred"] - b[2, 2]
        if "A2" in on:
            b2 = mp.sqrt(t[zd, nd] * B04) / mp.cbrt(M(zd + nd))
        else:
            b2 = M(row["daughter_beta2_FCC"])
        w = g["froman_prolate_wkb_half_life"](zd, zd + nd, q(z, n), md * ma / (md + ma), b2, L["r0_fcc_fm"], ALPHA,
                                              L["hbar_c_codata"], L["c_fm_s"])
        d = mp.log10(w["T_half_prolate_s"] / L["seniority_factors"][nuc][0] / M(row["T_half_exp_s"]))
        dex.append(abs(d))
        out[nuc] = {"Q_nuclear_MeV": q(z, n), "Q_atomic_MeV": q(z, n) + dq(z), "log10_T_ratio": d,
                    "t_parent": t[z, n], "t_daughter": t[zd, nd], "daughter_beta2": b2}
    out["half_life_median_dex"] = med(dex)
    return out


def text(v):
    return {k: text(x) for k, x in v.items()} if isinstance(v, dict) else v if isinstance(v, int) else mp.nstr(v, 12)


A, B = {"A1", "A2", "A3"}, {"B1", "B2", "B3", "B4"}
ARMS = {"now": set(), **{k: {k} for k in sorted(A | B)}, "A": A, "A+B": A | B}
res = {}
for name, on in ARMS.items():
    res[name] = text(score(on))
    r = res[name]
    print(name, {k: v[:7] if isinstance(v, str) else v for k, v in r.items() if not isinstance(v, dict)})
    print("    ", {k: (v["Q_nuclear_MeV"][:6], v["log10_T_ratio"][:6], v["t_parent"][:5], v["t_daughter"][:5])
                  for k, v in r.items() if isinstance(v, dict)}, flush=True)
res["measured_Q_MeV"] = {k: r["Q_alpha_exp_MeV"][:8] for k, r in L["wkb_derived_rows"].items()}
atomic_write_json(HERE / "missing-terms.json", res)
