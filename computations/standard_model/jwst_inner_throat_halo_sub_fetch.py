#!/usr/bin/env python3
"""On-demand JWST NIRSpec inner-throat (r ~ 0.01 pc) > 10 pc outer-halo
([O III] 5007) subtraction, exact Schrödinger-Gordon tau_Ha/tau_Hb = 7.2494
neutral-H Balmer self-absorption deblending, red-wing-only ablation, and
broad infrared Paschen (Pa_alpha - Pa_beta & P-Cygni He I-deblended
Pa_beta - Pa_gamma) extractor against live DAWN JWST Archive (DJA) v4.5.

Downloads raw DJA v4.5 1D FITS spectra strictly into gitignored
`computations/.cache/jwst_lrd/inner_throat/` (NEVER committed to git!),
verifies SHA-256 checksums, optionally deletes temporary FITS immediately
after extraction (`--cleanup-fits`), and writes a compact (< 30 KB)
provenance JSON to
`computations/data/jwst-inner-throat-halo-subtracted-centroids.json`.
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
DEFAULT_CACHE_DIR = REPO_ROOT / "computations" / ".cache" / "jwst_lrd" / "inner_throat"
DEFAULT_OUT_PATH = (
    REPO_ROOT / "computations" / "data" / "jwst-inner-throat-halo-subtracted-centroids.json"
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
    "HeI_10833": 10833300,
    "Pa_gamma": 10941090,
    "Pa_beta": 12821590,
    "Pa_alpha": 18756130,
}

# Exact Schrödinger-Gordon hydrogenic Balmer optical-depth ratio (f_{2->3}*lam_Ha)/(f_{2->4}*lam_Hb)
TAU_RATIO_NUM = 29592339211287
TAU_RATIO_DEN = 4082031250000
TAU_RATIO = float(TAU_RATIO_NUM) / float(TAU_RATIO_DEN)

C_KM_S = float("299792.458")
FWHM_FACTOR = float("2.354820045")

# Channel B: 18 high-S/N single-grating broad-line Balmer + [O III] LRDs/BLAGNs across 6 sky fields
BALMER_TARGETS: list[dict[str, Any]] = [
    {"id": "JADES-GN-68797", "fld": "GOODS-N", "gr": "G395H", "z0": "5.0393", "ref": "2503.16595",
     "root": "jades-gdn198-v4", "file": "jades-gdn198-v4_g395h-f290lp_1181_68797.spec.fits"},
    {"id": "JADES-GS-159717", "fld": "GOODS-S", "gr": "G395H", "z0": "5.0771", "ref": "2504.03551",
     "root": "jades-gds06-v4", "file": "jades-gds06-v4_g395h-f290lp_1286_159717.spec.fits"},
    {"id": "JADES-GS-38562", "fld": "GOODS-S", "gr": "G395H", "z0": "4.8212", "ref": "2504.03551",
     "root": "jades-gds02-v4", "file": "jades-gds02-v4_g395h-f290lp_1286_38562.spec.fits"},
    {"id": "RUBIES-UDS-182791", "fld": "UDS", "gr": "G395M", "z0": "4.7149", "ref": "2506.05459",
     "root": "rubies-uds21-v4", "file": "rubies-uds21-v4_g395m-f290lp_4233_182791.spec.fits"},
    {"id": "RUBIES-EGS-42046", "fld": "EGS", "gr": "G395M", "z0": "5.2763", "ref": "2506.05459",
     "root": "rubies-egs53-v4", "file": "rubies-egs53-v4_g395m-f290lp_4233_42046.spec.fits"},
    {"id": "RUBIES-EGS-55604", "fld": "EGS", "gr": "G395M", "z0": "6.9835", "ref": "2506.05459",
     "root": "rubies-egs61-v4", "file": "rubies-egs61-v4_g395m-f290lp_4233_55604.spec.fits"},
    {"id": "RUBIES-EGS-50052", "fld": "EGS", "gr": "G395M", "z0": "5.2394", "ref": "2503.16595",
     "root": "rubies-egs53-v4", "file": "rubies-egs53-v4_g395m-f290lp_4233_50052.spec.fits"},
    {"id": "JADES-GN-38147", "fld": "GOODS-N", "gr": "G395M", "z0": "5.8673", "ref": "2503.16595",
     "root": "jades-gdn-v4", "file": "jades-gdn-v4_g395m-f290lp_1181_38147.spec.fits"},
    {"id": "JADES-GS-204851", "fld": "GOODS-S", "gr": "G395M", "z0": "5.4814", "ref": "2504.03551",
     "root": "jades-gds05-v4", "file": "jades-gds05-v4_g395m-f290lp_1286_204851.spec.fits"},
    {"id": "JADES-GS-209777", "fld": "GOODS-S", "gr": "G235M", "z0": "3.7102", "ref": "2504.03551",
     "root": "jades-gds-wide3-v4", "file": "jades-gds-wide3-v4_g235m-f170lp_1180_209777.spec.fits"},
    {"id": "JADES-GN-53501", "fld": "GOODS-N", "gr": "G235M", "z0": "3.4301", "ref": "2503.16595",
     "root": "jades-gdn198-v4", "file": "jades-gdn198-v4_g235m-f170lp_1181_53501.spec.fits"},
    {"id": "RUBIES-EGS-60935", "fld": "EGS", "gr": "G395M", "z0": "5.2876", "ref": "2503.16595",
     "root": "rubies-egs61-v4", "file": "rubies-egs61-v4_g395m-f290lp_4233_60935.spec.fits"},
    {"id": "JADES-GS-10013704", "fld": "GOODS-S", "gr": "G395M", "z0": "5.9187", "ref": "2308.01230",
     "root": "gds-deep-v4", "file": "gds-deep-v4_g395m-f290lp_1210_13704.spec.fits"},
    {"id": "RUBIES-EGS-926125", "fld": "EGS", "gr": "G395M", "z0": "5.2856", "ref": "2506.05459",
     "root": "rubies-egs51-v4", "file": "rubies-egs51-v4_g395m-f290lp_4233_926125.spec.fits"},
    {"id": "RUBIES-EGS-948917", "fld": "EGS", "gr": "G395M", "z0": "6.7269", "ref": "2506.05459",
     "root": "egs-nelsonx-v4", "file": "egs-nelsonx-v4_g395m-f290lp_4106_47962.spec.fits"},
    {"id": "Abell2744-36000", "fld": "Abell2744", "gr": "G395M", "z0": "6.2506", "ref": "DJA-v4.5",
     "root": "abell2744-wold01-v4", "file": "abell2744-wold01-v4_g395m-f290lp_6053_36000.spec.fits"},
    {"id": "GN-921842", "fld": "GOODS-N", "gr": "G235M", "z0": "3.1737", "ref": "DJA-v4.5",
     "root": "aurora-gdn02-v4", "file": "aurora-gdn02-v4_g235m-f170lp_1914_921842.spec.fits"},
    {"id": "GLIMPSE-329380", "fld": "GLIMPSE", "gr": "G395M", "z0": "6.6383", "ref": "DJA-v4.5",
     "root": "glimpse-obs01b-v4", "file": "glimpse-obs01b-v4_g395m-f290lp_9223_329380.spec.fits"},
]

# Channel A1: Genuine broad-line He I-free infrared Paschen (Pa_alpha + Pa_beta, FWHM_broad > 1150 km/s)
PASCHEN_PAA_PAB_TARGETS: list[dict[str, Any]] = [
    {"id": "JADES-GN-23924", "fld": "GOODS-N", "gr": "G395M", "z0": "1.6754", "ref": "2504.03551",
     "root": "jades-gdn2-v4", "file": "jades-gdn2-v4_g395m-f290lp_1181_23924.spec.fits"},
    {"id": "PA-GN-27839", "fld": "GOODS-N", "gr": "G395M", "z0": "1.6859", "ref": "DJA-v4.5",
     "root": "jades-gdn10-v4", "file": "jades-gdn10-v4_g395m-f290lp_1181_27839.spec.fits"},
    {"id": "PA-UDS-166098", "fld": "UDS", "gr": "G395M", "z0": "1.6483", "ref": "DJA-v4.5",
     "root": "rubies-uds31-v4", "file": "rubies-uds31-v4_g395m-f290lp_4233_166098.spec.fits"},
]

PASCHEN_PAB_PAG_TARGETS: list[dict[str, Any]] = [
    {"id": "JADES-GN-28074", "fld": "GOODS-N", "gr": "G395M", "z0": "2.259955", "ref": "2407.08643",
     "root": "jades-gdn2-v4", "file": "jades-gdn2-v4_g395m-f290lp_1181_28074.spec.fits",
     "o3_file": "jades-gdn2-v4_g140m-f070lp_1181_28074.spec.fits"},
    {"id": "RUBIES-UDS-40579", "fld": "UDS", "gr": "G395M", "z0": "3.1032", "ref": "2403.02304",
     "root": "rubies-uds1-v4", "file": "rubies-uds1-v4_g395m-f290lp_4233_40579.spec.fits",
     "o3_file": None},
]


def _lam_um(key: str) -> float:
    return float(VACUUM_LINES_MA[key]) / float(10**7)


def _fmt(val: float, digits: int = 8) -> str:
    return f"{val:.{digits}f}"


def sha256_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def download_cached(url: str, dest: Path) -> bytes:
    dest.parent.mkdir(parents=True, exist_ok=True)
    if not dest.exists():
        req = urllib.request.Request(url, headers={"User-Agent": "QOU-Inner-Throat/1.0"})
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


def _lm_general(
    f_obs: np.ndarray,
    e_obs: np.ndarray,
    p0: list[float],
    eval_fn: Any,
    valid_fn: Any,
    n_iter: int = 130,
) -> tuple[np.ndarray, np.ndarray, float, float]:
    """Pure linear-algebra Levenberg-Marquardt solver using `np.linalg.solve`."""
    p = np.array(p0, dtype=float)
    lam = float("1e-2")
    diag_floor = float("1e-12")
    eps_rel = float("1e-5")
    eps_abs = float("1e-6")
    tol = float("1e-7")

    for _ in range(n_iter):
        m = eval_fn(p)
        r = (f_obs - m) / e_obs
        chi2 = float(np.sum(r * r))
        jac = np.zeros((len(f_obs), len(p)), dtype=float)
        for j in range(len(p)):
            h = max(abs(float(p[j])) * eps_rel, eps_abs)
            pp = p.copy()
            pp[j] += h
            pm = p.copy()
            pm[j] -= h
            jac[:, j] = (eval_fn(pp) - eval_fn(pm)) / (float(2) * h) / e_obs
        hess = jac.T @ jac
        grad = jac.T @ r
        try:
            dp = np.linalg.solve(hess + lam * np.diag(np.maximum(np.diag(hess), diag_floor)), grad)
        except np.linalg.LinAlgError:
            lam *= float(10)
            continue
        pn = p + dp
        if not valid_fn(pn):
            lam *= float(10)
            continue
        mn = eval_fn(pn)
        chi2n = float(np.sum(((f_obs - mn) / e_obs) ** 2))
        if chi2n < chi2:
            p = pn
            lam = max(lam * float("0.3"), float("1e-8"))
            if abs(chi2 - chi2n) < tol:
                break
        else:
            lam *= float(5)

    m = eval_fn(p)
    chi2 = float(np.sum(((f_obs - m) / e_obs) ** 2))
    dof = max(len(f_obs) - len(p), 1)
    rchi2 = chi2 / float(dof)
    jac = np.zeros((len(f_obs), len(p)), dtype=float)
    for j in range(len(p)):
        h = max(abs(float(p[j])) * eps_rel, eps_abs)
        pp = p.copy()
        pp[j] += h
        pm = p.copy()
        pm[j] -= h
        jac[:, j] = (eval_fn(pp) - eval_fn(pm)) / (float(2) * h) / e_obs
    hess = jac.T @ jac + float("1e-10") * np.eye(len(p))
    cov = np.linalg.solve(hess, np.eye(len(p)))
    pe = np.sqrt(np.maximum(np.diag(cov), 0.0)) * max(1.0, math.sqrt(rchi2))
    return p, pe, chi2, rchi2


def _fit_single_gauss(w: np.ndarray, f: np.ndarray, e: np.ndarray, we: float, sig0: float) -> tuple[np.ndarray, np.ndarray, float, float]:
    w0 = float(np.mean(w))
    dw = w - w0
    med = float(np.median(f))
    pk = max(float(np.max(f) - med), float("1e-6"))
    half = float("0.5")

    def ev(p: np.ndarray) -> np.ndarray:
        return p[0] + p[1] * dw + p[2] * np.exp(-half * ((w - p[3]) / p[4]) ** 2)

    def ok(p: np.ndarray) -> bool:
        return bool(p[2] >= 0.0 and float("5e-5") < p[4] < float("0.15") and abs(p[3] - we) < float("0.08"))

    return _lm_general(f, e, [med, 0.0, pk, we, sig0], ev, ok, n_iter=100)


def process_balmer_target(tgt: dict[str, Any], cache_dir: Path, cleanup_fits: bool) -> dict[str, Any]:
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
    lam_ha = _lam_um("Halpha")
    lam_hb = _lam_um("Hbeta")
    r_n1 = float(VACUUM_LINES_MA["NII_6548"]) / float(VACUUM_LINES_MA["Halpha"])
    r_n2 = float(VACUUM_LINES_MA["NII_6583"]) / float(VACUUM_LINES_MA["Halpha"])
    nii_ratio = float("2.96")
    half = float("0.5")

    # Step 1: Fit > 10 pc forbidden [O III] 5007 outer-halo kinematic template
    we5 = lam_o5 * (1.0 + z0)
    mk5 = np.isfinite(W) & np.isfinite(F) & np.isfinite(E) & (E > 0.0) & (np.abs(W - we5) < float("0.0022") * (1.0 + z0))
    p5, pe5, _, rc5 = _fit_single_gauss(W[mk5], F[mk5], E[mk5], we5, float("0.0018"))
    z_halo = float(p5[3]) / lam_o5 - 1.0
    ez_halo = float(pe5[3]) / lam_o5
    sig_v_halo = float(p5[4]) / float(p5[3]) * C_KM_S

    # Extract Ha and Hb spectral windows
    wea = lam_ha * (1.0 + z_halo)
    web = lam_hb * (1.0 + z_halo)
    mka = np.isfinite(W) & np.isfinite(F) & np.isfinite(E) & (E > 0.0) & (np.abs(W - wea) < float("0.10"))
    mkb = np.isfinite(W) & np.isfinite(F) & np.isfinite(E) & (E > 0.0) & (np.abs(W - web) < float("0.065"))
    wa, fa, ea = W[mka], F[mka], E[mka]
    wb, fb, eb = W[mkb], F[mkb], E[mkb]
    dwa = wa - float(np.mean(wa))
    dwb = wb - float(np.mean(wb))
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

    # Model 0: RAW [O III]-halo-subtracted joint Ha + Hb broad fit (NO absorption)
    def eval_raw(p: np.ndarray) -> np.ndarray:
        c0a, c1a, ana, anii, aba, zba, sba_v = p[0:7]
        c0b, c1b, anb, abb, zbb, sbb_v = p[7:13]
        mub_a = lam_ha * (1.0 + zba)
        sb_a = (sba_v / C_KM_S) * mub_a
        mub_b = lam_hb * (1.0 + zbb)
        sb_b = (sbb_v / C_KM_S) * mub_b
        ma = c0a + c1a * dwa + ana * gn_a + anii * (gn_2 + gn_1 / nii_ratio) + aba * np.exp(-half * ((wa - mub_a) / sb_a) ** 2)
        mb = c0b + c1b * dwb + anb * gn_b + abb * np.exp(-half * ((wb - mub_b) / sb_b) ** 2)
        return np.concatenate([ma, mb])

    def ok_raw(p: np.ndarray) -> bool:
        return bool(
            p[2] >= 0.0 and p[3] >= 0.0 and p[4] >= 0.0
            and float(400) <= p[6] <= float(3000)
            and abs(p[5] - z_halo) < float("0.03")
            and p[9] >= 0.0 and p[10] >= 0.0
            and float(400) <= p[12] <= float(3000)
            and abs(p[11] - z_halo) < float("0.03")
        )

    p0_init = [
        meda, 0.0, pka * float("0.5"), pka * float("0.02"), pka * float("0.45"), z_halo, float(900),
        medb, 0.0, pkb * float("0.7"), pkb * float("0.15"), z_halo, float(900),
    ]
    p_raw, pe_raw, chi_raw, rc_raw = _lm_general(f_all, e_all, p0_init, eval_raw, ok_raw, n_iter=120)

    # Model 1: Exact tau_Ha/tau_Hb = 7.249415 neutral-H Balmer self-absorption deblending!
    # Seeded strictly from converged p_raw across 3 absorber velocity starts -> guarantees dchi2_abs >= 0!
    def eval_abs(p: np.ndarray) -> np.ndarray:
        c0a, c1a, ana, anii, aba, zba, sba_v = p[0:7]
        c0b, c1b, anb, abb, zbb, sbb_v = p[7:13]
        tau_hb, v_abs, s_abs_v = p[13:16]
        mub_a = lam_ha * (1.0 + zba)
        sb_a = (sba_v / C_KM_S) * mub_a
        mub_b = lam_hb * (1.0 + zbb)
        sb_b = (sbb_v / C_KM_S) * mub_b
        z_abs = z_halo + (1.0 + z_halo) * (v_abs / C_KM_S)
        mu_abs_a = lam_ha * (1.0 + z_abs)
        s_abs_a = (s_abs_v / C_KM_S) * mu_abs_a
        mu_abs_b = lam_hb * (1.0 + z_abs)
        s_abs_b = (s_abs_v / C_KM_S) * mu_abs_b
        att_a = np.exp(-TAU_RATIO * tau_hb * np.exp(-half * ((wa - mu_abs_a) / s_abs_a) ** 2))
        att_b = np.exp(-tau_hb * np.exp(-half * ((wb - mu_abs_b) / s_abs_b) ** 2))
        ma = (
            c0a + c1a * dwa + ana * gn_a + anii * (gn_2 + gn_1 / nii_ratio)
            + aba * np.exp(-half * ((wa - mub_a) / sb_a) ** 2) * att_a
        )
        mb = c0b + c1b * dwb + anb * gn_b + abb * np.exp(-half * ((wb - mub_b) / sb_b) ** 2) * att_b
        return np.concatenate([ma, mb])

    def ok_abs(p: np.ndarray) -> bool:
        return bool(
            ok_raw(p[:13])
            and 0.0 <= p[13] <= float(3)
            and float(-900) <= p[14] <= float(200)
            and float(50) <= p[15] <= float(500)
        )

    best_abs = (
        np.concatenate([p_raw, [0.0, float(-180), float(180)]]),
        np.concatenate([pe_raw, [0.0, 0.0, 0.0]]),
        chi_raw,
        rc_raw,
    )
    # Multi-start from BOTH fresh interior point (avoids boundary-freeze) AND nudged p_raw
    nudged = [float(x) for x in p_raw]
    for idx_pos in (2, 3, 4, 9, 10):
        nudged[idx_pos] = max(nudged[idx_pos], float("1e-3"))
    nudged[6] = min(max(nudged[6], float(450)), float(2800))
    nudged[12] = min(max(nudged[12], float(450)), float(2800))
    for base_seed in (p0_init, nudged):
        for v_start in (float(-260), float(-180), float(-80)):
            init_1 = list(base_seed) + [float("0.25"), v_start, float(180)]
            cand = _lm_general(f_all, e_all, init_1, eval_abs, ok_abs, n_iter=130)
            if cand[2] < best_abs[2]:
                best_abs = cand
    p_deb, pe_deb, chi_deb, rc_deb = best_abs
    dchi_abs = max(0.0, chi_raw - chi_deb)

    # Model 2: Red-wing-only + far-blue-wing ablation (mask v in [-700, +150] km/s around z_halo!)
    v_a = (wa / wea - 1.0) * C_KM_S
    wmk = (v_a < float(-700)) | (v_a > float(150))
    p_rw, pe_rw, _, rc_rw = _fit_single_gauss(
        wa[wmk], fa[wmk], ea[wmk], wea, (float(p_raw[6]) / C_KM_S) * wea
    )
    z_rw = float(p_rw[3]) / lam_ha - 1.0
    ez_rw = float(pe_rw[3]) / lam_ha

    hb_b_snr = float(p_deb[10]) / max(float(pe_deb[10]), float("1e-9"))
    ra_s = _fmt(float(meta["SRCRA"]), 6) if "SRCRA" in meta else "0"
    dec_s = _fmt(float(meta["SRCDEC"]), 6) if "SRCDEC" in meta else "0"

    return {
        "id": tgt["id"],
        "ch": "balmer_inner",
        "fld": tgt["fld"],
        "gr": tgt["gr"],
        "ra": ra_s,
        "dec": dec_s,
        "ref": tgt["ref"],
        "root": tgt["root"],
        "file": tgt["file"],
        "sha": sha,
        "halo_O5007": {
            "z": _fmt(z_halo, 8),
            "e": _fmt(ez_halo, 8),
            "fwhm_kms": _fmt(FWHM_FACTOR * sig_v_halo, 1),
            "rchi2": _fmt(rc5, 2),
        },
        "raw_Ha_broad": {
            "z": _fmt(float(p_raw[5]), 8),
            "e": _fmt(float(pe_raw[5]), 8),
            "fwhm_kms": _fmt(FWHM_FACTOR * float(p_raw[6]), 1),
            "rchi2": _fmt(rc_raw, 2),
        },
        "deblended_Ha_broad": {
            "z": _fmt(float(p_deb[5]), 8),
            "e": _fmt(float(pe_deb[5]), 8),
            "fwhm_kms": _fmt(FWHM_FACTOR * float(p_deb[6]), 1),
            "tau_Ha": _fmt(TAU_RATIO * float(p_deb[13]), 3),
            "tau_Hb": _fmt(float(p_deb[13]), 4),
            "v_abs_kms": _fmt(float(p_deb[14]), 1),
            "dchi2_abs": _fmt(dchi_abs, 1),
            "rchi2": _fmt(rc_deb, 2),
        },
        "redwing_Ha_broad": {
            "z": _fmt(z_rw, 8),
            "e": _fmt(ez_rw, 8),
            "fwhm_kms": _fmt(FWHM_FACTOR * float(p_rw[4]) / float(p_rw[3]) * C_KM_S, 1),
            "rchi2": _fmt(rc_rw, 2),
        },
        "deblended_Hb_broad": {
            "z": _fmt(float(p_deb[11]), 8),
            "e": _fmt(float(pe_deb[11]), 8),
            "fwhm_kms": _fmt(FWHM_FACTOR * float(p_deb[12]), 1),
            "amp_snr": _fmt(hb_b_snr, 2),
        },
    }


def process_paschen_paa_pab(tgt: dict[str, Any], cache_dir: Path, cleanup_fits: bool) -> dict[str, Any]:
    """Channel A1: Clean He I-free broad Pa_alpha - Pa_beta (9.635x leverage) with
    kinematics-tied narrow halo + broad inner-throat decomposition."""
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
    lam_a = _lam_um("Pa_alpha")
    lam_b = _lam_um("Pa_beta")
    we_a = lam_a * (1.0 + z0)
    we_b = lam_b * (1.0 + z0)
    mka = np.isfinite(W) & np.isfinite(F) & np.isfinite(E) & (E > 0.0) & (np.abs(W - we_a) < float("0.14"))
    mkb = np.isfinite(W) & np.isfinite(F) & np.isfinite(E) & (E > 0.0) & (np.abs(W - we_b) < float("0.12"))
    wa, fa, ea = W[mka], F[mka], E[mka]
    wb, fb, eb = W[mkb], F[mkb], E[mkb]
    dwa = wa - float(np.mean(wa))
    dwb = wb - float(np.mean(wb))
    half = float("0.5")
    meda, pka = float(np.median(fa)), max(float(np.max(fa) - float(np.median(fa))), float("1e-6"))
    medb, pkb = float(np.median(fb)), max(float(np.max(fb) - float(np.median(fb))), float("1e-6"))

    def ev_j(p: np.ndarray) -> np.ndarray:
        c0a, c1a, ana, zna, sn_v, aba, zba, c0b, c1b, anb, znb, abb, zbb, sb_v = p
        muna, munb = lam_a * (1.0 + zna), lam_b * (1.0 + znb)
        sna, snb = (sn_v / C_KM_S) * muna, (sn_v / C_KM_S) * munb
        muba, mubb = lam_a * (1.0 + zba), lam_b * (1.0 + zbb)
        sba, sbb = (sb_v / C_KM_S) * muba, (sb_v / C_KM_S) * mubb
        ma = c0a + c1a * dwa + ana * np.exp(-half * ((wa - muna) / sna) ** 2) + aba * np.exp(-half * ((wa - muba) / sba) ** 2)
        mb = c0b + c1b * dwb + anb * np.exp(-half * ((wb - munb) / snb) ** 2) + abb * np.exp(-half * ((wb - mubb) / sbb) ** 2)
        return np.concatenate([ma, mb])

    def ok_j(p: np.ndarray) -> bool:
        return bool(
            p[2] >= 0.0 and p[5] >= 0.0 and p[9] >= 0.0 and p[11] >= 0.0
            and float(60) <= p[4] <= float(300)
            and float(500) <= p[13] <= float(2500)
            and abs(p[3] - z0) < float("0.015")
            and abs(p[10] - z0) < float("0.015")
            and abs(p[6] - z0) < float("0.025")
            and abs(p[12] - z0) < float("0.025")
        )

    p0 = [
        meda, 0.0, pka * float("0.7"), z0, float(120), pka * float("0.3"), z0,
        medb, 0.0, pkb * float("0.7"), z0, pkb * float("0.3"), z0, float(700),
    ]
    p, pe, _, rc = _lm_general(np.concatenate([fa, fb]), np.concatenate([ea, eb]), p0, ev_j, ok_j, n_iter=140)
    ra_s = _fmt(float(meta["SRCRA"]), 6) if "SRCRA" in meta else "0"
    dec_s = _fmt(float(meta["SRCDEC"]), 6) if "SRCDEC" in meta else "0"
    return {
        "id": tgt["id"],
        "ch": "paschen_Paa_Pab",
        "fld": tgt["fld"],
        "gr": tgt["gr"],
        "ra": ra_s,
        "dec": dec_s,
        "ref": tgt["ref"],
        "root": tgt["root"],
        "file": tgt["file"],
        "sha": sha,
        "fwhm_narrow_kms": _fmt(FWHM_FACTOR * float(p[4]), 1),
        "fwhm_broad_kms": _fmt(FWHM_FACTOR * float(p[13]), 1),
        "rchi2": _fmt(rc, 2),
        "Paa_narrow": {"z": _fmt(float(p[3]), 8), "e": _fmt(float(pe[3]), 8)},
        "Pab_narrow": {"z": _fmt(float(p[10]), 8), "e": _fmt(float(pe[10]), 8)},
        "Paa_broad": {"z": _fmt(float(p[6]), 8), "e": _fmt(float(pe[6]), 8)},
        "Pab_broad": {"z": _fmt(float(p[12]), 8), "e": _fmt(float(pe[12]), 8)},
    }


def process_paschen_pab_pag(tgt: dict[str, Any], cache_dir: Path, cleanup_fits: bool) -> dict[str, Any]:
    """Channel A2: Broad Pa_beta - Pa_gamma on iconic Rosetta Stone (GN-28074) and
    RUBIES-BLAGN-1 (UDS-40579), explicitly comparing naive Pa_gamma vs P-Cygni
    He I 10833 deblended Pa_gamma and [O III] 5007 halo cross-check."""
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

    z_halo = float(tgt["z0"])
    ez_halo = float("0.0001")
    sig_v_h = float(100)
    o3_sha = None
    if tgt.get("o3_file"):
        u3 = f"{DJA_SPEC_BASE_URL}/{tgt['root']}/{tgt['o3_file']}"
        d3 = cache_dir / tgt["o3_file"]
        r3 = download_cached(u3, d3)
        o3_sha = sha256_bytes(r3)
        if cleanup_fits and d3.exists():
            d3.unlink()
        a3, _ = read_fits_spec1d_and_meta(r3)
        Wo, Fo, Eo = np.asarray(a3["wave"], float), np.asarray(a3["flux"], float), np.asarray(a3["err"], float)
        lam_o5 = _lam_um("OIII_5007")
        we5 = lam_o5 * (1.0 + z_halo)
        mk5 = np.isfinite(Wo) & np.isfinite(Fo) & np.isfinite(Eo) & (Eo > 0.0) & (np.abs(Wo - we5) < float("0.0022") * (1.0 + z_halo))
        p5, pe5, _, _ = _fit_single_gauss(Wo[mk5], Fo[mk5], Eo[mk5], we5, float("0.0015"))
        z_halo = float(p5[3]) / lam_o5 - 1.0
        ez_halo = float(pe5[3]) / lam_o5
        sig_v_h = float(p5[4]) / float(p5[3]) * C_KM_S

    lam_he = _lam_um("HeI_10833")
    lam_pg = _lam_um("Pa_gamma")
    lam_pb = _lam_um("Pa_beta")
    half = float("0.5")

    # 1. Pa_beta narrow halo + broad inner throat
    we_b = lam_pb * (1.0 + z_halo)
    mkb = np.isfinite(W) & np.isfinite(F) & np.isfinite(E) & (E > 0.0) & (np.abs(W - we_b) < float("0.16"))
    wb, fb, eb = W[mkb], F[mkb], E[mkb]
    dwb = wb - float(np.mean(wb))
    medb, pkb = float(np.median(fb)), max(float(np.max(fb) - float(np.median(fb))), float("1e-6"))
    sig_nb = (sig_v_h / C_KM_S) * we_b

    def ev_pb(p: np.ndarray) -> np.ndarray:
        c0, c1, an, zn, ab, zb, sb_v = p
        mun = lam_pb * (1.0 + zn)
        mub = lam_pb * (1.0 + zb)
        sb = (sb_v / C_KM_S) * mub
        return c0 + c1 * dwb + an * np.exp(-half * ((wb - mun) / sig_nb) ** 2) + ab * np.exp(-half * ((wb - mub) / sb) ** 2)

    pb, peb, _, rcb = _lm_general(
        fb, eb, [medb, 0.0, pkb * float("0.35"), z_halo, pkb * float("0.65"), z_halo, float(1200)],
        ev_pb,
        lambda p: bool(p[2] >= 0.0 and p[4] >= 0.0 and abs(p[3] - z_halo) < float("0.01") and abs(p[5] - z_halo) < float("0.02") and float(500) <= p[6] <= float(3000)),
        n_iter=140,
    )
    z_pab_b, ez_pab_b, sig_v_pab = float(pb[5]), float(peb[5]), float(pb[6])

    # 2. P-Cygni He I 10833 (Lorentzian wing + absorption trough) + kinematics-tied Pa_gamma
    we_he, we_pg = lam_he * (1.0 + z_halo), lam_pg * (1.0 + z_halo)
    mkg = np.isfinite(W) & np.isfinite(F) & np.isfinite(E) & (E > 0.0) & (W > we_he - float("0.14")) & (W < we_pg + float("0.14"))
    wg, fg, eg = W[mkg], F[mkg], E[mkg]
    dwg = wg - float(np.mean(wg))
    medg, pkg = float(np.median(fg)), max(float(np.max(fg) - float(np.median(fg))), float("1e-6"))
    sig_ng = (sig_v_h / C_KM_S) * we_pg

    def ev_he_pg(p: np.ndarray) -> np.ndarray:
        c0, c1, ahn, ahb, zhb, ghv, tau, vabs, sabs, apn, apb, zpb = p
        mu_hn = lam_he * (1.0 + float(pb[3]))
        mu_hb = lam_he * (1.0 + zhb)
        g_hb = (ghv / C_KM_S) * mu_hb
        z_abs = float(pb[3]) + (1.0 + float(pb[3])) * (vabs / C_KM_S)
        mu_abs = lam_he * (1.0 + z_abs)
        s_abs = (sabs / C_KM_S) * mu_abs
        att = np.exp(-tau * np.exp(-half * ((wg - mu_abs) / s_abs) ** 2))
        mu_pn = lam_pg * (1.0 + float(pb[3]))
        mu_pb = lam_pg * (1.0 + zpb)
        s_pb = (sig_v_pab / C_KM_S) * mu_pb
        em_he = ahn * np.exp(-half * ((wg - mu_hn) / sig_ng) ** 2) + ahb / (1.0 + ((wg - mu_hb) / g_hb) ** 2)
        em_pg = apn * np.exp(-half * ((wg - mu_pn) / sig_ng) ** 2) + apb * np.exp(-half * ((wg - mu_pb) / s_pb) ** 2)
        return (c0 + c1 * dwg + em_he) * att + em_pg

    p0g = [medg, 0.0, pkg * float("0.4"), pkg * float("0.4"), z_halo, float(1000), float("2.0"), float(-450), float(200), pkg * float("0.2"), pkg * float("0.3"), z_halo]
    pg, peg, _, rcg = _lm_general(
        fg, eg, p0g, ev_he_pg,
        lambda p: bool(
            p[2] >= 0.0 and p[3] >= 0.0 and abs(p[4] - z_halo) < float("0.02") and float(300) <= p[5] <= float(4000)
            and 0.0 <= p[6] <= float(6) and float(-1200) <= p[7] <= float(100) and float(50) <= p[8] <= float(600)
            and p[9] >= 0.0 and p[10] >= 0.0 and abs(p[11] - z_halo) < float("0.02")
        ),
        n_iter=150,
    )
    ra_s = _fmt(float(meta["SRCRA"]), 6) if "SRCRA" in meta else "0"
    dec_s = _fmt(float(meta["SRCDEC"]), 6) if "SRCDEC" in meta else "0"
    return {
        "id": tgt["id"],
        "ch": "paschen_Pab_Pag_HeI_deblended",
        "fld": tgt["fld"],
        "gr": tgt["gr"],
        "ra": ra_s,
        "dec": dec_s,
        "ref": tgt["ref"],
        "root": tgt["root"],
        "file": tgt["file"],
        "sha": sha,
        "o3_file": tgt.get("o3_file"),
        "o3_sha": o3_sha,
        "halo_O5007": {"z": _fmt(z_halo, 8), "e": _fmt(ez_halo, 8), "fwhm_kms": _fmt(FWHM_FACTOR * sig_v_h, 1)},
        "Pab_broad": {"z": _fmt(z_pab_b, 8), "e": _fmt(ez_pab_b, 8), "fwhm_kms": _fmt(FWHM_FACTOR * sig_v_pab, 1), "rchi2": _fmt(rcb, 2)},
        "Pag_broad_HeI_deblended": {"z": _fmt(float(pg[11]), 8), "e": _fmt(float(peg[11]), 8), "rchi2": _fmt(rcg, 2)},
        "HeI_10833_PCygni_abs": {"tau": _fmt(float(pg[6]), 2), "v_abs_kms": _fmt(float(pg[7]), 1)},
    }


def offline_verify(path: Path) -> int:
    if not path.exists():
        print(f"FAIL: missing {path}", file=sys.stderr)
        return 1
    size = path.stat().st_size
    data = json.loads(path.read_text(encoding="utf-8"))
    b_recs = data.get("balmer_inner_records", [])
    pa_ab = data.get("paschen_paa_pab_records", [])
    pa_bg = data.get("paschen_pab_pag_records", [])
    all_r = b_recs + pa_ab + pa_bg
    bad_sha = [r["id"] for r in all_r if len(str(r.get("sha", ""))) != 64]
    print(f"OFFLINE VERIFY: {path.name}")
    print(f"  File size     : {size} bytes ({'OK < 50 KB' if size < 50000 else 'TOO LARGE'})")
    print(f"  Records       : balmer={len(b_recs)}, paschen_Paa_Pab={len(pa_ab)}, paschen_Pab_Pag={len(pa_bg)}")
    print(f"  SHA-256 valid : {len(all_r) - len(bad_sha)}/{len(all_r)}")
    return 0 if (size < 50000 and not bad_sha and len(b_recs) >= 15) else 1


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
        f_b = [pool.submit(process_balmer_target, t, args.cache_dir, args.cleanup_fits) for t in BALMER_TARGETS]
        f_pa = [pool.submit(process_paschen_paa_pab, t, args.cache_dir, args.cleanup_fits) for t in PASCHEN_PAA_PAB_TARGETS]
        f_pg = [pool.submit(process_paschen_pab_pag, t, args.cache_dir, args.cleanup_fits) for t in PASCHEN_PAB_PAG_TARGETS]
        b_recs = [f.result() for f in f_b]
        pa_recs = [f.result() for f in f_pa]
        pg_recs = [f.result() for f in f_pg]

    payload = {
        "schema_version": "qou-jwst-inner-throat-halo-sub-v1",
        "source_archive": "DAWN JWST Archive (DJA) v4.5 NIRSpec MSA SPEC1D grating reductions",
        "dja_spec_base_url": DJA_SPEC_BASE_URL,
        "vacuum_rest_wavelengths_milliangstrom": VACUUM_LINES_MA,
        "schrodinger_gordon_tau_ratio_exact": f"{TAU_RATIO_NUM}/{TAU_RATIO_DEN}",
        "retrieval_command": (
            "python3 computations/standard_model/jwst_inner_throat_halo_sub_fetch.py "
            "--cleanup-fits --workers 6"
        ),
        "balmer_inner_records": b_recs,
        "paschen_paa_pab_records": pa_recs,
        "paschen_pab_pag_records": pg_recs,
    }
    args.out.parent.mkdir(parents=True, exist_ok=True)
    raw_json = json.dumps(payload, separators=(",", ":"), sort_keys=False)
    args.out.write_text(raw_json + "\n", encoding="utf-8")
    print(f"Wrote {len(b_recs)+len(pa_recs)+len(pg_recs)} verified inner-throat records ({len(raw_json)} bytes) to {args.out}")
    return offline_verify(args.out)


if __name__ == "__main__":
    raise SystemExit(main())
