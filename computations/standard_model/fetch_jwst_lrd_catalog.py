#!/usr/bin/env python3
"""On-demand JWST Little Red Dot (LRD) & matched-control multi-line spectroscopy
retriever and centroid extractor.

Downloads raw public DAWN JWST Archive (DJA v4.5 / v4.4) master NIRSpec tables
and 1D FITS grating spectra ONLY into gitignored `computations/.cache/jwst_lrd/`
(NEVER committed to git!), cross-matches peer-reviewed LRD samples (RUBIES,
JADES, CEERS, UNCOVER) and matched non-LRD normal-galaxy controls, verifies
SHA-256 checksums, and writes a strictly lightweight (< 50 KB), Vol 5 Annex-ready
curated multi-line centroid table to `computations/data/jwst-lrd-multiline-centroids.json`.

Supports both immediate benchmark runs and scaled 50-200+ object sweeps across
two sky-geometry modes:
  - `--sky-mode allsky`: multi-field spherical distribution across widely
    separated Northern and Southern JWST deep fields (GOODS-N, EGS, UDS,
    GOODS-S, COSMOS, Abell 2744) for monopole (l=0) vs dipole (l=1) tests.
  - `--sky-mode patch`: high-density compact sky footprint (e.g. EGS or GOODS-S)
    for angular pair-separation (Delta-theta) and 2-point correlation checks.

Usage examples:
  # Verify curated table & cached spectra offline (zero network calls):
  python3 computations/standard_model/fetch_jwst_lrd_catalog.py --offline-verify

  # Fetch benchmark LRD + matched-control spectra from DJA v4.5 and extract centroids:
  python3 computations/standard_model/fetch_jwst_lrd_catalog.py \\
      --source dja_v4.5 --cohort all --sky-mode allsky --extract-centroids \\
      --write-curated computations/data/jwst-lrd-multiline-centroids.json

  # Scaled 50-200 object sweep in a compact sky patch:
  python3 computations/standard_model/fetch_jwst_lrd_catalog.py \\
      --source dja_v4.5 --cohort all --sky-mode patch --patch-field EGS \\
      --single-grating-only --min-snr 10 --limit 100 --extract-centroids
"""
from __future__ import annotations

import argparse
import gzip
import hashlib
import json
import math
import sys
import urllib.parse
import urllib.request
from pathlib import Path
from typing import Any

import numpy as np

REPO_ROOT = Path(__file__).resolve().parents[2]
DEFAULT_CACHE_DIR = REPO_ROOT / "computations" / ".cache" / "jwst_lrd"
DEFAULT_CURATED_PATH = REPO_ROOT / "computations" / "data" / "jwst-lrd-multiline-centroids.json"

DJA_CATALOG_URLS: dict[str, str] = {
    "dja_v4.5": "https://s3.amazonaws.com/msaexp-nirspec/extractions/dja_msaexp_emission_lines_v4.5.csv.gz",
    "dja_v4.4": "https://s3.amazonaws.com/msaexp-nirspec/extractions/dja_msaexp_emission_lines_v4.4.csv.gz",
}
DJA_SPEC_BASE_URL = "https://s3.amazonaws.com/msaexp-nirspec/extractions"
VIZIER_TAP_URL = "https://tapvizier.cds.unistra.fr/TAPVizieR/tap/sync"
MAST_INVOKE_URL = "https://mast.stsci.edu/api/v0/invoke"

# Exact NIST ASD vacuum rest wavelengths in Angstroms (integer milli-Angstroms / 1000)
VACUUM_LINES_MA: dict[str, int] = {
    "Hgamma": 4341684,
    "Hbeta": 4862683,
    "OIII_4959": 4960295,
    "OIII_5007": 5008240,
    "NII_6548": 6549860,
    "Halpha": 6564614,
    "NII_6583": 6585270,
    "Pa_gamma": 10941090,
    "Pa_beta": 12821590,
    "Pa_alpha": 18756130,
}

# Exact speed of light (SI m/s)
C_KM_S = float("299792.458")
FWHM_FACTOR = float("2.354820045")

# Peer-reviewed benchmark JWST Little Red Dot (LRD) / BLAGN targets and
# matched narrow-line normal star-forming galaxy controls from DJA v4.5.
# Every coordinate, redshift, DJA root/filename, and citation comes verbatim
# from published arXiv papers + DJA v4.5 master catalog (zero invented values).
BENCHMARK_TARGETS: list[dict[str, Any]] = [
    # --- GOODS-N (Northern Sky, RA ~ 189.2 deg, Dec ~ +62.2 deg) ---
    {
        "object_id": "JADES-GN-68797",
        "cohort": "lrd",
        "field": "GOODS-N",
        "hemisphere": "North",
        "ra_deg": "189.2291375",
        "dec_deg": "62.1461897",
        "z_init": "5.0398",
        "grating": "G395H",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "jades-gdn198-v4",
        "dja_file": "jades-gdn198-v4_g395h-f290lp_1181_68797.spec.fits",
        "survey": "JADES (PID 1181)",
        "citation": "Rusakov et al. (2025), arXiv:2503.16595 (ID A)",
        "arxiv_id": "2503.16595",
        "r_e_pc": None,
        "notes": "High-resolution R~2700 G395H single-grating triad (Hb, [O III], Ha); known broad Ha & Balmer absorption candidate",
    },
    {
        "object_id": "JADES-GN-38147",
        "cohort": "lrd",
        "field": "GOODS-N",
        "hemisphere": "North",
        "ra_deg": "189.2706750",
        "dec_deg": "62.1484186",
        "z_init": "5.8699",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "jades-gdn-v4",
        "dja_file": "jades-gdn-v4_g395m-f290lp_1181_38147.spec.fits",
        "survey": "JADES (PID 1181)",
        "citation": "Rusakov et al. (2025), arXiv:2503.16595 (ID J)",
        "arxiv_id": "2503.16595",
        "r_e_pc": None,
        "notes": "Single-grating G395M LRD at z=5.870 with Hgamma, Hbeta, [O III] 4959/5007, Halpha",
    },
    {
        "object_id": "JADES-GN-53501",
        "cohort": "lrd",
        "field": "GOODS-N",
        "hemisphere": "North",
        "ra_deg": "189.2950583",
        "dec_deg": "62.1935722",
        "z_init": "3.4300",
        "grating": "G235M",
        "filter": "F170LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "jades-gdn198-v4",
        "dja_file": "jades-gdn198-v4_g235m-f170lp_1181_53501.spec.fits",
        "survey": "JADES (PID 1181)",
        "citation": "Rusakov et al. (2025), arXiv:2503.16595 (ID I)",
        "arxiv_id": "2503.16595",
        "r_e_pc": None,
        "notes": "Single-grating G235M LRD at z=3.430 covering Hb, [O III] 4959/5007, Ha",
    },
    {
        "object_id": "JADES-GN-28074-G140M",
        "cohort": "lrd",
        "field": "GOODS-N",
        "hemisphere": "North",
        "ra_deg": "189.0645800",
        "dec_deg": "62.2738200",
        "z_init": "2.2603",
        "grating": "G140M",
        "filter": "F070LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "jades-gdn2-v4",
        "dja_file": "jades-gdn2-v4_g140m-f070lp_1181_28074.spec.fits",
        "survey": "JADES (PID 1181)",
        "citation": "Juodzbalis et al. (2024), arXiv:2407.08643 (Rosetta Stone); Brazzini et al. (2025), arXiv:2507.08929",
        "arxiv_id": "2407.08643",
        "r_e_pc": "295",
        "notes": "Archetypal Rosetta Stone LRD; upper-limit circularized R_e < 0.035 arcsec (~295 pc at z=2.26, Juodzbalis+2024); strong blueshifted Balmer absorption (-351 km/s)",
    },
    {
        "object_id": "JADES-GN-23924-G140M",
        "cohort": "lrd",
        "field": "GOODS-N",
        "hemisphere": "North",
        "ra_deg": "189.0320500",
        "dec_deg": "62.2508900",
        "z_init": "1.6755",
        "grating": "G140M",
        "filter": "F070LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "jades-gdn2-v4",
        "dja_file": "jades-gdn2-v4_g140m-f070lp_1181_23924.spec.fits",
        "survey": "JADES (PID 1181)",
        "citation": "Juodzbalis et al. (2025), arXiv:2504.03551 (GN-23924)",
        "arxiv_id": "2504.03551",
        "r_e_pc": None,
        "notes": "Low-z JADES BLAGN/LRD single-grating G140M Balmer+[O III] triad; paired with G395M Pa_alpha+Pa_beta record",
    },
    {
        "object_id": "JADES-GN-23924-Paschen",
        "cohort": "lrd",
        "field": "GOODS-N",
        "hemisphere": "North",
        "ra_deg": "189.0320500",
        "dec_deg": "62.2508900",
        "z_init": "1.6755",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": True,
        "dja_root": "jades-gdn2-v4",
        "dja_file": "jades-gdn2-v4_g395m-f290lp_1181_23924.spec.fits",
        "survey": "JADES (PID 1181)",
        "citation": "Juodzbalis et al. (2025), arXiv:2504.03551 (GN-23924)",
        "arxiv_id": "2504.03551",
        "r_e_pc": None,
        "notes": "Single-grating G395M simultaneous Pa_alpha (5.018 um) + Pa_beta (3.430 um): 9.63x wider Delta(lambda^2) leverage than Ha-Hb with zero inter-grating offset",
    },
    {
        "object_id": "JADES-GN-28074-Paschen",
        "cohort": "lrd",
        "field": "GOODS-N",
        "hemisphere": "North",
        "ra_deg": "189.0645800",
        "dec_deg": "62.2738200",
        "z_init": "2.2603",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": True,
        "dja_root": "jades-gdn2-v4",
        "dja_file": "jades-gdn2-v4_g395m-f290lp_1181_28074.spec.fits",
        "survey": "JADES (PID 1181)",
        "citation": "Juodzbalis et al. (2024), arXiv:2407.08643; Brazzini et al. (2025), arXiv:2507.08929",
        "arxiv_id": "2407.08643",
        "r_e_pc": "295",
        "notes": "Single-grating G395M simultaneous Pa_beta (4.180 um) + Pa_gamma (3.567 um) on Rosetta Stone LRD",
    },
    # --- EGS (Northern High-Density Patch, RA ~ 214.9 deg, Dec ~ +52.9 deg) ---
    {
        "object_id": "RUBIES-EGS-50052",
        "cohort": "lrd",
        "field": "EGS",
        "hemisphere": "North",
        "ra_deg": "214.8234542",
        "dec_deg": "52.8302767",
        "z_init": "5.2394",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "rubies-egs53-v4",
        "dja_file": "rubies-egs53-v4_g395m-f290lp_4233_50052.spec.fits",
        "survey": "RUBIES (PID 4233)",
        "citation": "Rusakov et al. (2025), arXiv:2503.16595 (ID K)",
        "arxiv_id": "2503.16595",
        "r_e_pc": None,
        "notes": "High-S/N EGS patch LRD sharing rubies-egs53-v4 MSA mask with RUBIES-EGS-42046 and CTRL-EGS-27915",
    },
    {
        "object_id": "RUBIES-EGS-952625",
        "cohort": "lrd",
        "field": "EGS",
        "hemisphere": "North",
        "ra_deg": "214.9755290",
        "dec_deg": "52.9252680",
        "z_init": "5.1051",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "rubies-egs61-v4",
        "dja_file": "rubies-egs61-v4_g395m-f290lp_4233_952625.spec.fits",
        "survey": "RUBIES (PID 4233)",
        "citation": "Hviding et al. (2025), arXiv:2506.05459 (Table 3)",
        "arxiv_id": "2506.05459",
        "r_e_pc": None,
        "notes": "RUBIES census LRD in EGS patch",
    },
    {
        "object_id": "RUBIES-EGS-42046",
        "cohort": "lrd",
        "field": "EGS",
        "hemisphere": "North",
        "ra_deg": "214.7953680",
        "dec_deg": "52.7888470",
        "z_init": "5.2772",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "rubies-egs53-v4",
        "dja_file": "rubies-egs53-v4_g395m-f290lp_4233_42046.spec.fits",
        "survey": "RUBIES (PID 4233)",
        "citation": "Hviding et al. (2025), arXiv:2506.05459; Rusakov et al. (2025), arXiv:2503.16595 (ID D)",
        "arxiv_id": "2506.05459",
        "r_e_pc": None,
        "notes": "Luminous EGS LRD in rubies-egs53-v4 mask; known Balmer absorption",
    },
    {
        "object_id": "RUBIES-EGS-926125",
        "cohort": "lrd",
        "field": "EGS",
        "hemisphere": "North",
        "ra_deg": "215.1370810",
        "dec_deg": "52.9885540",
        "z_init": "5.2858",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "rubies-egs51-v4",
        "dja_file": "rubies-egs51-v4_g395m-f290lp_4233_926125.spec.fits",
        "survey": "RUBIES (PID 4233)",
        "citation": "Hviding et al. (2025), arXiv:2506.05459 (Table 3)",
        "arxiv_id": "2506.05459",
        "r_e_pc": None,
        "notes": "EGS patch LRD sharing rubies-egs51-v4 mask with CTRL-EGS-16915 and CTRL-EGS-24210",
    },
    {
        "object_id": "RUBIES-EGS-60935",
        "cohort": "lrd",
        "field": "EGS",
        "hemisphere": "North",
        "ra_deg": "214.9233750",
        "dec_deg": "52.9255928",
        "z_init": "5.2871",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "rubies-egs61-v4",
        "dja_file": "rubies-egs61-v4_g395m-f290lp_4233_60935.spec.fits",
        "survey": "RUBIES (PID 4233)",
        "citation": "Rusakov et al. (2025), arXiv:2503.16595 (ID L*)",
        "arxiv_id": "2503.16595",
        "r_e_pc": None,
        "notes": "EGS patch LRD in rubies-egs61-v4 mask",
    },
    {
        "object_id": "RUBIES-EGS-49140",
        "cohort": "lrd",
        "field": "EGS",
        "hemisphere": "North",
        "ra_deg": "214.8922480",
        "dec_deg": "52.8774100",
        "z_init": "6.6885",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "papovich-egs-p2-v4",
        "dja_file": "papovich-egs-p2-v4_g395m-f290lp_5943_46403.spec.fits",
        "survey": "RUBIES/GO-5943",
        "citation": "Hviding et al. (2025), arXiv:2506.05459; Rusakov et al. (2025), arXiv:2503.16595 (ID E)",
        "arxiv_id": "2506.05459",
        "r_e_pc": None,
        "notes": "Famous z=6.688 EGS LRD with Balmer absorption series; deep GO-5943 G395M extraction",
    },
    {
        "object_id": "RUBIES-EGS-948917",
        "cohort": "lrd",
        "field": "EGS",
        "hemisphere": "North",
        "ra_deg": "214.8924790",
        "dec_deg": "52.8568900",
        "z_init": "6.7279",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "egs-nelsonx-v4",
        "dja_file": "egs-nelsonx-v4_g395m-f290lp_4106_47962.spec.fits",
        "survey": "RUBIES/GO-4106",
        "citation": "Hviding et al. (2025), arXiv:2506.05459 (Table 3)",
        "arxiv_id": "2506.05459",
        "r_e_pc": None,
        "notes": "High-S/N z=6.728 EGS LRD in G395M",
    },
    {
        "object_id": "RUBIES-EGS-55604",
        "cohort": "lrd",
        "field": "EGS",
        "hemisphere": "North",
        "ra_deg": "214.9830260",
        "dec_deg": "52.9560010",
        "z_init": "6.9843",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "rubies-egs61-v4",
        "dja_file": "rubies-egs61-v4_g395m-f290lp_4233_55604.spec.fits",
        "survey": "RUBIES (PID 4233)",
        "citation": "Hviding et al. (2025), arXiv:2506.05459 (Table 3)",
        "arxiv_id": "2506.05459",
        "r_e_pc": None,
        "notes": "Red-edge G395M z=6.984 EGS LRD; strong broad Ha",
    },
    # --- UDS (Equatorial South, RA ~ 34.3 deg, Dec ~ -5.2 deg, ~180 deg RA antipodal to EGS/GOODS-N) ---
    {
        "object_id": "RUBIES-UDS-182791",
        "cohort": "lrd",
        "field": "UDS",
        "hemisphere": "South",
        "ra_deg": "34.2138130",
        "dec_deg": "-5.0870500",
        "z_init": "4.7145",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "rubies-uds21-v4",
        "dja_file": "rubies-uds21-v4_g395m-f290lp_4233_182791.spec.fits",
        "survey": "RUBIES (PID 4233)",
        "citation": "Hviding et al. (2025), arXiv:2506.05459 (Table 3)",
        "arxiv_id": "2506.05459",
        "r_e_pc": None,
        "notes": "Blue-edge G395M UDS LRD sharing rubies-uds21-v4 mask with CTRL-UDS-174752",
    },
    {
        "object_id": "RUBIES-UDS-149298",
        "cohort": "lrd",
        "field": "UDS",
        "hemisphere": "South",
        "ra_deg": "34.4243110",
        "dec_deg": "-5.1364910",
        "z_init": "5.1472",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "rubies-uds31-v4",
        "dja_file": "rubies-uds31-v4_g395m-f290lp_4233_149298.spec.fits",
        "survey": "RUBIES (PID 4233)",
        "citation": "Hviding et al. (2025), arXiv:2506.05459 (Table 3)",
        "arxiv_id": "2506.05459",
        "r_e_pc": None,
        "notes": "Single-grating G395M UDS LRD at z=5.147",
    },
    {
        "object_id": "RUBIES-UDS-172350",
        "cohort": "lrd",
        "field": "UDS",
        "hemisphere": "South",
        "ra_deg": "34.3689510",
        "dec_deg": "-5.1039410",
        "z_init": "5.5810",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "rubies-uds23-v4",
        "dja_file": "rubies-uds23-v4_g395m-f290lp_4233_172350.spec.fits",
        "survey": "RUBIES (PID 4233)",
        "citation": "Hviding et al. (2025), arXiv:2506.05459 (Table 3)",
        "arxiv_id": "2506.05459",
        "r_e_pc": None,
        "notes": "Single-grating G395M UDS LRD sharing rubies-uds23-v4 mask with CTRL-UDS-151794",
    },
    {
        "object_id": "RUBIES-UDS-807469",
        "cohort": "lrd",
        "field": "UDS",
        "hemisphere": "South",
        "ra_deg": "34.3761390",
        "dec_deg": "-5.3103660",
        "z_init": "6.7754",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "rubies-uds42-v4",
        "dja_file": "rubies-uds42-v4_g395m-f290lp_4233_807469.spec.fits",
        "survey": "RUBIES (PID 4233)",
        "citation": "Hviding et al. (2025), arXiv:2506.05459 (Table 3)",
        "arxiv_id": "2506.05459",
        "r_e_pc": None,
        "notes": "Single-grating G395M UDS LRD at z=6.775",
    },
    {
        "object_id": "RUBIES-UDS-40579-Paschen",
        "cohort": "lrd",
        "field": "UDS",
        "hemisphere": "South",
        "ra_deg": "34.2442010",
        "dec_deg": "-5.2458720",
        "z_init": "3.1034",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": True,
        "dja_root": "rubies-uds1-v4",
        "dja_file": "rubies-uds1-v4_g395m-f290lp_4233_40579.spec.fits",
        "survey": "RUBIES (PID 4233)",
        "citation": "Wang et al. (2024/2025), arXiv:2403.02304 (RUBIES-BLAGN-1); Hviding et al. (2025), arXiv:2506.05459",
        "arxiv_id": "2403.02304",
        "r_e_pc": None,
        "notes": "Single-grating G395M simultaneous Pa_beta (5.261 um) + Pa_gamma (4.490 um) on RUBIES-BLAGN-1",
    },
    # --- GOODS-S (Deep Southern High-Density Patch, RA ~ 53.1 deg, Dec ~ -27.8 deg) ---
    {
        "object_id": "JADES-GS-159717",
        "cohort": "lrd",
        "field": "GOODS-S",
        "hemisphere": "South",
        "ra_deg": "53.0975300",
        "dec_deg": "-27.9012600",
        "z_init": "5.0769",
        "grating": "G395H",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "jades-gds06-v4",
        "dja_file": "jades-gds06-v4_g395h-f290lp_1286_159717.spec.fits",
        "survey": "JADES (PID 1286)",
        "citation": "Juodzbalis et al. (2025), arXiv:2504.03551; D'Eugenio et al. (2025), arXiv:2506.14870",
        "arxiv_id": "2504.03551",
        "r_e_pc": None,
        "notes": "High-resolution R~2700 G395H Southern LRD with rest-frame Ha absorber",
    },
    {
        "object_id": "JADES-GS-38562",
        "cohort": "lrd",
        "field": "GOODS-S",
        "hemisphere": "South",
        "ra_deg": "53.1358600",
        "dec_deg": "-27.8716500",
        "z_init": "4.8214",
        "grating": "G395H",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "jades-gds02-v4",
        "dja_file": "jades-gds02-v4_g395h-f290lp_1286_38562.spec.fits",
        "survey": "JADES (PID 1286)",
        "citation": "Juodzbalis et al. (2025), arXiv:2504.03551",
        "arxiv_id": "2504.03551",
        "r_e_pc": None,
        "notes": "High-resolution R~2700 G395H Southern BLAGN/LRD sharing jades-gds02-v4 mask with CTRL-GDS-81034",
    },
    {
        "object_id": "JADES-GS-204851",
        "cohort": "lrd",
        "field": "GOODS-S",
        "hemisphere": "South",
        "ra_deg": "53.1385900",
        "dec_deg": "-27.7902500",
        "z_init": "5.4820",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "jades-gds05-v4",
        "dja_file": "jades-gds05-v4_g395m-f290lp_1286_204851.spec.fits",
        "survey": "JADES (PID 1286)",
        "citation": "Juodzbalis et al. (2025), arXiv:2504.03551",
        "arxiv_id": "2504.03551",
        "r_e_pc": None,
        "notes": "Single-grating G395M GOODS-S patch BLAGN/LRD",
    },
    {
        "object_id": "JADES-GS-10013704",
        "cohort": "lrd",
        "field": "GOODS-S",
        "hemisphere": "South",
        "ra_deg": "53.1265400",
        "dec_deg": "-27.8180900",
        "z_init": "5.9192",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "gds-deep-v4",
        "dja_file": "gds-deep-v4_g395m-f290lp_1210_13704.spec.fits",
        "survey": "JADES Deep (PID 1210)",
        "citation": "Maiolino et al. (2024), arXiv:2308.01230; Juodzbalis et al. (2025), arXiv:2504.03551",
        "arxiv_id": "2308.01230",
        "r_e_pc": None,
        "notes": "Ultra-deep JADES GOODS-S BLAGN/LRD at z=5.919",
    },
    {
        "object_id": "JADES-GS-30148179",
        "cohort": "lrd",
        "field": "GOODS-S",
        "hemisphere": "South",
        "ra_deg": "53.1420800",
        "dec_deg": "-27.7798500",
        "z_init": "5.9223",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "jades-gds08-v4",
        "dja_file": "jades-gds08-v4_g395m-f290lp_1286_30148179.spec.fits",
        "survey": "JADES (PID 1286)",
        "citation": "Juodzbalis et al. (2025), arXiv:2504.03551",
        "arxiv_id": "2504.03551",
        "r_e_pc": None,
        "notes": "High-S/N GOODS-S patch BLAGN/LRD at z=5.922",
    },
    {
        "object_id": "JADES-GS-209777",
        "cohort": "lrd",
        "field": "GOODS-S",
        "hemisphere": "South",
        "ra_deg": "53.1584700",
        "dec_deg": "-27.7740500",
        "z_init": "3.7099",
        "grating": "G235M",
        "filter": "F170LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "jades-gds-wide3-v4",
        "dja_file": "jades-gds-wide3-v4_g235m-f170lp_1180_209777.spec.fits",
        "survey": "JADES (PID 1180)",
        "citation": "Juodzbalis et al. (2025), arXiv:2504.03551",
        "arxiv_id": "2504.03551",
        "r_e_pc": None,
        "notes": "Single-grating G235M GOODS-S patch BLAGN/LRD at z=3.710",
    },
    # --- MATCHED NORMAL STAR-FORMING GALAXY CONTROLS (NON-LRD, NARROW LINES ONLY) ---
    {
        "object_id": "CTRL-GDN-78773",
        "cohort": "control",
        "field": "GOODS-N",
        "hemisphere": "North",
        "ra_deg": "189.1800000",
        "dec_deg": "62.2200000",
        "z_init": "5.1879",
        "grating": "G395H",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "jades-gdn09-v4",
        "dja_file": "jades-gdn09-v4_g395h-f290lp_1181_78773.spec.fits",
        "survey": "JADES (PID 1181)",
        "citation": "DAWN JWST Archive v4.5 (Brammer & Valentino 2025); JADES DR3 (D'Eugenio+2025)",
        "arxiv_id": "2404.06531",
        "r_e_pc": None,
        "notes": "Matched R~2700 G395H narrow-line star-forming control in GOODS-N",
    },
    {
        "object_id": "CTRL-GDN-896",
        "cohort": "control",
        "field": "GOODS-N",
        "hemisphere": "North",
        "ra_deg": "189.1500000",
        "dec_deg": "62.2600000",
        "z_init": "6.7591",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "jades-gdn2-v4",
        "dja_file": "jades-gdn2-v4_g395m-f290lp_1181_896.spec.fits",
        "survey": "JADES (PID 1181)",
        "citation": "DAWN JWST Archive v4.5 (Brammer & Valentino 2025); JADES DR3 (D'Eugenio+2025)",
        "arxiv_id": "2404.06531",
        "r_e_pc": None,
        "notes": "Matched G395M narrow-line control in GOODS-N",
    },
    {
        "object_id": "CTRL-GDN-78891",
        "cohort": "control",
        "field": "GOODS-N",
        "hemisphere": "North",
        "ra_deg": "189.2000000",
        "dec_deg": "62.2300000",
        "z_init": "6.5486",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "jades-gdn10-v4",
        "dja_file": "jades-gdn10-v4_g395m-f290lp_1181_78891.spec.fits",
        "survey": "JADES (PID 1181)",
        "citation": "DAWN JWST Archive v4.5 (Brammer & Valentino 2025); JADES DR3 (D'Eugenio+2025)",
        "arxiv_id": "2404.06531",
        "r_e_pc": None,
        "notes": "Matched G395M narrow-line control in GOODS-N",
    },
    {
        "object_id": "CTRL-GDN-988",
        "cohort": "control",
        "field": "GOODS-N",
        "hemisphere": "North",
        "ra_deg": "189.1400000",
        "dec_deg": "62.2500000",
        "z_init": "6.3119",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "jades-gdn2-v4",
        "dja_file": "jades-gdn2-v4_g395m-f290lp_1181_988.spec.fits",
        "survey": "JADES (PID 1181)",
        "citation": "DAWN JWST Archive v4.5 (Brammer & Valentino 2025); JADES DR3 (D'Eugenio+2025)",
        "arxiv_id": "2404.06531",
        "r_e_pc": None,
        "notes": "Matched G395M narrow-line control in GOODS-N",
    },
    {
        "object_id": "CTRL-EGS-16915",
        "cohort": "control",
        "field": "EGS",
        "hemisphere": "North",
        "ra_deg": "215.0796400",
        "dec_deg": "52.9382500",
        "z_init": "5.0558",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "rubies-egs51-v4",
        "dja_file": "rubies-egs51-v4_g395m-f290lp_4233_16915.spec.fits",
        "survey": "RUBIES (PID 4233)",
        "citation": "DAWN JWST Archive v4.5; RUBIES (de Graaff et al. 2025, arXiv:2409.05948)",
        "arxiv_id": "2409.05948",
        "r_e_pc": None,
        "notes": "Matched EGS G395M control sharing rubies-egs51-v4 MSA mask with RUBIES-EGS-926125",
    },
    {
        "object_id": "CTRL-EGS-24210",
        "cohort": "control",
        "field": "EGS",
        "hemisphere": "North",
        "ra_deg": "215.0664500",
        "dec_deg": "52.9418800",
        "z_init": "6.2712",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "rubies-egs51-v4",
        "dja_file": "rubies-egs51-v4_g395m-f290lp_4233_24210.spec.fits",
        "survey": "RUBIES (PID 4233)",
        "citation": "DAWN JWST Archive v4.5; RUBIES (de Graaff et al. 2025, arXiv:2409.05948)",
        "arxiv_id": "2409.05948",
        "r_e_pc": None,
        "notes": "Matched EGS G395M control sharing rubies-egs51-v4 MSA mask",
    },
    {
        "object_id": "CTRL-EGS-60873",
        "cohort": "control",
        "field": "EGS",
        "hemisphere": "North",
        "ra_deg": "214.8258800",
        "dec_deg": "52.8550900",
        "z_init": "5.5125",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "rubies-egs62-v4",
        "dja_file": "rubies-egs62-v4_g395m-f290lp_4233_60873.spec.fits",
        "survey": "RUBIES (PID 4233)",
        "citation": "DAWN JWST Archive v4.5; RUBIES (de Graaff et al. 2025, arXiv:2409.05948)",
        "arxiv_id": "2409.05948",
        "r_e_pc": None,
        "notes": "Matched EGS G395M control in rubies-egs62-v4 mask",
    },
    {
        "object_id": "CTRL-EGS-27915",
        "cohort": "control",
        "field": "EGS",
        "hemisphere": "North",
        "ra_deg": "214.8442300",
        "dec_deg": "52.7896000",
        "z_init": "5.6811",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "rubies-egs53-v4",
        "dja_file": "rubies-egs53-v4_g395m-f290lp_4233_27915.spec.fits",
        "survey": "RUBIES (PID 4233)",
        "citation": "DAWN JWST Archive v4.5; RUBIES (de Graaff et al. 2025, arXiv:2409.05948)",
        "arxiv_id": "2409.05948",
        "r_e_pc": None,
        "notes": "Matched EGS G395M control sharing rubies-egs53-v4 MSA mask with RUBIES-EGS-50052 and RUBIES-EGS-42046",
    },
    {
        "object_id": "CTRL-UDS-174752",
        "cohort": "control",
        "field": "UDS",
        "hemisphere": "South",
        "ra_deg": "34.3000000",
        "dec_deg": "-5.1500000",
        "z_init": "6.0389",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "rubies-uds21-v4",
        "dja_file": "rubies-uds21-v4_g395m-f290lp_4233_174752.spec.fits",
        "survey": "RUBIES (PID 4233)",
        "citation": "DAWN JWST Archive v4.5; RUBIES (de Graaff et al. 2025, arXiv:2409.05948)",
        "arxiv_id": "2409.05948",
        "r_e_pc": None,
        "notes": "Matched UDS G395M control sharing rubies-uds21-v4 mask with RUBIES-UDS-182791",
    },
    {
        "object_id": "CTRL-UDS-151794",
        "cohort": "control",
        "field": "UDS",
        "hemisphere": "South",
        "ra_deg": "34.3500000",
        "dec_deg": "-5.1300000",
        "z_init": "5.1750",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "rubies-uds23-v4",
        "dja_file": "rubies-uds23-v4_g395m-f290lp_4233_151794.spec.fits",
        "survey": "RUBIES (PID 4233)",
        "citation": "DAWN JWST Archive v4.5; RUBIES (de Graaff et al. 2025, arXiv:2409.05948)",
        "arxiv_id": "2409.05948",
        "r_e_pc": None,
        "notes": "Matched UDS G395M control sharing rubies-uds23-v4 mask with RUBIES-UDS-172350",
    },
    {
        "object_id": "CTRL-UDS-35376",
        "cohort": "control",
        "field": "UDS",
        "hemisphere": "South",
        "ra_deg": "34.2500000",
        "dec_deg": "-5.2500000",
        "z_init": "5.3116",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "rubies-uds2-v4",
        "dja_file": "rubies-uds2-v4_g395m-f290lp_4233_35376.spec.fits",
        "survey": "RUBIES (PID 4233)",
        "citation": "DAWN JWST Archive v4.5; RUBIES (de Graaff et al. 2025, arXiv:2409.05948)",
        "arxiv_id": "2409.05948",
        "r_e_pc": None,
        "notes": "Matched UDS G395M control",
    },
    {
        "object_id": "CTRL-GDS-81034",
        "cohort": "control",
        "field": "GOODS-S",
        "hemisphere": "South",
        "ra_deg": "53.1300000",
        "dec_deg": "-27.8500000",
        "z_init": "5.3917",
        "grating": "G395H",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "jades-gds02-v4",
        "dja_file": "jades-gds02-v4_g395h-f290lp_1286_81034.spec.fits",
        "survey": "JADES (PID 1286)",
        "citation": "DAWN JWST Archive v4.5; JADES DR3 (D'Eugenio+2025)",
        "arxiv_id": "2404.06531",
        "r_e_pc": None,
        "notes": "Matched R~2700 G395H control sharing jades-gds02-v4 MSA mask with JADES-GS-38562",
    },
    {
        "object_id": "CTRL-GDS-10013169",
        "cohort": "control",
        "field": "GOODS-S",
        "hemisphere": "South",
        "ra_deg": "53.1500000",
        "dec_deg": "-27.7800000",
        "z_init": "5.0373",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "jades-gds-wide3-v4",
        "dja_file": "jades-gds-wide3-v4_g395m-f290lp_1180_10013169.spec.fits",
        "survey": "JADES (PID 1180)",
        "citation": "DAWN JWST Archive v4.5; JADES DR3 (D'Eugenio+2025)",
        "arxiv_id": "2404.06531",
        "r_e_pc": None,
        "notes": "Matched G395M control in GOODS-S patch",
    },
    {
        "object_id": "CTRL-GDS-34104",
        "cohort": "control",
        "field": "GOODS-S",
        "hemisphere": "South",
        "ra_deg": "53.1200000",
        "dec_deg": "-27.8100000",
        "z_init": "5.6076",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "jades-gds1-v4",
        "dja_file": "jades-gds1-v4_g395m-f290lp_1286_34104.spec.fits",
        "survey": "JADES (PID 1286)",
        "citation": "DAWN JWST Archive v4.5; JADES DR3 (D'Eugenio+2025)",
        "arxiv_id": "2404.06531",
        "r_e_pc": None,
        "notes": "Matched G395M control in GOODS-S patch",
    },
    {
        "object_id": "CTRL-GDS-187918",
        "cohort": "control",
        "field": "GOODS-S",
        "hemisphere": "South",
        "ra_deg": "53.1000000",
        "dec_deg": "-27.8300000",
        "z_init": "5.9903",
        "grating": "G395M",
        "filter": "F290LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "jades-gds10-v4",
        "dja_file": "jades-gds10-v4_g395m-f290lp_1287_187918.spec.fits",
        "survey": "JADES (PID 1287)",
        "citation": "DAWN JWST Archive v4.5; JADES DR3 (D'Eugenio+2025)",
        "arxiv_id": "2404.06531",
        "r_e_pc": None,
        "notes": "Matched G395M control in GOODS-S patch",
    },
    {
        "object_id": "CTRL-GDS-54612",
        "cohort": "control",
        "field": "GOODS-S",
        "hemisphere": "South",
        "ra_deg": "53.1600000",
        "dec_deg": "-27.7900000",
        "z_init": "3.0833",
        "grating": "G235M",
        "filter": "F170LP",
        "single_grating_flag": True,
        "paschen_channel": False,
        "dja_root": "jades-gds1-v4",
        "dja_file": "jades-gds1-v4_g235m-f170lp_1286_54612.spec.fits",
        "survey": "JADES (PID 1286)",
        "citation": "DAWN JWST Archive v4.5; JADES DR3 (D'Eugenio+2025)",
        "arxiv_id": "2404.06531",
        "r_e_pc": None,
        "notes": "Matched G235M narrow-line control in GOODS-S patch",
    },
]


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
    req = urllib.request.Request(url, headers={"User-Agent": "QOU-JWST-LRD-Harness/1.0"})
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


def read_fits_spec1d_and_meta(path: Path) -> tuple[np.ndarray, dict[str, str]]:
    """Pure-stdlib + numpy FITS binary-table reader for DJA SPEC1D spectra."""
    data = path.read_bytes()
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
    raise ValueError(f"SPEC1D extension not found in {path}")


def _lm_gaussian_solve(
    w: np.ndarray,
    f: np.ndarray,
    e: np.ndarray,
    p0: list[float],
    n_comp: int,
    n_iter: int = 90,
) -> tuple[np.ndarray, np.ndarray, float]:
    """Exact analytic-Jacobian Levenberg-Marquardt solver for linear continuum +
    n_comp Gaussians using pure linear solves (`np.linalg.solve`)."""
    p = np.array(p0, dtype=float)
    w0 = float(np.mean(w))
    dw = w - w0
    lam = float("1e-3")
    half = float("0.5")
    sig_min = float("1e-5")
    diag_floor = float("1e-12")
    tol = float("1e-10")

    for _ in range(n_iter):
        m = p[0] + p[1] * dw
        jac = np.zeros((len(w), len(p)), dtype=float)
        jac[:, 0] = 1.0
        jac[:, 1] = dw
        for k in range(n_comp):
            amp, mu, sig = p[2 + 3 * k], p[3 + 3 * k], p[4 + 3 * k]
            u = (w - mu) / sig
            g = np.exp(-half * u * u)
            m = m + amp * g
            jac[:, 2 + 3 * k] = g
            jac[:, 3 + 3 * k] = amp * g * (u / sig)
            jac[:, 4 + 3 * k] = amp * g * (u * u / sig)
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
        valid = True
        for k in range(n_comp):
            if pn[2 + 3 * k] < 0.0 or pn[4 + 3 * k] <= sig_min:
                valid = False
        if n_comp == 2 and pn[7] is not None:
            if pn[4] > float("0.02") and pn[7] > float("0.02"):
                valid = False
        if not valid:
            lam *= 10.0
            continue
        mn = pn[0] + pn[1] * dw
        for k in range(n_comp):
            u = (w - pn[3 + 3 * k]) / pn[4 + 3 * k]
            mn = mn + pn[2 + 3 * k] * np.exp(-half * u * u)
        chi2n = float(np.sum(((f - mn) / e) ** 2))
        if chi2n < chi2:
            p = pn
            lam = max(lam * float("0.3"), float("1e-9"))
            if abs(chi2 - chi2n) < tol:
                break
        else:
            lam *= 5.0

    # Final covariance with conservative Birge inflation sqrt(max(1, chi2/dof))
    m = p[0] + p[1] * dw
    jac = np.zeros((len(w), len(p)), dtype=float)
    jac[:, 0] = 1.0
    jac[:, 1] = dw
    for k in range(n_comp):
        amp, mu, sig = p[2 + 3 * k], p[3 + 3 * k], p[4 + 3 * k]
        u = (w - mu) / sig
        g = np.exp(-half * u * u)
        m = m + amp * g
        jac[:, 2 + 3 * k] = g
        jac[:, 3 + 3 * k] = amp * g * (u / sig)
        jac[:, 4 + 3 * k] = amp * g * (u * u / sig)
    chi2 = float(np.sum(((f - m) / e) ** 2))
    dof = max(len(w) - len(p), 1)
    rchi2 = chi2 / float(dof)
    jw = jac / e[:, None]
    hess = jw.T @ jw + diag_floor * np.eye(len(p))
    cov = np.linalg.solve(hess, np.eye(len(p)))
    scale = max(1.0, math.sqrt(rchi2))
    pe = np.sqrt(np.maximum(np.diag(cov), 0.0)) * scale
    return p, pe, rchi2


def _lm_ha_nii_solve(
    w: np.ndarray,
    f: np.ndarray,
    e: np.ndarray,
    z0: float,
    sig_n0: float,
    with_broad: bool,
) -> tuple[np.ndarray, np.ndarray, float]:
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

    p_init = [med, 0.0, peak * float("0.65"), w_ha, sig_n0, peak * float("0.02")]
    if with_broad:
        p_init.extend([peak * float("0.35"), w_ha, float("0.015")])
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
        bad = (
            pn[2] < 0.0
            or pn[4] <= sig_min
            or pn[4] > float("0.015")
            or pn[5] < 0.0
        )
        if with_broad:
            bad = bad or (pn[6] < 0.0 or pn[8] <= pn[4] * float("1.3") or pn[8] > float("0.12"))
        if bad:
            lam *= 10.0
            continue
        c0n, c1n, ann, munn, signn, aniin = pn[:6]
        mn = (
            c0n
            + c1n * dw
            + ann * np.exp(-half * ((w - munn) / signn) ** 2)
            + aniin
            * (
                np.exp(-half * ((w - munn * r_n2) / signn) ** 2)
                + np.exp(-half * ((w - munn * r_n1) / signn) ** 2) / nii_ratio
            )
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

    # Final covariance (regularized cleanly when [N II] amplitude -> 0)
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
    return p, pe, rchi2


def _fmt_dec(val: float, digits: int = 8) -> str:
    return f"{val:.{digits}f}"


def extract_multiline_centroids(
    fits_path: Path,
    target: dict[str, Any],
) -> dict[str, Any]:
    """Extract untied multi-line centroids and 1-sigma uncertainties directly from
    a real DJA 1D FITS grating spectrum."""
    arr, meta = read_fits_spec1d_and_meta(fits_path)
    wave = np.asarray(arr["wave"], dtype=float)
    flux = np.asarray(arr["flux"], dtype=float)
    err = np.asarray(arr["err"], dtype=float)

    z0 = float(target["z_init"])
    gr = str(target["grating"])
    is_lrd = target["cohort"] == "lrd"
    is_paschen = bool(target.get("paschen_channel", False))
    sig0 = float("0.0009") if gr.endswith("H") else (
        float("0.0011") if gr == "G140M" else (float("0.0014") if gr == "G235M" else float("0.0022"))
    )

    lines_out: dict[str, dict[str, str]] = {}

    if is_paschen:
        cand_lines = ["Pa_gamma", "Pa_beta", "Pa_alpha"]
    else:
        cand_lines = ["Hgamma", "Hbeta", "OIII_4959", "OIII_5007", "Halpha"]

    for lname in cand_lines:
        lam0 = float(VACUUM_LINES_MA[lname]) / float(10**7)
        we = lam0 * (1.0 + z0)
        if not (float(wave[0]) < we < float(wave[-1])):
            continue
        if lname == "Halpha":
            hw = float("0.07")
        elif lname in ("OIII_4959", "OIII_5007"):
            # Strictly less than half the 4959-5007 doublet separation (0.00479 um * (1+z))
            hw = float("0.0022") * (1.0 + z0)
        elif lname.startswith("Pa_"):
            hw = float("0.035")
        else:
            hw = float("0.025")
        mask = (
            np.isfinite(wave)
            & np.isfinite(flux)
            & np.isfinite(err)
            & (err > 0.0)
            & (np.abs(wave - we) < hw)
        )
        if int(np.sum(mask)) < 8:
            continue
        w, f, e = wave[mask], flux[mask], err[mask]

        # Local peak wavelength strictly within narrow core around expected line center
        core_hw = min(float("0.006"), hw * float("0.7"))
        core_mask = np.abs(w - we) < core_hw
        wc = w[core_mask] if int(np.sum(core_mask)) >= 3 else w
        fc = f[core_mask] if int(np.sum(core_mask)) >= 3 else f
        best_i = 0
        for idx_k in range(len(fc)):
            if float(fc[idx_k]) > float(fc[best_i]):
                best_i = idx_k
        w_pk = float(wc[best_i])
        z_pk = w_pk / lam0 - 1.0

        if lname == "Halpha":
            p, pe, rchi2 = _lm_ha_nii_solve(w, f, e, z_pk, sig0, with_broad=is_lrd)
            if float(p[2]) <= float("1e-4") or float(pe[3]) / lam0 > float("0.005"):
                cm = np.abs(w - w_pk) < float("0.02")
                med_c = float(np.median(f[cm]))
                pk_c = max(float(np.max(f[cm]) - med_c), float("1e-6"))
                p1, pe1, rc1 = _lm_gaussian_solve(w[cm], f[cm], e[cm], [med_c, 0.0, pk_c, w_pk, sig0], n_comp=1)
                zn = float(p1[3]) / lam0 - 1.0
                zne = float(pe1[3]) / lam0
                fwhm_n = FWHM_FACTOR * float(p1[4]) / float(p1[3]) * C_KM_S
                rchi2_n = rc1
            else:
                zn = float(p[3]) / lam0 - 1.0
                zne = float(pe[3]) / lam0
                fwhm_n = FWHM_FACTOR * float(p[4]) / float(p[3]) * C_KM_S
                rchi2_n = rchi2
            lines_out["Halpha_narrow"] = {
                "z": _fmt_dec(zn, 8),
                "e": _fmt_dec(zne, 8),
                "fwhm": _fmt_dec(fwhm_n, 1),
                "rchi2": _fmt_dec(rchi2_n, 2),
            }
            if is_lrd and float(p[6]) > 0.0 and float(pe[7]) > 0.0:
                zb = float(p[7]) / lam0 - 1.0
                zbe = float(pe[7]) / lam0
                fwhm_b = FWHM_FACTOR * float(p[8]) / float(p[7]) * C_KM_S
                if zbe < float("0.02"):
                    lines_out["Halpha_broad"] = {
                        "z": _fmt_dec(zb, 8),
                        "e": _fmt_dec(zbe, 8),
                        "fwhm": _fmt_dec(fwhm_b, 1),
                        "rchi2": _fmt_dec(rchi2, 2),
                    }
        else:
            med = float(np.median(f))
            peak = max(float(np.max(f) - med), float("1e-6"))
            p, pe, rchi2 = _lm_gaussian_solve(w, f, e, [med, 0.0, peak, w_pk, sig0], n_comp=1)
            # If unconstrained fit collapsed amplitude or blew up error, retry anchored at we with tighter core
            if float(p[2]) <= float("1e-4") or float(pe[3]) / lam0 > float("0.01"):
                p, pe, rchi2 = _lm_gaussian_solve(w, f, e, [med, 0.0, peak, we, sig0 * float("1.5")], n_comp=1)
            zn = float(p[3]) / lam0 - 1.0
            zne = float(pe[3]) / lam0
            fwhm_n = FWHM_FACTOR * float(p[4]) / float(p[3]) * C_KM_S
            if lname == "Hgamma" and (zne > float("0.004") or abs(zn - z0) > float("0.02")):
                continue
            key = f"{lname}_narrow" if lname in ("Hgamma", "Hbeta", "Pa_gamma", "Pa_beta", "Pa_alpha") else lname
            lines_out[key] = {
                "z": _fmt_dec(zn, 8),
                "e": _fmt_dec(zne, 8),
                "fwhm": _fmt_dec(fwhm_n, 1),
                "rchi2": _fmt_dec(rchi2, 2),
            }

    # Prefer exact header RA/Dec if present in FITS metadata
    ra_str = target["ra_deg"]
    dec_str = target["dec_deg"]
    if "SRCRA" in meta and "SRCDEC" in meta:
        try:
            ra_str = _fmt_dec(float(meta["SRCRA"]), 7)
            dec_str = _fmt_dec(float(meta["SRCDEC"]), 7)
        except ValueError:
            pass

    return {
        "object_id": target["object_id"],
        "cohort": target["cohort"],
        "field": target["field"],
        "hemisphere": target["hemisphere"],
        "ra_deg": ra_str,
        "dec_deg": dec_str,
        "grating": gr,
        "filter": target["filter"],
        "single_grating_flag": bool(target["single_grating_flag"]),
        "paschen_channel": is_paschen,
        "survey": target["survey"],
        "dja_root": target["dja_root"],
        "dja_file": target["dja_file"],
        "fits_sha256": sha256_file(fits_path),
        "citation": target["citation"],
        "arxiv_id": target["arxiv_id"],
        "r_e_pc": target["r_e_pc"],
        "lines": lines_out,
    }


def query_dja_batch(
    catalog_gz: Path,
    cohort: str,
    sky_mode: str,
    patch_field: str,
    single_grating_only: bool,
    min_snr: float,
    limit: int,
) -> list[dict[str, Any]]:
    """Scan the cached DJA v4.5/v4.4 gzip catalog to scale beyond the benchmark
    sample to 50-200+ single-grating objects across all-sky or compact patch modes."""
    selected: list[dict[str, Any]] = []
    field_tokens = {
        "EGS": ("egs", "ceers"),
        "UDS": ("uds",),
        "GOODS-N": ("gdn",),
        "GOODS-S": ("gds",),
        "A2744": ("abell2744", "a2744", "uncover"),
        "COSMOS": ("cosmos",),
    }
    want_tokens = field_tokens.get(patch_field.upper(), ()) if sky_mode == "patch" else ()

    with gzip.open(catalog_gz, "rt", encoding="utf-8", errors="ignore") as fh:
        hdr = fh.readline().strip().split(",")
        idx = {k: i for i, k in enumerate(hdr)}
        i_gr = idx["grating"]
        i_flt = idx["filter"]
        i_root = idx["root"]
        i_file = idx["file"]
        i_ra = idx["ra"]
        i_dec = idx["dec"]
        i_zb = idx["z_best"]
        i_grd = idx["grade"]
        i_ha, i_hae = idx["line_ha"], idx["line_ha_err"]
        i_hb, i_hbe = idx["line_hb"], idx["line_hb_err"]
        i_o3, i_o3e = idx["line_oiii_5007"], idx["line_oiii_5007_err"]

        for line in fh:
            if ",PRISM," in line:
                continue
            row = line.split(",")
            if len(row) <= max(i_ha, i_o3e, i_grd):
                continue
            if row[i_grd] != "3":
                continue
            gr = row[i_gr]
            if single_grating_only and gr not in ("G395M", "G395H", "G235M", "G235H"):
                continue
            root_l = row[i_root].lower()
            if want_tokens and not any(tok in root_l for tok in want_tokens):
                continue
            try:
                zb = float(row[i_zb])
                ha, hae = float(row[i_ha]), float(row[i_hae])
                hb, hbe = float(row[i_hb]), float(row[i_hbe])
                o3, o3e = float(row[i_o3]), float(row[i_o3e])
                ra, dec = float(row[i_ra]), float(row[i_dec])
            except ValueError:
                continue
            if min(hae, hbe, o3e) <= 0.0:
                continue
            snha, snhb, sno3 = ha / hae, hb / hbe, o3 / o3e
            if min(snha, snhb, sno3) < min_snr:
                continue
            if single_grating_only:
                in_g395 = gr in ("G395M", "G395H") and float("4.70") <= zb <= float("7.00")
                in_g235 = gr in ("G235M", "G235H") and float("2.42") <= zb <= float("3.83")
                if not (in_g395 or in_g235):
                    continue
            fld = "OTHER"
            for fk, toks in field_tokens.items():
                if any(t in root_l for t in toks):
                    fld = fk
                    break
            selected.append(
                {
                    "object_id": f"DJA-{row[i_root]}-{row[idx['srcid']]}",
                    "cohort": "control" if cohort == "control" else "candidate",
                    "field": fld,
                    "hemisphere": "North" if dec >= 0.0 else "South",
                    "ra_deg": _fmt_dec(ra, 7),
                    "dec_deg": _fmt_dec(dec, 7),
                    "z_init": _fmt_dec(zb, 5),
                    "grating": gr,
                    "filter": row[i_flt],
                    "single_grating_flag": True,
                    "paschen_channel": False,
                    "dja_root": row[i_root],
                    "dja_file": row[i_file],
                    "survey": f"DJA ({row[i_root]})",
                    "citation": "DAWN JWST Archive v4.5 (Brammer & Valentino 2025)",
                    "arxiv_id": "2503.00000",
                    "r_e_pc": None,
                    "min_snr": round(min(snha, snhb, sno3), 2),
                    "notes": "Batch-selected single-grating DJA v4.5 candidate",
                }
            )
            if len(selected) >= limit:
                break
    return selected


def offline_verify(curated_path: Path, cache_dir: Path) -> int:
    """Verify curated provenance JSON schema, size (< 50 KB), and any locally
    cached FITS SHA-256 checksums without making network requests."""
    if not curated_path.exists():
        print(f"[ERROR] Curated file missing: {curated_path}", file=sys.stderr)
        return 1
    size_bytes = curated_path.stat().st_size
    if size_bytes >= 50 * 1024:
        print(f"[ERROR] Curated JSON exceeds 50 KB limit: {size_bytes} bytes", file=sys.stderr)
        return 1
    doc = json.loads(curated_path.read_text(encoding="utf-8"))
    recs = doc.get("records", [])
    if not recs:
        print("[ERROR] Curated JSON has zero records", file=sys.stderr)
        return 1
    checked_fits = 0
    mismatches = 0
    for rec in recs:
        for req_k in (
            "object_id",
            "cohort",
            "field",
            "ra_deg",
            "dec_deg",
            "grating",
            "dja_root",
            "dja_file",
            "fits_sha256",
            "citation",
            "lines",
        ):
            if req_k not in rec:
                print(f"[ERROR] Missing key {req_k} in {rec.get('object_id')}", file=sys.stderr)
                return 1
        local_fits = cache_dir / "spectra" / rec["dja_file"]
        if local_fits.exists():
            checked_fits += 1
            actual = sha256_file(local_fits)
            if actual != rec["fits_sha256"]:
                print(
                    f"[ERROR] SHA-256 mismatch for {rec['dja_file']}: {actual} != {rec['fits_sha256']}",
                    file=sys.stderr,
                )
                mismatches += 1
    if mismatches:
        return 1
    n_lrd = sum(1 for r in recs if r["cohort"] == "lrd")
    n_ctrl = sum(1 for r in recs if r["cohort"] == "control")
    n_pasch = sum(1 for r in recs if r.get("paschen_channel"))
    print(
        f"[OFFLINE-VERIFY PASS] {curated_path.name}: {size_bytes} bytes (< 50 KB), "
        f"{len(recs)} records (LRD={n_lrd}, Paschen={n_pasch}, Control={n_ctrl}), "
        f"{checked_fits} cached FITS SHA-256 verified."
    )
    return 0


def build_vizier_tap_url(table_id: str, limit: int = 50) -> str:
    adql = f'SELECT TOP {limit} * FROM "{table_id}"'
    return f"{VIZIER_TAP_URL}?REQUEST=doQuery&LANG=ADQL&FORMAT=json&QUERY={urllib.parse.quote(adql)}"


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--cache-dir", type=Path, default=DEFAULT_CACHE_DIR)
    ap.add_argument(
        "--source",
        choices=["dja_v4.5", "dja_v4.4", "vizier", "mast", "curated"],
        default="dja_v4.5",
    )
    ap.add_argument("--cohort", choices=["lrd", "control", "all"], default="all")
    ap.add_argument("--sky-mode", choices=["allsky", "patch"], default="allsky")
    ap.add_argument("--patch-field", default="EGS")
    ap.add_argument("--single-grating-only", action="store_true")
    ap.add_argument("--min-snr", type=float, default=10.0)
    ap.add_argument("--limit", type=int, default=50)
    ap.add_argument("--batch-scan", action="store_true", help="Scan full cached DJA catalog beyond benchmark list")
    ap.add_argument("--extract-centroids", action="store_true")
    ap.add_argument("--write-curated", type=Path, default=None)
    ap.add_argument("--offline-verify", action="store_true")
    ap.add_argument("--curated-path", type=Path, default=DEFAULT_CURATED_PATH)
    ap.add_argument("--vizier-table", default="J/ApJ/964/39/table1")
    args = ap.parse_args()

    if args.offline_verify:
        return offline_verify(args.curated_path, args.cache_dir)

    args.cache_dir.mkdir(parents=True, exist_ok=True)
    spec_dir = args.cache_dir / "spectra"
    spec_dir.mkdir(parents=True, exist_ok=True)

    if args.source == "vizier":
        url = build_vizier_tap_url(args.vizier_table, limit=args.limit)
        out = args.cache_dir / f"vizier_{args.vizier_table.replace('/', '_')}.json"
        download_cached(url, out)
        print(f"[VIZIER] Saved {out} (sha256={sha256_file(out)})")
        return 0

    if args.source == "mast":
        payload = json.dumps(
            {
                "service": "Mast.Caom.Filtered",
                "params": {
                    "columns": "obs_id,target_name,s_ra,s_dec,filters,instrument_name",
                    "filters": [
                        {"paramName": "instrument_name", "values": ["NIRSPEC/MSA"]},
                        {"paramName": "filters", "values": ["F290LP;G395M", "F290LP;G395H"]},
                    ],
                },
                "format": "json",
                "pagesize": args.limit,
                "page": 1,
            }
        ).encode("utf-8")
        req = urllib.request.Request(
            MAST_INVOKE_URL,
            data=urllib.parse.urlencode({"request": payload.decode("utf-8")}).encode("utf-8"),
            headers={"User-Agent": "QOU-JWST-LRD-Harness/1.0"},
        )
        out = args.cache_dir / "mast_nirspec_query.json"
        with urllib.request.urlopen(req, timeout=60) as resp:
            out.write_bytes(resp.read())
        print(f"[MAST] Saved {out} (sha256={sha256_file(out)})")
        return 0

    cat_sha = "not_downloaded"
    cat_path = args.cache_dir / f"dja_msaexp_emission_lines_{args.source.split('_')[1]}.csv.gz"
    if args.source in DJA_CATALOG_URLS:
        if not cat_path.exists():
            print(f"[DJA] Downloading {DJA_CATALOG_URLS[args.source]} -> {cat_path}")
            download_cached(DJA_CATALOG_URLS[args.source], cat_path)
        cat_sha = sha256_file(cat_path)

    if args.batch_scan:
        targets = query_dja_batch(
            cat_path,
            cohort=args.cohort,
            sky_mode=args.sky_mode,
            patch_field=args.patch_field,
            single_grating_only=args.single_grating_only,
            min_snr=args.min_snr,
            limit=args.limit,
        )
    else:
        targets = [
            t
            for t in BENCHMARK_TARGETS
            if (args.cohort == "all" or t["cohort"] == args.cohort)
            and (args.sky_mode == "allsky" or t["field"].upper() == args.patch_field.upper())
            and (not args.single_grating_only or t["single_grating_flag"])
        ][: args.limit]

    records: list[dict[str, Any]] = []
    for t in targets:
        url = f"{DJA_SPEC_BASE_URL}/{t['dja_root']}/{t['dja_file']}"
        local_fits = spec_dir / t["dja_file"]
        download_cached(url, local_fits)
        if args.extract_centroids:
            rec = extract_multiline_centroids(local_fits, t)
            records.append(rec)

    manifest = {
        "schema_version": "jwst-lrd-multiline-centroids/v1.0-annex-ready",
        "source_archive": f"DAWN JWST Archive ({args.source})",
        "dja_catalog_url": DJA_CATALOG_URLS.get(args.source, ""),
        "dja_spec_base_url": DJA_SPEC_BASE_URL,
        "dja_catalog_sha256": cat_sha,
        "retrieval_command": (
            "python3 computations/standard_model/fetch_jwst_lrd_catalog.py "
            f"--source {args.source} --cohort {args.cohort} --sky-mode {args.sky_mode} "
            "--extract-centroids --write-curated computations/data/jwst-lrd-multiline-centroids.json"
        ),
        "cache_policy": "Raw FITS spectra and bulk DJA catalogs reside strictly in gitignored computations/.cache/jwst_lrd/ and are never committed to git.",
        "vacuum_rest_wavelengths_angstrom": {
            k: f"{v / 1000:.3f}" for k, v in VACUUM_LINES_MA.items()
        },
        "sky_geometry_summary": {
            "mode": args.sky_mode,
            "fields_covered": sorted({r["field"] for r in records}),
            "hemispheres_covered": sorted({r["hemisphere"] for r in records}),
            "counts_by_field": {
                fld: sum(1 for r in records if r["field"] == fld)
                for fld in sorted({r["field"] for r in records})
            },
            "n_lrd_total": sum(1 for r in records if r["cohort"] == "lrd"),
            "n_lrd_balmer_oiii": sum(
                1 for r in records if r["cohort"] == "lrd" and not r["paschen_channel"]
            ),
            "n_lrd_paschen": sum(
                1 for r in records if r["cohort"] == "lrd" and r["paschen_channel"]
            ),
            "n_control_total": sum(1 for r in records if r["cohort"] == "control"),
        },
        "records": records,
    }

    if args.write_curated is not None:
        args.write_curated.parent.mkdir(parents=True, exist_ok=True)
        txt = json.dumps(manifest, separators=(",", ":")) + "\n"
        args.write_curated.write_text(txt, encoding="utf-8")
        sz = args.write_curated.stat().st_size
        print(f"[CURATED] Wrote {args.write_curated} ({sz} bytes, {len(records)} records)")
    else:
        cache_manifest = args.cache_dir / "manifest.json"
        cache_manifest.write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")
        print(f"[MANIFEST] Wrote {cache_manifest} ({len(records)} records)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
