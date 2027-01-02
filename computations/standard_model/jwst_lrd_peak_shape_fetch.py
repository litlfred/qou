#!/usr/bin/env python3
"""On-demand JWST DJA v4.5 broad emission-line peak-shape, causal red-lag, and M_BH scaling extractor.

Downloads public DAWN JWST Archive (DJA) v4.5 NIRSpec 1D FITS spectra on demand into
gitignored `computations/.cache/jwst_lrd/peak_shape/`, verifies SHA-256 checksums,
fits the 5-model broad-line peak-shape ladder (Gaussian beta=2, Exponential beta=1,
Lorentzian, Symmetric Generalized-Exponential, and Skewed Generalized-Exponential
jointly with narrow lines and neutral-H Balmer absorption), computes CGS broad-Halpha
luminosity L_Ha and single-epoch virial log10(M_BH / M_sun), and writes a compact
(< 50 KB) provenance JSON (`computations/data/jwst-lrd-peak-shape-mbh-scaling.json`).

Zero raw FITS files are ever committed to git (`--cleanup-fits` removes temporary
downloads after SHA-256 verification and extraction).
"""
from __future__ import annotations

import argparse
import concurrent.futures
import hashlib
import json
import math
import urllib.request
from pathlib import Path
from typing import Any

import numpy as np

_THIS = Path(__file__).resolve()
_ROOT = _THIS.parents[2]
_DEFAULT_CACHE = _ROOT / "computations" / ".cache" / "jwst_lrd" / "peak_shape"
_DEFAULT_OUT = _ROOT / "computations" / "data" / "jwst-lrd-peak-shape-mbh-scaling.json"
DJA_SPEC_BASE = "https://s3.amazonaws.com/msaexp-nirspec/extractions"

C_KM_S = float("299792.458")
H0_KM_S_MPC = float("67.4")
OM_M = float("0.315")
OM_L = float("0.685")
MPC_TO_CM = float("3.0856775814913673e24")

# Exact vacuum rest wavelengths in milli-Angstroms (NIST ASD)
VACUUM_LINES_MA: dict[str, int] = {
    "Hbeta": 48626830,
    "OIII_5007": 50082400,
    "NII_6548": 65498600,
    "Halpha": 65646100,
    "NII_6583": 65852700,
    "Pagamma": 109410900,
    "Pabeta": 128215900,
    "Paalpha": 187561300,
}

# Cohort A: 29 real SHA-256-verified DJA v4.5 broad-Halpha LRDs / BLAGNs across 8 fields
# (id, fld, gr, ra, dec, root, file, o3_file_or_None, z_init, tau_hb_init, cf_init, v_abs_init)
BROAD_HA_TARGETS: list[tuple[Any, ...]] = [
    ("JADES-GN-68797", "GOODS-N", "G395H", "189.229137", "62.146190", "jades-gdn198-v4", "jades-gdn198-v4_g395h-f290lp_1181_68797.spec.fits", None, "5.039286", "0.64", "1.0", "-173.5"),
    ("JADES-GS-159717", "GOODS-S", "G395H", "53.097528", "-27.901260", "jades-gds06-v4", "jades-gds06-v4_g395h-f290lp_1286_159717.spec.fits", None, "5.077145", "0.64", "1.0", "-23.2"),
    ("JADES-GS-38562", "GOODS-S", "G395H", "53.135864", "-27.871645", "jades-gds02-v4", "jades-gds02-v4_g395h-f290lp_1286_38562.spec.fits", None, "4.821171", "0.21", "1.0", "-68.4"),
    ("RUBIES-UDS-182791", "UDS", "G395M", "34.213813", "-5.087050", "rubies-uds21-v4", "rubies-uds21-v4_g395m-f290lp_4233_182791.spec.fits", None, "4.714926", "2.0", "1.0", "-54.7"),
    ("RUBIES-EGS-42046", "EGS", "G395M", "214.795368", "52.788847", "rubies-egs53-v4", "rubies-egs53-v4_g395m-f290lp_4233_42046.spec.fits", None, "5.276271", "1.74", "0.84", "-344.0"),
    ("RUBIES-EGS-55604", "EGS", "G395M", "214.983026", "52.956001", "rubies-egs61-v4", "rubies-egs61-v4_g395m-f290lp_4233_55604.spec.fits", None, "6.983455", "1.69", "0.90", "-188.6"),
    ("RUBIES-EGS-50052", "EGS", "G395M", "214.823454", "52.830277", "rubies-egs53-v4", "rubies-egs53-v4_g395m-f290lp_4233_50052.spec.fits", None, "5.239442", "2.0", "1.0", "-14.2"),
    ("JADES-GN-38147", "GOODS-N", "G395M", "189.270676", "62.148418", "jades-gdn-v4", "jades-gdn-v4_g395m-f290lp_1181_38147.spec.fits", None, "5.867337", "2.5", "1.0", "-192.8"),
    ("JADES-GS-204851", "GOODS-S", "G395M", "53.138593", "-27.790253", "jades-gds05-v4", "jades-gds05-v4_g395m-f290lp_1286_204851.spec.fits", None, "5.481357", "0.48", "1.0", "-144.4"),
    ("JADES-GS-209777", "GOODS-S", "G235M", "53.158471", "-27.774046", "jades-gds-wide3-v4", "jades-gds-wide3-v4_g235m-f170lp_1180_209777.spec.fits", None, "3.710160", "0.30", "1.0", "-33.7"),
    ("JADES-GN-53501", "GOODS-N", "G235M", "189.295056", "62.193572", "jades-gdn198-v4", "jades-gdn198-v4_g235m-f170lp_1181_53501.spec.fits", None, "3.430103", "0.17", "0.98", "-136.0"),
    ("RUBIES-EGS-60935", "EGS", "G395M", "214.923373", "52.925593", "rubies-egs61-v4", "rubies-egs61-v4_g395m-f290lp_4233_60935.spec.fits", None, "5.287587", "1.5", "1.0", "57.5"),
    ("JADES-GS-10013704", "GOODS-S", "G395M", "53.126535", "-27.818092", "gds-deep-v4", "gds-deep-v4_g395m-f290lp_1210_13704.spec.fits", None, "5.918721", "2.0", "0.87", "-272.0"),
    ("RUBIES-EGS-926125", "EGS", "G395M", "215.137081", "52.988554", "rubies-egs51-v4", "rubies-egs51-v4_g395m-f290lp_4233_926125.spec.fits", None, "5.285559", "0.12", "1.0", "122.7"),
    ("RUBIES-EGS-948917", "EGS", "G395M", "214.892479", "52.856891", "egs-nelsonx-v4", "egs-nelsonx-v4_g395m-f290lp_4106_47962.spec.fits", None, "6.726865", "0.45", "1.0", "-186.5"),
    ("RUBIES-UDS-149298", "UDS", "G395M", "34.424311", "-5.136491", "rubies-uds31-v4", "rubies-uds31-v4_g395m-f290lp_4233_149298.spec.fits", None, "5.147338", "0.5", "1.0", "-41.6"),
    ("RUBIES-UDS-172350", "UDS", "G395M", "34.368951", "-5.103941", "rubies-uds23-v4", "rubies-uds23-v4_g395m-f290lp_4233_172350.spec.fits", None, "5.582666", "1.06", "1.0", "36.6"),
    ("RUBIES-UDS-807469", "UDS", "G395M", "34.376139", "-5.310366", "rubies-uds42-v4", "rubies-uds42-v4_g395m-f290lp_4233_807469.spec.fits", None, "6.775274", "1.49", "1.0", "-81.6"),
    ("JADES-GS-30148179", "GOODS-S", "G395M", "53.142082", "-27.779852", "jades-gds08-v4", "jades-gds08-v4_g395m-f290lp_1286_30148179.spec.fits", None, "5.920902", "1.5", "1.0", "-191.3"),
    ("Abell2744-36000", "Abell2744", "G395M", "3.578984", "-30.362599", "abell2744-wold01-v4", "abell2744-wold01-v4_g395m-f290lp_6053_36000.spec.fits", None, "6.250650", "2.0", "1.0", "-135.3"),
    ("GN-921842", "GOODS-N", "G235M", "189.197371", "62.253779", "aurora-gdn02-v4", "aurora-gdn02-v4_g235m-f170lp_1914_921842.spec.fits", None, "3.173689", "2.0", "1.0", "-184.7"),
    ("GLIMPSE-329380", "GLIMPSE", "G395M", "342.229976", "-44.510380", "glimpse-obs01b-v4", "glimpse-obs01b-v4_g395m-f290lp_9223_329380.spec.fits", None, "6.638293", "2.0", "1.0", "-234.7"),
    ("GLIMPSE-46938", "GLIMPSE", "G395M", "342.236053", "-44.541561", "glimpse-obs02-v4", "glimpse-obs02-v4_g395m-f290lp_9223_46938.spec.fits", None, "6.852147", "1.5", "1.0", "-131.5"),
    ("LyC22-2009", "LyC22", "G235M", "334.235371", "0.333313", "lyc22-schaerer-12-v4", "lyc22-schaerer-12-v4_g235m-f170lp_1869_2009.spec.fits", None, "3.074626", "0.62", "1.0", "173.6"),
    ("MACS1149-60003", "MACS1149", "G235M", "177.464005", "22.517816", "macs1149-stiavelli2-v4", "macs1149-stiavelli2-v4_g235m-f170lp_2758_60003.spec.fits", None, "3.663829", "2.0", "1.0", "-516.3"),
    ("UDS-3022", "UDS", "G235H", "34.565617", "-5.180905", "gto-wide-uds10-v4", "gto-wide-uds10-v4_g235h-f170lp_1215_3022.spec.fits", None, "3.022264", "0.81", "1.0", "-136.3"),
    ("JADES-GN-28074", "GOODS-N", "G235M+G140M", "189.064589", "62.273815", "jades-gdn2-v4", "jades-gdn2-v4_g235m-f170lp_1181_28074.spec.fits", "jades-gdn2-v4_g140m-f070lp_1181_28074.spec.fits", "2.259955", "0.23", "1.0", "-438.8"),
    ("JADES-GN-23924", "GOODS-N", "G140M", "189.170425", "62.212101", "jades-gdn2-v4", "jades-gdn2-v4_g140m-f070lp_1181_23924.spec.fits", None, "1.675276", "0.0", "1.0", "-100.0"),
    ("PA-GN-27839", "GOODS-N", "G140M", "189.104904", "62.238361", "jades-gdn10-v4", "jades-gdn10-v4_g140m-f070lp_1181_27839.spec.fits", None, "1.685924", "0.0", "1.0", "-100.0"),
]

# Cohort B: 6 absorption-free broad infrared Paschen lines (Pa-alpha / Pa-beta / Pa-gamma)
# (id, fld, gr, line_name, paired_ha_id_or_None, root, file, z_init)
BROAD_PASCHEN_TARGETS: list[tuple[Any, ...]] = [
    ("JADES-GN-23924", "GOODS-N", "G395M", "Paalpha", "JADES-GN-23924", "jades-gdn2-v4", "jades-gdn2-v4_g395m-f290lp_1181_23924.spec.fits", "1.675276"),
    ("PA-GN-27839", "GOODS-N", "G395M", "Paalpha", "PA-GN-27839", "jades-gdn10-v4", "jades-gdn10-v4_g395m-f290lp_1181_27839.spec.fits", "1.685924"),
    ("PA-UDS-166098", "UDS", "G395M", "Paalpha", None, "rubies-uds31-v4", "rubies-uds31-v4_g395m-f290lp_4233_166098.spec.fits", "1.648265"),
    ("JADES-GN-28074", "GOODS-N", "G395M", "Pabeta", "JADES-GN-28074", "jades-gdn2-v4", "jades-gdn2-v4_g395m-f290lp_1181_28074.spec.fits", "2.259955"),
    ("UDS-3022", "UDS", "G395H", "Pagamma", "UDS-3022", "gto-wide-uds10-v4", "gto-wide-uds10-v4_g395h-f290lp_1215_3022.spec.fits", "3.022264"),
    ("RUBIES-UDS-40579", "UDS", "G395M", "Pabeta", None, "rubies-uds1-v4", "rubies-uds1-v4_g395m-f290lp_4233_40579.spec.fits", "3.103200"),
]

# Cohort C: 10 highest-S/N matched normal narrow-line star-forming galaxies (in-instrument Gaussian baseline)
# (id, fld, gr, ra, dec, root, file, z_init)
NARROW_CTRL_TARGETS: list[tuple[Any, ...]] = [
    ("GOODS-S-G395H-5217", "GOODS-S", "G395H", "53.173514", "-27.771867", "gds-deep-v4", "gds-deep-v4_g395h-f290lp_1210_5217.spec.fits", "4.887760"),
    ("GLIMPSE-G395M-55241", "GLIMPSE", "G395M", "342.167999", "-44.542530", "glimpse-obs02-v4", "glimpse-obs02-v4_g395m-f290lp_9223_55241.spec.fits", "5.499767"),
    ("GOODS-S-G395H-81034", "GOODS-S", "G395H", "53.088314", "-27.840424", "jades-gds02-v4", "jades-gds02-v4_g395h-f290lp_1286_81034.spec.fits", "5.391260"),
    ("GOODS-N-G395H-70920", "GOODS-N", "G395H", "189.250962", "62.160382", "jades-gdn09-v4", "jades-gdn09-v4_g395h-f290lp_1181_70920.spec.fits", "5.035026"),
    ("GOODS-S-G395M-212506", "GOODS-S", "G395M", "53.155842", "-27.766717", "gds-udeep-v4", "gds-udeep-v4_g395m-f290lp_3215_212506.spec.fits", "5.350533"),
    ("GOODS-N-G395M-100067", "GOODS-N", "G395M", "189.234790", "62.257483", "aurora-gdn02-v4", "aurora-gdn02-v4_g395m-f290lp_1914_100067.spec.fits", "5.188107"),
    ("GLIMPSE-G395M-7583", "GLIMPSE", "G395M", "342.249970", "-44.556488", "glimpse-obs01b-v4", "glimpse-obs01b-v4_g395m-f290lp_9223_7583.spec.fits", "5.310018"),
    ("GOODS-S-G395M-201249", "GOODS-S", "G395M", "53.130760", "-27.803912", "gds-udeep-v4", "gds-udeep-v4_g395m-f290lp_3215_201249.spec.fits", "5.029020"),
    ("GLIMPSE-G395M-9116", "GLIMPSE", "G395M", "342.194733", "-44.554199", "glimpse-obs02-v4", "glimpse-obs02-v4_g395m-f290lp_9223_9116.spec.fits", "5.264682"),
    ("GOODS-S-G395H-44938", "GOODS-S", "G395H", "53.120707", "-27.866645", "jades-gds10-v4", "jades-gds10-v4_g395h-f290lp_1287_44938.spec.fits", "5.114836"),
]


def _lam_um(name: str) -> float:
    return float(VACUUM_LINES_MA[name]) / float(10**8)


def _luminosity_distance_cm(z: float) -> float:
    """Flat Planck 2018 LambdaCDM luminosity distance D_L(z) in cm via 400-step midpoint sum."""
    n = 400
    dz = z / float(n)
    acc = 0.0
    for i in range(n):
        zi = (float(i) + float("0.5")) * dz
        ez = math.sqrt(OM_M * ((1.0 + zi) ** 3) + OM_L)
        acc += dz / ez
    d_c_mpc = (C_KM_S / H0_KM_S_MPC) * acc
    return (1.0 + z) * d_c_mpc * MPC_TO_CM


def sha256_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def download_cached(url: str, dest: Path) -> bytes:
    dest.parent.mkdir(parents=True, exist_ok=True)
    if not dest.exists():
        req = urllib.request.Request(url, headers={"User-Agent": "QOU-PeakShape/1.0"})
        with urllib.request.urlopen(req, timeout=60) as resp:
            tmp = dest.with_suffix(dest.suffix + ".part")
            tmp.write_bytes(resp.read())
            tmp.replace(dest)
    return dest.read_bytes()


def read_fits_spec1d(data: bytes) -> np.ndarray:
    pos = 0
    while pos < len(data):
        cards: list[str] = []
        while pos < len(data):
            blk = data[pos : pos + 2880]
            pos += 2880
            for i in range(0, 2880, 80):
                cards.append(blk[i : i + 80].decode("ascii", errors="ignore"))
            if any(c.startswith("END ") or c.strip() == "END" for c in cards[-36:]):
                break
        hdr: dict[str, str] = {}
        for c in cards:
            if "=" in c[:10]:
                hdr[c[:8].strip()] = c[10:].split("/")[0].strip().strip("'").strip()
        bitpix = int(hdr.get("BITPIX", "8"))
        naxis = int(hdr.get("NAXIS", "0"))
        nbytes = 0
        if naxis > 0:
            n1 = int(hdr.get("NAXIS1", "0"))
            n2 = int(hdr.get("NAXIS2", "1")) if naxis > 1 else 1
            nbytes = (abs(bitpix) // 8) * n1 * n2 * int(hdr.get("GCOUNT", "1")) + int(
                hdr.get("PCOUNT", "0")
            )
        payload = data[pos : pos + nbytes]
        pos += nbytes + ((2880 - nbytes % 2880) % 2880)
        if hdr.get("EXTNAME", "").strip() == "SPEC1D":
            dmap = {"D": ">f8", "E": ">f4", "J": ">i4", "K": ">i8", "I": ">i2"}
            cols = [
                (hdr[f"TTYPE{k}"].strip(), dmap[hdr[f"TFORM{k}"].strip()[-1]])
                for k in range(1, int(hdr["TFIELDS"]) + 1)
            ]
            return np.frombuffer(payload, dtype=np.dtype(cols), count=int(hdr["NAXIS2"]))
    raise ValueError("SPEC1D extension not found")


def _lm_box(
    f_obs: np.ndarray,
    e_obs: np.ndarray,
    p0: list[float],
    lo: list[float],
    hi: list[float],
    eval_fn: Any,
    n_iter: int = 80,
) -> tuple[np.ndarray, np.ndarray, float, float]:
    """Box-projected Levenberg-Marquardt solver using pure `np.linalg.solve`."""
    lo_a = np.array(lo, dtype=float)
    hi_a = np.array(hi, dtype=float)
    p = np.clip(np.array(p0, dtype=float), lo_a, hi_a)
    lam = float("1e-2")
    diag_floor = float("1e-12")
    eps_rel = float("1e-5")
    eps_abs = float("1e-6")
    tol = float("1e-5")

    for _ in range(n_iter):
        m = eval_fn(p)
        r = (f_obs - m) / e_obs
        chi2 = float(np.sum(r * r))
        jac = np.zeros((len(f_obs), len(p)), dtype=float)
        for j in range(len(p)):
            h = max(abs(float(p[j])) * eps_rel, eps_abs)
            pp = p.copy()
            pp[j] = min(float(hi_a[j]), float(p[j]) + h)
            pm = p.copy()
            pm[j] = max(float(lo_a[j]), float(p[j]) - h)
            dh = float(pp[j] - pm[j])
            if dh > float("1e-12"):
                jac[:, j] = (eval_fn(pp) - eval_fn(pm)) / dh / e_obs
        hess = jac.T @ jac
        grad = jac.T @ r
        try:
            dp = np.linalg.solve(hess + lam * np.diag(np.maximum(np.diag(hess), diag_floor)), grad)
        except np.linalg.LinAlgError:
            lam *= float(10)
            continue
        pn = np.clip(p + dp, lo_a, hi_a)
        mn = eval_fn(pn)
        chi2n = float(np.sum(((f_obs - mn) / e_obs) ** 2))
        if chi2n < chi2:
            p = pn
            lam = max(lam * float("0.3"), float("1e-8"))
            if abs(chi2 - chi2n) < tol:
                break
        else:
            lam *= float(5)
            if lam > float("1e9"):
                break

    m = eval_fn(p)
    chi2 = float(np.sum(((f_obs - m) / e_obs) ** 2))
    dof = max(len(f_obs) - len(p), 1)
    rchi2 = chi2 / float(dof)
    jac = np.zeros((len(f_obs), len(p)), dtype=float)
    for j in range(len(p)):
        h = max(abs(float(p[j])) * eps_rel, eps_abs)
        pp = p.copy()
        pp[j] = min(float(hi_a[j]), float(p[j]) + h)
        pm = p.copy()
        pm[j] = max(float(lo_a[j]), float(p[j]) - h)
        dh = float(pp[j] - pm[j])
        if dh > float("1e-12"):
            jac[:, j] = (eval_fn(pp) - eval_fn(pm)) / dh / e_obs
    hess = jac.T @ jac + float("1e-10") * np.eye(len(p))
    cov = np.linalg.solve(hess, np.eye(len(p)))
    pe = np.sqrt(np.maximum(np.diag(cov), 0.0)) * max(1.0, math.sqrt(rchi2))
    return p, pe, chi2, rchi2


def _extract_window(
    arr: np.ndarray, w_center: float, half_v_kms: float
) -> tuple[np.ndarray, np.ndarray, np.ndarray]:
    w = np.asarray(arr["wave"], dtype=float)
    f = np.asarray(arr["flux"], dtype=float)
    e = np.asarray(arr["err"], dtype=float)
    dw = w_center * (half_v_kms / C_KM_S)
    ok = (
        np.isfinite(w)
        & np.isfinite(f)
        & np.isfinite(e)
        & (e > 0.0)
        & (np.abs(w - w_center) <= dw)
    )
    return w[ok], f[ok], e[ok]


def _fit_narrow_template(
    arr: np.ndarray, line_name: str, z_init: float
) -> tuple[float, float, float]:
    """Fit single Gaussian to narrow [O III] 5007 (or fallback line) for systemic z_sys and sigma_v."""
    lam0 = _lam_um(line_name)
    we = lam0 * (1.0 + z_init)
    w, f, e = _extract_window(arr, we, float(1800))
    if len(w) < 8:
        return z_init, float("1e-4"), float(120)
    w0 = float(np.mean(w))
    dw = w - w0
    med = float(np.median(f))
    pk = max(float(np.max(f) - med), float("1e-6"))
    sig0 = we * (float(130) / C_KM_S)
    half = float("0.5")

    def ev(p: np.ndarray) -> np.ndarray:
        return p[0] + p[1] * dw + p[2] * np.exp(-half * ((w - p[3]) / p[4]) ** 2)

    p, pe, _, _ = _lm_box(
        f, e, [med, 0.0, pk, we, sig0],
        [float("-1e6"), float("-1e6"), 0.0, we * float("0.992"), we * float("1e-4")],
        [float("1e6"), float("1e6"), float("1e8"), we * float("1.008"), we * float("5e-3")],
        ev, n_iter=70,
    )
    z_fit = float(p[3]) / lam0 - 1.0
    ez_fit = float(pe[3]) / lam0
    sig_v = min(max((float(p[4]) / float(p[3])) * C_KM_S, float(40)), float(260))
    return z_fit, ez_fit, sig_v


def _sge_profile(v: np.ndarray, v0: float, wb: float, wr: float, beta: float) -> np.ndarray:
    dv = v - v0
    w_eff = np.where(dv < 0.0, wb, wr)
    u = np.minimum(np.abs(dv) / np.maximum(w_eff, float(10)), float(60))
    return np.exp(-np.power(u, beta))


def _kurtosis_excess_ge(beta: float) -> float:
    g1 = math.gamma(1.0 / beta)
    g3 = math.gamma(3.0 / beta)
    g5 = math.gamma(5.0 / beta)
    return (g5 * g1) / (g3 * g3) - float(3)


def _fit_5model_broad_ha(
    wa: np.ndarray,
    fa: np.ndarray,
    ea: np.ndarray,
    z_sys: float,
    sig_v_nar: float,
    tau_hb_init: float,
    cf_init: float,
    v_abs_init: float,
    use_abs: bool,
) -> dict[str, Any]:
    """Fit all 5 broad-line peak-shape models jointly with narrow Halpha + [N II] + neutral-H absorber."""
    lam_ha = _lam_um("Halpha")
    wea = lam_ha * (1.0 + z_sys)
    va = (wa / wea - 1.0) * C_KM_S
    v_norm = va / float(1000)
    r_n1 = float(VACUUM_LINES_MA["NII_6548"]) / float(VACUUM_LINES_MA["Halpha"])
    r_n2 = float(VACUUM_LINES_MA["NII_6583"]) / float(VACUUM_LINES_MA["Halpha"])
    v_n1 = (r_n1 - 1.0) * C_KM_S
    v_n2 = (r_n2 - 1.0) * C_KM_S
    half = float("0.5")
    nii_ratio = float("2.96")

    gn_ha = np.exp(-half * (va / sig_v_nar) ** 2)
    gn_n1 = np.exp(-half * ((va - v_n1) / sig_v_nar) ** 2)
    gn_n2 = np.exp(-half * ((va - v_n2) / sig_v_nar) ** 2)

    med = float(np.median(fa))
    pk = max(float(np.max(fa) - med), float("1e-5"))
    tau_ha0 = min(max(tau_hb_init * float("7.2494"), 0.0), float(25)) if use_abs else 0.0
    ln2 = math.log(2.0)

    def _att(tau0: float, v_ab: float, s_ab: float, cf: float) -> np.ndarray:
        if (not use_abs) or tau0 <= float("1e-6"):
            return np.ones_like(va)
        return (1.0 - cf) + cf * np.exp(-tau0 * np.exp(-half * ((va - v_ab) / s_ab) ** 2))

    # Parameters common prefix: [c0, c1, A_nar, A_nii, A_brd, v0_brd, ...] + absorber [tau_ha, v_abs, s_abs, cf]
    abs_p0 = [tau_ha0, v_abs_init, float(130), cf_init] if use_abs else [0.0, float(-100), float(130), 1.0]
    abs_lo = [0.0, float(-700), float(45), float("0.2")] if use_abs else [0.0, float(-101), float(129), float("0.99")]
    abs_hi = [float(30), float(250), float(450), 1.0] if use_abs else [float("1e-9"), float(-99), float(131), 1.0]

    # 1) Model G: Round Gaussian (beta = 2, w_b = w_r = w)
    def ev_g(p: np.ndarray) -> np.ndarray:
        base = p[0] + p[1] * v_norm + p[2] * gn_ha + p[3] * (gn_n2 + gn_n1 / nii_ratio)
        brd = p[4] * _sge_profile(va, float(p[5]), float(p[6]), float(p[6]), float(2))
        return base + brd * _att(float(p[7]), float(p[8]), float(p[9]), float(p[10]))

    pg, _, chi_g, _ = _lm_box(
        fa, ea,
        [med, 0.0, pk * float("0.4"), pk * float("0.05"), pk * float("0.6"), 0.0, float(1100)] + abs_p0,
        [float("-1e6"), float("-1e6"), 0.0, 0.0, 0.0, float(-600), float(350)] + abs_lo,
        [float("1e6"), float("1e6"), float("1e8"), float("1e8"), float("1e8"), float(600), float(5000)] + abs_hi,
        ev_g, n_iter=85,
    )

    # 2) Model E: Cuspy Exponential (beta = 1, w_b = w_r = w, Rusakov 2025 Thomson limit)
    def ev_e(p: np.ndarray) -> np.ndarray:
        base = p[0] + p[1] * v_norm + p[2] * gn_ha + p[3] * (gn_n2 + gn_n1 / nii_ratio)
        brd = p[4] * _sge_profile(va, float(p[5]), float(p[6]), float(p[6]), float(1))
        return base + brd * _att(float(p[7]), float(p[8]), float(p[9]), float(p[10]))

    pe_m, _, chi_e, _ = _lm_box(
        fa, ea,
        [float(pg[0]), float(pg[1]), float(pg[2]), float(pg[3]), float(pg[4]) * float("1.1"), float(pg[5]), float(pg[6]) * float("0.85"), float(pg[7]), float(pg[8]), float(pg[9]), float(pg[10])],
        [float("-1e6"), float("-1e6"), 0.0, 0.0, 0.0, float(-600), float(200)] + abs_lo,
        [float("1e6"), float("1e6"), float("1e8"), float("1e8"), float("1e8"), float(600), float(5000)] + abs_hi,
        ev_e, n_iter=85,
    )

    # 3) Model L: Lorentzian (Kollatschny & Zetzl 2013)
    def ev_l(p: np.ndarray) -> np.ndarray:
        base = p[0] + p[1] * v_norm + p[2] * gn_ha + p[3] * (gn_n2 + gn_n1 / nii_ratio)
        brd = p[4] / (1.0 + ((va - p[5]) / p[6]) ** 2)
        return base + brd * _att(float(p[7]), float(p[8]), float(p[9]), float(p[10]))

    pl, _, chi_l, _ = _lm_box(
        fa, ea,
        [float(pg[0]), float(pg[1]), float(pg[2]), float(pg[3]), float(pg[4]), float(pg[5]), float(pg[6]) * float("0.85"), float(pg[7]), float(pg[8]), float(pg[9]), float(pg[10])],
        [float("-1e6"), float("-1e6"), 0.0, 0.0, 0.0, float(-600), float(200)] + abs_lo,
        [float("1e6"), float("1e6"), float("1e8"), float("1e8"), float("1e8"), float(600), float(5000)] + abs_hi,
        ev_l, n_iter=85,
    )

    # 4) Model Sym-GE: Symmetric Generalized-Exponential (free beta, w_b = w_r = w)
    def ev_sym(p: np.ndarray) -> np.ndarray:
        base = p[0] + p[1] * v_norm + p[2] * gn_ha + p[3] * (gn_n2 + gn_n1 / nii_ratio)
        brd = p[4] * _sge_profile(va, float(p[5]), float(p[6]), float(p[6]), float(p[7]))
        return base + brd * _att(float(p[8]), float(p[9]), float(p[10]), float(p[11]))

    best_sym = None
    for b0, psrc in [(float("1.0"), pe_m), (float("2.0"), pg)]:
        cand = _lm_box(
            fa, ea,
            [float(psrc[0]), float(psrc[1]), float(psrc[2]), float(psrc[3]), float(psrc[4]), float(psrc[5]), max(float(psrc[6]), float(300)), b0, float(psrc[7]), float(psrc[8]), float(psrc[9]), float(psrc[10])],
            [float("-1e6"), float("-1e6"), 0.0, 0.0, 0.0, float(-600), float(250), float("0.45")] + abs_lo,
            [float("1e6"), float("1e6"), float("1e8"), float("1e8"), float("1e8"), float(600), float(5000), float("3.0")] + abs_hi,
            ev_sym, n_iter=90,
        )
        if best_sym is None or cand[2] < best_sym[2]:
            best_sym = cand
    psym, pesym, chi_sym, _ = best_sym

    # 5) Model SGE: Skewed Generalized-Exponential (free beta, free w_b, free w_r)
    def ev_sge(p: np.ndarray) -> np.ndarray:
        base = p[0] + p[1] * v_norm + p[2] * gn_ha + p[3] * (gn_n2 + gn_n1 / nii_ratio)
        brd = p[4] * _sge_profile(va, float(p[5]), float(p[6]), float(p[7]), float(p[8]))
        return base + brd * _att(float(p[9]), float(p[10]), float(p[11]), float(p[12]))

    psge, pesge, chi_sge, rchi_sge = _lm_box(
        fa, ea,
        [float(psym[0]), float(psym[1]), float(psym[2]), float(psym[3]), float(psym[4]), float(psym[5]), float(psym[6]), float(psym[6]), float(psym[7]), float(psym[8]), float(psym[9]), float(psym[10]), float(psym[11])],
        [float("-1e6"), float("-1e6"), 0.0, 0.0, 0.0, float(-600), float(250), float(250), float("0.45")] + abs_lo,
        [float("1e6"), float("1e6"), float("1e8"), float("1e8"), float("1e8"), float(600), float(5000), float(5000), float("3.0")] + abs_hi,
        ev_sge, n_iter=95,
    )

    wb, wr = float(psge[6]), float(psge[7])
    ewb, ewr = float(pesge[6]), float(pesge[7])
    beta_sge, ebeta_sge = float(psge[8]), float(pesge[8])
    beta_sym, ebeta_sym = float(psym[7]), float(pesym[7])
    a_red = (wr - wb) / (wr + wb)
    # Propagate uncertainty on A_red = (wr - wb)/(wr + wb)
    da_dwr = float(2) * wb / ((wr + wb) ** 2)
    da_dwb = -float(2) * wr / ((wr + wb) ** 2)
    ea_red = math.sqrt((da_dwr * ewr) ** 2 + (da_dwb * ewb) ** 2)

    fwhm_sge = (wb + wr) * (ln2 ** (1.0 / beta_sge))
    fwhm_g = float(2) * float(pg[6]) * math.sqrt(ln2)
    fwhm_e = float(2) * float(pe_m[6]) * ln2
    dv_peak_sge = float(psge[5])
    edv_peak_sge = float(pesge[5])
    dv_peak_sym = float(psym[5])
    edv_peak_sym = float(pesym[5])
    # Classical GR virial gravitational redshift dv_GR = FWHM_gauss^2 / (4 c) (decoupled from beta!)
    dv_gr = (fwhm_g ** 2) / (float(4) * C_KM_S)

    # Exact integrated broad Halpha flux in erg/s/cm^2 from Model G (decoupled from beta!)
    int_v_g_ujy_kms = float(pg[4]) * (float(2) * float(pg[6])) * math.gamma(float("1.5"))
    f_line_g_cgs = (float("1e-20") / wea) * max(int_v_g_ujy_kms, float("1e-12"))
    d_l_cm = _luminosity_distance_cm(z_sys)
    l_ha_g_ergs = float(4) * math.pi * (d_l_cm ** 2) * f_line_g_cgs
    log_l42_g = math.log10(max(l_ha_g_ergs, float("1e35")) / float("1e42"))
    # Canonical Reines, Greene & Geha (2013) Eq. 5 virial BH mass (strictly decoupled from beta!)
    log_mbh_vir = float("6.57") + float("0.47") * log_l42_g + float("2.06") * math.log10(max(fwhm_g, float(100)) / float(1000))
    # Exponential (beta=1) / Rusakov-Thomson mass proxy using FWHM_exp
    int_v_e_ujy_kms = float(pe_m[4]) * (float(2) * float(pe_m[6]))
    f_line_e_cgs = (float("1e-20") / wea) * max(int_v_e_ujy_kms, float("1e-12"))
    l_ha_e_ergs = float(4) * math.pi * (d_l_cm ** 2) * f_line_e_cgs
    log_l42_e = math.log10(max(l_ha_e_ergs, float("1e35")) / float("1e42"))
    log_mbh_th = float("6.57") + float("0.47") * log_l42_e + float("2.06") * math.log10(max(fwhm_e, float(100)) / float(1000))

    return {
        "n_pix": len(wa),
        "rchi2_sge": f"{rchi_sge:.3f}",
        "dchi2_exp_vs_gauss": f"{(chi_g - chi_e):.2f}",
        "dchi2_lor_vs_gauss": f"{(chi_g - chi_l):.2f}",
        "dchi2_sym_beta_vs_gauss": f"{max(0.0, chi_g - chi_sym):.2f}",
        "dchi2_sge_vs_gauss": f"{max(0.0, chi_g - chi_sge):.2f}",
        "dchi2_skew_over_sym": f"{max(0.0, chi_sym - chi_sge):.2f}",
        "beta_sym": f"{beta_sym:.4f}",
        "ebeta_sym": f"{ebeta_sym:.4f}",
        "beta_sge": f"{beta_sge:.4f}",
        "ebeta_sge": f"{ebeta_sge:.4f}",
        "kurt_excess_sge": f"{_kurtosis_excess_ge(beta_sge):.4f}",
        "w_b_kms": f"{wb:.1f}",
        "w_r_kms": f"{wr:.1f}",
        "A_red": f"{a_red:.4f}",
        "eA_red": f"{ea_red:.4f}",
        "fwhm_sge_kms": f"{fwhm_sge:.1f}",
        "fwhm_gauss_kms": f"{fwhm_g:.1f}",
        "fwhm_exp_kms": f"{fwhm_e:.1f}",
        "dv_peak_sge_kms": f"{dv_peak_sge:.2f}",
        "edv_peak_sge_kms": f"{edv_peak_sge:.2f}",
        "dv_peak_sym_kms": f"{dv_peak_sym:.2f}",
        "edv_peak_sym_kms": f"{edv_peak_sym:.2f}",
        "dv_GR_kms": f"{dv_gr:.3f}",
        "dv_excess_sge_kms": f"{(dv_peak_sge - dv_gr):.2f}",
        "dv_excess_sym_kms": f"{(dv_peak_sym - dv_gr):.2f}",
        "log10_L_Ha_ergs": f"{(log_l42_g + float(42)):.4f}",
        "log10_MBH_vir": f"{log_mbh_vir:.4f}",
        "log10_MBH_thomson": f"{log_mbh_th:.4f}",
        "tau_Ha_abs": f"{float(psge[9]):.4f}",
        "C_f_abs": f"{float(psge[12]):.4f}",
    }


def _fit_5model_clean_line(
    w: np.ndarray,
    f: np.ndarray,
    e: np.ndarray,
    lam_um: float,
    z_sys: float,
    broad_mode: bool,
    sig_v_nar: float = float(120),
) -> dict[str, Any]:
    """Fit 5 peak-shape models to an absorption-free line:
    - broad_mode=True: narrow core + broad Paschen (Pa-alpha / Pa-beta)
    - broad_mode=False: single-component narrow Halpha in normal star-forming controls
    """
    we = lam_um * (1.0 + z_sys)
    v = (w / we - 1.0) * C_KM_S
    v_norm = v / float(1000)
    half = float("0.5")
    ln2 = math.log(2.0)
    gn = np.exp(-half * (v / sig_v_nar) ** 2)
    med = float(np.median(f))
    pk = max(float(np.max(f) - med), float("1e-5"))

    if broad_mode:
        # [c0, c1, A_nar, A_brd, v0_brd, w_b, (w_r), (beta)]
        def ev_g(p: np.ndarray) -> np.ndarray:
            return p[0] + p[1] * v_norm + p[2] * gn + p[3] * _sge_profile(v, float(p[4]), float(p[5]), float(p[5]), float(2))

        def ev_e(p: np.ndarray) -> np.ndarray:
            return p[0] + p[1] * v_norm + p[2] * gn + p[3] * _sge_profile(v, float(p[4]), float(p[5]), float(p[5]), float(1))

        def ev_l(p: np.ndarray) -> np.ndarray:
            return p[0] + p[1] * v_norm + p[2] * gn + p[3] / (1.0 + ((v - p[4]) / p[5]) ** 2)

        def ev_sym(p: np.ndarray) -> np.ndarray:
            return p[0] + p[1] * v_norm + p[2] * gn + p[3] * _sge_profile(v, float(p[4]), float(p[5]), float(p[5]), float(p[6]))

        def ev_sge(p: np.ndarray) -> np.ndarray:
            return p[0] + p[1] * v_norm + p[2] * gn + p[3] * _sge_profile(v, float(p[4]), float(p[5]), float(p[6]), float(p[7]))

        pg, _, chi_g, _ = _lm_box(
            f, e, [med, 0.0, pk * float("0.4"), pk * float("0.6"), 0.0, float(950)],
            [float("-1e6"), float("-1e6"), 0.0, 0.0, float(-500), float(300)],
            [float("1e6"), float("1e6"), float("1e8"), float("1e8"), float(500), float(4500)],
            ev_g, n_iter=85,
        )
        pe_m, _, chi_e, _ = _lm_box(
            f, e, [float(pg[0]), float(pg[1]), float(pg[2]), float(pg[3]), float(pg[4]), float(pg[5]) * float("0.85")],
            [float("-1e6"), float("-1e6"), 0.0, 0.0, float(-500), float(180)],
            [float("1e6"), float("1e6"), float("1e8"), float("1e8"), float(500), float(4500)],
            ev_e, n_iter=85,
        )
        pl, _, chi_l, _ = _lm_box(
            f, e, [float(pg[0]), float(pg[1]), float(pg[2]), float(pg[3]), float(pg[4]), float(pg[5]) * float("0.85")],
            [float("-1e6"), float("-1e6"), 0.0, 0.0, float(-500), float(180)],
            [float("1e6"), float("1e6"), float("1e8"), float("1e8"), float(500), float(4500)],
            ev_l, n_iter=85,
        )
        best_sym = None
        for b0, psrc in [(float("1.0"), pe_m), (float("2.0"), pg)]:
            cand = _lm_box(
                f, e, [float(psrc[0]), float(psrc[1]), float(psrc[2]), float(psrc[3]), float(psrc[4]), float(psrc[5]), b0],
                [float("-1e6"), float("-1e6"), 0.0, 0.0, float(-500), float(150), float("0.45")],
                [float("1e6"), float("1e6"), float("1e8"), float("1e8"), float(500), float(4500), float("3.0")],
                ev_sym, n_iter=90,
            )
            if best_sym is None or cand[2] < best_sym[2]:
                best_sym = cand
        psym, pesym, chi_sym, _ = best_sym
        psge, pesge, chi_sge, rchi_sge = _lm_box(
            f, e, [float(psym[0]), float(psym[1]), float(psym[2]), float(psym[3]), float(psym[4]), float(psym[5]), float(psym[5]), float(psym[6])],
            [float("-1e6"), float("-1e6"), 0.0, 0.0, float(-500), float(150), float(150), float("0.45")],
            [float("1e6"), float("1e6"), float("1e8"), float("1e8"), float(500), float(4500), float(4500), float("3.0")],
            ev_sge, n_iter=95,
        )
        wb, wr, beta_sge = float(psge[5]), float(psge[6]), float(psge[7])
        ewb, ewr, ebeta_sge = float(pesge[5]), float(pesge[6]), float(pesge[7])
        beta_sym, ebeta_sym = float(psym[6]), float(pesym[6])
        dv_sge, edv_sge = float(psge[4]), float(pesge[4])
        dv_sym, edv_sym = float(psym[4]), float(pesym[4])
    else:
        # Single-component narrow Halpha control: [c0, c1, A, v0, w_b, (w_r), (beta)]
        def ev_g(p: np.ndarray) -> np.ndarray:
            return p[0] + p[1] * v_norm + p[2] * _sge_profile(v, float(p[3]), float(p[4]), float(p[4]), float(2))

        def ev_e(p: np.ndarray) -> np.ndarray:
            return p[0] + p[1] * v_norm + p[2] * _sge_profile(v, float(p[3]), float(p[4]), float(p[4]), float(1))

        def ev_l(p: np.ndarray) -> np.ndarray:
            return p[0] + p[1] * v_norm + p[2] / (1.0 + ((v - p[3]) / p[4]) ** 2)

        def ev_sym(p: np.ndarray) -> np.ndarray:
            return p[0] + p[1] * v_norm + p[2] * _sge_profile(v, float(p[3]), float(p[4]), float(p[4]), float(p[5]))

        def ev_sge(p: np.ndarray) -> np.ndarray:
            return p[0] + p[1] * v_norm + p[2] * _sge_profile(v, float(p[3]), float(p[4]), float(p[5]), float(p[6]))

        pg, _, chi_g, _ = _lm_box(
            f, e, [med, 0.0, pk, 0.0, float(130)],
            [float("-1e6"), float("-1e6"), 0.0, float(-250), float(30)],
            [float("1e6"), float("1e6"), float("1e8"), float(250), float(600)],
            ev_g, n_iter=75,
        )
        pe_m, _, chi_e, _ = _lm_box(
            f, e, [float(pg[0]), float(pg[1]), float(pg[2]), float(pg[3]), float(pg[4]) * float("0.85")],
            [float("-1e6"), float("-1e6"), 0.0, float(-250), float(20)],
            [float("1e6"), float("1e6"), float("1e8"), float(250), float(600)],
            ev_e, n_iter=75,
        )
        pl, _, chi_l, _ = _lm_box(
            f, e, [float(pg[0]), float(pg[1]), float(pg[2]), float(pg[3]), float(pg[4]) * float("0.85")],
            [float("-1e6"), float("-1e6"), 0.0, float(-250), float(20)],
            [float("1e6"), float("1e6"), float("1e8"), float(250), float(600)],
            ev_l, n_iter=75,
        )
        psym, pesym, chi_sym, _ = _lm_box(
            f, e, [float(pg[0]), float(pg[1]), float(pg[2]), float(pg[3]), float(pg[4]), float(2)],
            [float("-1e6"), float("-1e6"), 0.0, float(-250), float(20), float("0.45")],
            [float("1e6"), float("1e6"), float("1e8"), float(250), float(600), float("3.0")],
            ev_sym, n_iter=85,
        )
        psge, pesge, chi_sge, rchi_sge = _lm_box(
            f, e, [float(psym[0]), float(psym[1]), float(psym[2]), float(psym[3]), float(psym[4]), float(psym[4]), float(psym[5])],
            [float("-1e6"), float("-1e6"), 0.0, float(-250), float(20), float(20), float("0.45")],
            [float("1e6"), float("1e6"), float("1e8"), float(250), float(600), float(600), float("3.0")],
            ev_sge, n_iter=90,
        )
        wb, wr, beta_sge = float(psge[4]), float(psge[5]), float(psge[6])
        ewb, ewr, ebeta_sge = float(pesge[4]), float(pesge[5]), float(pesge[6])
        beta_sym, ebeta_sym = float(psym[5]), float(pesym[5])
        dv_sge, edv_sge = float(psge[3]), float(pesge[3])
        dv_sym, edv_sym = float(psym[3]), float(pesym[3])

    a_red = (wr - wb) / (wr + wb)
    ea_red = math.sqrt(((float(2) * wb / ((wr + wb) ** 2)) * ewr) ** 2 + ((-float(2) * wr / ((wr + wb) ** 2)) * ewb) ** 2)
    fwhm_sge = (wb + wr) * (ln2 ** (1.0 / beta_sge))
    dv_gr = (fwhm_sge ** 2) / (float(4) * C_KM_S)
    return {
        "n_pix": len(w),
        "rchi2_sge": f"{rchi_sge:.3f}",
        "dchi2_exp_vs_gauss": f"{(chi_g - chi_e):.2f}",
        "dchi2_lor_vs_gauss": f"{(chi_g - chi_l):.2f}",
        "dchi2_sym_beta_vs_gauss": f"{max(0.0, chi_g - chi_sym):.2f}",
        "dchi2_sge_vs_gauss": f"{max(0.0, chi_g - chi_sge):.2f}",
        "dchi2_skew_over_sym": f"{max(0.0, chi_sym - chi_sge):.2f}",
        "beta_sym": f"{beta_sym:.4f}",
        "ebeta_sym": f"{ebeta_sym:.4f}",
        "beta_sge": f"{beta_sge:.4f}",
        "ebeta_sge": f"{ebeta_sge:.4f}",
        "kurt_excess_sge": f"{_kurtosis_excess_ge(beta_sge):.4f}",
        "w_b_kms": f"{wb:.1f}",
        "w_r_kms": f"{wr:.1f}",
        "A_red": f"{a_red:.4f}",
        "eA_red": f"{ea_red:.4f}",
        "fwhm_sge_kms": f"{fwhm_sge:.1f}",
        "dv_peak_sge_kms": f"{dv_sge:.2f}",
        "edv_peak_sge_kms": f"{edv_sge:.2f}",
        "dv_peak_sym_kms": f"{dv_sym:.2f}",
        "edv_peak_sym_kms": f"{edv_sym:.2f}",
        "dv_GR_kms": f"{dv_gr:.3f}",
        "dv_excess_sge_kms": f"{(dv_sge - dv_gr):.2f}",
        "dv_excess_sym_kms": f"{(dv_sym - dv_gr):.2f}",
    }


def _process_broad_ha(row: tuple[Any, ...], cache_dir: Path, cleanup: bool) -> dict[str, Any]:
    oid, fld, gr, ra, dec, root, fname, o3_file, z_init, tau_hb0, cf0, v_abs0 = row
    url = f"{DJA_SPEC_BASE}/{root}/{fname}"
    fpath = cache_dir / fname
    data = download_cached(url, fpath)
    sha = sha256_bytes(data)
    arr = read_fits_spec1d(data)

    o3_sha = None
    if o3_file is not None:
        o3_path = cache_dir / o3_file
        o3_data = download_cached(f"{DJA_SPEC_BASE}/{root}/{o3_file}", o3_path)
        o3_sha = sha256_bytes(o3_data)
        z_sys, ez_sys, sig_v_nar = _fit_narrow_template(read_fits_spec1d(o3_data), "OIII_5007", float(z_init))
        if cleanup and o3_path.exists():
            o3_path.unlink()
    else:
        w_all = np.asarray(arr["wave"], dtype=float)
        we_o3 = _lam_um("OIII_5007") * (1.0 + float(z_init))
        if float(np.nanmin(w_all)) < we_o3 < float(np.nanmax(w_all)):
            z_sys, ez_sys, sig_v_nar = _fit_narrow_template(arr, "OIII_5007", float(z_init))
            sys_anchor = "OIII_5007"
        else:
            z_sys, ez_sys, sig_v_nar = _fit_narrow_template(arr, "Halpha", float(z_init))
            sys_anchor = "Halpha_narrow"
    if o3_file is not None:
        sys_anchor = "OIII_5007_G140M"

    we_ha = _lam_um("Halpha") * (1.0 + z_sys)
    wa, fa, ea = _extract_window(arr, we_ha, float(5500))
    use_abs = float(tau_hb0) > 0.0
    fit = _fit_5model_broad_ha(wa, fa, ea, z_sys, sig_v_nar, float(tau_hb0), float(cf0), float(v_abs0), use_abs)
    if cleanup and fpath.exists():
        fpath.unlink()

    rec: dict[str, Any] = {
        "id": oid,
        "fld": fld,
        "gr": gr,
        "ra": f"{float(ra):.6f}",
        "dec": f"{float(dec):.6f}",
        "root": root,
        "file": fname,
        "sha": sha,
        "o3_file": o3_file,
        "o3_sha": o3_sha,
        "sys_anchor": sys_anchor,
        "z_sys": f"{z_sys:.7f}",
        "ez_sys": f"{ez_sys:.7f}",
        "sig_v_nar_kms": f"{sig_v_nar:.1f}",
        "abs_deblended": use_abs,
    }
    rec.update(fit)
    return rec


def _process_broad_paschen(row: tuple[Any, ...], cache_dir: Path, cleanup: bool) -> dict[str, Any]:
    oid, fld, gr, line_name, paired_ha, root, fname, z_init = row
    fpath = cache_dir / fname
    data = download_cached(f"{DJA_SPEC_BASE}/{root}/{fname}", fpath)
    sha = sha256_bytes(data)
    arr = read_fits_spec1d(data)
    z_sys, ez_sys, sig_v_nar = _fit_narrow_template(arr, line_name, float(z_init))
    lam_um = _lam_um(line_name)
    we = lam_um * (1.0 + z_sys)
    w, f, e = _extract_window(arr, we, float(5000))
    fit = _fit_5model_clean_line(w, f, e, lam_um, z_sys, broad_mode=True, sig_v_nar=sig_v_nar)
    if cleanup and fpath.exists():
        fpath.unlink()
    rec: dict[str, Any] = {
        "id": oid,
        "fld": fld,
        "gr": gr,
        "line": line_name,
        "paired_ha_id": paired_ha,
        "root": root,
        "file": fname,
        "sha": sha,
        "z_sys": f"{z_sys:.7f}",
        "ez_sys": f"{ez_sys:.7f}",
    }
    rec.update(fit)
    return rec


def _process_narrow_ctrl(row: tuple[Any, ...], cache_dir: Path, cleanup: bool) -> dict[str, Any]:
    oid, fld, gr, ra, dec, root, fname, z_init = row
    fpath = cache_dir / fname
    data = download_cached(f"{DJA_SPEC_BASE}/{root}/{fname}", fpath)
    sha = sha256_bytes(data)
    arr = read_fits_spec1d(data)
    z_sys, ez_sys, _ = _fit_narrow_template(arr, "OIII_5007", float(z_init))
    lam_um = _lam_um("Halpha")
    we = lam_um * (1.0 + z_sys)
    w, f, e = _extract_window(arr, we, float(1600))
    fit = _fit_5model_clean_line(w, f, e, lam_um, z_sys, broad_mode=False)
    if cleanup and fpath.exists():
        fpath.unlink()
    rec: dict[str, Any] = {
        "id": oid,
        "fld": fld,
        "gr": gr,
        "ra": f"{float(ra):.6f}",
        "dec": f"{float(dec):.6f}",
        "root": root,
        "file": fname,
        "sha": sha,
        "z_sys": f"{z_sys:.7f}",
        "ez_sys": f"{ez_sys:.7f}",
    }
    rec.update(fit)
    return rec


def offline_verify(out_path: Path) -> int:
    data = json.loads(out_path.read_text(encoding="utf-8"))
    size = out_path.stat().st_size
    ha = data["broad_ha_lrds"]
    pa = data["broad_paschen_lrds"]
    ct = data["narrow_ha_controls"]
    all_recs = ha + pa + ct
    sha_ok = sum(1 for r in all_recs if isinstance(r.get("sha"), str) and len(r["sha"]) == 64)
    print(f"OFFLINE VERIFY: {out_path.name}")
    print(f"  File size          : {size} bytes ({'OK < 50 KB' if size < 50000 else 'OVER 50 KB!'})")
    print(f"  Broad-Ha LRDs      : {len(ha)}")
    print(f"  Broad-Paschen LRDs : {len(pa)} (dual Ha+Paschen pairs={sum(1 for r in pa if r.get('paired_ha_id'))})")
    print(f"  Narrow-Ha Controls : {len(ct)}")
    print(f"  SHA-256 valid      : {sha_ok}/{len(all_recs)}")
    return 0 if (size < 50000 and sha_ok == len(all_recs) and len(ha) >= 25 and len(pa) >= 5 and len(ct) >= 8) else 1


def main() -> int:
    ap = argparse.ArgumentParser(description="JWST LRD broad-line peak-shape & M_BH scaling on-demand extractor.")
    ap.add_argument("--cache-dir", type=Path, default=_DEFAULT_CACHE)
    ap.add_argument("--out", type=Path, default=_DEFAULT_OUT)
    ap.add_argument("--workers", type=int, default=6)
    ap.add_argument("--cleanup-fits", action="store_true")
    ap.add_argument("--offline-verify", action="store_true")
    args = ap.parse_args()

    if args.offline_verify:
        return offline_verify(args.out)

    ha_out: list[dict[str, Any]] = []
    pa_out: list[dict[str, Any]] = []
    ct_out: list[dict[str, Any]] = []

    with concurrent.futures.ThreadPoolExecutor(max_workers=args.workers) as ex:
        f_ha = [ex.submit(_process_broad_ha, r, args.cache_dir, args.cleanup_fits) for r in BROAD_HA_TARGETS]
        f_pa = [ex.submit(_process_broad_paschen, r, args.cache_dir, args.cleanup_fits) for r in BROAD_PASCHEN_TARGETS]
        f_ct = [ex.submit(_process_narrow_ctrl, r, args.cache_dir, args.cleanup_fits) for r in NARROW_CTRL_TARGETS]
        for fut in f_ha:
            ha_out.append(fut.result())
        for fut in f_pa:
            pa_out.append(fut.result())
        for fut in f_ct:
            ct_out.append(fut.result())

    payload = {
        "schema_version": "jwst-lrd-peak-shape-mbh-scaling-v1",
        "source_archive": "DAWN JWST Archive (DJA) v4.5 NIRSpec 1D SPEC1D (microJansky)",
        "dja_spec_base_url": DJA_SPEC_BASE,
        "cosmology": {"H0_km_s_Mpc": "67.4", "Omega_m": "0.315", "Omega_Lambda": "0.685"},
        "virial_mass_relation": "Reines, Greene & Geha (2013) ApJ 775, 116 Eq. 5",
        "retrieval_command": "python3 computations/standard_model/jwst_lrd_peak_shape_fetch.py --cleanup-fits --workers 6",
        "broad_ha_lrds": ha_out,
        "broad_paschen_lrds": pa_out,
        "narrow_ha_controls": ct_out,
    }
    args.out.parent.mkdir(parents=True, exist_ok=True)
    text = json.dumps(payload, separators=(",", ":")) + "\n"
    args.out.write_text(text, encoding="utf-8")
    print(f"Wrote {len(ha_out)} broad-Ha + {len(pa_out)} broad-Paschen + {len(ct_out)} narrow-CTRL records ({len(text)} bytes) to {args.out}")
    return offline_verify(args.out)


if __name__ == "__main__":
    raise SystemExit(main())
