"""f_pi on a 2-dim formal group: F = m_p c(q0), y = m_pi^2/(4 pi F)^2, F_pi = F(1 + y l4bar).

Preregistration: PREREGISTRATION_chiral_two_dim_fpi.md. F_pi(phys) and the lattice l4bar
are comparison columns. Exact: every input is a rational, ln q and pi stay symbolic (sympy);
sp.N(x, 60) is used only to order and to print, never fed back into arithmetic.
"""
import json, os
import sympy as sp
from mpmath import mp
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)

Q0 = sp.Rational("1.1099785827513808")  # proton pin (qou_substrate unavailable in this container)
M_P, M_PI = sp.Rational("938.27208943"), sp.Rational("139.57039")
FPI_PHYS, L4_LAT, L4_SIG = sp.Rational("92.2"), sp.Rational("4.4"), sp.Rational("0.3")


def nstr(x, k):
    """Print only: k significant digits of the exact value x."""
    return mp.nstr(mp.mpf(str(sp.N(x, 60)), prec=230), k)


def main():
    q = Q0
    coords = {"hbar_q": 1 - 1 / q, "o": (q**2 - 1) / (q**2 + 1), "ln_q": sp.log(q),
              "s": 1 - 1 / q**2, "h": q - 1 / q}
    rows = []
    for name, c in coords.items():
        F = M_P * c
        y = M_PI**2 / (4 * sp.pi * F) ** 2
        l4_needed = (FPI_PHYS / F - 1) / y
        fpi_lat = F * (1 + y * L4_LAT)
        ok = sp.N(abs(l4_needed - L4_LAT) - 3 * L4_SIG, 60) <= 0
        rows.append({"c": name, "F_MeV": nstr(F, 7), "y": nstr(y, 6),
                     "l4bar_needed": nstr(l4_needed, 5),
                     "F_pi_with_lattice_l4bar_MeV": nstr(fpi_lat, 6),
                     "gap_pct": nstr(100 * (fpi_lat - FPI_PHYS) / FPI_PHYS, 4),
                     "verdict": "consistent (within 3 lattice sigma)" if ok else "scope-(a) negative"})
    out = {"rows": rows, "selected": None, "wired": False,
           "status": "reading; l4bar not derived; F <-> coordinate unproved"}
    with open(os.path.join(os.path.dirname(__file__), "chiral_two_dim_fpi_probe.out.json"), "w") as fh:
        json.dump(out, fh, indent=1, default=_mpf_strict_json_default)
    for r in rows:
        print(r)


if __name__ == "__main__":
    main()
