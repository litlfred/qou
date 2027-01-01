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
test p^2 below threshold.

Both sides are rigorous enclosures: `acb.integral` (python-flint, Arb) returns a
ball that contains the integral. The dispersion integral is first put on [0, 1]
exactly, by s = S0 + v^2 and v = y/(1-y); with w = 1 - y and S = S0 w^2 + y^2,
    beta = y sqrt(y^2 + a w^2) / S,        a = S0 - (m - lam)^2,
    ds / ((s-p2)(s-ps)) = 2 y w dy / ((S - p2 w^2)(S - ps w^2)),
which is analytic on [0, 1], so there is no cut-off and no tail to estimate.
"""
import json
from flint import acb, arb, ctx

ctx.dps = 50
TOL = arb(10) ** -42
M = arb(1)
LAM = arb("1e-3")
S0 = (M + LAM) ** 2
GAP_A = S0 - (M - LAM) ** 2


def real_state_im(y, analytic):
    """Im A, Im B from the on-shell e + gamma two-body phase space, at s = S/w^2."""
    w = 1 - y
    big = S0 * w**2 + y**2
    beta = y * (y**2 + GAP_A * w**2).sqrt(analytic=analytic) / big   # sqrt(Kallen)/s
    phase = beta / (8 * arb.pi())                                    # Int dPhi_2
    e2 = 4 * arb.pi()                                                # e^2 / alpha
    kbar = (1 + (M**2 - LAM**2) * w**2 / big) / 2                    # <k> = kbar * p
    return e2 * phase * (-2 * kbar) / 2, e2 * phase * 4 / 2


def enclose(f):
    """Ball containing Int_0^1 f."""
    v = acb.integral(f, 0, 1, abs_tol=TOL, rel_tol=TOL)
    if not (v.is_finite() and v.real.rad() < arb(10) ** -35):
        raise ArithmeticError(f"integral not enclosed: {v}")
    return v.real


def feynman_ab(p2):
    """Finite part of the textbook one-loop self-energy (UV constant drops)."""
    def lg(x, analytic):
        return (x * M**2 + (1 - x) * LAM**2 - x * (1 - x) * p2).log(analytic=analytic)
    a = enclose(lambda x, an: (1 - x) * lg(x, an)) / (2 * arb.pi())
    b = -enclose(lambda x, an: lg(x, an)) / arb.pi()
    return a, b


def dispersive(p2, ps, idx):
    def f(y, analytic):
        w = 1 - y
        big = S0 * w**2 + y**2
        return real_state_im(y, analytic)[idx] * 2 * y * w / ((big - p2 * w**2) * (big - ps * w**2))
    return (p2 - ps) / arb.pi() * enclose(f)


def upper(x):
    """Largest absolute value in the ball."""
    return abs(x.mid()) + x.rad()


def main():
    ps = arb("0.5")
    fa0, fb0 = feynman_ab(ps)
    rows, worst, held = [], arb(0), True
    for p2s in ["0.9", "0", "-3", "-100"]:
        p2 = arb(p2s)
        fa, fb = feynman_ab(p2)
        da, db = dispersive(p2, ps, 0), dispersive(p2, ps, 1)
        ga, gb = (fa - fa0) - da, (fb - fb0) - db
        held = held and ga.contains(0) and gb.contains(0)
        for u in (upper(ga), upper(gb)):
            worst = u if u > worst else worst
        rows.append({"p2": p2s, "A_sub_feynman": (fa - fa0).str(25, radius=False),
                     "A_sub_realstate": da.str(25, radius=False),
                     "B_sub_feynman": (fb - fb0).str(25, radius=False),
                     "B_sub_realstate": db.str(25, radius=False),
                     "gap_bound_A": upper(ga).str(3, radius=False),
                     "gap_bound_B": upper(gb).str(3, radius=False)})
    out = {"probe": "lamb_selfenergy_a50_realstate/stage1",
           "scriptFile": "computations/probes/lamb_selfenergy_a50_realstate/stage1_selfenergy_realstate.py",
           "photon_mass": "0.001", "subtraction_point": "p2=0.5 m^2",
           "rows": rows, "worst_gap_bound": worst.str(3, radius=False),
           "P1_held": bool(held and worst < arb("1e-30"))}
    import flint  # noqa: PLC0415
    from qou_substrate.witness import WitnessBuilder  # noqa: PLC0415
    WitnessBuilder.stamp_staleness_metadata(
        out,
        script_path=__file__,
        engine="python-flint",
        engine_version=f"python-flint {getattr(flint, '__version__', 'unknown')}",
        q0_anchor=False,
    )
    print(json.dumps(out, indent=1))
    with open(__file__.replace(".py", ".witness.json"), "w") as fh:
        json.dump(out, fh, indent=1)


if __name__ == "__main__":
    main()
