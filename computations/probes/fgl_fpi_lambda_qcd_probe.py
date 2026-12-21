"""Formal-group-law coordinates of q0 read as f_pi/m_p (and /m_pi); Lambda^(3)/f_pi.

Preregistration: PREREGISTRATION_fgl_fpi_lambda_qcd.md. Comparison values are a column,
not inputs. Exact: inputs are rationals, ln q stays symbolic (sympy); sp.N(x, 60) only prints.
"""
import json, os
import sympy as sp
from mpmath import mp
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)

Q0 = sp.Rational("1.1099785827513808")  # proton pin (qou_substrate unavailable in this container)
M_P = sp.Rational("938.27208943")       # MeV, CODATA 2022 (CAL-2 proxy unit)
M_PI = sp.Rational("139.57039")         # MeV, PDG (CAL-3 proxy unit)
FPI_PHYS, FPI_CHIRAL, LAMBDA3_ALPHA = sp.Rational("92.2"), sp.Rational("86.0"), sp.Integer(341)


def nstr(x, k):
    """Print only: k significant digits of the exact value x (sp.N at 60 digits)."""
    return mp.nstr(mp.mpf(str(sp.N(x, 60)), prec=230), k)


def main():
    q = Q0
    coords = {
        "hbar_q = 1 - 1/q": 1 - 1 / q,
        "s = 1 - 1/q^2": 1 - 1 / q**2,
        "o = tanh(ln q)": (q**2 - 1) / (q**2 + 1),
        "h = q - 1/q (not a group coordinate)": q - 1 / q,
        "ln q (logarithm)": sp.log(q),
    }
    q3 = q**2 + 1 + q**-2
    lam3 = (q**2 + 2) * M_P / q3**2
    rows = []
    for name, c in coords.items():
        for unit, u in (("m_p", M_P), ("m_pi", M_PI)):
            f = c * u
            rows.append({
                "coordinate": name, "unit": unit, "c": nstr(c, 12), "f_pi_MeV": nstr(f, 8),
                "gap_vs_phys_pct": nstr(100 * (f - FPI_PHYS) / FPI_PHYS, 4),
                "gap_vs_chiral_pct": nstr(100 * (f - FPI_CHIRAL) / FPI_CHIRAL, 4),
                "Lambda3_corpus_over_fpi": nstr(lam3 / f, 6),
            })
    out = {"Lambda3_corpus_MeV": nstr(lam3, 8),
           "lattice_Lambda3_over_fpi_phys": nstr(LAMBDA3_ALPHA / FPI_PHYS, 4),
           "rows": rows, "selected": None, "wired": False,
           "status": "reading; identification f_pi <-> FGL coordinate unproved; unit chosen"}
    with open(os.path.join(os.path.dirname(__file__), "fgl_fpi_lambda_qcd_probe.out.json"), "w") as fh:
        json.dump(out, fh, indent=1, default=_mpf_strict_json_default)
    print(json.dumps(out, indent=1, default=_mpf_strict_json_default))


if __name__ == "__main__":
    main()
