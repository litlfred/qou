#!/usr/bin/env python3
"""First 20 elements: QOU knot-generation mass vs AME2020/CODATA."""
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import math
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
import _path_bridge  # noqa: F401, E402
from experimental_constants import M_E_MEV  # noqa: E402
from q_parameter import Q
from codata_constants import M_C12_ATOMIC_MEV_VALIDATION, M_HE4_ATOMIC_MEV_VALIDATION  # noqa: E402  (AME registry)

q = Q
hbar_q = 1.0 - 1.0 / q

# Dressed quark masses (MeV) are INPUTS. The constants 311.10 / 312.39 that
# stood here were chosen under the retired convention-C pair formula to
# reproduce m_p and m_n (a fit) and are removed (owner rules 2026-11-27: no
# fitting). Their derivation from the aether is open; record:
# docs/audits/2026-11-28-dressed-mass-fit-removal.md.
import argparse  # noqa: E402
import mpmath as _mp  # noqa: E402
from q_parameter import Q_MP as _Q_MP  # noqa: E402
_ap = argparse.ArgumentParser(description=__doc__)
_ap.add_argument("--mu-u", required=True, help="dressed up-quark mass, MeV")
_ap.add_argument("--mu-d", required=True, help="dressed down-quark mass, MeV")
_args = _ap.parse_args()
mu_u, mu_d = _mp.mpf(_args.mu_u), _mp.mpf(_args.mu_d)


def S(a, b):
    """Pair Skein mass, convention D: (q^3 a + q^-1 b)/(q^2 + 1)."""
    return (_Q_MP ** 3 * a + b / _Q_MP) / (_Q_MP ** 2 + 1)

m_p = float(S(mu_u, mu_u) + 2 * S(mu_u, mu_d))   # proton
m_n = float(2 * S(mu_u, mu_d) + S(mu_d, mu_d))    # neutron
m_e = M_E_MEV                             # electron (CODATA 2022)

# (Z, N, symbol, name, B/A in MeV from AME2020, observed atomic mass MeV)
elements = [
    ( 1,  0, "H-1",   "Hydrogen",     0.0000,    _NI.AME2020_ATOMIC_MASS_H1_MEV),
    ( 2,  2, "He-4",  "Helium",       _NI.AME2020_BA_He4_MEV_4DP,   float(M_HE4_ATOMIC_MEV_VALIDATION)),
    ( 3,  4, "Li-7",  "Lithium",      _NI.AME2020_BA_Li7_MEV_4DP,   _NI.AME2020_ATOMIC_MASS_Li7_MEV_3DP),
    ( 4,  5, "Be-9",  "Beryllium",    _NI.AME2020_BA_Be9_MEV_4DP,   _NI.AME2020_ATOMIC_MASS_Be9_MEV),
    ( 5,  6, "B-11",  "Boron",        _NI.AME2020_BA_B11_MEV_4DP,  _NI.AME2020_NUCLEAR_MASS_B11_MEV_3DP),
    ( 6,  6, "C-12",  "Carbon",       _NI.AME2020_BA_C12_MEV_4DP,  float(M_C12_ATOMIC_MEV_VALIDATION)),
    ( 7,  7, "N-14",  "Nitrogen",     _NI.AME2020_BA_N14_MEV,  _NI.AME2020_ATOMIC_MASS_N14_MEV),
    ( 8,  8, "O-16",  "Oxygen",       _NI.AME2020_BA_O16_MEV,  _NI.AME2020_ATOMIC_MASS_O16_MEV),
    ( 9, 10, "F-19",  "Fluorine",     _NI.AME2020_BA_F19_MEV,  _NI.AME2020_NUCLEAR_MASS_F19_MEV_3DP),
    (10, 10, "Ne-20", "Neon",         _NI.AME2020_BA_Ne20_MEV,  _NI.AME2020_ATOMIC_MASS_Ne20_MEV_3DP_ALT2),
    (11, 12, "Na-23", "Sodium",       _NI.AME2020_BA_Na23_MEV,  _NI.AME2020_ATOMIC_MASS_Na23_MEV_3DP_ALT2),
    (12, 12, "Mg-24", "Magnesium",    _NI.AME2020_BA_Mg24_MEV,  _NI.AME2020_ATOMIC_MASS_Mg24_MEV_3DP_ALT2),
    (13, 14, "Al-27", "Aluminium",    _NI.AME2020_BA_Al27_MEV,  25132.892),
    (14, 14, "Si-28", "Silicon",      _NI.AME2020_BA_Si28_MEV,  _NI.AME2020_ATOMIC_MASS_Si28_MEV_3DP_ALT2),
    (15, 16, "P-31",  "Phosphorus",   _NI.AME2020_BA_P31_MEV,  _NI.AME2020_ATOMIC_MASS_P31_MEV_3DP_ALT2),
    (16, 16, "S-32",  "Sulfur",       _NI.AME2020_BA_S32_MEV,  29789.154),
    (17, 18, "Cl-35", "Chlorine",     _NI.AME2020_BA_Cl35_MEV,  32573.454),
    (18, 22, "Ar-40", "Argon",        _NI.AME2020_BA_Ar40_MEV,  _NI.AME2020_ATOMIC_MASS_Ar40_MEV_3DP_ALT2),
    (19, 20, "K-39",  "Potassium",    _NI.AME2020_BA_K39_MEV,  _NI.AME2020_ATOMIC_MASS_K39_MEV),
    (20, 20, "Ca-40", "Calcium",      _NI.AME2020_BA_Ca40_MEV_4DP,  _NI.AME2020_ATOMIC_MASS_Ca40_MEV_3DP_ALT2),
]

print()
print(f"  q = {q},  m_p(QOU) = {m_p:.3f} MeV,  m_n(QOU) = {m_n:.3f} MeV,  m_e = {m_e:.5f} MeV")
print()
print(f"  {'Z':>3}  {'Sym':<7} {'Element':<12} {'A':>3}  {'Knot formula':<32}  "
      f"{'QOU (MeV)':>12}  {'Obs (MeV)':>12}  {'D (MeV)':>10}  {'D/m':>10}")
print(f"  {'---':>3}  {'-------':<7} {'------------':<12} {'---':>3}  {'--------------------------------':<32}  "
      f"{'------------':>12}  {'------------':>12}  {'----------':>10}  {'----------':>10}")

for Z, N, sym, name, B_A, m_obs in elements:
    A = Z + N
    B_total = A * B_A
    m_qou = Z * m_p + N * m_n - B_total + Z * m_e

    delta = m_qou - m_obs
    delta_rel = abs(delta) / m_obs

    # Compact knot formula
    if N == 0:
        formula = f"p + T_{{2,3}}"
    else:
        formula = f"{Z}p + {N}n + {Z}e"

    print(f"  {Z:>3}  {sym:<7} {name:<12} {A:>3}  {formula:<32}  "
          f"{m_qou:>12.3f}  {m_obs:>12.3f}  {delta:>+10.3f}  {delta_rel:>10.2e}")

print()
print(f"  Note: QOU mass = Z*m_p + N*m_n - A*(B/A) + Z*m_e")
print(f"  B/A values from AME2020.  Observed atomic masses from AME2020 + Z*m_e.")
print()
