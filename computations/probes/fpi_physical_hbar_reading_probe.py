"""R-phys: F_pi = m_p c(q0); chiral limit F from F (1 + y l4bar) = F_pi, y = m_pi^2/(4 pi F)^2.

Preregistration: PREREGISTRATION_fpi_physical_hbar_reading.md. mpmath only.
"""
import json, os
from mpmath import mp, mpf, log, pi, findroot

mp.dps = 60
Q0 = mpf("1.1099785827513808")  # proton pin (qou_substrate unavailable here)
M_P, M_PI = mpf("938.27208943"), mpf("139.57039")
F_FLAG, FPI_PHYS = mpf("86.2"), mpf("92.2")


def chiral_F(fpi, l4):
    # F + m_pi^2 l4 /(16 pi^2 F) = fpi  ->  F^2 - fpi F + m_pi^2 l4/(16 pi^2) = 0, larger root
    k = M_PI**2 * l4 / (16 * pi**2)
    disc = fpi**2 - 4 * k
    return (fpi + disc**mpf("0.5")) / 2


def main():
    q = Q0
    coords = {"hbar_q": 1 - 1 / q, "o": (q**2 - 1) / (q**2 + 1), "ln_q": log(q),
              "s": 1 - 1 / q**2, "h": q - 1 / q}
    rows = []
    for name, c in coords.items():
        fpi = M_P * c
        Fs = {str(l4): chiral_F(fpi, mpf(l4)) for l4 in ("4.1", "4.4", "4.7")}
        F = Fs["4.4"]
        near = abs(F - F_FLAG) / F_FLAG <= mpf("0.015") and abs(fpi - FPI_PHYS) / FPI_PHYS <= mpf("0.015")
        rows.append({"c": name, "F_pi_MeV": mp.nstr(fpi, 7),
                     "F_MeV_l4bar_4.1_4.4_4.7": [mp.nstr(Fs[k], 6) for k in ("4.1", "4.4", "4.7")],
                     "F_gap_vs_FLAG_pct": mp.nstr(100 * (F - F_FLAG) / F_FLAG, 4),
                     "Fpi_over_F": mp.nstr(fpi / F, 5),
                     "verdict": "near-match (reading)" if near else "scope-(a) negative"})
    out = {"rows": rows, "look_elsewhere": "best of 5 rows", "selected": None, "wired": False}
    with open(os.path.join(os.path.dirname(__file__), "fpi_physical_hbar_reading_probe.out.json"), "w") as fh:
        json.dump(out, fh, indent=1)
    for r in rows:
        print(r)


if __name__ == "__main__":
    main()
