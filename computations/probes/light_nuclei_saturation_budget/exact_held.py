"""Exact arithmetic shared by the light-nuclei saturation-budget probes.

Owner rule for this probe family (PR #14227): "Exact where possible, hold rest".

EXACT here. Counts, occupancies, the factor 1/2, quartet offers, the LP primal and its
snapped dual certificate are `Fraction`s. The Yukawa ratio y2 = e^{-3(sqrt2 - 1)}/sqrt2 is
the exact sympy expression `Y2`. A number is evaluated (sp.N(x, 60)) only to order it or
to print it; no probe sets a working precision.

HELD. Every value the production assembly returns (b_pair, w_like_ratio, rho_q1, w_hinge,
cell capacities, the strong-contact budget, E_C, the shell term dB) is an mpf at the
production modules' own working precision, or float64 for the shell term by its design.
`held` takes it as the exact rational of that binary float, so the probe adds no rounding
of its own; the value's error is production's.

MEASURED. CODATA m_e and the AME2020 binding energies of the probed nuclides are read once,
into the labelled table `MEASURED`.
"""
from fractions import Fraction

import mpmath
import sympy as sp

import pathlib as _cc_pl, sys as _cc_sys  # noqa: E402  codata_constants lives in computations/substrate (bean qou-q5pf)
_cc_sys.path.insert(0, str(next(_p for _p in _cc_pl.Path(__file__).resolve().parents if (_p / "computations" / "substrate" / "codata_constants.py").is_file()) / "computations" / "substrate"))
from codata_constants import M_E_MEV
from ame_2020_binding_energies import _binding_mev_exact

HALF = Fraction(1, 2)
Y2 = sp.exp(-3 * (sp.sqrt(2) - 1)) / sp.sqrt(2)

PRIMARY = [("He4", 2, 2), ("C12", 6, 6), ("O16", 8, 8), ("Ca40", 20, 20), ("Fe56", 26, 30),
           ("Sn120", 50, 70), ("Pb208", 82, 126), ("U238", 92, 146), ("C13", 6, 7), ("N13", 7, 6)]
SHAPE = [("Li6", 3, 3), ("Li7", 3, 4), ("Be9", 4, 5), ("B10", 5, 5), ("B11", 5, 6), ("N14", 7, 7),
         ("Ne20", 10, 10), ("Mg24", 12, 12), ("Si28", 14, 14), ("S32", 16, 16), ("Ar36", 18, 18),
         ("Ca48", 20, 28), ("Ni58", 28, 30), ("Zr90", 40, 50)]

# Measured inputs, each with its source. Exact decimals as the sources quote them.
MEASURED = {
    "m_e_MeV": {"source": "CODATA 2022", "value": Fraction(str(M_E_MEV))},
    "B_MeV": {"source": "AME2020", "value": {(Z, Z + N): Fraction(_binding_mev_exact(Z, Z + N))
                                              for _n, Z, N in PRIMARY + SHAPE}},
}


def ame_B(Z, A):
    """AME2020 binding energy (MeV) of (Z, A), from the MEASURED table."""
    return MEASURED["B_MeV"]["value"][(Z, A)]


def m_e_mpf():
    """CODATA m_e as the mpf the production evaluator takes (its own working precision)."""
    return mpmath.mpf(str(M_E_MEV))


def held(x):
    """A production value (mpf, float or int) as the exact rational of its binary float."""
    if isinstance(x, (int, Fraction)):
        return Fraction(x)
    if isinstance(x, float):
        return Fraction(x)
    sign, man, exp, _bc = mpmath.mpf(x)._mpf_
    return (-1 if sign else 1) * Fraction(man) * Fraction(2) ** exp


def n60(x):
    """sp.N(x, 60): the 60-digit value of an exact quantity, to order or print it."""
    if isinstance(x, Fraction):
        x = sp.Rational(x.numerator, x.denominator)
    return sp.N(sp.sympify(x), 60)


def as_float(x):
    """float64 of an exact quantity, for the float64-by-design shell term."""
    return float(x) if isinstance(x, (int, Fraction)) else float(n60(x))


def show(x, n):
    """x printed to n significant digits, in mpmath's `nstr` format."""
    return mpmath.nstr(mpmath.mp.make_mpf(sp.Float(n60(x), 60)._mpf_), n)


def num(s):
    """A printed decimal (a witness field) back as an exact rational."""
    return Fraction(s)
