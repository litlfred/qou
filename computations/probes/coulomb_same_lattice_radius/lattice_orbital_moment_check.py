"""Check the lattice-orbital second moment <x^2>_nu = 1 + p^(2 nu) and the three-term
recurrence x^2 J = (1 + p^(2 nu)) J - p^nu (J(k-1) + J(k+1)) for Hahn-Exton J_nu(p^k; p^2).
Lean: QOU/Nuclear/LatticeOrbitalMoment.lean (audit 2026-12-04 §6). mpmath 40 dps.
q values are sample points, not fits: q0 (proton pin) and 1.5, 2, 3."""
from __future__ import annotations

import sys
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
for _p in (HERE.parents[1] / "substrate", HERE.parents[1]):
    sys.path.insert(0, str(_p))
from tetrahedral_3d_simplicial_binding import hahn_exton_on_lattice as H  # noqa: E402
from q_parameter import Q_50_DIGIT_STR  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

set_compute_dps(max(40, mp.mp.dps))
out, ok = {}, True
for step in (Q_50_DIGIT_STR, "1.5", "2", "3"):
    p = 1 / mp.mpf(step)
    for nu in (mp.mpf(1) / 2, mp.mpf(3) / 2):
        J = {k: H(nu, k, step) for k in range(-26, 141)}
        m0 = mp.fsum(p ** (2 * k) * J[k] ** 2 for k in range(-25, 140))
        m2 = mp.fsum(p ** (4 * k) * J[k] ** 2 for k in range(-25, 140))
        rec = max(abs(p ** (2 * k) * J[k] - (1 + p ** (2 * nu)) * J[k] + p ** nu * (J[k - 1] + J[k + 1]))
                  for k in range(-20, 60))
        e0, e2 = abs(m0 - 1), abs(m2 - (1 + p ** (2 * nu)))
        ok &= e0 < mp.mpf("1e-15") and e2 < mp.mpf("1e-15") and rec < mp.mpf("1e-30")
        out[f"q={step[:8]},nu={nu}"] = {"norm_err": mp.nstr(e0, 5), "m2_minus_closed_form": mp.nstr(e2, 5),
                                       "recurrence_max_residual": mp.nstr(rec, 5)}
        print(step[:8], nu, mp.nstr(e0, 3), mp.nstr(e2, 3), mp.nstr(rec, 3))
out["pass"] = bool(ok)
out["q0Anchor"], out["q0Value"], out["mp_dps"] = "proton", Q_50_DIGIT_STR, 40
atomic_write_json(HERE / "lattice-orbital-moment-check.result.json", out, default=str)
print("PASS" if ok else "FAIL")
sys.exit(0 if ok else 1)
