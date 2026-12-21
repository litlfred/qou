"""Exact inputs for the zero-fit vibrational-ladder probes (bean qou-zf3c).

Every measured value the probes compare against is a labelled entry of the table below,
kept as its published decimal string and read as an exact rational. Every computed
quantity is an exact sympy expression (rationals, radicals, exp/log/cos of exact
arguments); `fl` evaluates one only to print or to compare with a tolerance band.
There is no working precision and no float arithmetic in the computation itself.

The master parameter q0 is read from the production witness as the exact rational of
its recorded decimal.
"""
from __future__ import annotations

import json
from pathlib import Path

import sympy as sp

ROOT = Path(__file__).resolve().parents[3]
Q0 = sp.Rational(str(json.loads(
    (ROOT / "qou-mass" / "src" / "qou_mass" / "mass-endomorphism.witness.json").read_text())["q0Value"]))


def Q(s: str) -> sp.Rational:
    """The exact rational of a decimal string."""
    return sp.Rational(s)


def fl(x) -> float:
    """Display value of an exact expression (evaluated once, at the end)."""
    return float(sp.N(x, 40))


# --- Measured / reference values (comparison only; never in a proof) ----------------------
MEAS = {
    # CODATA 2018 / 2022
    "Eh_cm": Q("219474.6313632"),        # hartree in cm^-1
    "Eh_cm_short": Q("219474.63"),       # as quoted in the morse/R12 scripts
    "Eh_eV": Q("27.211386245988"),       # hartree in eV
    "Eh_eV_short": Q("27.211386"),
    "eV_cm": Q("8065.543937"),           # cm^-1 per eV
    "u_me": Q("1822.888486"),            # atomic mass unit in electron masses
    "mp_me": Q("1836.15267343"),         # proton / electron mass ratio
    "mp_u": Q("1.007276466621"),         # proton mass in u
    "md_u": Q("2.013553212745"),         # deuteron mass in u
    "md_u_r16": Q("2.01410177812"),      # deuterium atomic mass in u (R16 reduced mass)
    "mp_u_r16": Q("1.00727646688"),
    # AME2020 atomic masses (u)
    "m_H": Q("1.00782503"), "m_D": Q("2.01410178"), "m_O": Q("15.99491462"),
    "m_C13": Q("13.00335484"),
    # QOU depth (Conditional) in eV
    "D_QOU_H2_eV": Q("4.50243"), "D_QOU_OH_eV": Q("4.74119"),
    # Huber-Herzberg spectroscopic constants (cm^-1)
    "we_H2": Q("4401.21"), "wexe_H2": Q("121.33"), "Be_H2": Q("60.853"),
    "we_H2_short": Q("4401.2"),   # as quoted in R12
    "we_OH": Q("3737.76"), "wexe_OH": Q("84.88"),
    # H2 reference: r_e (a0), D_e (E_h), omega_e x_e / B_e, x for H2/D2/HD
    "re_H2": Q("1.4011"), "re_H2_short": Q("1.401"), "De_H2": Q("0.1745"),
    "wxB_H2": Q("1.994"), "wxB_alt": Q("2.078"),
    "x_H2": Q("0.02757"), "x_D2": Q("0.01984"), "x_HD": Q("0.02404"),
    # CO2 / water band centres (cm^-1)
    # H2+ fundamental interval (Doran, Hoelsch, Beyer, Merkt et al., arXiv:2401.09194), cm^-1
    "dG12_H2plus": Q("2191.126614"),
    # theory reference (not measured): H2 BO energy at R = 1.4 a0 (kolos1968 / pachucki2010), E_h
    "E_BO_H2_1p4": Q("-1.1744757"),
    "CO2_12_nu3": Q("2349.143"), "CO2_12_nu2": Q("667.380"),
    "CO2_13_nu3": Q("2283.488"), "CO2_13_nu2": Q("648.478"), "CO2_nu1_unpert": Q("1337"),
    "H2O_nu1": Q("3657.05"), "H2O_nu2": Q("1594.75"), "H2O_nu3": Q("3755.93"),
    "D2O_nu1": Q("2671.65"), "D2O_nu2": Q("1178.38"), "D2O_nu3": Q("2787.72"),
    # Komasa et al., JCTC 7, 3105 (2011), Tables 1-2: D0(v, J=0) in cm^-1, v = 0..6
    "D0_H2": [Q(s) for s in ("36118.0696", "31956.9034", "28031.0670", "24335.6787",
                             "20867.7039", "17626.1400", "14612.2901")],
    "D0_D2": [Q(s) for s in ("36748.3634", "33754.7463", "30880.2430", "28122.7615",
                             "25480.6486", "22952.7114", "20538.2479")],
}

# --- Earlier probe outputs that later probes read as inputs (recorded in docs/audits) ------
PRIOR = {
    "w_Wang_H2": Q("4205.8596"),        # R15 harmonic omega (cm^-1)
    "De_Wang": Q("0.1391"),             # R12b Wang D_e (E_h)
    "Delta_Wang": Q("2.0370"), "re_Wang": Q("1.4140"),   # R12/R14
    "HOH_angle_deg": Q("104.7195"),     # QOU water angle reading (degrees)
    "tetra_cos": sp.Rational(-1, 3),
    # R7 / R8b potential profiles Phi(s), s = 0, 1, 2
    "R7 min": [Q("-3.821004"), Q("-4.837744"), Q("-3.451811")],
    "R7 mean": [Q("-3.036041"), Q("-3.695051"), Q("-3.152123")],
    "R8b min": [Q("-1.7134"), Q("-4.83774"), Q("-3.45181")],
    "R8b mean": [Q("-0.76036"), Q("-3.69505"), Q("-3.15212")],
    # R9 profiles U(s)
    "R9 R7min": [Q("1.7642"), Q("-1.3881"), Q("2.9986")],
    "R9 R7mean": [Q("0.9329"), Q("-0.9016"), Q("0.721")],
    "R9 R8bmin": [Q("21.7449"), Q("-1.7059"), Q("2.9985")],
    "R9 R8bmean": [Q("17.8157"), Q("-1.3658"), Q("0.721")],
}


def rational_cut(g, lo, hi, steps: int = 48):
    """A rational interval [lo, hi] bracketing the sign change of an increasing g.

    g maps a rational to an exact sympy expression. Each step halves the interval and
    keeps the half where g changes sign, decided from the exact expression, so the
    result is a closed-form cut: the root lies in [lo, hi], of width (hi-lo)/2^steps.
    """
    lo, hi = sp.Rational(lo), sp.Rational(hi)
    assert fl(g(lo)) < 0 < fl(g(hi))
    for _ in range(steps):
        mid = (lo + hi) / 2
        if fl(g(mid)) < 0:
            lo = mid
        else:
            hi = mid
    return lo, hi


def sign_cut(g, samples, steps: int = 48):
    """The first sign change of g along an exact rational sample list, cut to width 2^-steps.

    Returns (lo, hi) with g(lo), g(hi) of opposite signs (decided from the exact expression),
    or None when g keeps one sign on the samples. Works for either direction of the change.
    """
    samples = [sp.Rational(s) for s in samples]
    a, ga = samples[0], fl(g(samples[0]))
    for b in samples[1:]:
        if ga == 0:
            return a, a
        gb = fl(g(b))
        if (ga < 0) != (gb < 0):
            sgn = 1 if ga < 0 else -1
            return rational_cut(lambda t: sgn*g(t), a, b, steps)
        a, ga = b, gb
    return None


# Truncated power series (lists of coefficients, orders 0..4) for derivatives along a curve.
SER_N = 4


def smul(a, b):
    return [sum(a[i]*b[k - i] for i in range(k + 1)) for k in range(SER_N + 1)]


def sinv(a):
    out = [1/a[0]]
    for k in range(1, SER_N + 1):
        out.append(-sum(a[i]*out[k - i] for i in range(1, k + 1))/a[0])
    return out


def r_derivatives(Rser, Eser):
    """d^k E/dR^k (k = 2, 3, 4) at t = 0 of the curve t -> (R(t), E(t)), by series reversion."""
    r1, r2, r3, r4 = Rser[1:5]
    b1 = 1/r1; b2 = -r2/r1**3; b3 = (2*r2**2 - r1*r3)/r1**5
    b4 = (5*r1*r2*r3 - r1**2*r4 - 5*r2**3)/r1**7
    tu = [0, b1, b2, b3, b4]
    acc = [Eser[0], 0, 0, 0, 0]; p = [1, 0, 0, 0, 0]
    for k in range(1, SER_N + 1):
        p = smul(p, tu); acc = [acc[i] + Eser[k]*p[i] for i in range(SER_N + 1)]
    return [acc[k]*sp.factorial(k) for k in (2, 3, 4)]
