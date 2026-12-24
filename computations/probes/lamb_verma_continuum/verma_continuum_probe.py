#!/usr/bin/env python3
"""Bethe log with the Verma-module continuation of the q-deformed Coulomb levels.

Preregistration: PREREGISTRATION.md (pushed before this file). Atomic units, Z = 1.
q-analogue of n^2: N_a(n) = sinh^2(a n)/sinh^2(a); bound E_n = -1/(2 N_a(n));
continuum by n -> i eta: E(eta) = sinh^2(a)/(2 sin^2(a eta)), eta in (0, pi/(2a)].
Dipole strengths are the classical ones (bound per n, continuum per unit eta).
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))  # computations/
import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

set_compute_dps()
from q_parameter import Q_MP  # noqa: E402

LNK0_CLASSICAL = mp.mpf("2.98412855576549761")


def f_bound(n):
    n = mp.mpf(n)
    return 2**8 * n**5 * (n - 1)**(2*n - 4) / (3 * (n + 1)**(2*n + 4))


def f_cont_eta(eta):
    """Classical continuum strength per unit eta (eta = 1/k): df/dE * dE/deta, dE = k dk."""
    k = 1 / eta
    dfdE = 2**8 * mp.exp(-4 / k * mp.atan(k)) / (3 * (1 + k**2)**4 * (1 - mp.exp(-2 * mp.pi / k)))
    return dfdE * k / eta**2


def levels(a):
    if a == 0:
        return (lambda n: -1 / (2 * mp.mpf(n)**2)), (lambda eta: 1 / (2 * eta**2)), mp.inf
    s2 = mp.sinh(a)**2
    return ((lambda n: -s2 / (2 * mp.sinh(a * n)**2)),
            (lambda eta: s2 / (2 * mp.sin(a * eta)**2)),
            mp.pi / (2 * a))


def moments(a):
    Eb, Ec, eta_max = levels(a)
    E1 = Eb(1)
    dEb = lambda n: Eb(n) - E1
    dEc = lambda eta: Ec(eta) - E1
    nodes = [mp.mpf(0), mp.mpf("0.5"), 1, 5] + ([eta_max] if eta_max != mp.inf else [mp.inf])
    nodes = sorted(set(x for x in nodes if x <= eta_max))
    integ = lambda g: mp.quad(lambda e: f_cont_eta(e) * g(e), nodes)
    trk = mp.nsum(f_bound, [2, mp.inf]) + integ(lambda e: 1)
    den = mp.nsum(lambda n: f_bound(n) * dEb(n)**2, [2, mp.inf]) + integ(lambda e: dEc(e)**2)
    num = (mp.nsum(lambda n: f_bound(n) * dEb(n)**2 * mp.log(dEb(n)), [2, mp.inf])
           + integ(lambda e: dEc(e)**2 * mp.log(dEc(e))))
    lnk0 = num / den + mp.log(2)  # hartree -> rydberg
    ratio = dEb(2) / dEb(3)
    return {"a": a, "eta_max": eta_max, "E_threshold": (Ec(eta_max) if eta_max != mp.inf else 0),
            "trk": trk, "dipole_sum": den, "ln_k0": lnk0, "lyman_ratio": ratio}


def row(label, a):
    r = moments(a)
    out = {k: mp.nstr(v, 20) for k, v in r.items()}
    out["ln_k0_shift"] = mp.nstr(r["ln_k0"] - LNK0_CLASSICAL, 10)
    out["lyman_ratio_rel_dev"] = mp.nstr(r["lyman_ratio"] / (mp.mpf(27) / 32) - 1, 10)
    print(label, out)
    return out


res = {"q0": mp.nstr(Q_MP, 30), "classical": row("classical a=0", mp.mpf(0))}
for q in ["1.01", "1.001", "1.0001"]:
    res[f"main q={q}"] = row(f"main q={q}", mp.log(mp.mpf(q)) / 2)
res["main q0"] = row("main q0", mp.log(Q_MP) / 2)
res["secondary q0"] = row("secondary q0 (a = ln q)", mp.log(Q_MP))
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402
res["scriptFile"] = Path(__file__).name
_WB.stamp_staleness_metadata(res, script_path=__file__, engine="mpmath", q0_anchor="proton")
atomic_write_json(Path(__file__).with_name("verma-continuum.witness.json"), res)
