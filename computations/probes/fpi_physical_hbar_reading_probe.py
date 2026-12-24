"""R-phys: F_pi = m_p c(q0); chiral limit F from F (1 + y l4bar) = F_pi, y = m_pi^2/(4 pi F)^2.

Preregistration: PREREGISTRATION_fpi_physical_hbar_reading.md. Exact: inputs are rationals,
ln q, pi and the quadratic's surd stay symbolic (sympy); sp.N(x, 60) only orders and prints.
"""
import json, os
import sympy as sp
from mpmath import mp
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)

Q0 = sp.Rational("1.1099785827513808")  # proton pin (qou_substrate unavailable here)
M_P, M_PI = sp.Rational("938.27208943"), sp.Rational("139.57039")
F_FLAG, FPI_PHYS = sp.Rational("86.2"), sp.Rational("92.2")


def nstr(x, k):
    """Print only: k significant digits of the exact value x (sp.N at 60 digits)."""
    return mp.nstr(mp.mpf(str(sp.N(x, 60)), prec=230), k)


def chiral_F(fpi, l4):
    # F + m_pi^2 l4 /(16 pi^2 F) = fpi  ->  F^2 - fpi F + m_pi^2 l4/(16 pi^2) = 0, larger root
    k = M_PI**2 * l4 / (16 * sp.pi**2)
    disc = fpi**2 - 4 * k
    return (fpi + sp.Pow(disc, sp.Rational(1, 2), evaluate=False)) / 2


def main():
    q = Q0
    coords = {"hbar_q": 1 - 1 / q, "o": (q**2 - 1) / (q**2 + 1), "ln_q": sp.log(q),
              "s": 1 - 1 / q**2, "h": q - 1 / q}
    rows = []
    for name, c in coords.items():
        fpi = M_P * c
        Fs = {str(l4): chiral_F(fpi, sp.Rational(l4)) for l4 in ("4.1", "4.4", "4.7")}
        F = Fs["4.4"]
        tol = sp.Rational("0.015")
        near = (sp.N(abs(F - F_FLAG) / F_FLAG - tol, 60) <= 0
                and sp.N(abs(fpi - FPI_PHYS) / FPI_PHYS - tol, 60) <= 0)
        rows.append({"c": name, "F_pi_MeV": nstr(fpi, 7),
                     "F_MeV_l4bar_4.1_4.4_4.7": [nstr(Fs[k], 6) for k in ("4.1", "4.4", "4.7")],
                     "F_gap_vs_FLAG_pct": nstr(100 * (F - F_FLAG) / F_FLAG, 4),
                     "Fpi_over_F": nstr(fpi / F, 5),
                     "verdict": "near-match (reading)" if near else "scope-(a) negative"})
    out = {"rows": rows, "look_elsewhere": "best of 5 rows", "selected": None, "wired": False}
    with open(os.path.join(os.path.dirname(__file__), "fpi_physical_hbar_reading_probe.out.json"), "w") as fh:
        json.dump(out, fh, indent=1, default=_mpf_strict_json_default)
    for r in rows:
        print(r)


if __name__ == "__main__":
    main()
