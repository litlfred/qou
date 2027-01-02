#!/usr/bin/env python3
"""Extend the Whitehead exact-root tower to N=14 (best-effort N=16) to pin
the growth exponent p — the blocker for the exact-prefactor derivation.

Context: the reported factor-2 (c₀=−0.53) assumes p=3/2, the figure-eight
KNOT exponent.  The Whitehead is a 2-cusp LINK; a control fit shows the
figure-eight recovers p≈3/2 from N=6..16 while the Whitehead's N=6..12 fit
reads a different exponent — so p is not pinned and the exact prefactor
(hence the exact factor) is contingent on it.  More N constrains p.

Reuses N=6,8,10,12 from whitehead-c0-mpmath.witness.json; computes N=14
(≈48 min) then N=16, checkpointing after each so a reclaim keeps N=14.
mpmath-only, dps=60, fast O(N⁸) path.  Audit-only.
"""
from __future__ import annotations

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import atomic_write_json  # noqa: E402
import json
from decimal import Decimal as _Dec
import mpmath as _mp_fmt
def _df(x):
    return _Dec(_mp_fmt.nstr(_mp_fmt.mpf(x), 18))
import sys
import time
from datetime import datetime, timezone
from pathlib import Path

import mpmath as mp

sys.path.insert(0, str(Path(__file__).resolve().parent))
from qou_substrate.precision import set_compute_dps  # noqa: E402
from whitehead_c0_mpmath import whitehead_exact, VOL_WHITEHEAD  # noqa: E402

set_compute_dps(60)
HERE = Path(__file__).resolve().parent
SRC = HERE / "whitehead-c0-mpmath.witness.json"
OUT = HERE / "whitehead-p-exponent.witness.json"


def pfit(vals):
    """Fit log|J| = (V/2π)N + p·logN + c₀ + d/N (+e/N²); return (p, c₀) in mpmath."""
    Ns = sorted(vals)
    A = VOL_WHITEHEAD / (2 * mp.pi)
    y = [mp.log(vals[N]) - A * N for N in Ns]
    nt = 2 if len(Ns) >= 4 else 1
    cols = [[mp.log(mp.mpf(N)) for N in Ns], [mp.mpf(1)] * len(Ns)] + [
        [mp.mpf(1) / mp.mpf(N) ** j for N in Ns] for j in range(1, nt + 1)
    ]
    M = mp.matrix(len(Ns), len(cols))
    for i in range(len(Ns)):
        for j in range(len(cols)):
            M[i, j] = cols[j][i]
    MT = M.T
    coef = mp.lu_solve(MT * M, MT * mp.matrix(y))
    return coef[0], coef[1]


def write(vals, note):
    p, c0 = pfit(vals) if len(vals) >= 3 else (None, None)
    w = {
        "description": "Whitehead growth-exponent p extension (N up to 14/16) — pins whether the refined-VC exponent is the knot 3/2 or a distinct 2-cusp-link value; gates the exact-prefactor derivation.",
        "computation": "whitehead_p_extend",
        "audit_only": True,
        "precision": "mpmath dps=60 / certified flint.acb dps=140 exact-root",
        "whitehead_exact_values": {str(N): mp.nstr(vals[N], 25) for N in sorted(vals)},
        "p_free_fit": mp.nstr(p, 25) if p is not None else None,
        "c0_at_p_free": mp.nstr(c0, 25) if c0 is not None else None,
        "note": note,
        "timestamp": datetime.now(timezone.utc).isoformat(timespec="seconds"),
    }
    # Provenance stamp (bean qou-4un2): this producer writes its
    # witness directly, so nothing else records which script made
    # it -- and a re-run of an unstamped producer DELETES the
    # scriptFile a downstream pass had added. no q0 in this producer's cone; stamp provenance only.
    import os as _os  # noqa: E402 -- provenance stamp
    from qou_substrate.witness import WitnessBuilder as _WB
    w.setdefault("scriptFile", _os.path.basename(__file__))
    _WB.stamp_staleness_metadata(
        w, script_path=__file__, engine=None, q0_anchor=False)
    atomic_write_json(OUT, w, indent=2, ensure_ascii=True)
    p_s = f"{_df(p):.4f}" if p is not None else "nan"
    c0_s = f"{_df(c0):.4f}" if c0 is not None else "nan"
    print(f"    [{note}] N={sorted(vals)} p_free={p_s} c0={c0_s}", flush=True)


def main() -> int:
    vals = {int(k): mp.mpf(str(v))
            for k, v in json.loads(SRC.read_text())["whitehead_exact_values"].items()}
    print(f"seed N={sorted(vals)} from merged witness", flush=True)
    for N in (14, 16):
        t = time.monotonic()
        print(f"  computing exact N={N} …", flush=True)
        vals[N] = whitehead_exact(N)
        print(f"    N={N}: |J_red|={_df(vals[N]):.8e} ({time.monotonic()-t:.0f}s)", flush=True)
        write(vals, f"through N={N}")
    print("  DONE", flush=True)
    return 0


if __name__ == "__main__":
    sys.exit(main())
