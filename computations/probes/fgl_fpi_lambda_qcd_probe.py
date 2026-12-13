"""Formal-group-law coordinates of q0 read as f_pi/m_p (and /m_pi); Lambda^(3)/f_pi.

Preregistration: PREREGISTRATION_fgl_fpi_lambda_qcd.md. mpmath only. Comparison values
are a column, not inputs.
"""
import json, os
from mpmath import mp, mpf, log

mp.dps = 60
Q0 = mpf("1.1099785827513808")  # proton pin (qou_substrate unavailable in this container)
M_P = mpf("938.27208943")       # MeV, CODATA 2022 (CAL-2 proxy unit)
M_PI = mpf("139.57039")         # MeV, PDG (CAL-3 proxy unit)
FPI_PHYS, FPI_CHIRAL, LAMBDA3_ALPHA = mpf("92.2"), mpf("86.0"), mpf("341")


def main():
    q = Q0
    coords = {
        "hbar_q = 1 - 1/q": 1 - 1 / q,
        "s = 1 - 1/q^2": 1 - 1 / q**2,
        "o = tanh(ln q)": (q**2 - 1) / (q**2 + 1),
        "h = q - 1/q (not a group coordinate)": q - 1 / q,
        "ln q (logarithm)": log(q),
    }
    q3 = q**2 + 1 + q**-2
    lam3 = (q**2 + 2) * M_P / q3**2
    rows = []
    for name, c in coords.items():
        for unit, u in (("m_p", M_P), ("m_pi", M_PI)):
            f = c * u
            rows.append({
                "coordinate": name, "unit": unit, "c": mp.nstr(c, 12), "f_pi_MeV": mp.nstr(f, 8),
                "gap_vs_phys_pct": mp.nstr(100 * (f - FPI_PHYS) / FPI_PHYS, 4),
                "gap_vs_chiral_pct": mp.nstr(100 * (f - FPI_CHIRAL) / FPI_CHIRAL, 4),
                "Lambda3_corpus_over_fpi": mp.nstr(lam3 / f, 6),
            })
    out = {"Lambda3_corpus_MeV": mp.nstr(lam3, 8),
           "lattice_Lambda3_over_fpi_phys": mp.nstr(LAMBDA3_ALPHA / FPI_PHYS, 4),
           "rows": rows, "selected": None, "wired": False,
           "status": "reading; identification f_pi <-> FGL coordinate unproved; unit chosen"}
    with open(os.path.join(os.path.dirname(__file__), "fgl_fpi_lambda_qcd_probe.out.json"), "w") as fh:
        json.dump(out, fh, indent=1)
    print(json.dumps(out, indent=1))


if __name__ == "__main__":
    main()
