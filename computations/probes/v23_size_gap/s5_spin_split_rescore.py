#!/usr/bin/env python3
# polynomial_q_not_applicable: probe driver; patches only rho = w_like_over_pn, then runs the arm_4 producer.
"""S5 (preregistration-S5.md): run the production producer with rho replaced by a spin-reading split.

usage: s5_spin_split_rescore.py {baseline|B1|B2} OUT.json
"""
import json
import shutil
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
COMP = ROOT / "computations"
sys.path[:0] = [str(COMP / "nuclear"), str(COMP), str(ROOT / "tools/qou-substrate/python")]
import _path_bridge  # noqa: E402,F401
import tetrahedral_3d_simplicial_binding as tsb  # noqa: E402

arm, out = sys.argv[1], Path(sys.argv[2])
forms = json.loads((HERE / "s1-channel-ratios.result.json").read_text())


def _poly_ball(expr_str, qb):
    """Evaluate a rational function of q (sympy string) on an Arb ball, exactly."""
    import sympy as sp
    from flint import arb, fmpq
    q = sp.Symbol("q")
    num, den = sp.fraction(sp.together(sp.sympify(expr_str)))

    def ev(p):
        poly = sp.Poly(sp.expand(p), q)
        acc = arb(0)
        for (k,), c in poly.terms():
            c = sp.Rational(c)
            acc += arb(fmpq(int(c.p), int(c.q))) * qb**k
        return acc
    return ev(num) / ev(den)


_orig = tsb._k2_slot1_balls


def _patched(qf):
    from flint import arb, fmpq
    res = dict(_orig(qf))
    if arm == "baseline":
        return res
    qb = arb(fmpq(qf.numerator, qf.denominator))
    w0 = -_poly_ball(forms["0"], qb).log()
    w1 = -_poly_ball(forms["1"], qb).log()
    rho = 2 * w0 / (w0 + w1) if arm == "B1" else 2 * w0 / (3 * w1 + w0)
    res["w_like_over_pn"] = rho
    return res


tsb._k2_slot1_balls = _patched
prod = COMP / "nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
wit = COMP / "nuclear/lipkin-nogami-shared-core-qbeta-qalpha.witness.json"
backup = out.with_suffix(".committed-witness.json")
shutil.copyfile(wit, backup)
sys.argv = [str(prod)]
src = prod.read_text()
hook = "            bp = bmap[(zi, ni)]\n"
assert src.count(hook) == 1
src = src.replace(hook, hook + "            _S5_ROWS.append((arm_name, zi, ni, str(bp), str(b_ame)))\n")
rows: list = []
g = {"__name__": "__main__", "__file__": str(prod), "_S5_ROWS": rows}
try:
    try:
        exec(compile(src, str(prod), "exec"), g)  # the producer, plus one row-recording line
    except SystemExit as exc:  # the producer exits non-zero when its own assertions fail
        print(f"producer exit: {exc.code}")
    out.with_suffix(".rows.json").write_text(json.dumps(rows))
finally:
    shutil.copyfile(wit, out)
    shutil.copyfile(backup, wit)
    backup.unlink()
