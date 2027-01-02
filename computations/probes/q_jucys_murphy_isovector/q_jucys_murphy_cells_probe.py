"""q-deformed Jucys–Murphy exchange on FCC cells (PREREGISTRATION.md in this directory).

For k = 2, 3, 4 nucleons with p protons and uniform spins, the expectation of the Hecke central element
sum_k L'_k (eigenvalue q^c [c]_q per box of content c) over the GL4 weight spaces with p protons; its
connected (non-pairwise) part on 3- and 4-cells; and the bulk volume and symmetry coefficients that part
gives on an FCC packing under random mixing.

    PYTHONPATH=tools/qou-substrate/python python3 -u q_jucys_murphy_cells_probe.py
"""
from __future__ import annotations

import itertools
import json
from fractions import Fraction
def comb(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    r = 1
    for i in range(1, k + 1):
        r = r * (n - k + i) // i
    return r

def factorial(n: int) -> int:
    r = 1
    for i in range(2, n + 1):
        r *= i
    return r
from pathlib import Path

import mpmath as mp
from qou_substrate.constants import q_at
from qou_substrate.precision import set_compute_dps, fmt
from qou_substrate.witness import _mpf_strict_json_default, atomic_write_json  # noqa: E402

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]


def partitions(k, maxrows=4):
    def rec(n, mx):
        if n == 0:
            yield ()
            return
        for f in range(min(n, mx), 0, -1):
            for rest in rec(n - f, f):
                yield (f,) + rest
    return [p for p in rec(k, k) if len(p) <= maxrows]


def f_lambda(lam):
    k = sum(lam)
    conj = [sum(1 for r in lam if r > j) for j in range(lam[0])]
    hooks = 1
    for i, r in enumerate(lam):
        for j in range(r):
            hooks *= (r - j - 1) + (conj[j] - i - 1) + 1
    return factorial(k) // hooks


def kostka(lam, wt):
    """Number of SSYT of shape lam with content wt (entries 0..3)."""
    cells = [(i, j) for i, r in enumerate(lam) for j in range(r)]
    cnt = 0
    for fill in itertools.product(range(4), repeat=len(cells)):
        if [fill.count(a) for a in range(4)] != list(wt):
            continue
        t = dict(zip(cells, fill))
        ok = all(t[(i, j)] <= t[(i, j + 1)] for (i, j) in cells if (i, j + 1) in t) and \
            all(t[(i, j)] < t[(i + 1, j)] for (i, j) in cells if (i + 1, j) in t)
        cnt += ok
    return cnt


def shape_probs(k, p):
    """Pr(lambda | p protons), labels (p up, p down, n up, n down), exact rationals."""
    tot = {}
    for a in range(p + 1):
        for b in range(k - p + 1):
            wt = (a, p - a, b, k - p - b)
            for lam in partitions(k):
                tot[lam] = tot.get(lam, 0) + f_lambda(lam) * kostka(lam, wt)
    dim = comb(k, p) * 2 ** k
    assert sum(tot.values()) == dim
    return {lam: Fraction(v, dim) for lam, v in tot.items() if v}


def box_eig(c, q, mode):
    if c == 0:
        return mp.mpf(0)
    qn = (q ** c - q ** (-c)) / (q - 1 / q)
    return q ** c * qn if mode == "murphy" else qn


def z_shape(lam, q, mode):
    if q == 1:
        return mp.mpf(sum(j - i for i, r in enumerate(lam) for j in range(r)))
    return mp.fsum(box_eig(j - i, q, mode) for i, r in enumerate(lam) for j in range(r))


def run(q, mode, probs):
    z = {(k, p): mp.fsum(mp.mpf(pr.numerator) / pr.denominator * z_shape(lam, q, mode)
                         for lam, pr in probs[(k, p)].items())
         for (k, p) in probs}
    z_like, z_un = z[(2, 2)], z[(2, 1)]
    kappa = {}
    for (k, p) in probs:
        if k < 3:
            continue
        pairs = (comb(p, 2) + comb(k - p, 2)) * z_like + p * (k - p) * z_un
        kappa[(k, p)] = z[(k, p)] - pairs
    return z, kappa


def main():
    set_compute_dps(None)
    q0 = q_at()
    probs = {(k, p): shape_probs(k, p) for k in (2, 3, 4) for p in range(k + 1)}
    w = json.loads((ROOT / "computations/mass-table-comprehensive.witness.json").read_text())
    b_pair = mp.mpf(w["data"]["summary"]["ame2020_2542_3d_simplicial"]["b_pair_me_q0_MeV"])
    out = {"schema": "q-jucys-murphy-cells-probe/v1",
           "preregistration": "computations/probes/q_jucys_murphy_isovector/PREREGISTRATION.md",
           "q0Anchor": "proton", "q0Value": fmt(q0, 40), "b_pair_MeV": fmt(b_pair, 30),
           "shape_probs": {f"k{k}_p{p}": {str(l): str(v) for l, v in pr.items()} for (k, p), pr in probs.items()}}
    # P1: classical connected part vanishes
    _z1, kap1 = run(mp.mpf(1), "murphy", probs)
    p1 = max(abs(v) for v in kap1.values())
    out["P1_max_abs_kappa_q1"] = fmt(p1, 10)
    assert p1 < mp.mpf(10) ** -50, "P1 failed"
    for mode in ("murphy", "bar_symmetric"):
        z, kap = run(q0, mode, probs)
        h = q0 - 1 / q0
        res = {"z_like": fmt(z[(2, 2)], 30), "z_unlike": fmt(z[(2, 1)], 30),
               "kappa": {f"k{k}_p{p}": fmt(v, 30) for (k, p), v in kap.items()}}
        if mode == "murphy":
            res["P2_unlike"] = bool(abs(2 * z[(2, 1)] - h) < mp.mpf(10) ** -50)
            res["P2_like"] = bool(abs(4 * z[(2, 2)] - (3 * q0 - 1 / q0)) < mp.mpf(10) ** -50)
        K = b_pair / (1 - h / 2)
        dE = {key: K * v / 2 for key, v in kap.items()}

        def ea(x):
            s = mp.mpf(0)
            for k, mult in ((3, 8), (4, 2)):
                s += mult * mp.fsum(comb(k, p) * x ** p * (1 - x) ** (k - p) * dE[(k, p)] for p in range(k + 1))
            return s
        a_vol = -ea(mp.mpf(1) / 2)
        a_sym = mp.diff(ea, mp.mpf(1) / 2, 2) / 8
        res.update({"K_MeV": fmt(K, 30), "a_vol_mb_MeV": fmt(a_vol, 20), "a_sym_mb_MeV": fmt(a_sym, 20)})
        if mode == "murphy":
            res["verdict_additive"] = ("CLOSES" if abs(a_sym - mp.mpf("5.21")) <= 2 else
                                       "PARTLY CLOSES" if a_sym >= 1 else "NO GAIN")
            res["replacement_arm_target_MeV"] = "13.88"
        out[mode] = res
        print(mode, json.dumps(res, indent=1, default=_mpf_strict_json_default), flush=True)
    atomic_write_json(HERE / "q-jucys-murphy-cells.witness.json", out, indent=1, ensure_ascii=True)


if __name__ == "__main__":
    main()
