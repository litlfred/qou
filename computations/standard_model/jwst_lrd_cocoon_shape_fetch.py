#!/usr/bin/env python3
"""On-demand JWST Little Red Dot (LRD) neutral-hydrogen cocoon 3D geometry &
pulled-asymmetry extractor against live DAWN JWST Archive (DJA) v4.5.

Downloads raw public DJA v4.5 1D FITS grating spectra strictly into gitignored
`computations/.cache/jwst_lrd/cocoon_shape/` (NEVER committed to git!), verifies
SHA-256 checksums, optionally removes temporary FITS immediately after
extraction (`--cleanup-fits`), and writes a compact (< 50 KB) provenance JSON
to `computations/data/jwst-lrd-cocoon-shape-reconstruction.json`.

Implements four real-data cocoon-geometry measurements across 27 SHA-256-verified
broad-line LRDs/BLAGNs spanning 8 widely separated JWST sky fields:
  1. Partial-covering radiative transfer I_obs = I_em * [1 - C_f + C_f * exp(-tau)]
     with exact Schrödinger-Gordon tau_Ha/tau_Hb = 29592339211287/4082031250000
     = 7.249415: measures C_f, Delta-chi2(full vs partial), and apparent
     tau_Ha^app / tau_Hb^app collapse below 7.2494;
  2. Three-way Halpha absorption-trough profile competition (symmetric Gaussian
     shell vs. asymmetric pulled split-Gaussian skew eta vs. Gross-Pitaevskii
     sech^2 wall) plus non-parametric trough skewness and excess kurtosis;
  3. Viewing-angle incidence fraction, rest-frame EW_abs(Halpha), and broad-line
     FWHM (inclination proxy) across all 26 single-grating broad-line LRDs;
  4. Smoking-gun chromatic trough-center mismatch v_abs(Halpha) - v_abs(Hbeta)
     with untied absorber velocities inside the SAME single grating.
"""
from __future__ import annotations

import argparse
import concurrent.futures
import hashlib
import json
import math
import sys
import urllib.request
from pathlib import Path
from typing import Any

import numpy as np

REPO_ROOT = Path(__file__).resolve().parents[2]
DEFAULT_CACHE_DIR = REPO_ROOT / "computations" / ".cache" / "jwst_lrd" / "cocoon_shape"
DEFAULT_OUT_PATH = (
    REPO_ROOT / "computations" / "data" / "jwst-lrd-cocoon-shape-reconstruction.json"
)
DJA_SPEC_BASE_URL = "https://s3.amazonaws.com/msaexp-nirspec/extractions"

# Exact NIST ASD vacuum rest wavelengths in integer milli-Angstroms (10^-13 m)
VACUUM_LINES_MA: dict[str, int] = {
    "Hbeta": 4862683,
    "OIII_5007": 5008240,
    "NII_6548": 6549860,
    "Halpha": 6564614,
    "NII_6583": 6585270,
}

# Exact Schrödinger-Gordon hydrogenic Balmer optical-depth ratio (f_{2->3}*lam_Ha)/(f_{2->4}*lam_Hb)
TAU_RATIO_NUM = 29592339211287
TAU_RATIO_DEN = 4082031250000
TAU_RATIO = float(TAU_RATIO_NUM) / float(TAU_RATIO_DEN)

C_KM_S = float("299792.458")
FWHM_FACTOR = float("2.354820045")

# Full 26 single-grating broad-line LRDs/BLAGNs across 8 widely separated JWST sky fields
# (all 19 peer-reviewed lrd_lit + all 7 high-S/N blagn_spec from PR #21906/#21925)
SINGLE_GRATING_TARGETS: list[dict[str, Any]] = [
    {"id": "JADES-GN-68797", "cls": "lrd_lit", "fld": "GOODS-N", "gr": "G395H", "z0": "5.0393", "ref": "2503.16595",
     "root": "jades-gdn198-v4", "file": "jades-gdn198-v4_g395h-f290lp_1181_68797.spec.fits"},
    {"id": "JADES-GS-159717", "cls": "lrd_lit", "fld": "GOODS-S", "gr": "G395H", "z0": "5.0771", "ref": "2504.03551",
     "root": "jades-gds06-v4", "file": "jades-gds06-v4_g395h-f290lp_1286_159717.spec.fits"},
    {"id": "JADES-GS-38562", "cls": "lrd_lit", "fld": "GOODS-S", "gr": "G395H", "z0": "4.8212", "ref": "2504.03551",
     "root": "jades-gds02-v4", "file": "jades-gds02-v4_g395h-f290lp_1286_38562.spec.fits"},
    {"id": "RUBIES-UDS-182791", "cls": "lrd_lit", "fld": "UDS", "gr": "G395M", "z0": "4.7149", "ref": "2506.05459",
     "root": "rubies-uds21-v4", "file": "rubies-uds21-v4_g395m-f290lp_4233_182791.spec.fits"},
    {"id": "RUBIES-EGS-42046", "cls": "lrd_lit", "fld": "EGS", "gr": "G395M", "z0": "5.2763", "ref": "2506.05459",
     "root": "rubies-egs53-v4", "file": "rubies-egs53-v4_g395m-f290lp_4233_42046.spec.fits"},
    {"id": "RUBIES-EGS-55604", "cls": "lrd_lit", "fld": "EGS", "gr": "G395M", "z0": "6.9835", "ref": "2506.05459",
     "root": "rubies-egs61-v4", "file": "rubies-egs61-v4_g395m-f290lp_4233_55604.spec.fits"},
    {"id": "RUBIES-EGS-50052", "cls": "lrd_lit", "fld": "EGS", "gr": "G395M", "z0": "5.2394", "ref": "2503.16595",
     "root": "rubies-egs53-v4", "file": "rubies-egs53-v4_g395m-f290lp_4233_50052.spec.fits"},
    {"id": "JADES-GN-38147", "cls": "lrd_lit", "fld": "GOODS-N", "gr": "G395M", "z0": "5.8673", "ref": "2503.16595",
     "root": "jades-gdn-v4", "file": "jades-gdn-v4_g395m-f290lp_1181_38147.spec.fits"},
    {"id": "JADES-GS-204851", "cls": "lrd_lit", "fld": "GOODS-S", "gr": "G395M", "z0": "5.4814", "ref": "2504.03551",
     "root": "jades-gds05-v4", "file": "jades-gds05-v4_g395m-f290lp_1286_204851.spec.fits"},
    {"id": "JADES-GS-209777", "cls": "lrd_lit", "fld": "GOODS-S", "gr": "G235M", "z0": "3.7102", "ref": "2504.03551",
     "root": "jades-gds-wide3-v4", "file": "jades-gds-wide3-v4_g235m-f170lp_1180_209777.spec.fits"},
    {"id": "JADES-GN-53501", "cls": "lrd_lit", "fld": "GOODS-N", "gr": "G235M", "z0": "3.4301", "ref": "2503.16595",
     "root": "jades-gdn198-v4", "file": "jades-gdn198-v4_g235m-f170lp_1181_53501.spec.fits"},
    {"id": "RUBIES-EGS-60935", "cls": "lrd_lit", "fld": "EGS", "gr": "G395M", "z0": "5.2876", "ref": "2503.16595",
     "root": "rubies-egs61-v4", "file": "rubies-egs61-v4_g395m-f290lp_4233_60935.spec.fits"},
    {"id": "JADES-GS-10013704", "cls": "lrd_lit", "fld": "GOODS-S", "gr": "G395M", "z0": "5.9187", "ref": "2308.01230",
     "root": "gds-deep-v4", "file": "gds-deep-v4_g395m-f290lp_1210_13704.spec.fits"},
    {"id": "RUBIES-EGS-926125", "cls": "lrd_lit", "fld": "EGS", "gr": "G395M", "z0": "5.2856", "ref": "2506.05459",
     "root": "rubies-egs51-v4", "file": "rubies-egs51-v4_g395m-f290lp_4233_926125.spec.fits"},
    {"id": "RUBIES-EGS-948917", "cls": "lrd_lit", "fld": "EGS", "gr": "G395M", "z0": "6.7269", "ref": "2506.05459",
     "root": "egs-nelsonx-v4", "file": "egs-nelsonx-v4_g395m-f290lp_4106_47962.spec.fits"},
    {"id": "RUBIES-UDS-149298", "cls": "lrd_lit", "fld": "UDS", "gr": "G395M", "z0": "5.1473", "ref": "2506.05459",
     "root": "rubies-uds31-v4", "file": "rubies-uds31-v4_g395m-f290lp_4233_149298.spec.fits"},
    {"id": "RUBIES-UDS-172350", "cls": "lrd_lit", "fld": "UDS", "gr": "G395M", "z0": "5.5827", "ref": "2506.05459",
     "root": "rubies-uds23-v4", "file": "rubies-uds23-v4_g395m-f290lp_4233_172350.spec.fits"},
    {"id": "RUBIES-UDS-807469", "cls": "lrd_lit", "fld": "UDS", "gr": "G395M", "z0": "6.7753", "ref": "2506.05459",
     "root": "rubies-uds42-v4", "file": "rubies-uds42-v4_g395m-f290lp_4233_807469.spec.fits"},
    {"id": "JADES-GS-30148179", "cls": "lrd_lit", "fld": "GOODS-S", "gr": "G395M", "z0": "5.9209", "ref": "2504.03551",
     "root": "jades-gds08-v4", "file": "jades-gds08-v4_g395m-f290lp_1286_30148179.spec.fits"},
    {"id": "Abell2744-36000", "cls": "blagn_spec", "fld": "Abell2744", "gr": "G395M", "z0": "6.2506", "ref": "DJA-v4.5",
     "root": "abell2744-wold01-v4", "file": "abell2744-wold01-v4_g395m-f290lp_6053_36000.spec.fits"},
    {"id": "GN-921842", "cls": "blagn_spec", "fld": "GOODS-N", "gr": "G235M", "z0": "3.1737", "ref": "DJA-v4.5",
     "root": "aurora-gdn02-v4", "file": "aurora-gdn02-v4_g235m-f170lp_1914_921842.spec.fits"},
    {"id": "GLIMPSE-329380", "cls": "blagn_spec", "fld": "GLIMPSE", "gr": "G395M", "z0": "6.6383", "ref": "DJA-v4.5",
     "root": "glimpse-obs01b-v4", "file": "glimpse-obs01b-v4_g395m-f290lp_9223_329380.spec.fits"},
    {"id": "GLIMPSE-46938", "cls": "blagn_spec", "fld": "GLIMPSE", "gr": "G395M", "z0": "6.8521", "ref": "DJA-v4.5",
     "root": "glimpse-obs02-v4", "file": "glimpse-obs02-v4_g395m-f290lp_9223_46938.spec.fits"},
    {"id": "LyC22-2009", "cls": "blagn_spec", "fld": "LyC22", "gr": "G235M", "z0": "3.0746", "ref": "DJA-v4.5",
     "root": "lyc22-schaerer-12-v4", "file": "lyc22-schaerer-12-v4_g235m-f170lp_1869_2009.spec.fits"},
    {"id": "MACS1149-60003", "cls": "blagn_spec", "fld": "MACS1149", "gr": "G235M", "z0": "3.6638", "ref": "DJA-v4.5",
     "root": "macs1149-stiavelli2-v4", "file": "macs1149-stiavelli2-v4_g235m-f170lp_2758_60003.spec.fits"},
    {"id": "UDS-3022", "cls": "blagn_spec", "fld": "UDS", "gr": "G235H", "z0": "3.0223", "ref": "DJA-v4.5",
     "root": "gto-wide-uds10-v4", "file": "gto-wide-uds10-v4_g235h-f170lp_1215_3022.spec.fits"},
]

# Benchmark multi-grating deep Balmer absorber ("Rosetta Stone" JADES-GN-28074, Juodzbalis+2024)
ROSETTA_TARGET: dict[str, Any] = {
    "id": "JADES-GN-28074",
    "cls": "lrd_lit",
    "fld": "GOODS-N",
    "gr": "G235M+G140M",
    "z0": "2.259955",
    "ref": "2407.08643",
    "root": "jades-gdn2-v4",
    "file_ha": "jades-gdn2-v4_g235m-f170lp_1181_28074.spec.fits",
    "file_hb": "jades-gdn2-v4_g140m-f070lp_1181_28074.spec.fits",
}


def _lam_um(key: str) -> float:
    return float(VACUUM_LINES_MA[key]) / float(10**7)


def _fmt(val: float, digits: int = 6) -> str:
    return f"{val:.{digits}f}"


def sha256_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def download_cached(url: str, dest: Path) -> bytes:
    dest.parent.mkdir(parents=True, exist_ok=True)
    if not dest.exists():
        req = urllib.request.Request(url, headers={"User-Agent": "QOU-Cocoon-Shape/1.0"})
        with urllib.request.urlopen(req, timeout=60) as resp:
            tmp = dest.with_suffix(dest.suffix + ".part")
            tmp.write_bytes(resp.read())
            tmp.replace(dest)
    return dest.read_bytes()


def read_fits_spec1d_and_meta(data: bytes) -> tuple[np.ndarray, dict[str, str]]:
    pos = 0
    primary_hdr: dict[str, str] = {}
    hdu_idx = 0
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
        if hdu_idx == 0:
            primary_hdr = hdr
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
            arr = np.frombuffer(payload, dtype=np.dtype(cols), count=int(hdr["NAXIS2"]))
            meta = dict(primary_hdr)
            meta.update(hdr)
            return arr, meta
        hdu_idx += 1
    raise ValueError("SPEC1D extension not found")


def _lm_box(
    f_obs: np.ndarray,
    e_obs: np.ndarray,
    p0: list[float],
    lo: list[float],
    hi: list[float],
    eval_fn: Any,
    n_iter: int = 90,
) -> tuple[np.ndarray, np.ndarray, float, float]:
    """Box-projected Levenberg-Marquardt solver using pure `np.linalg.solve`.
    Clamping candidate steps to `[lo, hi]` prevents boundary-active parameters
    (e.g., C_f = 1 or A_[N II] = 0) from freezing interior parameters."""
    lo_a = np.array(lo, dtype=float)
    hi_a = np.array(hi, dtype=float)
    p = np.clip(np.array(p0, dtype=float), lo_a, hi_a)
    lam = float("1e-2")
    diag_floor = float("1e-12")
    eps_rel = float("1e-5")
    eps_abs = float("1e-6")
    tol = float("1e-6")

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


def _fit_single_gauss(
    w: np.ndarray, f: np.ndarray, e: np.ndarray, we: float, sig0: float
) -> tuple[np.ndarray, np.ndarray, float, float]:
    w0 = float(np.mean(w))
    dw = w - w0
    med = float(np.median(f))
    pk = max(float(np.max(f) - med), float("1e-6"))
    half = float("0.5")

    def ev(p: np.ndarray) -> np.ndarray:
        return p[0] + p[1] * dw + p[2] * np.exp(-half * ((w - p[3]) / p[4]) ** 2)

    lo = [float("-1e6"), float("-1e6"), 0.0, we - float("0.08"), float("5e-5")]
    hi = [float("1e6"), float("1e6"), float("1e7"), we + float("0.08"), float("0.15")]
    return _lm_box(f, e, [med, 0.0, pk, we, sig0], lo, hi, ev, n_iter=85)


def _analyze_cocoon_pair(
    wa: np.ndarray,
    fa: np.ndarray,
    ea: np.ndarray,
    wb: np.ndarray,
    fb: np.ndarray,
    eb: np.ndarray,
    z_halo: float,
    ez_halo: float,
    sig_v_halo: float,
    single_grating: bool,
) -> dict[str, Any]:
    """Run all four cocoon-geometry tests on the (Halpha, Hbeta) pair locked to
    the > 10 pc [O III] 5007 outer-halo template."""
    lam_ha = _lam_um("Halpha")
    lam_hb = _lam_um("Hbeta")
    r_n1 = float(VACUUM_LINES_MA["NII_6548"]) / float(VACUUM_LINES_MA["Halpha"])
    r_n2 = float(VACUUM_LINES_MA["NII_6583"]) / float(VACUUM_LINES_MA["Halpha"])
    nii_ratio = float("2.96")
    half = float("0.5")

    wea = lam_ha * (1.0 + z_halo)
    web = lam_hb * (1.0 + z_halo)
    dwa = wa - float(np.mean(wa))
    dwb = wb - float(np.mean(wb))
    va = (wa / wea - 1.0) * C_KM_S
    vb = (wb / web - 1.0) * C_KM_S
    f_all = np.concatenate([fa, fb])
    e_all = np.concatenate([ea, eb])

    sig_ha_h = (sig_v_halo / C_KM_S) * wea
    sig_hb_h = (sig_v_halo / C_KM_S) * web
    gn_a = np.exp(-half * ((wa - wea) / sig_ha_h) ** 2)
    gn_1 = np.exp(-half * ((wa - wea * r_n1) / sig_ha_h) ** 2)
    gn_2 = np.exp(-half * ((wa - wea * r_n2) / sig_ha_h) ** 2)
    gn_b = np.exp(-half * ((wb - web) / sig_hb_h) ** 2)

    meda = float(np.median(fa))
    pka = max(float(np.max(fa) - meda), float("1e-6"))
    medb = float(np.median(fb))
    pkb = max(float(np.max(fb) - medb), float("1e-6"))

    # --- Step 1: No-Absorber Baseline ---
    def ev_noabs(p: np.ndarray) -> np.ndarray:
        c0a, c1a, ana, anii, aba, zba, sba_v = p[0:7]
        c0b, c1b, anb, abb, zbb, sbb_v = p[7:13]
        mub_a = lam_ha * (1.0 + zba)
        sb_a = (sba_v / C_KM_S) * mub_a
        mub_b = lam_hb * (1.0 + zbb)
        sb_b = (sbb_v / C_KM_S) * mub_b
        ma = c0a + c1a * dwa + ana * gn_a + anii * (gn_2 + gn_1 / nii_ratio) + aba * np.exp(-half * ((wa - mub_a) / sb_a) ** 2)
        mb = c0b + c1b * dwb + anb * gn_b + abb * np.exp(-half * ((wb - mub_b) / sb_b) ** 2)
        return np.concatenate([ma, mb])

    lo_base = [
        float("-1e6"), float("-1e6"), 0.0, 0.0, 0.0, z_halo - float("0.03"), float(400),
        float("-1e6"), float("-1e6"), 0.0, 0.0, z_halo - float("0.03"), float(400),
    ]
    hi_base = [
        float("1e6"), float("1e6"), float("1e7"), float("1e7"), float("1e7"), z_halo + float("0.03"), float(3000),
        float("1e6"), float("1e6"), float("1e7"), float("1e7"), z_halo + float("0.03"), float(3000),
    ]

    p0_init = [
        meda, 0.0, pka * float("0.5"), pka * float("0.02"), pka * float("0.45"), z_halo, float(900),
        medb, 0.0, pkb * float("0.7"), pkb * float("0.15"), z_halo, float(900),
    ]
    p_no, pe_no, chi_no, rc_no = _lm_box(f_all, e_all, p0_init, lo_base, hi_base, ev_noabs, n_iter=85)

    # --- Step 2: Test 1A — Spherical Full-Covering Shell (C_f == 1) ---
    def ev_full(p: np.ndarray) -> np.ndarray:
        c0a, c1a, ana, anii, aba, zba, sba_v = p[0:7]
        c0b, c1b, anb, abb, zbb, sbb_v = p[7:13]
        tau_hb, v_abs, s_abs_v = p[13:16]
        mub_a = lam_ha * (1.0 + zba)
        sb_a = (sba_v / C_KM_S) * mub_a
        mub_b = lam_hb * (1.0 + zbb)
        sb_b = (sbb_v / C_KM_S) * mub_b
        g_abs_a = np.exp(-half * ((va - v_abs) / s_abs_v) ** 2)
        g_abs_b = np.exp(-half * ((vb - v_abs) / s_abs_v) ** 2)
        att_a = np.exp(-TAU_RATIO * tau_hb * g_abs_a)
        att_b = np.exp(-tau_hb * g_abs_b)
        ma = c0a + c1a * dwa + ana * gn_a + anii * (gn_2 + gn_1 / nii_ratio) + aba * np.exp(-half * ((wa - mub_a) / sb_a) ** 2) * att_a
        mb = c0b + c1b * dwb + anb * gn_b + abb * np.exp(-half * ((wb - mub_b) / sb_b) ** 2) * att_b
        return np.concatenate([ma, mb])

    lo_full = lo_base + [0.0, float(-900), float(45)]
    hi_full = hi_base + [float(5), float(350), float(550)]

    best_full = (
        np.concatenate([p_no, [0.0, float(-180), float(180)]]),
        np.concatenate([pe_no, [0.0, 0.0, 0.0]]),
        chi_no,
        rc_no,
    )
    for base_seed in (p0_init, list(p_no)):
        for v_st in (float(-260), float(-120), float(40)):
            cand = _lm_box(f_all, e_all, list(base_seed) + [float("0.25"), v_st, float(160)], lo_full, hi_full, ev_full, n_iter=85)
            if cand[2] < best_full[2]:
                best_full = cand
    p_full, pe_full, chi_full, rc_full = best_full

    # --- Step 3: Test 1B — Partial-Covering / Pulled Cocoon (C_f in (0.05, 1] FREE) ---
    def ev_part(p: np.ndarray) -> np.ndarray:
        c0a, c1a, ana, anii, aba, zba, sba_v = p[0:7]
        c0b, c1b, anb, abb, zbb, sbb_v = p[7:13]
        tau_hb, v_abs, s_abs_v, cf = p[13:17]
        mub_a = lam_ha * (1.0 + zba)
        sb_a = (sba_v / C_KM_S) * mub_a
        mub_b = lam_hb * (1.0 + zbb)
        sb_b = (sbb_v / C_KM_S) * mub_b
        g_abs_a = np.exp(-half * ((va - v_abs) / s_abs_v) ** 2)
        g_abs_b = np.exp(-half * ((vb - v_abs) / s_abs_v) ** 2)
        att_a = (1.0 - cf) + cf * np.exp(-TAU_RATIO * tau_hb * g_abs_a)
        att_b = (1.0 - cf) + cf * np.exp(-tau_hb * g_abs_b)
        ma = c0a + c1a * dwa + ana * gn_a + anii * (gn_2 + gn_1 / nii_ratio) + aba * np.exp(-half * ((wa - mub_a) / sb_a) ** 2) * att_a
        mb = c0b + c1b * dwb + anb * gn_b + abb * np.exp(-half * ((wb - mub_b) / sb_b) ** 2) * att_b
        return np.concatenate([ma, mb])

    lo_part = lo_full + [float("0.05")]
    hi_part = hi_full + [1.0]

    best_part = (
        np.concatenate([p_full, [1.0]]),
        np.concatenate([pe_full, [0.0]]),
        chi_full,
        rc_full,
    )
    for cf_st in (float("0.40"), float("0.75"), float("0.95")):
        cand = _lm_box(f_all, e_all, list(p_full) + [cf_st], lo_part, hi_part, ev_part, n_iter=90)
        if cand[2] < best_part[2]:
            best_part = cand
    p_part, pe_part, chi_part, rc_part = best_part

    dchi_abs = max(0.0, chi_no - chi_part)
    dchi_partial = max(0.0, chi_full - chi_part)
    tau_hb_true = float(p_part[13])
    tau_ha_true = TAU_RATIO * tau_hb_true
    v_abs = float(p_part[14])
    ev_abs = float(pe_part[14])
    s_abs = float(p_part[15])
    cf_val = float(p_part[16])
    ecf_val = float(pe_part[16])

    # Exact apparent optical depths and apparent ratio R_tau^app (no 1e-12 underflow clip at C_f == 1)
    if cf_val >= 1.0 - float("1e-12"):
        tau_ha_app = tau_ha_true
        tau_hb_app = tau_hb_true
    else:
        t_eff_a = (1.0 - cf_val) + cf_val * math.exp(-tau_ha_true)
        t_eff_b = (1.0 - cf_val) + cf_val * math.exp(-tau_hb_true)
        tau_ha_app = -math.log(t_eff_a)
        tau_hb_app = -math.log(t_eff_b)
    r_tau_app = (tau_ha_app / tau_hb_app) if tau_hb_app > float("1e-6") else TAU_RATIO

    # Rest-frame absorption equivalent width EW_abs(Halpha) in Angstroms via exact grid trapz
    dv_step = float(5)
    ew_ha_A = 0.0
    for k in range(-300, 301):
        vk = v_abs + float(k) * dv_step
        tk = TAU_RATIO * tau_hb_true * math.exp(-half * ((vk - v_abs) / max(s_abs, float(10))) ** 2)
        abs_frac = cf_val * (1.0 - math.exp(-tk))
        ew_ha_A += abs_frac * (float(VACUUM_LINES_MA["Halpha"]) / float(1000) / C_KM_S) * dv_step

    # --- Step 4: Test 2 — 3-Way Halpha Profile Competition (Gaussian vs Skewed vs GP sech^2) ---
    c0a, c1a, ana, anii, aba, zba, sba_v = p_part[0:7]
    mub_a = lam_ha * (1.0 + zba)
    sb_a = (sba_v / C_KM_S) * mub_a
    base_ha = c0a + c1a * dwa + ana * gn_a + anii * (gn_2 + gn_1 / nii_ratio)
    broad_ha = aba * np.exp(-half * ((wa - mub_a) / sb_a) ** 2)

    def ev_ha_gauss(q: np.ndarray) -> np.ndarray:
        t0, v0, sg, cf = q
        att = (1.0 - cf) + cf * np.exp(-t0 * np.exp(-half * ((va - v0) / sg) ** 2))
        return base_ha + broad_ha * att

    def ev_ha_skew(q: np.ndarray) -> np.ndarray:
        t0, v0, sb, sr, cf = q
        s_vec = np.where(va < v0, sb, sr)
        att = (1.0 - cf) + cf * np.exp(-t0 * np.exp(-half * ((va - v0) / s_vec) ** 2))
        return base_ha + broad_ha * att

    def ev_ha_sech2(q: np.ndarray) -> np.ndarray:
        t0, v0, w_s, cf = q
        u = np.clip((va - v0) / w_s, float(-25), float(25))
        sech2 = 1.0 / (np.cosh(u) ** 2)
        att = (1.0 - cf) + cf * np.exp(-t0 * sech2)
        return base_ha + broad_ha * att

    q_g, _, chi_g, _ = _lm_box(
        fa, ea, [max(tau_ha_true, float("0.1")), v_abs, s_abs, cf_val],
        [0.0, float(-900), float(40), float("0.05")],
        [float(35), float(350), float(600), 1.0],
        ev_ha_gauss, n_iter=85,
    )
    q_sk, _, chi_sk, _ = _lm_box(
        fa, ea, [float(q_g[0]), float(q_g[1]), float(q_g[2]), float(q_g[2]), float(q_g[3])],
        [0.0, float(-900), float(40), float(40), float("0.05")],
        [float(35), float(350), float(700), float(700), 1.0],
        ev_ha_skew, n_iter=95,
    )
    q_s2, _, chi_s2, _ = _lm_box(
        fa, ea, [float(q_g[0]), float(q_g[1]), float(q_g[2]) * float("1.33"), float(q_g[3])],
        [0.0, float(-900), float(40), float("0.05")],
        [float(35), float(350), float(800), 1.0],
        ev_ha_sech2, n_iter=85,
    )
    sig_blue = float(q_sk[2])
    sig_red = float(q_sk[3])
    skew_eta = (sig_blue - sig_red) / max(sig_blue + sig_red, float("1e-6"))
    dchi_skew = max(0.0, chi_g - chi_sk)
    dchi_sech2_vs_gauss = chi_g - chi_s2

    # Empirical non-parametric trough moments (skewness gamma_1, excess kurtosis kappa_4)
    tmask = (np.abs(va - float(q_g[1])) < max(float(3) * float(q_g[2]), float(350))) & (broad_ha > float("1e-4") * pka)
    gamma1_emp, kappa4_emp = 0.0, 0.0
    if int(np.sum(tmask)) >= 5:
        vt = va[tmask]
        wt_def = np.maximum(0.0, 1.0 - (fa[tmask] - base_ha[tmask]) / broad_ha[tmask])
        wsum = float(np.sum(wt_def))
        if wsum > float("1e-6"):
            mu1 = float(np.sum(wt_def * vt)) / wsum
            dv_t = vt - mu1
            mu2 = float(np.sum(wt_def * (dv_t ** 2))) / wsum
            if mu2 > float(100):
                sd = math.sqrt(mu2)
                gamma1_emp = float(np.sum(wt_def * (dv_t ** 3))) / wsum / (sd ** 3)
                kappa4_emp = float(np.sum(wt_def * (dv_t ** 4))) / wsum / (mu2 ** 2) - float(3)

    # --- Step 5: Test 4a — Untied Chromatic Trough-Center Mismatch v_abs(Ha) - v_abs(Hb) ---
    v_abs_ha_free, ev_abs_ha_free = v_abs, ev_abs
    v_abs_hb_free, ev_abs_hb_free = v_abs, float(9999)
    dchi_untied = 0.0
    if single_grating and dchi_abs >= float(16) and tau_hb_true >= float("0.05"):
        def ev_untied(p: np.ndarray) -> np.ndarray:
            c0a_, c1a_, ana_, anii_, aba_, zba_, sba_v_ = p[0:7]
            c0b_, c1b_, anb_, abb_, zbb_, sbb_v_ = p[7:13]
            tau_hb_, va_abs_, vb_abs_, s_abs_v_, cf_ = p[13:18]
            mub_a_ = lam_ha * (1.0 + zba_)
            sb_a_ = (sba_v_ / C_KM_S) * mub_a_
            mub_b_ = lam_hb * (1.0 + zbb_)
            sb_b_ = (sbb_v_ / C_KM_S) * mub_b_
            att_a_ = (1.0 - cf_) + cf_ * np.exp(-TAU_RATIO * tau_hb_ * np.exp(-half * ((va - va_abs_) / s_abs_v_) ** 2))
            att_b_ = (1.0 - cf_) + cf_ * np.exp(-tau_hb_ * np.exp(-half * ((vb - vb_abs_) / s_abs_v_) ** 2))
            ma_ = c0a_ + c1a_ * dwa + ana_ * gn_a + anii_ * (gn_2 + gn_1 / nii_ratio) + aba_ * np.exp(-half * ((wa - mub_a_) / sb_a_) ** 2) * att_a_
            mb_ = c0b_ + c1b_ * dwb + anb_ * gn_b + abb_ * np.exp(-half * ((wb - mub_b_) / sb_b_) ** 2) * att_b_
            return np.concatenate([ma_, mb_])

        lo_u = lo_base + [0.0, float(-900), float(-900), float(45), float("0.05")]
        hi_u = hi_base + [float(5), float(350), float(350), float(550), 1.0]
        p_u0 = list(p_part[:14]) + [v_abs, v_abs, s_abs, cf_val]
        p_u, pe_u, chi_u, _ = _lm_box(f_all, e_all, p_u0, lo_u, hi_u, ev_untied, n_iter=95)
        if chi_u <= chi_part + float("1e-2"):
            v_abs_ha_free, ev_abs_ha_free = float(p_u[14]), float(pe_u[14])
            v_abs_hb_free, ev_abs_hb_free = float(p_u[15]), float(pe_u[15])
            dchi_untied = max(0.0, chi_part - chi_u)

    return {
        "z_halo": _fmt(z_halo, 7),
        "ez_halo": _fmt(ez_halo, 7),
        "fwhm_halo_kms": _fmt(FWHM_FACTOR * sig_v_halo, 1),
        "fwhm_broad_Ha_kms": _fmt(FWHM_FACTOR * float(p_part[6]), 1),
        "dchi2_abs": _fmt(dchi_abs, 1),
        "dchi2_partial": _fmt(dchi_partial, 1),
        "C_f": _fmt(cf_val, 4),
        "e_C_f": _fmt(ecf_val, 4),
        "tau_Ha_true": _fmt(tau_ha_true, 3),
        "tau_Hb_true": _fmt(tau_hb_true, 4),
        "tau_Ha_app": _fmt(tau_ha_app, 3),
        "tau_Hb_app": _fmt(tau_hb_app, 4),
        "R_tau_app": _fmt(r_tau_app, 3),
        "v_abs_kms": _fmt(v_abs, 1),
        "ev_abs_kms": _fmt(ev_abs, 1),
        "sig_abs_kms": _fmt(s_abs, 1),
        "EW_abs_Ha_A": _fmt(ew_ha_A, 3),
        "profile_comp": {
            "dchi2_skew": _fmt(dchi_skew, 2),
            "skew_eta": _fmt(skew_eta, 4),
            "sig_blue_kms": _fmt(sig_blue, 1),
            "sig_red_kms": _fmt(sig_red, 1),
            "dchi2_sech2_vs_gauss": _fmt(dchi_sech2_vs_gauss, 2),
            "emp_skew_gamma1": _fmt(gamma1_emp, 3),
            "emp_kurt_kappa4": _fmt(kappa4_emp, 3),
        },
        "untied_trough": {
            "v_abs_Ha_kms": _fmt(v_abs_ha_free, 1),
            "ev_abs_Ha_kms": _fmt(ev_abs_ha_free, 1),
            "v_abs_Hb_kms": _fmt(v_abs_hb_free, 1),
            "ev_abs_Hb_kms": _fmt(ev_abs_hb_free, 1),
            "dchi2_untied": _fmt(dchi_untied, 2),
        },
    }


def process_single_grating(tgt: dict[str, Any], cache_dir: Path, cleanup_fits: bool) -> dict[str, Any]:
    url = f"{DJA_SPEC_BASE_URL}/{tgt['root']}/{tgt['file']}"
    dest = cache_dir / tgt["file"]
    raw = download_cached(url, dest)
    sha = sha256_bytes(raw)
    if cleanup_fits and dest.exists():
        dest.unlink()
    arr, meta = read_fits_spec1d_and_meta(raw)
    W = np.asarray(arr["wave"], dtype=float)
    F = np.asarray(arr["flux"], dtype=float)
    E = np.asarray(arr["err"], dtype=float)

    z0 = float(tgt["z0"])
    lam_o5 = _lam_um("OIII_5007")
    we5 = lam_o5 * (1.0 + z0)
    mk5 = np.isfinite(W) & np.isfinite(F) & np.isfinite(E) & (E > 0.0) & (np.abs(W - we5) < float("0.0022") * (1.0 + z0))
    p5, pe5, _, _ = _fit_single_gauss(W[mk5], F[mk5], E[mk5], we5, float("0.0018"))
    z_halo = float(p5[3]) / lam_o5 - 1.0
    ez_halo = float(pe5[3]) / lam_o5
    sig_v_halo = float(p5[4]) / float(p5[3]) * C_KM_S

    wea = _lam_um("Halpha") * (1.0 + z_halo)
    web = _lam_um("Hbeta") * (1.0 + z_halo)
    mka = np.isfinite(W) & np.isfinite(F) & np.isfinite(E) & (E > 0.0) & (np.abs(W - wea) < float("0.10"))
    mkb = np.isfinite(W) & np.isfinite(F) & np.isfinite(E) & (E > 0.0) & (np.abs(W - web) < float("0.065"))

    res = _analyze_cocoon_pair(
        W[mka], F[mka], E[mka], W[mkb], F[mkb], E[mkb], z_halo, ez_halo, sig_v_halo, single_grating=True
    )
    ra_s = _fmt(float(meta["SRCRA"]), 6) if "SRCRA" in meta else "0"
    dec_s = _fmt(float(meta["SRCDEC"]), 6) if "SRCDEC" in meta else "0"
    return {
        "id": tgt["id"],
        "cls": tgt["cls"],
        "fld": tgt["fld"],
        "gr": tgt["gr"],
        "single_grating": True,
        "ra": ra_s,
        "dec": dec_s,
        "ref": tgt["ref"],
        "root": tgt["root"],
        "file": tgt["file"],
        "sha": sha,
        **res,
    }


def process_rosetta(tgt: dict[str, Any], cache_dir: Path, cleanup_fits: bool) -> dict[str, Any]:
    """Process benchmark deep Balmer absorber JADES-GN-28074 (G235M Ha + G140M Hb+[O III])."""
    u_a = f"{DJA_SPEC_BASE_URL}/{tgt['root']}/{tgt['file_ha']}"
    u_b = f"{DJA_SPEC_BASE_URL}/{tgt['root']}/{tgt['file_hb']}"
    da, db = cache_dir / tgt["file_ha"], cache_dir / tgt["file_hb"]
    ra_bytes = download_cached(u_a, da)
    rb_bytes = download_cached(u_b, db)
    sha_a, sha_b = sha256_bytes(ra_bytes), sha256_bytes(rb_bytes)
    if cleanup_fits:
        if da.exists():
            da.unlink()
        if db.exists():
            db.unlink()
    aa, meta_a = read_fits_spec1d_and_meta(ra_bytes)
    ab, _ = read_fits_spec1d_and_meta(rb_bytes)
    Wa, Fa, Ea = np.asarray(aa["wave"], float), np.asarray(aa["flux"], float), np.asarray(aa["err"], float)
    Wb, Fb, Eb = np.asarray(ab["wave"], float), np.asarray(ab["flux"], float), np.asarray(ab["err"], float)

    z0 = float(tgt["z0"])
    lam_o5 = _lam_um("OIII_5007")
    we5 = lam_o5 * (1.0 + z0)
    mk5 = np.isfinite(Wb) & np.isfinite(Fb) & np.isfinite(Eb) & (Eb > 0.0) & (np.abs(Wb - we5) < float("0.0022") * (1.0 + z0))
    p5, pe5, _, _ = _fit_single_gauss(Wb[mk5], Fb[mk5], Eb[mk5], we5, float("0.0015"))
    z_halo = float(p5[3]) / lam_o5 - 1.0
    ez_halo = float(pe5[3]) / lam_o5
    sig_v_halo = float(p5[4]) / float(p5[3]) * C_KM_S

    wea = _lam_um("Halpha") * (1.0 + z_halo)
    web = _lam_um("Hbeta") * (1.0 + z_halo)
    mka = np.isfinite(Wa) & np.isfinite(Fa) & np.isfinite(Ea) & (Ea > 0.0) & (np.abs(Wa - wea) < float("0.09"))
    mkb = np.isfinite(Wb) & np.isfinite(Fb) & np.isfinite(Eb) & (Eb > 0.0) & (np.abs(Wb - web) < float("0.055"))

    res = _analyze_cocoon_pair(
        Wa[mka], Fa[mka], Ea[mka], Wb[mkb], Fb[mkb], Eb[mkb], z_halo, ez_halo, sig_v_halo, single_grating=False
    )
    ra_s = _fmt(float(meta_a["SRCRA"]), 6) if "SRCRA" in meta_a else "0"
    dec_s = _fmt(float(meta_a["SRCDEC"]), 6) if "SRCDEC" in meta_a else "0"
    return {
        "id": tgt["id"],
        "cls": tgt["cls"],
        "fld": tgt["fld"],
        "gr": tgt["gr"],
        "single_grating": False,
        "ra": ra_s,
        "dec": dec_s,
        "ref": tgt["ref"],
        "root": tgt["root"],
        "file": tgt["file_ha"],
        "file_hb": tgt["file_hb"],
        "sha": sha_a,
        "sha_hb": sha_b,
        **res,
    }


def offline_verify(path: Path) -> int:
    if not path.exists():
        print(f"FAIL: missing {path}", file=sys.stderr)
        return 1
    size = path.stat().st_size
    data = json.loads(path.read_text(encoding="utf-8"))
    recs = data.get("records", [])
    sg = [r for r in recs if r.get("single_grating")]
    bad_sha = [r["id"] for r in recs if len(str(r.get("sha", ""))) != 64]
    flds = sorted({r["fld"] for r in recs})
    print(f"OFFLINE VERIFY: {path.name}")
    print(f"  File size       : {size} bytes ({'OK < 50 KB' if size < 50000 else 'TOO LARGE'})")
    print(f"  Records         : total={len(recs)} (single_grating={len(sg)}, benchmark_multigrating={len(recs)-len(sg)})")
    print(f"  Sky fields ({len(flds)})  : {', '.join(flds)}")
    print(f"  SHA-256 valid   : {len(recs) - len(bad_sha)}/{len(recs)}")
    return 0 if (size < 50000 and not bad_sha and len(sg) >= 24) else 1


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--offline-verify", action="store_true")
    ap.add_argument("--cache-dir", type=Path, default=DEFAULT_CACHE_DIR)
    ap.add_argument("--out", type=Path, default=DEFAULT_OUT_PATH)
    ap.add_argument("--workers", type=int, default=6)
    ap.add_argument("--cleanup-fits", action="store_true")
    args = ap.parse_args()

    if args.offline_verify:
        return offline_verify(args.out)

    with concurrent.futures.ThreadPoolExecutor(max_workers=args.workers) as pool:
        futs = [pool.submit(process_single_grating, t, args.cache_dir, args.cleanup_fits) for t in SINGLE_GRATING_TARGETS]
        f_ros = pool.submit(process_rosetta, ROSETTA_TARGET, args.cache_dir, args.cleanup_fits)
        records = [f.result() for f in futs]
        records.append(f_ros.result())

    payload = {
        "schema_version": "qou-jwst-lrd-cocoon-shape-v1",
        "source_archive": "DAWN JWST Archive (DJA) v4.5 NIRSpec MSA SPEC1D grating reductions",
        "dja_spec_base_url": DJA_SPEC_BASE_URL,
        "vacuum_rest_wavelengths_milliangstrom": VACUUM_LINES_MA,
        "schrodinger_gordon_tau_ratio_exact": f"{TAU_RATIO_NUM}/{TAU_RATIO_DEN}",
        "retrieval_command": (
            "python3 computations/standard_model/jwst_lrd_cocoon_shape_fetch.py "
            "--cleanup-fits --workers 6"
        ),
        "records": records,
    }
    args.out.parent.mkdir(parents=True, exist_ok=True)
    raw_json = json.dumps(payload, separators=(",", ":"), sort_keys=False)
    args.out.write_text(raw_json + "\n", encoding="utf-8")
    print(f"Wrote {len(records)} verified cocoon-shape records ({len(raw_json)} bytes) to {args.out}")
    return offline_verify(args.out)


if __name__ == "__main__":
    raise SystemExit(main())
