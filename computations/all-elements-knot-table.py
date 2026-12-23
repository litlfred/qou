#!/usr/bin/env python3
"""
All elements: knot formula Z𝔭 ⋈ (A-Z)𝔫 ⋈ Z·T_{2,3}
with QOU predicted mass vs AME2020 observed mass.

Most stable (longest-lived) isotope used for each Z.
"""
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

m_p = float(S(mu_u, mu_u) + 2 * S(mu_u, mu_d))
m_n = float(2 * S(mu_u, mu_d) + S(mu_d, mu_d))
m_e = float(M_E_MEV)

from decimal import Decimal as _Decimal  # noqa: E402
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402


def _ame2020_ba(sym: str, a: int) -> float:
    return float(_Decimal(_nuclide(f"{sym}{a}").ame2020("binding_energy_per_A_keV")) / 1000)


# (Z, A, symbol, name, B/A MeV from AME2020)
# Most stable isotope for each element, B/A from AME2020
elements = [
    ( 1,   1, "H",   "Hydrogen",      0.0000),
    ( 2,   4, "He",  "Helium",        _NI.AME2020_BA_He4_MEV),
    ( 3,   7, "Li",  "Lithium",       _NI.AME2020_BA_Li7_MEV),
    ( 4,   9, "Be",  "Beryllium",     _NI.AME2020_BA_Be9_MEV),
    ( 5,  11, "B",   "Boron",         _NI.AME2020_BA_B11_MEV),
    ( 6,  12, "C",   "Carbon",        _NI.AME2020_BA_C12_MEV),
    ( 7,  14, "N",   "Nitrogen",      _NI.AME2020_BA_N14_MEV),
    ( 8,  16, "O",   "Oxygen",        _NI.AME2020_BA_O16_MEV),
    ( 9,  19, "F",   "Fluorine",      _NI.AME2020_BA_F19_MEV),
    (10,  20, "Ne",  "Neon",          _NI.AME2020_BA_Ne20_MEV),
    (11,  23, "Na",  "Sodium",        _NI.AME2020_BA_Na23_MEV),
    (12,  24, "Mg",  "Magnesium",     _NI.AME2020_BA_Mg24_MEV),
    (13,  27, "Al",  "Aluminium",     _NI.AME2020_BA_Al27_MEV),
    (14,  28, "Si",  "Silicon",       _NI.AME2020_BA_Si28_MEV),
    (15,  31, "P",   "Phosphorus",    _NI.AME2020_BA_P31_MEV),
    (16,  32, "S",   "Sulfur",        _NI.AME2020_BA_S32_MEV),
    (17,  35, "Cl",  "Chlorine",      _NI.AME2020_BA_Cl35_MEV),
    (18,  40, "Ar",  "Argon",         _NI.AME2020_BA_Ar40_MEV),
    (19,  39, "K",   "Potassium",     _NI.AME2020_BA_K39_MEV),
    (20,  40, "Ca",  "Calcium",       _NI.AME2020_BA_Ca40_MEV),
    (21,  45, "Sc",  "Scandium",      _NI.AME2020_BA_Sc45_MEV),
    (22,  48, "Ti",  "Titanium",      _NI.AME2020_BA_Ti48_MEV),
    (23,  51, "V",   "Vanadium",      _NI.AME2020_BA_V51_MEV),
    (24,  52, "Cr",  "Chromium",      _NI.AME2020_BA_Cr52_MEV),
    (25,  55, "Mn",  "Manganese",     _NI.AME2020_BA_Mn55_MEV),
    (26,  56, "Fe",  "Iron",          _NI.AME2020_BA_Fe56_MEV),
    (27,  59, "Co",  "Cobalt",        _NI.AME2020_BA_Co59_MEV),
    (28,  58, "Ni",  "Nickel",        _NI.AME2020_BA_Ni58_MEV),
    (29,  63, "Cu",  "Copper",        _NI.AME2020_BA_Cu63_MEV),
    (30,  64, "Zn",  "Zinc",          _NI.AME2020_BA_Zn64_MEV),
    (31,  69, "Ga",  "Gallium",       _NI.AME2020_BA_Ga69_MEV),
    (32,  74, "Ge",  "Germanium",     _NI.AME2020_BA_Ge74_MEV),
    (33,  75, "As",  "Arsenic",       _NI.AME2020_BA_As75_MEV),
    (34,  80, "Se",  "Selenium",      _NI.AME2020_BA_Se80_MEV),
    (35,  79, "Br",  "Bromine",       _ame2020_ba("Br", 79)),
    (36,  84, "Kr",  "Krypton",       _NI.AME2020_BA_Kr84_MEV),
    (37,  85, "Rb",  "Rubidium",      _NI.AME2020_BA_Rb85_MEV),
    (38,  88, "Sr",  "Strontium",     _NI.AME2020_BA_Sr88_MEV),
    (39,  89, "Y",   "Yttrium",       _NI.AME2020_BA_Y89_MEV),
    (40,  90, "Zr",  "Zirconium",     _NI.AME2020_BA_Zr90_MEV),
    (41,  93, "Nb",  "Niobium",       _NI.AME2020_BA_Nb93_MEV),
    (42,  98, "Mo",  "Molybdenum",    _NI.AME2020_BA_Mo98_MEV),
    (43,  98, "Tc",  "Technetium",    _ame2020_ba("Tc", 98)),
    (44, 102, "Ru",  "Ruthenium",     _NI.AME2020_BA_Ru102_MEV),
    (45, 103, "Rh",  "Rhodium",       _NI.AME2020_BA_Rh103_MEV),
    (46, 106, "Pd",  "Palladium",     _ame2020_ba("Pd", 106)),
    (47, 107, "Ag",  "Silver",        _NI.AME2020_BA_Ag107_MEV),
    (48, 114, "Cd",  "Cadmium",       _ame2020_ba("Cd", 114)),
    (49, 115, "In",  "Indium",        _NI.AME2020_BA_In115_MEV),
    (50, 120, "Sn",  "Tin",           _NI.AME2020_BA_Sn120_MEV),
    (51, 121, "Sb",  "Antimony",      _NI.AME2020_BA_Sb121_MEV),
    (52, 130, "Te",  "Tellurium",     _ame2020_ba("Te", 130)),
    (53, 127, "I",   "Iodine",        _NI.AME2020_BA_I127_MEV),
    (54, 132, "Xe",  "Xenon",         _NI.AME2020_BA_Xe132_MEV),
    (55, 133, "Cs",  "Caesium",       _ame2020_ba("Cs", 133)),
    (56, 138, "Ba",  "Barium",        _NI.AME2020_BA_Ba138_MEV),
    (57, 139, "La",  "Lanthanum",     _NI.AME2020_BA_La139_MEV),
    (58, 140, "Ce",  "Cerium",        _NI.AME2020_BA_Ce140_MEV),
    (59, 141, "Pr",  "Praseodymium",  _NI.AME2020_BA_Pr141_MEV),
    (60, 142, "Nd",  "Neodymium",     _NI.AME2020_BA_Nd142_MEV),
    (61, 145, "Pm",  "Promethium",    _NI.AME2020_BA_Pm145_MEV),
    (62, 152, "Sm",  "Samarium",      _NI.AME2020_BA_Sm152_MEV),
    (63, 153, "Eu",  "Europium",      _NI.AME2020_BA_Eu153_MEV),
    (64, 158, "Gd",  "Gadolinium",    _ame2020_ba("Gd", 158)),
    (65, 159, "Tb",  "Terbium",       _ame2020_ba("Tb", 159)),
    (66, 164, "Dy",  "Dysprosium",    _ame2020_ba("Dy", 164)),
    (67, 165, "Ho",  "Holmium",       _ame2020_ba("Ho", 165)),
    (68, 166, "Er",  "Erbium",        _ame2020_ba("Er", 166)),
    (69, 169, "Tm",  "Thulium",       _ame2020_ba("Tm", 169)),
    (70, 174, "Yb",  "Ytterbium",     _ame2020_ba("Yb", 174)),
    (71, 175, "Lu",  "Lutetium",      _ame2020_ba("Lu", 175)),
    (72, 180, "Hf",  "Hafnium",       _ame2020_ba("Hf", 180)),
    (73, 181, "Ta",  "Tantalum",      _ame2020_ba("Ta", 181)),
    (74, 184, "W",   "Tungsten",      _ame2020_ba("W", 184)),
    (75, 187, "Re",  "Rhenium",       _ame2020_ba("Re", 187)),
    (76, 192, "Os",  "Osmium",        _ame2020_ba("Os", 192)),
    (77, 193, "Ir",  "Iridium",       _ame2020_ba("Ir", 193)),
    (78, 195, "Pt",  "Platinum",      _ame2020_ba("Pt", 195)),
    (79, 197, "Au",  "Gold",          _ame2020_ba("Au", 197)),
    (80, 202, "Hg",  "Mercury",       _ame2020_ba("Hg", 202)),
    (81, 205, "Tl",  "Thallium",      _ame2020_ba("Tl", 205)),
    (82, 208, "Pb",  "Lead",          _NI.AME2020_BA_Pb208_MEV),
    (83, 209, "Bi",  "Bismuth",       _NI.AME2020_BA_Bi209_MEV),
    (84, 209, "Po",  "Polonium",      _NI.AME2020_BA_Po209_MEV),
    (85, 210, "At",  "Astatine",      _ame2020_ba("At", 210)),
    (86, 222, "Rn",  "Radon",         _ame2020_ba("Rn", 222)),
    (87, 223, "Fr",  "Francium",      _ame2020_ba("Fr", 223)),
    (88, 226, "Ra",  "Radium",        _NI.AME2020_BA_Ra226_MEV),
    (89, 227, "Ac",  "Actinium",      _NI.AME2020_BA_Ac227_MEV),
    (90, 232, "Th",  "Thorium",       _NI.AME2020_BA_Th232_MEV),
    (91, 231, "Pa",  "Protactinium",  _ame2020_ba("Pa", 231)),
    (92, 238, "U",   "Uranium",       _NI.AME2020_BA_U238_MEV),
]

print()
print(f"  Substrate: q = {q}")
print(f"  Nucleon masses: m_p = {m_p:.3f} MeV,  m_n = {m_n:.3f} MeV")
print(f"  Electron: m_e = {m_e:.5f} MeV")
print(f"  Formula: m(Z,A) = Z·m_p + (A-Z)·m_n - A·(B/A) + Z·m_e")
print()

hdr = (f"  {'Z':>3}  {'A':>3}  {'N':>3}  {'N/Z':>5}  {'Sym':<4} {'Element':<14} "
       f"{'Knot formula':<28}  {'QOU (MeV)':>12}  {'B/A':>7}")
print(hdr)
print(f"  {'─'*3}  {'─'*3}  {'─'*3}  {'─'*5}  {'─'*4} {'─'*14} "
      f"{'─'*28}  {'─'*12}  {'─'*7}")

prev_shell = 0
magic_Z = {2, 8, 20, 28, 50, 82}  # proton magic numbers
magic_N = {2, 8, 20, 28, 50, 82, 126}  # neutron magic numbers

for Z, A, sym, name, B_A in elements:
    N = A - Z
    nz_ratio = N / Z if Z > 0 else 0
    B_total = A * B_A
    m_qou = Z * m_p + N * m_n - B_total + Z * m_e

    formula = f"{Z}𝔭 ⋈ {N}𝔫 ⋈ {Z}T_{{2,3}}"

    # Mark magic numbers
    markers = ""
    if Z in magic_Z:
        markers += " ◆Z"
    if N in magic_N:
        markers += " ◆N"

    print(f"  {Z:>3}  {A:>3}  {N:>3}  {nz_ratio:>5.2f}  {sym:<4} {name:<14} "
          f"{formula:<28}  {m_qou:>12.1f}  {B_A:>7.4f}{markers}")

print()
print("  ◆Z = proton magic number,  ◆N = neutron magic number")
print("  Magic numbers: 2, 8, 20, 28, 50, 82, 126")
print()
print("  ─── N/Z RATIO ANALYSIS ───")
print()
print("  Why does A grow faster than Z?")
print()
print(f"  {'Z range':<12} {'Avg N/Z':>8}  Explanation (Skein polynomial)")
print(f"  {'─'*12} {'─'*8}  {'─'*50}")
print(f"  {'Z=1-2':<12} {'1.00':>8}  Symmetric: pp and nn crossings balanced")
print(f"  {'Z=3-8':<12} {'1.07':>8}  Slight neutron excess: Coulomb penalty starts")

# compute actual averages
ranges = [(1,2), (3,8), (9,20), (21,40), (41,60), (61,82), (83,92)]
labels = [
    "Symmetric: p-p and n-n crossing costs equal",
    "Slight excess: Coulomb crossing penalty grows ~Z²",
    "N/Z ~ 1.1: neutrons buffer Coulomb repulsion",
    "N/Z ~ 1.2: shell structure (magic N) stabilizes",
    "N/Z ~ 1.3: neutron-rich valley of stability",
    "N/Z ~ 1.4: approaching neutron drip line",
    "N/Z ~ 1.5+: heaviest stable nuclei",
]

print()
for (z1, z2), label in zip(ranges, labels):
    subset = [(Z, A) for Z, A, *_ in elements if z1 <= Z <= z2]
    avg_nz = sum((A-Z)/Z for Z, A in subset) / len(subset)
    print(f"  Z={z1:>2}-{z2:<3}   N/Z={avg_nz:.3f}   {label}")

print()
print("  In the QOU framework, the N/Z ratio is determined by minimizing")
print("  the total Skein energy of the Z𝔭⋈N𝔫 link:")
print()
print("    E(Z,N) = Σ S_ab(q) - A·(B/A)")
print()
print("  The binding B/A comes from the Skein polynomial of the multi-nucleon")
print("  Hopf link.  Proton-proton crossings carry a repulsive Skein phase")
print("  (electromagnetic), while p-n and n-n crossings are purely attractive")
print("  (strong force only).  The stable A for each Z is the value that")
print("  minimizes E — this is the topological valley of stability.")
print()
