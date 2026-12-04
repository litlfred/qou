#!/usr/bin/env python3
"""Generate appendix markdown table v2: includes observed atomic mass."""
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

q = Q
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

m_p = float(S(mu_u, mu_u) + 2 * S(mu_u, mu_d))
m_n = float(2 * S(mu_u, mu_d) + S(mu_d, mu_d))
m_e = M_E_MEV

# (Z, A, sym, name, B/A MeV, observed atomic mass MeV)
# Observed = nuclear mass (AME2020) + Z*m_e
# For light elements: CODATA 2022 atomic masses where available
# For heavier: AME2020 nuclear mass + Z*m_e
elements = [
    ( 1,   1, "H",   "Hydrogen",      0.0000,    _NI.AME2020_ATOMIC_MASS_H1_MEV),
    ( 2,   4, "He",  "Helium",        _NI.AME2020_BA_He4_MEV_4DP,   _NI.AME2020_ATOMIC_MASS_He4_MEV),
    ( 3,   7, "Li",  "Lithium",       _NI.AME2020_BA_Li7_MEV_4DP,   _NI.AME2020_ATOMIC_MASS_Li7_MEV_3DP),
    ( 4,   9, "Be",  "Beryllium",     _NI.AME2020_BA_Be9_MEV_4DP,   _NI.AME2020_ATOMIC_MASS_Be9_MEV),
    ( 5,  11, "B",   "Boron",         _NI.AME2020_BA_B11_MEV_4DP,  _NI.AME2020_ATOMIC_MASS_B11_MEV),
    ( 6,  12, "C",   "Carbon",        _NI.AME2020_BA_C12_MEV_4DP,  _NI.AME2020_ATOMIC_MASS_C12_MEV_3DP),
    ( 7,  14, "N",   "Nitrogen",      _NI.AME2020_BA_N14_MEV,  _NI.AME2020_ATOMIC_MASS_N14_MEV),
    ( 8,  16, "O",   "Oxygen",        _NI.AME2020_BA_O16_MEV,  _NI.AME2020_ATOMIC_MASS_O16_MEV),
    ( 9,  19, "F",   "Fluorine",      _NI.AME2020_BA_F19_MEV,  _NI.AME2020_ATOMIC_MASS_F19_MEV_3DP_ALT2),
    (10,  20, "Ne",  "Neon",          _NI.AME2020_BA_Ne20_MEV,  _NI.AME2020_ATOMIC_MASS_Ne20_MEV_3DP_ALT2),
    (11,  23, "Na",  "Sodium",        _NI.AME2020_BA_Na23_MEV,  _NI.AME2020_ATOMIC_MASS_Na23_MEV_3DP_ALT2),
    (12,  24, "Mg",  "Magnesium",     _NI.AME2020_BA_Mg24_MEV,  _NI.AME2020_ATOMIC_MASS_Mg24_MEV_3DP_ALT2),
    (13,  27, "Al",  "Aluminium",     _NI.AME2020_BA_Al27_MEV,  25132.892),
    (14,  28, "Si",  "Silicon",       _NI.AME2020_BA_Si28_MEV,  _NI.AME2020_ATOMIC_MASS_Si28_MEV_3DP_ALT2),
    (15,  31, "P",   "Phosphorus",    _NI.AME2020_BA_P31_MEV,  _NI.AME2020_ATOMIC_MASS_P31_MEV_3DP_ALT2),
    (16,  32, "S",   "Sulfur",        _NI.AME2020_BA_S32_MEV,  29789.154),
    (17,  35, "Cl",  "Chlorine",      _NI.AME2020_BA_Cl35_MEV,  32573.454),
    (18,  40, "Ar",  "Argon",         _NI.AME2020_BA_Ar40_MEV,  _NI.AME2020_ATOMIC_MASS_Ar40_MEV_3DP_ALT2),
    (19,  39, "K",   "Potassium",     _NI.AME2020_BA_K39_MEV,  _NI.AME2020_ATOMIC_MASS_K39_MEV),
    (20,  40, "Ca",  "Calcium",       _NI.AME2020_BA_Ca40_MEV_4DP,  _NI.AME2020_ATOMIC_MASS_Ca40_MEV_3DP_ALT2),
    (21,  45, "Sc",  "Scandium",      _NI.AME2020_BA_Sc45_MEV,  _NI.AME2020_ATOMIC_MASS_Sc45_MEV),
    (22,  48, "Ti",  "Titanium",      _NI.AME2020_BA_Ti48_MEV,  _NI.AME2020_ATOMIC_MASS_Ti48_MEV),
    (23,  51, "V",   "Vanadium",      _NI.AME2020_BA_V51_MEV,  _NI.AME2020_ATOMIC_MASS_V51_MEV),
    (24,  52, "Cr",  "Chromium",      _NI.AME2020_BA_Cr52_MEV,  _NI.AME2020_ATOMIC_MASS_Cr52_MEV),
    (25,  55, "Mn",  "Manganese",     _NI.AME2020_BA_Mn55_MEV,  _NI.AME2020_ATOMIC_MASS_Mn55_MEV),
    (26,  56, "Fe",  "Iron",          _NI.AME2020_BA_Fe56_MEV,  _NI.AME2020_ATOMIC_MASS_Fe56_MEV),
    (27,  59, "Co",  "Cobalt",        _NI.AME2020_BA_Co59_MEV,  _NI.AME2020_ATOMIC_MASS_Co59_MEV),
    (28,  58, "Ni",  "Nickel",        _NI.AME2020_BA_Ni58_MEV,  _NI.AME2020_ATOMIC_MASS_Ni58_MEV),
    (29,  63, "Cu",  "Copper",        _NI.AME2020_BA_Cu63_MEV,  _NI.AME2020_ATOMIC_MASS_Cu63_MEV),
    (30,  64, "Zn",  "Zinc",          _NI.AME2020_BA_Zn64_MEV,  _NI.AME2020_ATOMIC_MASS_Zn64_MEV),
    (31,  69, "Ga",  "Gallium",       _NI.AME2020_BA_Ga69_MEV,  _NI.AME2020_ATOMIC_MASS_Ga69_MEV),
    (32,  74, "Ge",  "Germanium",     _NI.AME2020_BA_Ge74_MEV,  _NI.AME2020_ATOMIC_MASS_Ge74_MEV),
    (33,  75, "As",  "Arsenic",       _NI.AME2020_BA_As75_MEV,  _NI.AME2020_ATOMIC_MASS_As75_MEV),
    (34,  80, "Se",  "Selenium",      _NI.AME2020_BA_Se80_MEV,  _NI.AME2020_ATOMIC_MASS_Se80_MEV),
    (35,  79, "Br",  "Bromine",       8.6961,  73511.439),
    (36,  84, "Kr",  "Krypton",       _NI.AME2020_BA_Kr84_MEV,  _NI.AME2020_ATOMIC_MASS_Kr84_MEV),
    (37,  85, "Rb",  "Rubidium",      _NI.AME2020_BA_Rb85_MEV,  _NI.AME2020_ATOMIC_MASS_Rb85_MEV),
    (38,  88, "Sr",  "Strontium",     _NI.AME2020_BA_Sr88_MEV,  _NI.AME2020_ATOMIC_MASS_Sr88_MEV),
    (39,  89, "Y",   "Yttrium",       _NI.AME2020_BA_Y89_MEV,  _NI.AME2020_ATOMIC_MASS_Y89_MEV),
    (40,  90, "Zr",  "Zirconium",     _NI.AME2020_BA_Zr90_MEV,  _NI.AME2020_ATOMIC_MASS_Zr90_MEV),
    (41,  93, "Nb",  "Niobium",       _NI.AME2020_BA_Nb93_MEV,  _NI.AME2020_ATOMIC_MASS_Nb93_MEV),
    (42,  98, "Mo",  "Molybdenum",    _NI.AME2020_BA_Mo98_MEV,  _NI.AME2020_ATOMIC_MASS_Mo98_MEV),
    (43,  98, "Tc",  "Technetium",    8.5937,  91201.690),
    (44, 102, "Ru",  "Ruthenium",     _NI.AME2020_BA_Ru102_MEV,  _NI.AME2020_ATOMIC_MASS_Ru102_MEV),
    (45, 103, "Rh",  "Rhodium",       _NI.AME2020_BA_Rh103_MEV,  _NI.AME2020_ATOMIC_MASS_Rh103_MEV),
    (46, 106, "Pd",  "Palladium",     8.5670,  98650.068),
    (47, 107, "Ag",  "Silver",        _NI.AME2020_BA_Ag107_MEV,  _NI.AME2020_ATOMIC_MASS_Ag107_MEV),
    (48, 114, "Cd",  "Cadmium",       8.5398, 106099.565),
    (49, 115, "In",  "Indium",        _NI.AME2020_BA_In115_MEV, _NI.AME2020_ATOMIC_MASS_In115_MEV),
    (50, 120, "Sn",  "Tin",           _NI.AME2020_BA_Sn120_MEV, _NI.AME2020_ATOMIC_MASS_Sn120_MEV),
    (51, 121, "Sb",  "Antimony",      _NI.AME2020_BA_Sb121_MEV, _NI.AME2020_ATOMIC_MASS_Sb121_MEV),
    (52, 130, "Te",  "Tellurium",     8.4390, 121006.014),
    (53, 127, "I",   "Iodine",        _NI.AME2020_BA_I127_MEV, _NI.AME2020_ATOMIC_MASS_I127_MEV),
    (54, 132, "Xe",  "Xenon",         _NI.AME2020_BA_Xe132_MEV, _NI.AME2020_ATOMIC_MASS_Xe132_MEV),
    (55, 133, "Cs",  "Caesium",       8.4100, _NI.AME2020_ATOMIC_MASS_Cs133_MEV),
    (56, 138, "Ba",  "Barium",        _NI.AME2020_BA_Ba138_MEV, _NI.AME2020_ATOMIC_MASS_Ba138_MEV),
    (57, 139, "La",  "Lanthanum",     _NI.AME2020_BA_La139_MEV, _NI.AME2020_ATOMIC_MASS_La139_MEV),
    (58, 140, "Ce",  "Cerium",        _NI.AME2020_BA_Ce140_MEV, _NI.AME2020_ATOMIC_MASS_Ce140_MEV),
    (59, 141, "Pr",  "Praseodymium",  _NI.AME2020_BA_Pr141_MEV, _NI.AME2020_ATOMIC_MASS_Pr141_MEV),
    (60, 142, "Nd",  "Neodymium",     _NI.AME2020_BA_Nd142_MEV, _NI.AME2020_ATOMIC_MASS_Nd142_MEV),
    (61, 145, "Pm",  "Promethium",    _NI.AME2020_BA_Pm145_MEV, _NI.AME2020_ATOMIC_MASS_Pm145_MEV),
    (62, 152, "Sm",  "Samarium",      _NI.AME2020_BA_Sm152_MEV, _NI.AME2020_ATOMIC_MASS_Sm152_MEV),
    (63, 153, "Eu",  "Europium",      _NI.AME2020_BA_Eu153_MEV, _NI.AME2020_ATOMIC_MASS_Eu153_MEV),
    (64, 158, "Gd",  "Gadolinium",    8.2140, 147103.801),
    (65, 159, "Tb",  "Terbium",       8.1990, 148036.810),
    (66, 164, "Dy",  "Dysprosium",    8.1865, 152694.974),
    (67, 165, "Ho",  "Holmium",       8.1710, 153628.020),
    (68, 166, "Er",  "Erbium",        8.1690, 154559.051),
    (69, 169, "Tm",  "Thulium",       8.1460, 157356.374),
    (70, 174, "Yb",  "Ytterbium",     8.1280, 162015.811),
    (71, 175, "Lu",  "Lutetium",      8.1165, 162948.512),
    (72, 180, "Hf",  "Hafnium",       8.0985, 167608.184),
    (73, 181, "Ta",  "Tantalum",      8.0870, 168540.893),
    (74, 184, "W",   "Tungsten",      8.0639, 171338.789),
    (75, 187, "Re",  "Rhenium",       8.0390, 174137.224),
    (76, 192, "Os",  "Osmium",        8.0194, 178797.845),
    (77, 193, "Ir",  "Iridium",       8.0060, 179731.221),
    (78, 195, "Pt",  "Platinum",      7.9930, 181596.049),
    (79, 197, "Au",  "Gold",          7.9759, 183461.707),
    (80, 202, "Hg",  "Mercury",       7.9530, 188123.533),
    (81, 205, "Tl",  "Thallium",      7.9370, 190920.960),
    (82, 208, "Pb",  "Lead",          _NI.AME2020_BA_Pb208_MEV, _NI.AME2020_ATOMIC_MASS_Pb208_MEV),
    (83, 209, "Bi",  "Bismuth",       _NI.AME2020_BA_Bi209_MEV, _NI.AME2020_ATOMIC_MASS_Bi209_MEV),
    (84, 209, "Po",  "Polonium",      _NI.AME2020_BA_Po209_MEV, _NI.AME2020_ATOMIC_MASS_Po209_MEV),
    (85, 210, "At",  "Astatine",      7.8147, _NI.AME2020_ATOMIC_MASS_At210_MEV),
    (86, 222, "Rn",  "Radon",         7.7227, 206802.402),
    (87, 223, "Fr",  "Francium",      7.7095, 207736.395),
    (88, 226, "Ra",  "Radium",        _NI.AME2020_BA_Ra226_MEV, _NI.AME2020_ATOMIC_MASS_Ra226_MEV),
    (89, 227, "Ac",  "Actinium",      _NI.AME2020_BA_Ac227_MEV, _NI.AME2020_ATOMIC_MASS_Ac227_MEV),
    (90, 232, "Th",  "Thorium",       _NI.AME2020_BA_Th232_MEV, _NI.AME2020_ATOMIC_MASS_Th232_MEV),
    (91, 231, "Pa",  "Protactinium",  7.6138, 215210.173),
    (92, 238, "U",   "Uranium",       _NI.AME2020_BA_U238_MEV, _NI.AME2020_ATOMIC_MASS_U238_MEV),
]

magic_Z = {2, 8, 20, 28, 50, 82}
magic_N = {2, 8, 20, 28, 50, 82, 126}

print("| $\\#$ | Element | $p$ | $n$ | Knot formula | $\\mathcal{M}_{\\mathrm{QOU}}$ | $\\mathcal{M}_{\\mathrm{obs}}$ | $B/A$ |")
print("|---:|---------|---:|---:|-------------|---:|---:|---:|")

for Z, A, sym, name, B_A, m_obs in elements:
    N = A - Z
    B_total = A * B_A
    m_qou = Z * m_p + N * m_n - B_total + Z * m_e

    formula = f"${Z}\\mathfrak{{p}} \\bowtie {N}\\mathfrak{{n}} \\bowtie {Z}T_{{2,3}}$"

    markers = ""
    if Z in magic_Z and N in magic_N:
        markers = "$^{\\diamond\\star}$"
    elif Z in magic_Z:
        markers = "$^{\\diamond}$"
    elif N in magic_N:
        markers = "$^{\\star}$"

    print(f"| {Z} | {name}{markers} | {Z} | {N} | {formula} | ${m_qou:.1f}$ | ${m_obs:.1f}$ | ${B_A:.4f}$ |")
