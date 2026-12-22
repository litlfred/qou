#!/usr/bin/env python3
"""Reproduce the three quantitative results of Bach, Pope, Liou & Batelaan (2013),
"Controlled double-slit electron diffraction", New J. Phys. 15 033018
(arXiv:1210.6243v1; library entry `library/arxiv-1210.6243v1/`), from the
apparatus numbers the paper prints, with textbook (q = 1) scalar diffraction.

This is a PHYSICS COMPARISON. Nothing here enters a formal proof
(cat-harness `req:content-lifecycle#no-measured-values-in-proofs`).

What is reproduced, and against which table of the library entry:

  A. Kinematics and the paper's own arithmetic (table 1).
     Relativistic de Broglie wavelength at 600 eV, fringe spacing lambda/d,
     envelope zero lambda/a, the "orders greater than the 60th" claim for a
     mask edge 2500 nm from centre at 230 um, the electron spacing at 1 Hz,
     and the 2 h build-up time.

  B. Fig. 2, the mask scan (table 2). The mask is a 5 um opening 230 um
     behind the slits. At that distance the Fresnel number of one slit is
     a^2/(lambda z) ~ 0.2, so the mask plane is close to each slit's far
     field and a mask edge at x_e cuts slit j's light at the angle
     theta = (x_e - c_j)/z. The per-slit transmitted fraction is the
     integral of sinc^2 over the passed angles. The mask height (10 um in
     sec. 2, 20 um in the Fig. 1 caption) does not enter: either value is
     larger than the 4 um slit height.

  C. Fig. 3e, the interference profile (table 4, our own digitisation).
     The paper prints no angle calibration for the quadrupole-zoomed image,
     so the only axis-free tests are made in units of the fringe spacing
     measured on the digitisation itself: the peak-to-peak uniformity, the
     envelope ratios I(m)/I(0) = sinc^2(pi m a/d), the left/right symmetry
     and the trough-to-peak contrast (visibility).

  D. Fig. 3a-e, the build-up (table 3). Electrons are drawn one at a time
     from the model density, and the Rayleigh test at the fringe frequency
     asks, for N = 2, 7, 209, 1004, 6235, whether the hits can be told from
     a uniform spread. It is run twice: with the ideal visibility of the
     model, and with the visibility measured on the Fig. 3e digitisation.

No parameter is fitted. The fringe-unit calibration of the digitised axis is
a measurement of the digitisation (the paper gives no scale), and the
measured visibility in D is an input taken from table 4, stated as such.
The Gaussian blur width that would produce that visibility is reported as a
diagnostic only; it is not used anywhere to claim agreement.

Precision: mpmath throughout at WORK_DPS = 30; random numbers enter as exact
integers from `random.Random(seed).getrandbits`, divided as mpf.
"""

from __future__ import annotations

import random
import sys
from pathlib import Path

_ROOT = Path(__file__).resolve().parents[2]
if str(_ROOT / "tools" / "qou-substrate" / "python") not in sys.path:
    sys.path.insert(0, str(_ROOT / "tools" / "qou-substrate" / "python"))
if str(_ROOT / "computations") not in sys.path:
    sys.path.insert(0, str(_ROOT / "computations"))

import mpmath as mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 30
OUT_DPS = 12
set_compute_dps(WORK_DPS)

ENTRY = _ROOT / "library" / "arxiv-1210.6243v1"
TABLE_PROFILE = ENTRY / "tables" / "table-4-fig3e-profile-digitised.csv"
TABLE_MASK = ENTRY / "tables" / "table-2-fig2-mask-positions.csv"
TABLE_BUILDUP = ENTRY / "tables" / "table-3-fig3-buildup.csv"

SEED = 20131210
MC_TRIALS = 40
P_3SIGMA = mp.mpf("0.0027")


def read_csv_rows(path: Path) -> list[list[str]]:
    lines = path.read_text(encoding="utf-8").strip().splitlines()
    return [ln.split(",") for ln in lines[1:]]


def sinc(x: mp.mpf) -> mp.mpf:
    return mp.mpf(1) if x == 0 else mp.sin(x) / x


# ---------------------------------------------------------------- A. kinematics
def kinematics() -> dict:
    h = codata("Planck constant").value
    c = codata("speed of light in vacuum").value
    e = codata("elementary charge").value
    me_ev = codata("electron mass energy equivalent in mev").value * mp.mpf(10) ** 6
    t_ev = mp.mpf(600)
    pc_ev = mp.sqrt(t_ev * (t_ev + 2 * me_ev))
    lam = h * c / (pc_ev * e)  # metres
    gamma = 1 + t_ev / me_ev
    beta = mp.sqrt(1 - 1 / gamma**2)
    v = beta * c
    a = mp.mpf("50e-9")
    d = mp.mpf("280e-9")
    z_mask = mp.mpf("230e-6")
    edge = mp.mpf("2500e-9")
    c_slit = d / 2
    fringe = lam / d
    return {
        "lambda_m": lam,
        "v_m_per_s": v,
        "fringe_rad": fringe,
        "envelope_zero_rad": lam / a,
        "d_over_a": d / a,
        "fresnel_number_single_slit_at_mask": a**2 / (lam * z_mask),
        "edge_order_from_centre": (edge / z_mask) / fringe,
        "edge_order_from_near_slit": ((edge - c_slit) / z_mask) / fringe,
        "electron_spacing_at_1Hz_m": v * 1,
        "electron_spacing_paper_m": mp.mpf("2.3e6"),
        "buildup_hours_at_1Hz": mp.mpf(6235) / 3600,
    }


# ----------------------------------------------------------------- B. mask scan
def mask_scan(kin: dict) -> list[dict]:
    lam = kin["lambda_m"]
    a = mp.mpf("50e-9")
    half_w = mp.mpf("2500e-9")
    z = mp.mpf("230e-6")
    centres = {"slit_plus": mp.mpf("140e-9"), "slit_minus": mp.mpf("-140e-9")}
    k = mp.pi * a / lam  # sinc argument per radian

    def _sinc2_antideriv(x: mp.mpf) -> mp.mpf:
        if x == 0:
            return mp.mpf(0)
        return mp.si(2 * x) - (mp.sin(x) ** 2) / x

    def passed_fraction(theta_lo: mp.mpf, theta_hi: mp.mpf) -> mp.mpf:
        # fraction of a single slit's far-field power inside [theta_lo, theta_hi];
        # int_{-inf}^{inf} sinc^2(k theta) d theta = pi / k.
        if theta_hi <= theta_lo:
            return mp.mpf(0)
        integral = (_sinc2_antideriv(k * theta_hi) - _sinc2_antideriv(k * theta_lo)) / k
        return integral / (mp.pi / k)

    out = []
    for row in read_csv_rows(TABLE_MASK):
        panel, xm_nm, label = row[0], mp.mpf(row[1]), row[2] if len(row) > 2 else ""
        xm = xm_nm * mp.mpf("1e-9")
        rec = {"panel": int(panel), "mask_centre_nm": xm_nm, "paper_label": label}
        for name, cj in centres.items():
            lo = (xm - half_w - cj) / z
            hi = (xm + half_w - cj) / z
            rec[name] = passed_fraction(lo, hi)
        tp, tm = rec["slit_plus"], rec["slit_minus"]
        tot = tp + tm
        rec["max_mixing_visibility"] = (2 * mp.sqrt(tp * tm) / tot) if tot > 0 else mp.mpf(0)
        if max(tp, tm) < mp.mpf("0.2"):
            cls = "mostly blocked"
        elif tm < mp.mpf("0.1") * tp:
            cls = "P1 (slit_plus)"
        elif tp < mp.mpf("0.1") * tm:
            cls = "P2 (slit_minus)"
        else:
            cls = "P12" if min(tp, tm) > mp.mpf("0.9") else "transition"
        rec["model_class"] = cls
        # for a one-slit panel, the angle from which the other slit leaks in
        rec["other_slit_cut_angle_mrad"] = None
        if cls.startswith("P1 ("):
            rec["other_slit_cut_angle_mrad"] = (xm - half_w - centres["slit_minus"]) / z * 1000
        if cls.startswith("P2 ("):
            rec["other_slit_cut_angle_mrad"] = (xm + half_w - centres["slit_plus"]) / z * 1000
        out.append(rec)
    return out


# ------------------------------------------------------------- C. Fig. 3e profile
def smooth(ys: list[mp.mpf], w: int) -> list[mp.mpf]:
    n = len(ys)
    out = []
    for i in range(n):
        lo, hi = max(0, i - w), min(n, i + w + 1)
        out.append(sum(ys[lo:hi], mp.mpf(0)) / (hi - lo))
    return out


def profile_analysis(kin: dict) -> dict:
    rows = read_csv_rows(TABLE_PROFILE)
    xs = [mp.mpf(r[1]) for r in rows]
    ys = [mp.mpf(r[2]) for r in rows]
    sm = smooth(ys, 3)
    n = len(xs)
    # local maxima of the smoothed profile, 5 highest separated by >= 15 bins
    cand = [i for i in range(1, n - 1) if sm[i] >= sm[i - 1] and sm[i] >= sm[i + 1]]
    cand.sort(key=lambda i: -sm[i])
    peaks: list[int] = []
    for i in cand:
        if all(abs(i - j) >= 15 for j in peaks):
            peaks.append(i)
        if len(peaks) == 5:
            break
    peaks.sort()
    ms = [mp.mpf(m) for m in range(-2, 3)]
    px = [xs[i] for i in peaks]
    # least-squares line x = x0 + s m
    mbar = sum(ms) / 5
    xbar = sum(px) / 5
    s = sum((m - mbar) * (x - xbar) for m, x in zip(ms, px)) / sum((m - mbar) ** 2 for m in ms)
    x0 = xbar - s * mbar
    resid = [x - (x0 + s * m) for m, x in zip(ms, px)]
    rms_resid_fringe = mp.sqrt(sum(r * r for r in resid) / 5) / s
    gaps = [px[i + 1] - px[i] for i in range(4)]

    # raw peak heights (max of raw data within +-4 bins of the smoothed peak)
    heights = [max(ys[max(0, i - 4): i + 5]) for i in peaks]
    h0 = heights[2]
    ratio = kin["d_over_a"]
    env = [sinc(mp.pi * m / ratio) ** 2 for m in ms]
    env_obs = [h / h0 for h in heights]
    # troughs between successive peaks (smoothed)
    troughs = [min(sm[peaks[i]: peaks[i + 1] + 1]) for i in range(4)]
    peak_sm = [sm[i] for i in peaks]
    vis_central = (
        ((peak_sm[1] + peak_sm[2] + peak_sm[3]) / 3 - (troughs[1] + troughs[2]) / 2)
        / ((peak_sm[1] + peak_sm[2] + peak_sm[3]) / 3 + (troughs[1] + troughs[2]) / 2)
    )
    # Gaussian blur (sigma in fringes) that would give this visibility on cos^2:
    # V_blur = exp(-2 pi^2 sigma^2)  (diagnostic only)
    sigma_needed = mp.sqrt(mp.log(1 / vis_central) / (2 * mp.pi**2))

    # zero-parameter shape correlation in fringe units
    us = [(x - x0) / s for x in xs]
    model = [mp.cos(mp.pi * u) ** 2 * sinc(mp.pi * u / ratio) ** 2 for u in us]

    def pearson(a: list[mp.mpf], b: list[mp.mpf]) -> mp.mpf:
        ma, mb = sum(a) / len(a), sum(b) / len(b)
        num = sum((p - ma) * (q - mb) for p, q in zip(a, b))
        den = mp.sqrt(sum((p - ma) ** 2 for p in a) * sum((q - mb) ** 2 for q in b))
        return num / den

    r_ideal = pearson(model, ys)
    env_only = [sinc(mp.pi * u / ratio) ** 2 for u in us]
    r_envelope_only = pearson(env_only, ys)
    return {
        "peak_bins": [i + 1 for i in peaks],
        "peak_theta_sim": px,
        "fringe_spacing_theta_sim": s,
        "fringe_gaps_theta_sim": gaps,
        "peak_position_rms_residual_fringes": rms_resid_fringe,
        "window_half_width_fringes": (xs[-1] - x0) / s,
        "window_low_fringes": (xs[0] - x0) / s,
        "peak_heights_raw": heights,
        "envelope_ratio_observed": env_obs,
        "envelope_ratio_model": env,
        "left_right_ratio_m1": heights[3] / heights[1],
        "left_right_ratio_m2": heights[4] / heights[0],
        "troughs_smoothed": troughs,
        "visibility_central_observed": vis_central,
        "visibility_central_model": mp.mpf(1),
        "blur_sigma_fringes_for_observed_visibility": sigma_needed,
        "pearson_r_ideal_model": r_ideal,
        "pearson_r_envelope_only": r_envelope_only,
        "fringe_scale_implied_theta_sim_per_mrad": s / (kin["fringe_rad"] * 1000),
    }


# ---------------------------------------------------------------- D. build-up
def rayleigh_p(z: mp.mpf, n: int) -> mp.mpf:
    # Rayleigh test p-value with the standard small-N correction (Zar 1999, eq. 27.4)
    nn = mp.mpf(n)
    p = mp.exp(mp.sqrt(1 + 4 * nn + 4 * (nn**2 - (z * nn))) - (1 + 2 * nn))
    return min(mp.mpf(1), max(mp.mpf(0), p))


def buildup(kin: dict, prof: dict, vis: mp.mpf, rng: random.Random) -> dict:
    ratio = kin["d_over_a"]
    lo = prof["window_low_fringes"]
    hi = prof["window_half_width_fringes"]
    width = hi - lo
    dens = lambda u: (1 + vis * mp.cos(2 * mp.pi * u)) * sinc(mp.pi * u / ratio) ** 2  # noqa: E731
    dmax = 1 + vis
    two53 = mp.mpf(2) ** 53

    def draw() -> mp.mpf:
        while True:
            u = lo + width * (mp.mpf(rng.getrandbits(53)) / two53)
            if mp.mpf(rng.getrandbits(53)) / two53 * dmax <= dens(u):
                return u

    # analytic mean resultant length at the fringe frequency
    # Exact antiderivative of cos(omega u) * (sin(alpha u)/(alpha u))^2:
    #   [-cos(omega u) sin^2(alpha u) / u
    #    + ((omega + 2 alpha)/4) Si((omega + 2 alpha) u)
    #    + ((omega - 2 alpha)/4) Si((omega - 2 alpha) u)
    #    - (omega/2) Si(omega u)] / alpha^2.
    alpha = mp.pi / ratio

    def _F_cos_sinc2(u: mp.mpf, omega: mp.mpf) -> mp.mpf:
        if u == 0:
            return mp.mpf(0)
        t0 = -mp.cos(omega * u) * (mp.sin(alpha * u) ** 2) / u
        t1 = (omega + 2 * alpha) / 4 * mp.si((omega + 2 * alpha) * u)
        t2 = (omega - 2 * alpha) / 4 * mp.si((omega - 2 * alpha) * u)
        t3 = -(omega / 2) * mp.si(omega * u)
        return (t0 + t1 + t2 + t3) / (alpha * alpha)

    def _I_cos_sinc2(omega: mp.mpf) -> mp.mpf:
        return _F_cos_sinc2(hi, omega) - _F_cos_sinc2(lo, omega)

    I0 = _I_cos_sinc2(mp.mpf(0))
    I1 = _I_cos_sinc2(2 * mp.pi)
    I2 = _I_cos_sinc2(4 * mp.pi)
    norm = I0 + vis * I1
    rbar = abs((I1 + (vis / 2) * (I0 + I2)) / norm)
    n_detect = mp.log(1 / P_3SIGMA) / rbar**2
    counts = [int(r[1]) for r in read_csv_rows(TABLE_BUILDUP)]
    res = {"visibility": vis, "mean_resultant": rbar, "N_for_expected_3sigma": n_detect, "panels": []}
    for n in counts:
        ps = []
        for _ in range(MC_TRIALS):
            sc = mp.mpf(0)
            ss = mp.mpf(0)
            for _ in range(n):
                u = draw()
                sc += mp.cos(2 * mp.pi * u)
                ss += mp.sin(2 * mp.pi * u)
            z = (sc**2 + ss**2) / n
            ps.append(rayleigh_p(z, n))
        ps.sort()
        median = (ps[MC_TRIALS // 2 - 1] + ps[MC_TRIALS // 2]) / 2
        frac = mp.mpf(sum(1 for p in ps if p < P_3SIGMA)) / MC_TRIALS
        res["panels"].append({"N": n, "median_p": median, "fraction_detected_3sigma": frac})
        print(f"    N={n:5d}  V={mp.nstr(vis, 3)}  median p={mp.nstr(median, 3)}  detected(3σ) {mp.nstr(frac, 3)}", flush=True)
    return res


def main() -> int:
    with mp.workdps(WORK_DPS):
        print("=== Bach et al. (2013) reproduction (q = 1 scalar diffraction, no fit) ===")
        kin = kinematics()
        print(f"  lambda                 = {mp.nstr(kin['lambda_m'] * 10**12, 8)} pm")
        print(f"  fringe lambda/d        = {mp.nstr(kin['fringe_rad'] * 1000, 8)} mrad")
        print(f"  mask-edge order        = {mp.nstr(kin['edge_order_from_centre'], 5)} (from centre), "
              f"{mp.nstr(kin['edge_order_from_near_slit'], 5)} (from nearer slit); paper: '> 60th'")
        print(f"  electron spacing @1 Hz = {mp.nstr(kin['electron_spacing_at_1Hz_m'], 5)} m; paper 2.3e6 m "
              f"(ratio {mp.nstr(kin['electron_spacing_at_1Hz_m'] / kin['electron_spacing_paper_m'], 4)})")
        print(f"  6235 e at 1 Hz         = {mp.nstr(kin['buildup_hours_at_1Hz'], 4)} h; paper 'about 2 hours'")

        print("\n-- B. Fig. 2 mask scan (per-slit transmitted fraction) --")
        scan = mask_scan(kin)
        for r in scan:
            cut = r["other_slit_cut_angle_mrad"]
            print(f"  panel {r['panel']:2d}  x_m={mp.nstr(r['mask_centre_nm'], 5):>6} nm  "
                  f"T+={mp.nstr(r['slit_plus'], 4):>8}  T-={mp.nstr(r['slit_minus'], 4):>8}  "
                  f"-> {r['model_class']:16s} paper {r['paper_label'] or '-':4s}"
                  + (f"  other slit leaks beyond {mp.nstr(cut, 4)} mrad" if cut is not None else ""))

        print("\n-- C. Fig. 3e profile (fringe units from the digitisation) --")
        prof = profile_analysis(kin)
        print(f"  peaks (theta_sim)      = {[mp.nstr(x, 5) for x in prof['peak_theta_sim']]}")
        print(f"  gaps                   = {[mp.nstr(g, 4) for g in prof['fringe_gaps_theta_sim']]}")
        print(f"  peak RMS from uniform  = {mp.nstr(prof['peak_position_rms_residual_fringes'], 4)} fringe")
        print(f"  envelope obs  I(m)/I0  = {[mp.nstr(v, 4) for v in prof['envelope_ratio_observed']]}")
        print(f"  envelope sinc^2 model  = {[mp.nstr(v, 4) for v in prof['envelope_ratio_model']]}")
        print(f"  left/right m=1, m=2    = {mp.nstr(prof['left_right_ratio_m1'], 4)}, {mp.nstr(prof['left_right_ratio_m2'], 4)}")
        print(f"  visibility obs / model = {mp.nstr(prof['visibility_central_observed'], 4)} / 1")
        print(f"  blur needed (diag.)    = {mp.nstr(prof['blur_sigma_fringes_for_observed_visibility'], 4)} fringe")
        print(f"  implied axis scale     = {mp.nstr(prof['fringe_scale_implied_theta_sim_per_mrad'], 4)} theta_sim per mrad (table 4 caption says 5)")
        print(f"  Pearson r ideal        = {mp.nstr(prof['pearson_r_ideal_model'], 4)}; envelope only {mp.nstr(prof['pearson_r_envelope_only'], 4)}")

        print("\n-- D. Build-up, Rayleigh test at the fringe frequency --")
        rng = random.Random(SEED)
        bu_ideal = buildup(kin, prof, mp.mpf(1), rng)
        bu_obs = buildup(kin, prof, prof["visibility_central_observed"], rng)
        for b in (bu_ideal, bu_obs):
            print(f"  V={mp.nstr(b['visibility'], 3)}: mean resultant {mp.nstr(b['mean_resultant'], 4)}, "
                  f"expected 3-sigma at N ~ {mp.nstr(b['N_for_expected_3sigma'], 4)}")

        def f(x):  # serialise
            return fmt(x, dps=OUT_DPS) if isinstance(x, mp.mpf) else x

        def ser(obj):
            if isinstance(obj, dict):
                return {k: ser(v) for k, v in obj.items()}
            if isinstance(obj, list):
                return [ser(v) for v in obj]
            return f(obj)

        wb = WitnessBuilder(Path(__file__).stem, engine="mpmath")
        wb.set_description(
            "Reproduction of Bach et al. (2013) Figs. 2, 3a-e and 3e from the printed apparatus "
            "numbers with q = 1 scalar diffraction; physics comparison, not proof input."
        )
        wb.set_audit_only("library/arxiv-1210.6243v1/tables/")
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("seed", SEED)
        wb.add_parameter("mc_trials_per_panel", MC_TRIALS)
        wb.add_parameter("library_entry", "library/arxiv-1210.6243v1")
        wb.add_data("kinematics", ser(kin))
        wb.add_data("fig2_mask_scan", ser(scan))
        wb.add_data("fig3e_profile", ser(prof))
        wb.add_data("fig3_buildup_ideal_visibility", ser(bu_ideal))
        wb.add_data("fig3_buildup_observed_visibility", ser(bu_obs))
        wb.add_assertion("mask_edge_beyond_57th_order", f(kin["edge_order_from_near_slit"]), "60", "4",
                         source="sec. 3, p. 4: mask edges 2500 nm from centre affect only orders > 60th")
        wb.add_assertion("buildup_time_hours", f(kin["buildup_hours_at_1Hz"]), "2", "0.5",
                         source="sec. 3, p. 4: about 1 Hz, about 2 hours")
        wb.add_assertion("envelope_m2_ratio", f(sum(prof["envelope_ratio_observed"][i] for i in (0, 4)) / 2),
                         f(prof["envelope_ratio_model"][0]), "0.1",
                         source="table 4 peaks vs sinc^2(2 pi a/d)")
        wb.add_caveat(
            "The paper prints no angle scale for Fig. 3e (quadrupole zoom). All profile tests are in "
            "units of the fringe spacing measured on the digitisation; peak positions are therefore "
            "not an independent test of lambda/d."
        )
        wb.add_caveat(
            "The 2.3e6 m electron spacing printed in sec. 3 is not reproduced: v(600 eV) x 1 s is "
            "about 1.45e7 m. The source of the paper's figure is not stated."
        )
        wb.add_caveat(
            "The build-up run with the observed visibility takes that visibility from table 4; "
            "it is an input, not a prediction."
        )
        out = wb.save({
            "q0Anchor": "independent",
            "q0AnchorReason": (
                "Textbook q = 1 scalar diffraction from the apparatus numbers Bach et al. print; "
                "no substrate q0 is read anywhere in the import cone (only qou_substrate.codata, "
                "precision and witness)."
            ),
            "q0Value": None,
        })
        print(f"\nwitness -> {out}")
        return 0


if __name__ == "__main__":
    raise SystemExit(main())
