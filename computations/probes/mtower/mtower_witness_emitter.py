"""Witness emitter for the print-only M_tower colour-tower / Kenyon-chain probes.

Owner card 2026-12-10 ("Colour-tube rest mass row + Kenyon witnesses"): the paper cites
`f6b_colour_tower_probe.py` (rem:colour-tower-ladder) and `f3c_h3_massive_chain_probe.py`
(prop:colour-ladder-massive-kenyon-chain), but those probes only print to `*.out.txt`.
This emitter runs one probe unchanged (its own `main()`, its own precision), captures the
printed report, and writes `<probe-stem>.witness.json` beside it with `_script_path` set to
the probe, so `scriptHash` tracks the probe itself.

Status of every witness written here: EXPLORATORY. The probes ran before any committed
preregistration (mtower has no top-level PREREGISTRATION file); no value is selected and
no parameter is fitted. The probes compute at their own working precision (40-70 dps); the
emitter does not raise it, and records the precision as it is.

Assertions (all on exact-arithmetic identities, never on a measured value):
- every identity residual the probe prints in scientific notation (a token d.ddde-NN with
  NN >= 30) is at most the probe's tolerance;
- the printed report equals the committed `<probe>.out.txt` once identity residuals are
  masked (every reported value reproduces; residual digits may move as upstream precision
  improves, and both maxima are recorded);
- probe-specific readings listed in PROBES (for example the eigenphase negative).

Run from the repository root, one probe at a time:
    python3 computations/probes/mtower/mtower_witness_emitter.py f6b_colour_tower_probe
"""
from __future__ import annotations

import contextlib
import hashlib
import io
import re
import runpy
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent.parent / "substrate"))
from witness_base import WitnessBuilder  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps()

# Arguments each probe was run with when its committed .out.txt was written.
PROBE_ARGS: dict[str, list[str]] = {
    "f6b_colour_tower_probe": ["6"],  # KMAX = 6 (colours 1..6)
    "f3c_framed_colour_tower_probe": ["5", str(HERE)],  # KMAX = 5, F6B_DIR = this directory (F6b cross-check)
}

RESIDUAL = re.compile(r"(?<![\w.])(\d\.\d+e-(\d+))(?![\w.])")

# probe stem -> (content block label, residual tolerance, description, extra readings)
PROBES: dict[str, tuple[str, str, str, list[tuple[str, str, str]]]] = {
    "f6b_colour_tower_probe": (
        "rem:colour-tower-ladder", "1e-60",
        "F6b colour tower at q0, convention D: Jones-Wenzl colour-k engine checks (Hecke relation, "
        "projector idempotence, unknot J_k = [k+1]), framed colour-tower J_k and ratios for p and n "
        "(k = 1..6), the connected-sum lemma J_k(a.l.b) = J_k(a)J_k(b)/[k+1], and the per-nucleon "
        "partial sums S_K/A for p, n, 2H, 4He, 12C (K = 1..4).",
        [],
    ),
    "f3c_h3_massive_chain_probe": (
        "prop:colour-ladder-massive-kenyon-chain", "1e-60",
        "F3c H3 massive Kenyon chain at q0: G1 [2] - 2 = 4 sinh^2(lam/2), [k+1] = sinh(d_k)/sinh(lam), "
        "41-site Green function; G2 pivot-normalised ladder in hyperbolic angles; G3 fan Kron-reduced "
        "onto the rim is not a ladder.",
        [("G3_fan_not_ladder_band_entry_positive", r"max \|entry beyond the tridiagonal band\| = ([0-9.]+)", "positive")],
    ),
    "f3c_kenyon_ust_probe": (
        "prop:colour-ladder-massive-kenyon-chain", "1e-35",
        "F3c slot polylog as a spanning-tree log-determinant against Kenyon (math-ph/0202018, Thm 1.1): "
        "K1 Kenyon edge term = (2/pi) Ti_2(tan theta); K2 f(x) = h ln(spanning-tree count); K3 carried chart "
        "as a tree count (unknot ladder, K = 6); K4 q -> 1 per rung gives -Li_2(-x) (real part of "
        "Li_2(i sqrt c)), Kenyon's term the imaginary part.",
        [("K4_q_to_1_limit_at_1e-4", r"q = 1 \+ 1e-4: f_q\(1/r\) at r = 3: ([0-9.]+)\s+vs -Li2\(-1/3\) = ([0-9.]+)", "close:1e-9")],
    ),
    "f3c_framed_colour_tower_probe": (
        "rem:colour-tower-ladder", "1e-60",
        "F3c framed colour tower in the path basis: braid relations, closed colour form J^fr_k for p, n "
        "(k = 1..5) against F6b's engine, bond lemma for 2H, and B/A at K = 1..5 for 2H, 3H, 3He, 4He, 12C "
        "(single-crossing and gamma-gamma bonds).",
        [],
    ),
    "f3c_eigenphase_kenyon_probe": (
        "prop:colour-ladder-massive-kenyon-chain", "1e-60",
        "F3c eigenphase test: do unit-modulus braid eigenphases equal a K3 rung conductance (Kenyon angle)? "
        "NEGATIVE: no equality to 1e-30; the closest candidate is 1.3e-3 relative.",
        [("eigenphase_equals_K3_rung", r"equality \(to 1e-30\) found: (\w+)", "False")],
    ),
}


def main() -> int:
    stem = sys.argv[1]
    label, tol, desc, readings = PROBES[stem]
    probe = HERE / f"{stem}.py"
    # The emitter writes the witness, so it is the scriptFile; the probe it runs is recorded
    # as a parameter (witness_provenance_audit flagged probe-as-scriptFile NOT_A_PRODUCER).
    wb = WitnessBuilder(stem.replace("_", "-"), engine="mpmath", output_dir=HERE)
    wb.add_parameter("probe_script", probe.name)
    buf = io.StringIO()
    saved_argv = sys.argv
    args = PROBE_ARGS.get(stem, [])
    sys.argv = [str(probe), *args]
    try:
        with contextlib.redirect_stdout(buf):
            runpy.run_path(str(probe), run_name="__main__")
    finally:
        sys.argv = saved_argv
    out = buf.getvalue()
    lines = out.splitlines()

    residuals = [(m.group(1), int(m.group(2))) for m in RESIDUAL.finditer(out) if int(m.group(2)) >= 30]
    from mpmath import mpf
    worst = max((v for v, _e in residuals), key=mpf) if residuals else "0"
    committed = HERE / f"{stem}.out.txt"
    old = committed.read_text(encoding="utf-8") if committed.exists() else None
    same_bytes = old == out

    def _mask(text: str) -> str:  # identity residuals (exponent >= 30) may only shrink as upstream precision rises
        return RESIDUAL.sub(lambda m: "<residual>" if int(m.group(2)) >= 30 else m.group(1), text)

    same = old is not None and _mask(old) == _mask(out)
    old_res = [(m.group(1), int(m.group(2))) for m in RESIDUAL.finditer(old or "") if int(m.group(2)) >= 30]

    wb.set_description(desc + " Exploratory (ran before any committed preregistration); nothing selected, nothing fitted.")
    wb.set_content_block(label)
    wb.add_parameter("probe", f"computations/probes/mtower/{stem}.py")
    wb.add_parameter("residual_tolerance", tol)
    wb.add_parameter("probe_argv", args)
    wb.add_parameter("status", "exploratory (no preregistration before the first run)")
    wb.add_data("report_lines", lines)
    wb.add_data("report_sha256", hashlib.sha256(out.encode("utf-8")).hexdigest())
    wb.add_data("identity_residual_count", len(residuals))
    wb.add_data("identity_residual_max", worst)
    wb.add_data("report_matches_committed_out_txt_bytes", same_bytes)
    wb.add_data("report_matches_committed_out_txt_up_to_residual_digits", same)
    wb.add_data("committed_out_txt_identity_residual_max",
                max((v for v, _e in old_res), key=mpf) if old_res else "0")
    wb.add_assertion("max_identity_residual_within_tolerance", worst, "0", tol,
                     source="printed exact-arithmetic identity residuals")
    wb.add_assertion("report_reproduces_committed_out_txt_up_to_residual_digits", "1" if same else "0", "1", "0",
                     source=f"computations/probes/mtower/{stem}.out.txt (every value equal; identity residuals masked)")
    for name, pat, want in readings:
        m = re.search(pat, out)
        if m is None:
            wb.add_assertion(name, "missing", want, None)
            continue
        if want == "positive":
            wb.add_data(name, m.group(1))
            wb.add_assertion(name, "1" if m.group(1).strip("0.") else "0", "1", "0")
        elif want.startswith("close:"):
            wb.add_data(name, {"computed": m.group(1), "target": m.group(2)})
            wb.add_assertion(name, str(abs(mpf(m.group(1)) - mpf(m.group(2)))), "0", want.split(":", 1)[1])
        else:  # an expected categorical outcome (a recorded negative passes when it is reproduced)
            wb.add_data(name, m.group(1))
            wb.add_assertion(name, "1" if m.group(1) == want else "0", "1", "0",
                             source="expected-negative outcome reproduced")
    wb.add_caveat("Exploratory probe output: ran before any committed preregistration; no value selected.")
    wb.add_caveat("Working precision is the probe's own (40-70 dps), below the 80-dps production floor.")
    path = wb.save()
    print(f"wrote {path} ; residuals {len(residuals)}, max {worst}, out.txt reproduced: {same}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
