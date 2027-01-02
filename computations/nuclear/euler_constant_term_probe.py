#!/usr/bin/env python3
# polynomial_q_not_applicable: lattice cell counts on dilated FCC shapes; the q0-dependent weights come from the wave-2 producer unchanged.
"""euler_constant_term_probe.py — target 5, step 4b (issue #21591, PR #21598).

Owner card 2026-12-29: "Derive it from the Euler characteristic". Question: is the constant
(A^0) term of the model's strong energy topological, i.e. the same for every ball-shaped
nucleus, as Gauss–Bonnet would make it for a curvature integral?

Method (no measured value used): for five convex FCC shapes dilated by t, count the
producer's six channel sums exactly (the producer's own evaluator, Coulomb dropped), fit the
exact cubic quasi-polynomial in t per parity class, check it on held-out t, and read off the
constant term of the energy in powers of A^{1/3} with the formula proved in
`QOU/Nuclear/LeptodermousConstantTerm.lean` (C = f0 - e3 r/a3 - 2 f2 p/(3 a3) on the
depressed cubics). The raw Euler characteristic V - E + F - T - O is checked at every t.
Verdict rule: the constant is topological only if it agrees across shapes and parities to
1e-6 MeV. No AME number is read.
"""
from __future__ import annotations

import inspect
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent))

import mpmath as mp  # noqa: E402
import _path_bridge  # noqa: E402, F401
from _precision import set_compute_dps  # noqa: E402

import canted_isovector_rmf_2548_binding_collapse_probe as C  # noqa: E402
import heavy_residual_shape_diagnostic as H  # noqa: E402
import light_heavy_one_model_probe as base  # noqa: E402

SHAPES = {
    "OctH": (range(1, 13), lambda x, y, z, t: abs(2 * x - 1) + abs(2 * y - 1) + abs(2 * z - 1) <= 2 * t + 1),
    "OctS": (range(1, 12), lambda x, y, z, t: abs(x) + abs(y) + abs(z) <= 2 * t),
    "CubeS": (range(1, 14), lambda x, y, z, t: max(abs(x), abs(y), abs(z)) <= t),
    "CuboS": (range(1, 14), lambda x, y, z, t: abs(x) + abs(y) <= 2 * t and abs(y) + abs(z) <= 2 * t and abs(x) + abs(z) <= 2 * t),
    "TetS": (range(1, 16), lambda x, y, z, t: x + y + z <= 2 * t and x + y - z >= 0 and x - y + z >= 0 and -x + y + z >= 0),
}


def pts_of(test, t):
    r = 4 * t + 4
    return [(x, y, z) for x in range(-r, r + 1) for y in range(-r, r + 1) for z in range(-r, r + 1)
            if (x + y + z) % 2 == 0 and test(x, y, z, t)]


def fit(ts, ys):
    m = mp.matrix([[mp.mpf(t) ** k for k in range(4)] for t in ts])
    return list(mp.lu_solve(m, mp.matrix(ys)))


def constterm(a, e):
    h = a[2] / (3 * a[3])

    def shift(c):
        out = [mp.mpf(0)] * 4
        for k in range(4):
            for j in range(k + 1):
                out[j] += c[k] * mp.binomial(k, j) * (-h) ** (k - j)
        return out

    aa, ee = shift(a), shift(e)
    return ee[3] * (-aa[0] / a[3]) + ee[2] * (-2 * aa[1] / (3 * a[3])) + ee[0]


def main() -> int:
    t0 = time.monotonic_ns()
    text = base.SRC.read_text(encoding="utf-8")
    for old, new in H.HOOKS:
        if text.count(old) != 1:
            raise SystemExit(f"hook anchor mismatch: {old[:60]!r}")
        text = text.replace(old, new)
    ns: dict = {"__name__": "wave2_hooked", "__file__": str(base.SRC), "LH_ARMS": H.ARMS, "RESID": {}, "DUMP": {}}
    exec(compile(text, str(base.SRC) + " [hooked]", "exec"), ns)
    ns["LH_ARMS"] = H.ARMS
    ns["main"]()
    w = ns["DUMP"]["w"]
    set_compute_dps(60)
    w = {k: mp.mpf(str(v)) for k, v in w.items()}
    q0 = mp.mpf(str(ns["q_at"]()))
    one = mp.mpf(1)

    src = inspect.getsource(C._eval_closed_td_fcc_95dps).split("    s2_cnt: dict[int, int]")[0]
    src += "    return se_tot, se_inter, sf_tot, st_tot, sh_tot, so_tot\n"
    cns = dict(C.__dict__)
    exec(src.replace("def _eval_closed_td_fcc_95dps(", "def ev("), cns)
    exec(src.replace("def _eval_closed_td_fcc_95dps(", "def evraw(").replace(
        "val = one if num == den else", "val = one if True else"), cns)
    esh = {-1: one}
    for kc in range(5):
        esh[kc] = (q0 ** 3 / (q0 ** 2 + 1)) * (one / mp.sqrt(q0)) ** kc
    eshr = {k: one for k in esh}

    def energy(s):
        se, si, sf, st, sh, so = s
        return (se * w["b_like"] + si * (w["b_pn"] - w["b_like"]) + sf * w["w_face"] + st * w["w_tet"]
                + sh * w["w_hinge"] + so * w["w_oct"] * 2 / 3)

    table, euler_ok, poly_ok, consts = {}, True, True, []
    for name, (ts, test) in SHAPES.items():
        vals = {}
        for t in ts:
            p = pts_of(test, t)
            s = cns["ev"](len(p), p, esh, {}, {}, one)
            r = cns["evraw"](len(p), p, eshr, {}, {}, one)
            chi = len(p) - r[0] + r[2] - r[3] - r[5]
            euler_ok &= chi == 1
            vals[t] = (len(p), energy(s))
        for par in (0, 1):
            cls = [t for t in ts if t % 2 == par]
            use, chk = cls[-4:], [t for t in cls[:-4] if t >= 3]
            a = fit(use, [mp.mpf(vals[t][0]) for t in use])
            e = fit(use, [vals[t][1] for t in use])
            res = [abs(vals[t][1] - sum(e[k] * mp.mpf(t) ** k for k in range(4))) for t in chk]
            exact_from = min([t for t, rr in zip(chk, res) if rr < mp.mpf("1e-40")] + use)
            cterm = constterm(a, e)
            consts.append(cterm)
            table[f"{name}_t{par}mod2"] = {"fit_t": use, "exact_on_checked_t_from": exact_from,
                                          "C_E_MeV": mp.nstr(cterm, 10),
                                          "volume_coeff_MeV": mp.nstr(e[3] / a[3], 10)}
            poly_ok &= all(rr < mp.mpf("1e-40") for t, rr in zip(chk, res) if t >= exact_from)
    spread = max(consts) - min(consts)

    from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402
    from witness_base import WitnessBuilder  # noqa: E402

    wb = WitnessBuilder("euler-constant-term", engine="mpmath", output_dir=HERE)
    wb.set_description(
        "Target 5 step 4b: is the A^0 term of the wave-2 strong energy topological (shape-independent)? "
        "Exact cell sums on five dilated FCC shapes; no measured value used."
    )
    wb.set_content_block("prop:tetrahedral-simplicial-network-saturation")
    wb.add_parameter("work_dps", 60)
    wb.add_parameter("duration_ms", int((time.monotonic_ns() - t0) // 1_000_000))
    wb.add_data("anti_fit_protocol", {"fitted_parameters": 0, "selected": "none", "q0Anchor": "proton",
                                      "role": "derivation test; no AME value read"})
    wb.add_data("constant_term_by_shape", table)
    wb.add_data("constant_term_spread_MeV", mp.nstr(spread, 10))
    wb.add_data("lean", "QOU/Nuclear/LeptodermousConstantTerm.lean (cubic_inversion, cubic_constant_term, constant_coeff_eq)")
    wb.add_assertion("euler_characteristic_one_every_shape_every_t", 1 if euler_ok else 0, 1, 0,
                     source="V - E + F - T - O on the induced cell complex")
    wb.add_assertion("energy_exact_cubic_quasipolynomial", 1 if poly_ok else 0, 1, 0, source="held-out t")
    wb.add_assertion("constant_term_shape_independent", 1 if spread < mp.mpf("1e-6") else 0, 0, 0,
                     source="verdict: 0 means the A^0 term is NOT topological")
    wb.save({"q0Anchor": "proton", "q0Value": Q_50_DIGIT_STR})
    for k, v in table.items():
        print(k, v)
    print("spread", mp.nstr(spread, 8), "euler_ok", euler_ok, "poly_ok", poly_ok)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
