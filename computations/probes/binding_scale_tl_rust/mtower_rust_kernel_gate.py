"""Acceptance gate for the Rust kernel of mtower_fusion_engine.qtrace (bean qou-sv7h).

For every coloured trace that computations/mtower_colour_fidelity.py computes at truncation K (the 12 words
p, n, G, bond.p, bond.n, bond.G, each as W and W^dag W, for k = 1..K), this runs
  * the production arb engine, qtrace (python-flint balls at 360 bits), and
  * the Rust MPFR kernel, fusion-qtrace-mpfr, at 448 bits, on the same blocks and letters,
and checks that every Rust value lies inside the arb ball. It also times both.

Containment for all traces means switching the producer to the Rust kernel cannot move any value it reports
outside the error radius the witness already carries. It does not switch anything.

Run from the repository root:  python3 -u computations/probes/binding_scale_tl_rust/mtower_rust_kernel_gate.py [K]
"""
from __future__ import annotations

import json
import os
import sys
import time
from pathlib import Path

REPO = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(REPO / "computations"))
_argv = sys.argv[1:]
sys.argv = sys.argv[:1]
import mtower_colour_fidelity as MC  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402  (fills engine/scriptFile/commitSha, I14)

mp, E, X, F2C, arb = MC.mp, MC.E, MC.X, MC.F2C, MC.arb
OUT = Path(__file__).resolve().parent / "mtower-rust-kernel-gate.witness.json"
T0 = time.time()



def _refuse(o):
    """json default=: every number is written as a decimal string first; anything else is a bug."""
    raise TypeError(f"not JSON-serialisable without a decimal string: {type(o).__name__}")

def log(msg):
    print(f"[{time.time() - T0:8.1f}s] {msg}", flush=True)


def main():
    K = int(_argv[0]) if _argv else MC.K_DEFAULT
    q = MC.load_q_50dps()[0]
    E.set_q(mp.nstr(q, MC.WORK_DPS))
    H = E.Q() - 1 / E.Q()

    def conv(w):
        return [(1, arb(mp.nstr(d, MC.WORK_DPS)), g) for c, d, g in X.shift(w)[0]]

    pieces = {"p": F2C.WP, "n": F2C.WN, "G": F2C.WG,
              "bond.p": F2C.bond(0) + F2C.shifted(F2C.WP, 1),
              "bond.n": F2C.bond(0) + F2C.shifted(F2C.WN, 1),
              "bond.G": F2C.bond(0) + F2C.shifted(F2C.WG, 1)}
    words = {}
    for nm, w in pieces.items():
        n = X.strands(X.shift(w)[0])
        words[nm + ":W"] = (conv(w), n)
        words[nm + ":WdW"] = (conv(X.dag(w) + w), n)
    ns = sorted({n for _, n in words.values()})
    rows, worst, t_arb, t_rust = [], mp.mpf(0), 0.0, 0.0
    for k in range(1, K + 1):
        for n in ns:
            jobs = {key: E.hecke_letters(cw, k, H) for key, (cw, nn) in words.items() if nn == n}
            t = time.time()
            rust = E.qtrace_rust_batch(k, n, jobs)
            tr = time.time() - t
            t_rust += tr
            ta = 0.0
            for key, lets in jobs.items():
                t = time.time()
                a = E.qtrace_arb(k, n, lets)
                ta += time.time() - t
                with mp.workdps(240):
                    mid = mp.mpf(a.mid().str(130, radius=False))
                    rad = mp.mpf(a.rad().str(10, radius=False))
                    dev = abs(mp.mpf(rust[key]) - mid)
                    inside = dev <= rad
                    ratio = dev / rad if rad else (mp.mpf(0) if dev == 0 else mp.inf)
                worst = max(worst, ratio)
                rows.append({"key": key, "k": k, "n": n, "inside_arb_ball": bool(inside),
                             "dev_over_radius": mp.nstr(ratio, 4), "rel_radius": mp.nstr(rad / abs(mid), 4)})
                if not inside:
                    log(f"OUTSIDE {key} k={k}: dev {mp.nstr(dev, 5)} rad {mp.nstr(rad, 5)}")
            t_arb += ta
            log(f"k={k} n={n}: {len(jobs)} traces, arb {ta:.2f}s, rust {tr:.2f}s, worst dev/rad so far {mp.nstr(worst, 4)}")
    ok = all(r["inside_arb_ball"] for r in rows)
    out = {"bean": "qou-sv7h", "K": K, "q0Anchor": "proton", "arb_prec_bits": 360, "rust_prec_bits": 448,
           "traces": len(rows), "all_inside_arb_ball": ok, "max_dev_over_radius": mp.nstr(worst, 4),
           "seconds_arb_qtrace": f"{t_arb:.1f}", "seconds_rust_incl_serialisation": f"{t_rust:.1f}",
           "note": "Acceptance gate for the Rust default (owner, 2026-12-03); compares against qtrace_arb. Python time includes nothing but qtrace itself; "
                   "Rust time includes building and serialising the blocks.",
           "rows": rows}
    atomic_write_json(OUT, out, indent=1, ensure_ascii=True, default=_refuse)
    log(f"traces {len(rows)}, all inside {ok}, max dev/rad {mp.nstr(worst, 4)}, arb {t_arb:.0f}s, rust {t_rust:.0f}s")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
