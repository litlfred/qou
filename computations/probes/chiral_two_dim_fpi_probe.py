"""f_pi on a 2-dim formal group: F = m_p c(q0), y = m_pi^2/(4 pi F)^2, F_pi = F(1 + y l4bar).

Preregistration: PREREGISTRATION_chiral_two_dim_fpi.md. mpmath only; F_pi(phys) and the
lattice l4bar are comparison columns.
"""
import json, os
from mpmath import mp, mpf, log, pi

mp.dps = 60
Q0 = mpf("1.1099785827513808")  # proton pin (qou_substrate unavailable in this container)
M_P, M_PI = mpf("938.27208943"), mpf("139.57039")
FPI_PHYS, L4_LAT, L4_SIG = mpf("92.2"), mpf("4.4"), mpf("0.3")


def main():
    q = Q0
    coords = {"hbar_q": 1 - 1 / q, "o": (q**2 - 1) / (q**2 + 1), "ln_q": log(q),
              "s": 1 - 1 / q**2, "h": q - 1 / q}
    rows = []
    for name, c in coords.items():
        F = M_P * c
        y = M_PI**2 / (4 * pi * F) ** 2
        l4_needed = (FPI_PHYS / F - 1) / y
        fpi_lat = F * (1 + y * L4_LAT)
        ok = abs(l4_needed - L4_LAT) <= 3 * L4_SIG
        rows.append({"c": name, "F_MeV": mp.nstr(F, 7), "y": mp.nstr(y, 6),
                     "l4bar_needed": mp.nstr(l4_needed, 5),
                     "F_pi_with_lattice_l4bar_MeV": mp.nstr(fpi_lat, 6),
                     "gap_pct": mp.nstr(100 * (fpi_lat - FPI_PHYS) / FPI_PHYS, 4),
                     "verdict": "consistent (within 3 lattice sigma)" if ok else "scope-(a) negative"})
    out = {"rows": rows, "selected": None, "wired": False,
           "status": "reading; l4bar not derived; F <-> coordinate unproved"}
    with open(os.path.join(os.path.dirname(__file__), "chiral_two_dim_fpi_probe.out.json"), "w") as fh:
        json.dump(out, fh, indent=1)
    for r in rows:
        print(r)


if __name__ == "__main__":
    main()
