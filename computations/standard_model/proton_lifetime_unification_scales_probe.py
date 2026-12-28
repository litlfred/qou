#!/usr/bin/env python3
# polynomial_q_not_applicable: gauge running solved from couplings at M_Z; the q-dependence enters only
# through the upstream witnesses.
"""Proton lifetimes at the unification scales of the left-right and Pati-Salam chains (bean qou-mr0u).

Chains, all with one bidoublet, D parity, continuous matching and no Yukawa couplings:
  A  SM, left-right;                1/alpha_U, M_R, M_U are outputs.
  B  SM, Pati-Salam;                1/alpha_U, M_4C, M_U are outputs.
  C  SM, left-right, Pati-Salam;    1/alpha_U is an input, M_R, M_4C, M_U are outputs. The Pati-Salam stage
     holds one real (15,1,1), and the left-right stage holds no fragments of (15,2,2).

The lifetime follows from the published one by tau ~ M_U^4 / alpha_U^2, as in
`proton_lifetime_derived_couplings_probe.py`; every other factor of the width is the same.

Normalisation: (X,Y) and (X',Y') form one multiplet (3,2,2) of SU(3) x SU(2)_L x SU(2)_R. SU(2)_R is unbroken just
below M_U in all three chains, so their masses are equal up to (v_R/M_U)^2, with v_R the SU(2)_R breaking scale, and the
verdicts use the SO(10) normalisation, where both contribute equally.

Rules fixed before the run: EXCLUDED if every lifetime over the input box and both loop orders is below the
Super-Kamiokande bound, ALLOWED if every one is above, else UNDECIDED. A verdict is robust if it is unchanged when all
lifetimes are multiplied by 3 or by 1/3. The verdict at each loop order alone was added after the run. Nothing is selected.

Arithmetic: every slope is an exact rational and every coupling an Arb ball. Two-loop running uses the standard
approximate solution, with one-loop couplings inside the two-loop term. `certified_roots.enclose_system_root` proves
that each solution of those approximate equations is the only one in its ball. It does not bound the approximation:
an independent integration of the full two-loop equations gives M_U about 1% lower and lifetimes 3 to 5% shorter.

Usage: python3 computations/standard_model/proton_lifetime_unification_scales_probe.py
"""
from __future__ import annotations

import sys
from fractions import Fraction
from itertools import product
from pathlib import Path

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _rel in ("computations", "tools/qou-substrate/python", "schemas/witness-schema/python"):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

from certified_roots import enclose_system_root  # noqa: E402
from flint import arb, ctx, fmpq  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 30
OUT_DPS = 15
W_DIR = _HERE.parent
ctx.dps = WORK_DPS + 20
BREAKING = {"bidoublet": (0, 0), "doublet": (1, 0), "triplet": (0, 1)}  # (N_chi, N_Delta) in D-parity pairs
SEGMENT = 6  # steps from "no left-right stage" to "no Pati-Salam stage" in chain C


def rep(index, casimir, dim):
    return Fraction(index), Fraction(casimir), dim


F2, A2 = rep("1/2", "3/4", 2), rep(2, 2, 3)
F3 = rep("1/2", "4/3", 3)
F4, S10, A15 = rep("1/2", "15/8", 4), rep(3, "9/2", 10), rep(4, 4, 15)


def ball(x):
    """A witness decimal or an exact rational as an Arb ball."""
    x = Fraction(x)
    return arb(fmpq(x.numerator, x.denominator))


def text(x):
    return x.str(OUT_DPS, radius=False)


def charge(square):
    return rep(square, square, 1)


def hyper(y):
    return charge(Fraction(3) / 5 * y**2)


def b_minus_l(x):
    return charge(Fraction(3) / 8 * x**2)


def beta(groups, adjoint, fermions, scalars):
    """Slopes of 1/alpha (one loop, two loop) from the Machacek-Vaughn formula, gauge couplings only.

    `fermions` are Weyl and `scalars` complex multiplets, as (multiplicity, {group: rep}).
    """
    n = len(groups)
    one = [-Fraction(11, 3) * adjoint[g] for g in groups]
    two = [[Fraction(0)] * n for _ in groups]
    for i, g in enumerate(groups):
        two[i][i] -= Fraction(34) / 3 * adjoint[g] ** 2
    for fields, k1, k2, k3 in ((fermions, Fraction(2) / 3, Fraction(10) / 3, 2), (scalars, Fraction(1) / 3, Fraction(2) / 3, 4)):
        for mult, reps in fields:
            dim = 1
            for r in reps.values():
                dim *= r[2]
            for i, g in enumerate(groups):
                if g not in reps:
                    continue
                index = reps[g][0] * dim / reps[g][2] * mult
                one[i] += k1 * index
                two[i][i] += k2 * adjoint[g] * index
                for j, h in enumerate(groups):
                    if h in reps:
                        two[i][j] += k3 * reps[h][1] * index
    return one, two


def balls(slopes):
    one, two = slopes
    return [ball(b) for b in one], [[ball(c) for c in row] for row in two]


def standard_model(n_h):
    sixth = Fraction(1) / 6
    fermions = [
        (3, {"c": F3, "l": F2, "y": hyper(sixth)}), (3, {"c": F3, "y": hyper(4 * sixth)}),
        (3, {"c": F3, "y": hyper(2 * sixth)}), (3, {"l": F2, "y": hyper(3 * sixth)}), (3, {"y": hyper(1)}),
    ]
    return beta("ylc", {"y": 0, "l": 2, "c": 3}, fermions, [(n_h, {"l": F2, "y": hyper(3 * sixth)})])


def left_right(chi, delta):
    third = Fraction(1) / 3
    fermions = [
        (3, {"c": F3, "l": F2, "x": b_minus_l(third)}), (3, {"c": F3, "r": F2, "x": b_minus_l(third)}),
        (3, {"l": F2, "x": b_minus_l(1)}), (3, {"r": F2, "x": b_minus_l(1)}),
    ]
    scalars = [
        (1, {"l": F2, "r": F2}), (chi, {"l": F2, "x": b_minus_l(1)}), (chi, {"r": F2, "x": b_minus_l(1)}),
        (delta, {"l": A2, "x": b_minus_l(2)}), (delta, {"r": A2, "x": b_minus_l(2)}),
    ]
    return beta("xrlc", {"x": 0, "r": 2, "l": 2, "c": 3}, fermions, scalars)


def pati_salam(chi, delta, sigma, real_adjoint):
    scalars = [
        (1, {"l": F2, "r": F2}), (chi, {"q": F4, "l": F2}), (chi, {"q": F4, "r": F2}),
        (delta, {"q": S10, "l": A2}), (delta, {"q": S10, "r": A2}),
        (sigma, {"q": A15, "l": F2, "r": F2}), (Fraction(real_adjoint) / 2, {"q": A15}),
    ]
    return beta("rlq", {"r": 2, "l": 2, "q": 4}, [(3, {"q": F4, "l": F2}), (3, {"q": F4, "r": F2})], scalars)


def run_down(u, slopes, log, two_loop):
    """1/alpha after running down by log = ln(high/low)/(2 pi); `slopes` as returned by `balls`."""
    one, two = slopes
    out = [x + log * b for x, b in zip(u, one)]
    if not two_loop:
        return out
    four_pi = 4 * arb.pi()
    shift = [log / x / four_pi if b == 0 else (y / x).log() / (four_pi * b) for x, y, b in zip(u, out, one)]
    return [sum((f * c for c, f in zip(row, shift)), y) for y, row in zip(out, two)]


def low_energy(u_top, logs, ps, lr, sm, two_loop):
    """Couplings (1/alpha_1, 1/alpha_2, 1/alpha_3) at M_Z; logs = (Pati-Salam, left-right, SM)."""
    r = left = q = x = u_top
    if ps:
        r, left, q = run_down([u_top] * 3, ps, logs[0], two_loop)
        x = q
    if lr:
        x, r, left, q = run_down([x, r, left, q], lr, logs[1], two_loop)
    return run_down([r * ball("3/5") + x * ball("2/5"), left, q], sm, logs[2], two_loop)


def solve(couplings, target, start):
    """The unknowns at which `couplings(*unknowns)` equals `target`, as proved balls."""
    return tuple(enclose_system_root(
        lambda x: [z - t for z, t in zip(couplings(*x), target)], start, WORK_DPS))


def chain_a(target, lr, sm, two_loop):
    return solve(lambda u, a, c: low_energy(u, (None, a, c), None, lr, sm, two_loop), target, (44, 4, 2))


def chain_ps(target, middle, ps, lr, sm, two_loop, start=(43, 1, 4)):
    """Chain B at middle = 0 (lr = None) and chain C at a fixed left-right log."""
    return solve(lambda u, a, c: low_energy(u, (a, middle, c), ps, lr, sm, two_loop), target, start)


def chain_c(target, u_top, ps, lr, sm, two_loop):
    """All logs of chain C at a given 1/alpha_U, or None if no step of the scan crosses it."""
    end = chain_a(target, lr, sm, two_loop)[1].mid()
    prev, guess = None, (43, 1, 4)
    for k in range(SEGMENT + 1):
        guess = chain_ps(target, end * k / SEGMENT, ps, lr, sm, two_loop, guess)
        if prev and (prev[0] - u_top) * (guess[0] - u_top) < 0:
            w = ((u_top - prev[0]) / (guess[0] - prev[0])).mid()
            start = (prev[1] + w * (guess[1] - prev[1]), end * (k - 1 + w) / SEGMENT, prev[2] + w * (guess[2] - prev[2]))
            logs = solve(lambda a, b, c: low_energy(u_top, (a, b, c), ps, lr, sm, two_loop), target, start)
            return logs if all(x > 0 for x in logs) else None
        prev = guess
    return None


def verdict(lifetimes, bound):
    if all(t < bound for t in lifetimes):
        return "EXCLUDED"
    return "ALLOWED" if all(t > bound for t in lifetimes) else "UNDECIDED"


def main() -> int:
    wb = WitnessBuilder("proton-lifetime-unification-scales", engine="python-flint", output_dir=W_DIR)
    wb.set_output_dps(OUT_DPS)
    pub = wb.add_upstream(W_DIR / "proton-decay-and-seesaw-scale-bridge.witness.json")["data"]
    derived = wb.add_upstream(W_DIR / "proton-lifetime-derived-couplings.witness.json")["data"]
    period = wb.add_upstream(W_DIR / "unification-period-lower-bound.witness.json")["data"]
    two_stage = wb.add_upstream(W_DIR / "weinberg-two-stage-chiral-threshold.witness.json")["data"]

    inputs = derived["derived_inputs"]
    m_z, s2 = ball(inputs["M_Z_GeV"]), ball(inputs["sin2_theta_W_MZ_MSbar"])
    arms = [Fraction(v) for v in (*period["inv_alpha_EM_MZ_arms"].values(), inputs["inv_alpha_EM_MZ"])]
    em = {"low": ball(min(arms)), "internal": ball(inputs["inv_alpha_EM_MZ"]), "high": ball(max(arms))}
    strong = {k: ball(inputs[k]) for k in ("alpha_s_2loop", "alpha_s_4loop")}
    cal = two_stage["calibration_and_electroweak_scales"]
    tops = {"kashaev": ball(cal["inv_alpha_U_kashaev_85dps"]), "tew": ball(cal["inv_alpha_U_tew_85dps"])}

    ref = pub["proton_decay_four_cells_85dps"]["custodial_minimal_doublet_1110"]
    ref_u, ref_log = ball(ref["alpha_U_inv"]), ball(ref["log10_MU_GeV"])
    ref_tau = {"SU5": ball(ref["tau_SU5_yr"]), "SO10": ball(ref["tau_SO10_yr"])}
    bound = ball("2.4e34")  # yr, 90% CL, Super-Kamiokande 2020 (takenaka2020-superk); comparison only
    margin = 3

    box = [
        ([(1 - s2) * e * 3 / 5, s2 * e, 1 / a], (en, an))
        for (en, e), (an, a) in product(em.items(), strong.items())
    ]

    def log_mu(logs):
        return (m_z.log() + 2 * arb.pi() * sum(logs, arb(0))) / arb(10).log()

    def tau(u, logs, norm):
        return ref_tau[norm] * (u / ref_u) ** 2 * arb(10) ** (4 * (log_mu(logs) - ref_log))

    rows: dict = {}
    points: dict = {}

    def record(name, solutions):
        """solutions: (loop order, 1/alpha_U, logs or None) over the box."""
        ordered = sum(logs is not None for _, _, logs in solutions)
        if ordered < len(solutions):
            rows[name] = {"verdict": "NOT_REACHED", "ordered_solutions": ordered, "box_points": len(solutions)}
            return
        row = {}
        for order in ("1loop", "2loop"):
            part = [(u, logs) for o, u, logs in solutions if o == order]
            mus = [arb(10) ** log_mu(logs) for _, logs in part]
            row[order] = {
                "inv_alpha_U": [text(f(u for u, _ in part)) for f in (min, max)],
                "M_U_1e15_GeV": [text(f(mus) / 10**15) for f in (min, max)],
            }
            for norm in ref_tau:
                ts = [tau(u, logs, norm) for u, logs in part]
                row[order][f"tau_{norm}_1e34_yr"] = [text(f(ts) / 10**34) for f in (min, max)]
        so10 = [tau(u, logs, "SO10") for _, u, logs in solutions]
        row["verdict"] = verdict(so10, bound)
        row["verdict_by_order"] = {
            o: verdict([tau(u, logs, "SO10") for k, u, logs in solutions if k == o], bound) for o in ("1loop", "2loop")
        }
        if row["verdict"] != "UNDECIDED":
            row["robust"] = all(
                verdict([t * f for t in so10], bound) == row["verdict"] for f in (margin, ball(Fraction(1, margin)))
            )
        rows[name] = row

    for n_h in (1, 2):
        sm = balls(standard_model(n_h))
        for label, (chi, delta) in BREAKING.items():
            lr = balls(left_right(chi, delta))
            sols = []
            for two_loop, (target, tag) in product((False, True), box):
                u, a, c = chain_a(target, lr, sm, two_loop)
                sols.append(("2loop" if two_loop else "1loop", u, (a, c) if a > 0 and c > 0 else None))
                points[("A", label, n_h, two_loop, tag)] = (u, log_mu((a, c)))
            record(f"A_{label}_NH{n_h}", sols)
            if label == "bidoublet":
                continue
            for sigma in (0, 1):
                suffix = f"{label}_{'with' if sigma else 'no'}_15_2_2_NH{n_h}"
                direct, middle = (balls(pati_salam(chi, delta, sigma, real)) for real in (0, 1))
                sols = []
                for two_loop, (target, _) in product((False, True), box):
                    u, a, c = chain_ps(target, None, direct, None, sm, two_loop)
                    sols.append(("2loop" if two_loop else "1loop", u, (a, c) if a > 0 and c > 0 else None))
                record(f"B_{suffix}", sols)
                for top, u_top in tops.items():
                    sols = [
                        ("2loop" if two_loop else "1loop", u_top, chain_c(target, u_top, middle, lr, sm, two_loop))
                        for two_loop, (target, _) in product((False, True), box)
                    ]
                    record(f"C_{suffix}_{top}", sols)

    # One-loop chain A at the internal couplings must return the cells already on record.
    defect = arb(0)
    cells = {
        "typeB_2H_triplet_2101": ("triplet", 2), "custodial_minimal_triplet_1101": ("triplet", 1),
        "custodial_minimal_doublet_1110": ("doublet", 1),
    }
    for (name, (label, n_h)), arm in product(cells.items(), strong):
        u, lg = points[("A", label, n_h, False, ("internal", arm))]
        old = derived["cells"][name][arm]
        defect = max(defect, abs(u - ball(old["alpha_U_inv"])), abs(lg - ball(old["log10_MU_GeV"])))
    wb.add_assertion(
        name="chain_A_reproduces_recorded_cells", computed=text(defect), expected="0", tolerance="1e-20",
        source="proton-lifetime-derived-couplings.witness.json",
    )
    two_loop_sm = standard_model(1)[1]
    expected = {(0, 0): Fraction(199, 50), (1, 1): Fraction(35, 6), (2, 2): Fraction(-26), (0, 2): Fraction(44, 5)}
    wb.add_assertion(
        name="standard_model_two_loop_matrix",
        computed=str(max(abs(two_loop_sm[a][b] - v) for (a, b), v in expected.items())), expected="0", tolerance="0",
        source="Machacek and Vaughn 1983, gauge part",
    )
    wb.set_description(
        "Proton lifetimes tau(p -> e+ pi0) at the unification scales of the left-right and Pati-Salam chains, "
        "from the paper's own couplings, at one and two loops."
    )
    wb.set_content_block("prose:proton-decay-and-rare-fcnc-falsifiers")
    wb.add_caveat(
        "Measured inputs enter through the published lifetime: the proton and pion masses, a lattice matrix element "
        "and literature renormalisation factors. sin^2 theta_W is conditional on conj:wz-carrier-fibre-surface-mass."
    )
    wb.add_caveat("Gauge-boson exchange at M_U only: no scalar exchange, heavy thresholds or flavour rotations.")
    wb.add_caveat(
        "Two-loop running uses one-loop couplings inside the two-loop term. The enclosures hold for that approximation, "
        "not for the full two-loop equations."
    )
    wb.add_data("selected", "none")
    wb.add_data("fitted_parameters", 0)
    wb.add_data("input_box", {
        "inv_alpha_EM_MZ": {k: text(v) for k, v in em.items()},
        "alpha_s_MZ": {k: text(v) for k, v in strong.items()}, "sin2_theta_W_MZ_MSbar": text(s2),
    })
    wb.add_data("chains", rows)
    wb.add_data("comparison_boundary", {"super_kamiokande_2020_bound_yr": "2.4e34", "robustness_factor": margin})
    path = wb.save({"q0Anchor": "proton", "work_dps": WORK_DPS, "out_dps": OUT_DPS})
    for name, row in rows.items():
        print(name, row["verdict"], row.get("verdict_by_order", row.get("ordered_solutions")), row.get("robust", ""))
    print("defect", text(defect)[:8], "->", path)
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
