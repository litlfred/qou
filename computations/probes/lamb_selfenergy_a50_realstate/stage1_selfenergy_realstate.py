"""Stage 1 of the preregistered real-state route (PREREGISTRATION.md, P1).

The one-loop electron self-energy Sigma(p) = alpha*(A(p^2) pslash + B(p^2) m),
Feynman gauge, photon mass lam, is rebuilt from its discontinuity on the cut
p^2 = s >= (m+lam)^2, and that discontinuity is computed ONLY from the real,
on-shell electron + photon two-body state (Cutkosky):

    Im Sigma(s) = (1/2) e^2 * Int dPhi_2 gamma^mu (kslash + m) gamma_mu
                = (1/2) e^2 * Int dPhi_2 (-2 kslash + 4 m),
    Int dPhi_2 = beta/(8 pi),  beta = sqrt(Kallen(s, m^2, lam^2))/s,
    <k^mu> over the two-body state = (s + m^2 - lam^2)/(2 s) * p^mu.

So Im A = -(beta/2)(s+m^2-lam^2)/(2s), Im B = beta (units of alpha).
P1: the once-subtracted dispersion integral over these real-state densities
equals the textbook Feynman-parameter self-energy (same subtraction) at every
test p^2 below threshold. mpmath only, 40 digits; no float64.
"""
import json
import mpmath as mp

mp.mp.dps = 40
M = mp.mpf(1)
LAM = mp.mpf("1e-3")
S0 = (M + LAM) ** 2


def kallen(s):
    return (s - (M + LAM) ** 2) * (s - (M - LAM) ** 2)


def real_state_im(s):
    """Im A, Im B from the on-shell e + gamma two-body phase space."""
    e2 = 4 * mp.pi                      # e^2 / alpha
    phase = mp.sqrt(kallen(s)) / s / (8 * mp.pi)   # Int dPhi_2
    kbar = (s + M**2 - LAM**2) / (2 * s)          # <k> = kbar * p
    im_a = e2 * phase * (-2 * kbar) / 2
    im_b = e2 * phase * 4 / 2
    return im_a, im_b


def feynman_ab(p2):
    """Finite part of the textbook one-loop self-energy (UV constant drops)."""
    d = lambda x: x * M**2 + (1 - x) * LAM**2 - x * (1 - x) * p2
    a = -mp.quad(lambda x: (1 - x) * (-mp.log(d(x))), [0, 1]) / (2 * mp.pi)
    b = mp.quad(lambda x: -mp.log(d(x)), [0, 1]) / mp.pi
    return a, b


def dispersive(p2, ps, idx):
    g = lambda s: real_state_im(s)[idx]
    return (p2 - ps) / mp.pi * mp.quad(
        lambda s: g(s) / ((s - p2) * (s - ps)), [S0, S0 + 1, 10, mp.inf])


def main():
    ps = mp.mpf("0.5")
    fa0, fb0 = feynman_ab(ps)
    rows, worst = [], mp.mpf(0)
    for p2s in ["0.9", "0", "-3", "-100"]:
        p2 = mp.mpf(p2s)
        fa, fb = feynman_ab(p2)
        da, db = dispersive(p2, ps, 0), dispersive(p2, ps, 1)
        ea, eb = abs((fa - fa0) - da), abs((fb - fb0) - db)
        worst = max(worst, ea, eb)
        rows.append({"p2": p2s, "A_sub_feynman": mp.nstr(fa - fa0, 25),
                     "A_sub_realstate": mp.nstr(da, 25),
                     "B_sub_feynman": mp.nstr(fb - fb0, 25),
                     "B_sub_realstate": mp.nstr(db, 25),
                     "abs_gap_A": mp.nstr(ea, 3), "abs_gap_B": mp.nstr(eb, 3)})
    out = {"probe": "lamb_selfenergy_a50_realstate/stage1",
           "photon_mass": mp.nstr(LAM, 5), "subtraction_point": "p2=0.5 m^2",
           "rows": rows, "worst_abs_gap": mp.nstr(worst, 3),
           "P1_held": bool(worst < mp.mpf("1e-30"))}
    print(json.dumps(out, indent=1))
    with open(__file__.replace(".py", ".witness.json"), "w") as fh:
        json.dump(out, fh, indent=1)


if __name__ == "__main__":
    main()
