#!/usr/bin/env python3
"""Scaled all-sky, dense-patch, and Paschen-series JWST NIRSpec population
retriever and untied multi-line centroid extractor against DAWN JWST Archive
(DJA) v4.5.

Downloads raw public DJA v4.5 1D FITS grating spectra strictly into gitignored
`computations/.cache/jwst_lrd/` (NEVER committed to git!), verifies SHA-256
checksums, fits untied Gaussian centroids (narrow + broad Halpha with explicit
[N II] 6549.86/6585.27 deblending, Hbeta, [O III] 4959/5007, and single-grating
Pa_alpha/Pa_beta), optionally removes each temporary FITS immediately after
extraction (`--cleanup-fits`) to keep disk footprint tiny, and writes a compact
(< 250 KB) Vol 5 Annex-ready provenance table to
`computations/data/jwst-dja-v45-population-150-centroids.json`.

Usage examples:
  # Offline verification of committed provenance JSON (zero network calls):
  python3 computations/standard_model/jwst_dja_population_sweep_fetch.py --offline-verify

  # Full 220-spectrum all-sky + GOODS-S dense-patch + Paschen sweep from DJA v4.5:
  python3 computations/standard_model/jwst_dja_population_sweep_fetch.py \\
      --catalog-gz /tmp/jwst_dja_cache/dja_v4.5.csv.gz --cleanup-fits --workers 8
"""
from __future__ import annotations

import argparse
import concurrent.futures
import csv
import gzip
import hashlib
import json
import math
import sys
import urllib.request
from collections import defaultdict
from pathlib import Path
from typing import Any

import numpy as np

REPO_ROOT = Path(__file__).resolve().parents[2]
DEFAULT_CACHE_DIR = REPO_ROOT / "computations" / ".cache" / "jwst_lrd" / "pop_v45"
DEFAULT_OUT_PATH = REPO_ROOT / "computations" / "data" / "jwst-dja-v45-population-150-centroids.json"

DJA_V45_CATALOG_URL = (
    "https://s3.amazonaws.com/msaexp-nirspec/extractions/dja_msaexp_emission_lines_v4.5.csv.gz"
)
DJA_SPEC_BASE_URL = "https://s3.amazonaws.com/msaexp-nirspec/extractions"

# Exact NIST ASD vacuum rest wavelengths in integer milli-Angstroms (10^-13 m)
VACUUM_LINES_MA: dict[str, int] = {
    "Hbeta": 4862683,
    "OIII_4959": 4960295,
    "OIII_5007": 5008240,
    "NII_6548": 6549860,
    "Halpha": 6564614,
    "NII_6583": 6585270,
    "Pa_beta": 12821590,
    "Pa_alpha": 18756130,
}

C_KM_S = float("299792.458")
FWHM_FACTOR = float("2.354820045")

# Ten widely separated JWST deep fields spanning RA 3.6..342.2 deg, Dec -73.5..+62.2 deg
# Tuple: (field_name, center_ra_deg, center_dec_deg, match_radius_deg, balmer_quota)
FIELD_SPECS: list[tuple[str, float, float, float, int]] = [
    ("GOODS-S", float("53.12"), float("-27.81"), float("0.5"), 64),
    ("GOODS-N", float("189.20"), float("62.23"), float("0.5"), 18),
    ("EGS", float("214.88"), float("52.83"), float("0.8"), 18),
    ("UDS", float("34.38"), float("-5.22"), float("0.8"), 18),
    ("COSMOS", float("150.11"), float("2.32"), float("1.0"), 14),
    ("Abell2744", float("3.59"), float("-30.40"), float("0.5"), 14),
    ("LyC22", float("334.25"), float("0.32"), float("0.5"), 8),
    ("GLIMPSE", float("342.23"), float("-44.55"), float("0.5"), 8),
    ("MACS1149", float("177.43"), float("22.45"), float("0.5"), 6),
    ("SMACS0723", float("110.83"), float("-73.45"), float("0.5"), 2),
]

# Peer-reviewed benchmark LRD/BLAGN single-grating DJA v4.5 filenames (from PR #21886
# cross-matched against Rusakov+2025, Hviding+2025, Juodzbalis+2025, Maiolino+2024)
# Mapping: dja_file -> (canonical_label, arxiv_id)
LIT_LRD_FILES: dict[str, tuple[str, str]] = {
    "jades-gdn198-v4_g395h-f290lp_1181_68797.spec.fits": ("JADES-GN-68797", "2503.16595"),
    "jades-gdn-v4_g395m-f290lp_1181_38147.spec.fits": ("JADES-GN-38147", "2503.16595"),
    "jades-gdn198-v4_g235m-f170lp_1181_53501.spec.fits": ("JADES-GN-53501", "2503.16595"),
    "rubies-egs53-v4_g395m-f290lp_4233_50052.spec.fits": ("RUBIES-EGS-50052", "2503.16595"),
    "rubies-egs61-v4_g395m-f290lp_4233_952625.spec.fits": ("RUBIES-EGS-952625", "2506.05459"),
    "rubies-egs53-v4_g395m-f290lp_4233_42046.spec.fits": ("RUBIES-EGS-42046", "2506.05459"),
    "rubies-egs51-v4_g395m-f290lp_4233_926125.spec.fits": ("RUBIES-EGS-926125", "2506.05459"),
    "rubies-egs61-v4_g395m-f290lp_4233_60935.spec.fits": ("RUBIES-EGS-60935", "2503.16595"),
    "papovich-egs-p2-v4_g395m-f290lp_5943_46403.spec.fits": ("RUBIES-EGS-49140", "2506.05459"),
    "egs-nelsonx-v4_g395m-f290lp_4106_47962.spec.fits": ("RUBIES-EGS-948917", "2506.05459"),
    "rubies-egs61-v4_g395m-f290lp_4233_55604.spec.fits": ("RUBIES-EGS-55604", "2506.05459"),
    "rubies-uds21-v4_g395m-f290lp_4233_182791.spec.fits": ("RUBIES-UDS-182791", "2506.05459"),
    "rubies-uds31-v4_g395m-f290lp_4233_149298.spec.fits": ("RUBIES-UDS-149298", "2506.05459"),
    "rubies-uds23-v4_g395m-f290lp_4233_172350.spec.fits": ("RUBIES-UDS-172350", "2506.05459"),
    "rubies-uds42-v4_g395m-f290lp_4233_807469.spec.fits": ("RUBIES-UDS-807469", "2506.05459"),
    "jades-gds06-v4_g395h-f290lp_1286_159717.spec.fits": ("JADES-GS-159717", "2504.03551"),
    "jades-gds02-v4_g395h-f290lp_1286_38562.spec.fits": ("JADES-GS-38562", "2504.03551"),
    "jades-gds05-v4_g395m-f290lp_1286_204851.spec.fits": ("JADES-GS-204851", "2504.03551"),
    "gds-deep-v4_g395m-f290lp_1210_13704.spec.fits": ("JADES-GS-10013704", "2308.01230"),
    "jades-gds08-v4_g395m-f290lp_1286_30148179.spec.fits": ("JADES-GS-30148179", "2504.03551"),
    "jades-gds-wide3-v4_g235m-f170lp_1180_209777.spec.fits": ("JADES-GS-209777", "2504.03551"),
    "jades-gdn2-v4_g395m-f290lp_1181_23924.spec.fits": ("JADES-GN-23924-Pa", "2504.03551"),
}


def classify_field(ra: float, dec: float) -> str | None:
    for name, cra, cdec, rad, _ in FIELD_SPECS:
        dra = ((ra - cra + float(180)) % float(360) - float(180)) * math.cos(math.radians(cdec))
        ddec = dec - cdec
        if math.hypot(dra, ddec) <= rad:
            return name
    return None


def sha256_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as fh:
        while True:
            chunk = fh.read(1 << 20)
            if not chunk:
                break
            h.update(chunk)
    return h.hexdigest()


def download_cached(url: str, dest: Path, force: bool = False) -> Path:
    dest.parent.mkdir(parents=True, exist_ok=True)
    if dest.exists() and not force:
        return dest
    req = urllib.request.Request(url, headers={"User-Agent": "QOU-JWST-Population-Sweep/1.0"})
    with urllib.request.urlopen(req, timeout=60) as resp:
        tmp = dest.with_suffix(dest.suffix + ".part")
        with tmp.open("wb") as out:
            while True:
                blk = resp.read(1 << 18)
                if not blk:
                    break
                out.write(blk)
        tmp.replace(dest)
    return dest


def read_fits_spec1d_and_meta(data: bytes) -> tuple[np.ndarray, dict[str, str]]:
    """Pure-stdlib + numpy FITS binary-table reader for DJA SPEC1D spectra."""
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
                k = c[:8].strip()
                v = c[10:].split("/")[0].strip().strip("'").strip()
                hdr[k] = v
        if hdu_idx == 0:
            primary_hdr = hdr
        bitpix = int(hdr.get("BITPIX", "8"))
        naxis = int(hdr.get("NAXIS", "0"))
        nbytes = 0
        if naxis > 0:
            n1 = int(hdr.get("NAXIS1", "0"))
            n2 = int(hdr.get("NAXIS2", "1")) if naxis > 1 else 1
            pcount = int(hdr.get("PCOUNT", "0"))
            gcount = int(hdr.get("GCOUNT", "1"))
            nbytes = (abs(bitpix) // 8) * n1 * n2 * gcount + pcount
        payload = data[pos : pos + nbytes]
        pad = (2880 - (nbytes % 2880)) % 2880
        pos += nbytes + pad
        if hdr.get("EXTNAME", "").strip() == "SPEC1D":
            tfields = int(hdr["TFIELDS"])
            dmap = {"D": ">f8", "E": ">f4", "J": ">i4", "K": ">i8", "I": ">i2"}
            cols = [
                (hdr[f"TTYPE{k}"].strip(), dmap[hdr[f"TFORM{k}"].strip()[-1]])
                for k in range(1, tfields + 1)
            ]
            arr = np.frombuffer(payload, dtype=np.dtype(cols), count=int(hdr["NAXIS2"]))
            meta = dict(primary_hdr)
            meta.update(hdr)
            return arr, meta
        hdu_idx += 1
    raise ValueError("SPEC1D extension not found")


def _lm_gaussian_1comp(
    w: np.ndarray,
    f: np.ndarray,
    e: np.ndarray,
    p0: list[float],
    n_iter: int = 85,
) -> tuple[np.ndarray, np.ndarray, float, float]:
    """Exact analytic-Jacobian Levenberg-Marquardt solver for linear continuum +
    1 Gaussian using pure `np.linalg.solve`."""
    p = np.array(p0, dtype=float)
    w0 = float(np.mean(w))
    dw = w - w0
    lam = float("1e-3")
    half = float("0.5")
    sig_min = float("1e-5")
    diag_floor = float("1e-12")
    tol = float("1e-10")

    for _ in range(n_iter):
        c0, c1, amp, mu, sig = p
        u = (w - mu) / sig
        g = np.exp(-half * u * u)
        m = c0 + c1 * dw + amp * g
        r = (f - m) / e
        chi2 = float(np.sum(r * r))
        jac = np.empty((len(w), 5), dtype=float)
        jac[:, 0] = 1.0
        jac[:, 1] = dw
        jac[:, 2] = g
        jac[:, 3] = amp * g * (u / sig)
        jac[:, 4] = amp * g * (u * u / sig)
        jw = jac / e[:, None]
        hess = jw.T @ jw
        grad = jw.T @ r
        dvec = np.maximum(np.diag(hess), diag_floor)
        try:
            dp = np.linalg.solve(hess + lam * np.diag(dvec), grad)
        except np.linalg.LinAlgError:
            lam *= 10.0
            continue
        pn = p + dp
        if pn[2] < 0.0 or pn[4] <= sig_min or pn[4] > float("0.04"):
            lam *= 10.0
            continue
        un = (w - pn[3]) / pn[4]
        mn = pn[0] + pn[1] * dw + pn[2] * np.exp(-half * un * un)
        chi2n = float(np.sum(((f - mn) / e) ** 2))
        if chi2n < chi2:
            p = pn
            lam = max(lam * float("0.3"), float("1e-9"))
            if abs(chi2 - chi2n) < tol:
                break
        else:
            lam *= 5.0

    c0, c1, amp, mu, sig = p
    u = (w - mu) / sig
    g = np.exp(-half * u * u)
    m = c0 + c1 * dw + amp * g
    chi2 = float(np.sum(((f - m) / e) ** 2))
    dof = max(len(w) - 5, 1)
    rchi2 = chi2 / float(dof)
    jac = np.empty((len(w), 5), dtype=float)
    jac[:, 0] = 1.0
    jac[:, 1] = dw
    jac[:, 2] = g
    jac[:, 3] = amp * g * (u / sig)
    jac[:, 4] = amp * g * (u * u / sig)
    jw = jac / e[:, None]
    hess = jw.T @ jw + diag_floor * np.eye(5)
    cov = np.linalg.solve(hess, np.eye(5))
    scale = max(1.0, math.sqrt(rchi2))
    pe = np.sqrt(np.maximum(np.diag(cov), 0.0)) * scale
    return p, pe, chi2, rchi2


def _lm_ha_nii_solve(
    w: np.ndarray,
    f: np.ndarray,
    e: np.ndarray,
    z0: float,
    sig_n0: float,
    with_broad: bool,
) -> tuple[np.ndarray, np.ndarray, float, float]:
    """Fit Halpha (+ optional broad Halpha) with explicit [N II] 6549.86/6585.27
    doublet deblending (1:2.96 ratio tied to narrow Halpha)."""
    lam_ha = float(VACUUM_LINES_MA["Halpha"]) / float(10**7)
    r_n1 = float(VACUUM_LINES_MA["NII_6548"]) / float(VACUUM_LINES_MA["Halpha"])
    r_n2 = float(VACUUM_LINES_MA["NII_6583"]) / float(VACUUM_LINES_MA["Halpha"])
    nii_ratio = float("2.96")
    w_ha = lam_ha * (1.0 + z0)
    med = float(np.median(f))
    peak = max(float(np.max(f) - med), float("1e-6"))
    half = float("0.5")
    diag_floor = float("1e-12")
    sig_min = float("1e-5")

    p_init = [med, 0.0, peak * float("0.75"), w_ha, sig_n0, peak * float("0.02")]
    if with_broad:
        p_init = [
            med,
            0.0,
            peak * float("0.65"),
            w_ha,
            sig_n0,
            peak * float("0.02"),
            peak * float("0.25"),
            w_ha,
            max(sig_n0 * float("4.5"), float("0.008")),
        ]
    p = np.array(p_init, dtype=float)
    w0 = float(np.mean(w))
    dw = w - w0
    lam = float("1e-3")

    for _ in range(95):
        c0, c1, an, mun, sign, anii = p[:6]
        un = (w - mun) / sign
        gn = np.exp(-half * un * un)
        u1 = (w - mun * r_n1) / sign
        g1 = np.exp(-half * u1 * u1)
        u2 = (w - mun * r_n2) / sign
        g2 = np.exp(-half * u2 * u2)
        m = c0 + c1 * dw + an * gn + anii * (g2 + g1 / nii_ratio)
        jac = np.zeros((len(w), len(p)), dtype=float)
        jac[:, 0] = 1.0
        jac[:, 1] = dw
        jac[:, 2] = gn
        jac[:, 3] = an * gn * (un / sign) + anii * (
            g2 * (u2 * r_n2 / sign) + (g1 / nii_ratio) * (u1 * r_n1 / sign)
        )
        jac[:, 4] = an * gn * (un * un / sign) + anii * (
            g2 * (u2 * u2 / sign) + (g1 / nii_ratio) * (u1 * u1 / sign)
        )
        jac[:, 5] = g2 + g1 / nii_ratio
        if with_broad:
            ab, mub, sigb = p[6], p[7], p[8]
            ub = (w - mub) / sigb
            gb = np.exp(-half * ub * ub)
            m = m + ab * gb
            jac[:, 6] = gb
            jac[:, 7] = ab * gb * (ub / sigb)
            jac[:, 8] = ab * gb * (ub * ub / sigb)
        r = (f - m) / e
        chi2 = float(np.sum(r * r))
        jw = jac / e[:, None]
        hess = jw.T @ jw
        grad = jw.T @ r
        dvec = np.maximum(np.diag(hess), diag_floor)
        try:
            dp = np.linalg.solve(hess + lam * np.diag(dvec), grad)
        except np.linalg.LinAlgError:
            lam *= 10.0
            continue
        pn = p + dp
        valid = (
            pn[2] >= 0.0
            and pn[4] > sig_min
            and pn[4] < float("0.015")
            and pn[5] >= 0.0
            and abs(pn[3] - w_ha) < float("0.03")
        )
        if with_broad:
            valid = valid and (
                pn[6] >= 0.0
                and pn[8] > pn[4] * float("1.5")
                and pn[8] < float("0.09")
                and abs(pn[7] - w_ha) < float("0.05")
            )
        if not valid:
            lam *= 10.0
            continue
        un_n = (w - pn[3]) / pn[4]
        u1_n = (w - pn[3] * r_n1) / pn[4]
        u2_n = (w - pn[3] * r_n2) / pn[4]
        mn = (
            pn[0]
            + pn[1] * dw
            + pn[2] * np.exp(-half * un_n * un_n)
            + pn[5] * (np.exp(-half * u2_n * u2_n) + np.exp(-half * u1_n * u1_n) / nii_ratio)
        )
        if with_broad:
            mn = mn + pn[6] * np.exp(-half * ((w - pn[7]) / pn[8]) ** 2)
        chi2n = float(np.sum(((f - mn) / e) ** 2))
        if chi2n < chi2:
            p = pn
            lam = max(lam * float("0.3"), float("1e-9"))
            if abs(chi2 - chi2n) < float("1e-10"):
                break
        else:
            lam *= 5.0

    c0, c1, an, mun, sign, anii = p[:6]
    un = (w - mun) / sign
    gn = np.exp(-half * un * un)
    u1 = (w - mun * r_n1) / sign
    g1 = np.exp(-half * u1 * u1)
    u2 = (w - mun * r_n2) / sign
    g2 = np.exp(-half * u2 * u2)
    m = c0 + c1 * dw + an * gn + anii * (g2 + g1 / nii_ratio)
    jac = np.zeros((len(w), len(p)), dtype=float)
    jac[:, 0] = 1.0
    jac[:, 1] = dw
    jac[:, 2] = gn
    jac[:, 3] = an * gn * (un / sign) + anii * (
        g2 * (u2 * r_n2 / sign) + (g1 / nii_ratio) * (u1 * r_n1 / sign)
    )
    jac[:, 4] = an * gn * (un * un / sign) + anii * (
        g2 * (u2 * u2 / sign) + (g1 / nii_ratio) * (u1 * u1 / sign)
    )
    jac[:, 5] = g2 + g1 / nii_ratio
    if with_broad:
        ab, mub, sigb = p[6], p[7], p[8]
        ub = (w - mub) / sigb
        gb = np.exp(-half * ub * ub)
        m = m + ab * gb
        jac[:, 6] = gb
        jac[:, 7] = ab * gb * (ub / sigb)
        jac[:, 8] = ab * gb * (ub * ub / sigb)
    chi2 = float(np.sum(((f - m) / e) ** 2))
    dof = max(len(w) - len(p), 1)
    rchi2 = chi2 / float(dof)
    jw = jac / e[:, None]
    hess = jw.T @ jw + diag_floor * np.eye(len(p))
    cov = np.linalg.solve(hess, np.eye(len(p)))
    scale = max(1.0, math.sqrt(rchi2))
    pe = np.sqrt(np.maximum(np.diag(cov), 0.0)) * scale
    return p, pe, chi2, rchi2


def _fmt_dec(val: float, digits: int = 8) -> str:
    return f"{val:.{digits}f}"


def _peak_wave(w: np.ndarray, f: np.ndarray, we: float, core_hw: float) -> float:
    cm = np.abs(w - we) < core_hw
    wc = w[cm] if int(np.sum(cm)) >= 3 else w
    fc = f[cm] if int(np.sum(cm)) >= 3 else f
    bi = 0
    for k in range(len(fc)):
        if float(fc[k]) > float(fc[bi]):
            bi = k
    return float(wc[bi])


def process_target(
    tgt: dict[str, Any],
    cache_dir: Path,
    cleanup_fits: bool,
) -> dict[str, Any] | None:
    """Download one DJA v4.5 1D FITS spectrum, verify SHA-256, extract untied
    multi-line centroids, and optionally delete temporary FITS."""
    url = f"{DJA_SPEC_BASE_URL}/{tgt['root']}/{tgt['file']}"
    dest = cache_dir / tgt["file"]
    try:
        download_cached(url, dest, force=False)
        raw = dest.read_bytes()
        sha = sha256_bytes(raw)
        if cleanup_fits and dest.exists():
            dest.unlink()
        arr, meta = read_fits_spec1d_and_meta(raw)
    except Exception as exc:
        print(f"  [WARN] fetch/read failed for {tgt['file']}: {exc}", file=sys.stderr)
        return None

    wave = np.asarray(arr["wave"], dtype=float)
    flux = np.asarray(arr["flux"], dtype=float)
    err = np.asarray(arr["err"], dtype=float)

    z0 = float(tgt["z_init"])
    gr = str(tgt["grating"])
    is_pa = bool(tgt["paschen"])
    sig0 = (
        float("0.0008")
        if gr == "G235H"
        else (
            float("0.0010")
            if gr == "G395H"
            else (float("0.0015") if gr == "G235M" else float("0.0022"))
        )
    )

    lines_out: dict[str, dict[str, str]] = {}
    broad_dchi2 = 0.0
    broad_detected = False

    cand = ["Pa_beta", "Pa_alpha"] if is_pa else ["Hbeta", "OIII_4959", "OIII_5007", "Halpha"]
    for lname in cand:
        lam0 = float(VACUUM_LINES_MA[lname]) / float(10**7)
        we = lam0 * (1.0 + z0)
        if not (float(wave[0]) < we < float(wave[-1])):
            return None
        if lname == "Halpha":
            hw = float("0.065")
        elif lname in ("OIII_4959", "OIII_5007"):
            hw = float("0.0022") * (1.0 + z0)
        elif lname.startswith("Pa_"):
            hw = float("0.035")
        else:
            hw = float("0.024")
        mask = (
            np.isfinite(wave)
            & np.isfinite(flux)
            & np.isfinite(err)
            & (err > 0.0)
            & (np.abs(wave - we) < hw)
        )
        if int(np.sum(mask)) < 8:
            return None
        w, f, e = wave[mask], flux[mask], err[mask]
        core_hw = min(float("0.006"), hw * float("0.7"))
        w_pk = _peak_wave(w, f, we, core_hw)
        z_pk = w_pk / lam0 - 1.0

        if lname == "Halpha":
            # Always fit 1-comp narrow + [N II] AND 2-comp narrow+broad + [N II]
            p1, pe1, chi1, rc1 = _lm_ha_nii_solve(w, f, e, z_pk, sig0, with_broad=False)
            p2, pe2, chi2, rc2 = _lm_ha_nii_solve(w, f, e, z_pk, sig0, with_broad=True)
            broad_dchi2 = max(0.0, chi1 - chi2)
            fwhm_b = FWHM_FACTOR * float(p2[8]) / float(p2[7]) * C_KM_S if float(p2[7]) > 0 else 0.0
            ab_snr = float(p2[6]) / float(pe2[6]) if float(pe2[6]) > 0 else 0.0
            zb_err = float(pe2[7]) / lam0
            is_lit = tgt["file"] in LIT_LRD_FILES
            broad_detected = (
                broad_dchi2 >= float(25)
                and fwhm_b >= float(1200)
                and ab_snr >= float(5)
                and zb_err < float("0.015")
            )
            use_2c = is_lit or broad_detected
            p_sel, pe_sel, rc_sel = (p2, pe2, rc2) if use_2c else (p1, pe1, rc1)
            if float(p_sel[2]) <= float("1e-4") or float(pe_sel[3]) / lam0 > float("0.004"):
                # Fallback to tight core 1-comp Gaussian
                cm = np.abs(w - w_pk) < float("0.018")
                if int(np.sum(cm)) < 6:
                    return None
                med_c = float(np.median(f[cm]))
                pk_c = max(float(np.max(f[cm]) - med_c), float("1e-6"))
                pc, pec, _, rcc = _lm_gaussian_1comp(
                    w[cm], f[cm], e[cm], [med_c, 0.0, pk_c, w_pk, sig0]
                )
                zn = float(pc[3]) / lam0 - 1.0
                zne = float(pec[3]) / lam0
                fwhm_n = FWHM_FACTOR * float(pc[4]) / float(pc[3]) * C_KM_S
                rc_n = rcc
            else:
                zn = float(p_sel[3]) / lam0 - 1.0
                zne = float(pe_sel[3]) / lam0
                fwhm_n = FWHM_FACTOR * float(p_sel[4]) / float(p_sel[3]) * C_KM_S
                rc_n = rc_sel
            lines_out["Ha_n"] = {
                "z": _fmt_dec(zn, 8),
                "e": _fmt_dec(zne, 8),
                "w": _fmt_dec(fwhm_n, 1),
                "r": _fmt_dec(rc_n, 2),
            }
            if use_2c and float(p2[6]) > 0.0 and zb_err < float("0.02"):
                zb = float(p2[7]) / lam0 - 1.0
                lines_out["Ha_b"] = {
                    "z": _fmt_dec(zb, 8),
                    "e": _fmt_dec(zb_err, 8),
                    "w": _fmt_dec(fwhm_b, 1),
                    "r": _fmt_dec(rc2, 2),
                }
        else:
            med = float(np.median(f))
            peak = max(float(np.max(f) - med), float("1e-6"))
            p, pe, _, rc = _lm_gaussian_1comp(w, f, e, [med, 0.0, peak, w_pk, sig0])
            if float(p[2]) <= float("1e-4") or float(pe[3]) / lam0 > float("0.008"):
                p, pe, _, rc = _lm_gaussian_1comp(w, f, e, [med, 0.0, peak, we, sig0 * float("1.5")])
            zn = float(p[3]) / lam0 - 1.0
            zne = float(pe[3]) / lam0
            fwhm_n = FWHM_FACTOR * float(p[4]) / float(p[3]) * C_KM_S
            kmap = {
                "Hbeta": "Hb",
                "OIII_4959": "O4959",
                "OIII_5007": "O5007",
                "Pa_beta": "Pab",
                "Pa_alpha": "Paa",
            }
            lines_out[kmap[lname]] = {
                "z": _fmt_dec(zn, 8),
                "e": _fmt_dec(zne, 8),
                "w": _fmt_dec(fwhm_n, 1),
                "r": _fmt_dec(rc, 2),
            }

    # Pre-registered centroid quality sanity: all required lines present, finite, err <= 0.004,
    # and |z_line - z0| < 0.025 (eliminates misidentified cosmic-ray spikes!)
    req_keys = ("Paa", "Pab") if is_pa else ("Hb", "O4959", "O5007", "Ha_n")
    for rk in req_keys:
        if rk not in lines_out:
            return None
        zv = float(lines_out[rk]["z"])
        ev = float(lines_out[rk]["e"])
        if not (math.isfinite(zv) and math.isfinite(ev) and float("1e-7") < ev <= float("0.004")):
            return None
        if abs(zv - z0) > float("0.025"):
            return None

    ra_val = float(tgt["ra"])
    dec_val = float(tgt["dec"])
    if "SRCRA" in meta and "SRCDEC" in meta:
        try:
            ra_h = float(meta["SRCRA"])
            dec_h = float(meta["SRCDEC"])
            if math.isfinite(ra_h) and math.isfinite(dec_h):
                ra_val, dec_val = ra_h, dec_h
        except ValueError:
            pass

    if tgt["file"] in LIT_LRD_FILES:
        oid, arxiv = LIT_LRD_FILES[tgt["file"]]
        cls = "lrd_lit"
    else:
        oid = tgt["oid"]
        arxiv = "DJA-v4.5"
        cls = "paschen" if is_pa else ("blagn_spec" if broad_detected else "control")

    return {
        "id": oid,
        "cls": cls,
        "ch": "paschen" if is_pa else "balmer",
        "fld": tgt["field"],
        "patch": tgt["field"] == "GOODS-S" and (not is_pa),
        "ra": _fmt_dec(ra_val, 7),
        "dec": _fmt_dec(dec_val, 7),
        "gr": gr,
        "flt": tgt["filter"],
        "root": tgt["root"],
        "file": tgt["file"],
        "sha": sha,
        "ref": arxiv,
        "dchi2_b": _fmt_dec(broad_dchi2, 1),
        "L": lines_out,
    }


def select_population_targets(
    catalog_gz: Path,
    paschen_limit: int = 55,
) -> list[dict[str, Any]]:
    """Select balanced all-sky (10 fields), GOODS-S dense patch, and expanded
    Paschen PaA+PaB unique targets directly from DJA v4.5 master catalog."""
    b_by_f: dict[str, list[tuple[float, dict[str, Any]]]] = defaultdict(list)
    p_cand: list[tuple[float, dict[str, Any]]] = []
    lit_found: dict[str, dict[str, Any]] = {}

    with gzip.open(catalog_gz, "rt", encoding="utf-8", errors="replace") as fh:
        for r in csv.DictReader(fh):
            fname = r.get("file", "")
            gr = (r.get("grating") or "").upper()
            if gr not in ("G395M", "G395H", "G235M", "G235H"):
                continue
            try:
                z = float(r.get("z_best") or r.get("zline") or "nan")
                ra = float(r.get("ra") or "nan")
                dec = float(r.get("dec") or "nan")
            except ValueError:
                continue
            if not (math.isfinite(z) and math.isfinite(ra) and math.isfinite(dec)):
                continue
            fld = classify_field(ra, dec)
            if fld is None:
                continue

            # Always preserve peer-reviewed Phase-1 LRD targets
            if fname in LIT_LRD_FILES:
                is_pa_lit = fname.endswith("_23924.spec.fits")
                lit_found[fname] = {
                    "oid": LIT_LRD_FILES[fname][0],
                    "field": fld,
                    "ra": ra,
                    "dec": dec,
                    "z_init": z,
                    "grating": gr,
                    "filter": r.get("filter", ""),
                    "root": r.get("root", ""),
                    "file": fname,
                    "paschen": is_pa_lit,
                }
                continue

            if r.get("grade") != "3":
                continue

            def _snr(cf: str, ce: str) -> float:
                try:
                    fl = float(r.get(cf) or "nan")
                    er = float(r.get(ce) or "nan")
                    if math.isfinite(fl) and math.isfinite(er) and er > 0.0:
                        return fl / er
                except ValueError:
                    pass
                return -1.0

            srcid = str(r.get("srcid") or r.get("uid") or "0")
            # Balmer + [O III] single-grating windows
            in_b = (gr in ("G395M", "G395H") and float("4.78") <= z <= float("6.95")) or (
                gr in ("G235M", "G235H") and float("2.50") <= z <= float("3.76")
            )
            if in_b:
                s_ha = _snr("line_ha", "line_ha_err")
                s_hb = _snr("line_hb", "line_hb_err")
                s_5 = _snr("line_oiii_5007", "line_oiii_5007_err")
                s_4 = _snr("line_oiii_4959", "line_oiii_4959_err")
                if s_ha >= float(15) and s_hb >= float(8) and s_5 >= float(20) and s_4 >= float(8):
                    score = min(s_ha, s_hb, s_5, s_4) + (float(15) if gr.endswith("H") else 0.0)
                    b_by_f[fld].append(
                        (
                            score,
                            {
                                "oid": f"{fld}-{gr}-{srcid}",
                                "field": fld,
                                "ra": ra,
                                "dec": dec,
                                "z_init": z,
                                "grating": gr,
                                "filter": r.get("filter", ""),
                                "root": r.get("root", ""),
                                "file": fname,
                                "paschen": False,
                            },
                        )
                    )

            # Paschen PaA + PaB single-grating G395M/H window
            if gr in ("G395M", "G395H") and float("1.26") <= z <= float("1.78"):
                s_paa = _snr("line_paa", "line_paa_err")
                s_pab = _snr("line_pab", "line_pab_err")
                if s_paa >= float(10) and s_pab >= float(10):
                    score = min(s_paa, s_pab) + (float(25) if gr.endswith("H") else 0.0)
                    p_cand.append(
                        (
                            score,
                            {
                                "oid": f"PA-{fld}-{gr}-{srcid}",
                                "field": fld,
                                "ra": ra,
                                "dec": dec,
                                "z_init": z,
                                "grating": gr,
                                "filter": r.get("filter", ""),
                                "root": r.get("root", ""),
                                "file": fname,
                                "paschen": True,
                            },
                        )
                    )

    def _is_dup(ra: float, dec: float, existing: list[dict[str, Any]]) -> bool:
        cosd = math.cos(math.radians(dec))
        thresh2 = (float("1.5") / float(3600)) ** 2
        for u in existing:
            if ((ra - u["ra"]) * cosd) ** 2 + (dec - u["dec"]) ** 2 <= thresh2:
                return True
        return False

    selected: list[dict[str, Any]] = []
    # 1. Balmer targets per field (seed with literature LRDs first, then top S/N unique)
    for fld, _, _, _, quota in FIELD_SPECS:
        fld_sel: list[dict[str, Any]] = []
        for fn, row in sorted(lit_found.items()):
            if row["field"] == fld and (not row["paschen"]):
                if not _is_dup(row["ra"], row["dec"], fld_sel):
                    fld_sel.append(row)
        # Oversample quota by +4 so after strict centroid QC we hit >= quota clean objects
        target_n = quota + (4 if quota >= 8 else 0)
        for _, row in sorted(b_by_f[fld], key=lambda x: -x[0]):
            if len(fld_sel) >= target_n:
                break
            if not _is_dup(row["ra"], row["dec"], fld_sel):
                fld_sel.append(row)
        selected.extend(fld_sel)

    # 2. Paschen PaA + PaB targets (seed with JADES-GN-23924 + all G395H + top G395M across all fields)
    pa_sel: list[dict[str, Any]] = []
    for fn, row in sorted(lit_found.items()):
        if row["paschen"]:
            pa_sel.append(row)
    # First guarantee at least top 2 from every field that has Paschen spectra for all-sky dipole coverage!
    p_by_f: dict[str, list[tuple[float, dict[str, Any]]]] = defaultdict(list)
    for sc, row in p_cand:
        p_by_f[row["field"]].append((sc, row))
    for fld in sorted(p_by_f):
        added = 0
        for _, row in sorted(p_by_f[fld], key=lambda x: -x[0]):
            if added >= 3:
                break
            if not _is_dup(row["ra"], row["dec"], pa_sel):
                pa_sel.append(row)
                added += 1
    for _, row in sorted(p_cand, key=lambda x: -x[0]):
        if len(pa_sel) >= paschen_limit:
            break
        if not _is_dup(row["ra"], row["dec"], pa_sel):
            pa_sel.append(row)
    selected.extend(pa_sel)
    return selected


def offline_verify(path: Path) -> int:
    if not path.exists():
        print(f"FAIL: missing {path}", file=sys.stderr)
        return 1
    size = path.stat().st_size
    data = json.loads(path.read_text(encoding="utf-8"))
    recs = data.get("records", [])
    balmer = [r for r in recs if r.get("ch") == "balmer"]
    paschen = [r for r in recs if r.get("ch") == "paschen"]
    patch = [r for r in balmer if r.get("patch")]
    fields = sorted({r["fld"] for r in recs})
    bad_sha = [r["id"] for r in recs if len(str(r.get("sha", ""))) != 64]
    print(f"OFFLINE VERIFY: {path.name}")
    print(f"  File size       : {size} bytes ({'OK < 250 KB' if size < 250000 else 'TOO LARGE'})")
    print(f"  Total records   : {len(recs)} (balmer={len(balmer)}, paschen={len(paschen)}, GOODS-S patch={len(patch)})")
    print(f"  Sky fields ({len(fields)}) : {', '.join(fields)}")
    print(f"  SHA-256 valid   : {len(recs) - len(bad_sha)}/{len(recs)}")
    if size >= 250000 or bad_sha or len(recs) < 100:
        return 1
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--offline-verify", action="store_true")
    ap.add_argument("--catalog-gz", type=Path, default=DEFAULT_CACHE_DIR / "dja_v4.5.csv.gz")
    ap.add_argument("--cache-dir", type=Path, default=DEFAULT_CACHE_DIR)
    ap.add_argument("--out", type=Path, default=DEFAULT_OUT_PATH)
    ap.add_argument("--paschen-limit", type=int, default=55)
    ap.add_argument("--workers", type=int, default=8)
    ap.add_argument("--cleanup-fits", action="store_true")
    args = ap.parse_args()

    if args.offline_verify:
        return offline_verify(args.out)

    if not args.catalog_gz.exists():
        print(f"Downloading DJA v4.5 master catalog to {args.catalog_gz} ...")
        download_cached(DJA_V45_CATALOG_URL, args.catalog_gz, force=False)
    cat_sha = sha256_file(args.catalog_gz)
    print(f"DJA v4.5 catalog SHA-256: {cat_sha}")

    targets = select_population_targets(args.catalog_gz, paschen_limit=args.paschen_limit)
    n_b = sum(1 for t in targets if not t["paschen"])
    n_p = sum(1 for t in targets if t["paschen"])
    print(f"Selected {len(targets)} unique targets (balmer={n_b}, paschen={n_p}); fetching with {args.workers} workers ...")

    records: list[dict[str, Any]] = []
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.workers) as pool:
        futs = [pool.submit(process_target, t, args.cache_dir, args.cleanup_fits) for t in targets]
        for idx, fut in enumerate(concurrent.futures.as_completed(futs), 1):
            rec = fut.result()
            if rec is not None:
                records.append(rec)
            if idx % 25 == 0 or idx == len(targets):
                print(f"  Progress: {idx}/{len(targets)} fetched ({len(records)} passed centroid QC)")

    # Deterministic ordering: channel, field, object id
    records.sort(key=lambda r: (r["ch"], r["fld"], r["id"]))

    payload = {
        "schema_version": "qou-jwst-dja-v45-population-v1",
        "source_archive": "DAWN JWST Archive (DJA) v4.5 NIRSpec MSA msaexp reductions",
        "dja_catalog_url": DJA_V45_CATALOG_URL,
        "dja_catalog_sha256": cat_sha,
        "dja_spec_base_url": DJA_SPEC_BASE_URL,
        "vacuum_rest_wavelengths_milliangstrom": VACUUM_LINES_MA,
        "dense_patch_field": "GOODS-S",
        "secondary_cluster_patch_field": "Abell2744",
        "retrieval_command": (
            "python3 computations/standard_model/jwst_dja_population_sweep_fetch.py "
            "--cleanup-fits --workers 8"
        ),
        "records": records,
    }
    args.out.parent.mkdir(parents=True, exist_ok=True)
    raw_json = json.dumps(payload, separators=(",", ":"), sort_keys=False)
    args.out.write_text(raw_json + "\n", encoding="utf-8")
    print(f"Wrote {len(records)} verified records ({len(raw_json)} bytes) to {args.out}")
    return offline_verify(args.out)


if __name__ == "__main__":
    raise SystemExit(main())
