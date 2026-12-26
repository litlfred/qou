#!/usr/bin/env python3
"""All-nuclides operator-selection duals — NO FLOAT64, and the convolution recorded.

Supersedes `all_nuclides_sdp_admissibility.py` on two counts, both of which
were live defects rather than refinements.

1. FLOAT64 EXCISED (AGENTS.md NO-FLOAT64, owner directive 2026-08-30).
   The superseded producer built the per-nucleus object with the native f64
   `build_atom_nf(Z, N, gram.h)` and fed the LP `np.asarray(gram.TR_M,
   dtype=float)` / `gram.gram_matrix()` — f64 throughout. The f64 NF
   OVERFLOWED for 1337/3558 nuclides (37.6 %) at A >= 163, so `Z = 82` had
   0 of 43 isotopes solvable and `Z = 126` had no rows at all: the two
   highest magic numbers were unreachable, and the witness's own
   "permitted-nuclei count" was an overflow cutoff being read as physics.

   Here the NF is `build_atom_nf_mp` (mpmath, 50 dps + guard) and the LP
   inputs are `tr_m_mp()` / `gram_matrix_mp()`. Measured: Pb-208 gives
   `nf_net = -1.2483e+499`, finite in mpmath and ~191 orders past the f64
   ceiling. That single change removes the entire overflow class.

   NOT the Fraction path, deliberately. `pyhecke.gram` carries an exact-in-Q
   layer (`hm_exact`, `_TR_M_FRAC`, `build_atom_nf_exact`) and it is a TRAP
   for this purpose: `_Q_FRAC = Fraction(111, 100)`, i.e. q = 1.11, which is
   1.93e-5 relative from the canonical q_0 = 1.1099785827513808. Exact
   arithmetic over a 4-digit q is ~11 digits WORSE than the f64 it would
   replace. Exactness of the arithmetic is not accuracy of the input.

2. THE CONVOLUTION IS RECORDED (owner directive 2026-08-30).
   Generative isotope production composes nucleon NFs, and that composition
   IS an instance of the q-convolution: `prop:categorical-fourier-transform-exists`
   has F intertwining the q-convolution with the pointwise product on
   irreducibles, and `categorical-laplace-transform` pins the convolution as
   the mate of the comultiplication Delta_q on H_q. On characters that is the
   tensor product, i.e. LR fusion — the same operation
   the retired double-magic LR-fusion conjecture claimed is rigid at
   doubly-magic (Z,N); that conjecture is false (record:
   docs/audits/2026-10-11-retired-label-records.md §E).

   The witness now carries a `convolution` block naming, per run, the exact
   crossing schedule that realises it, so a reader can check the realisation
   instead of inferring it. The block ALSO records that the knot-operator
   identification (connected sum / satellite / cabling) is UNRESOLVED in the
   corpus. That is an open item, recorded as open — not a measured absence.
"""
from __future__ import annotations

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402
import json
import os
import subprocess
import sys
import time
from collections import Counter
from pathlib import Path
from typing import Optional

_ROOT = Path(__file__).resolve().parent
for _p in (_ROOT, _ROOT / "substrate",
           _ROOT.parent / "tools" / "pyhecke" / "python",
           _ROOT.parent / "tools" / "qou-substrate" / "python"):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from mpmath import mp                                 # noqa: E402
from pyhecke import gram                              # noqa: E402
from pyhecke.lp_dual_solver import (                  # noqa: E402
    _find_qou_gg_cli_bin,
    solve_operator_selection_lp,
    solve_operator_selection_lp_batch,
)
from _sdp_karapetiants_yudovich_mp import (           # noqa: E402
    solve_operator_selection_lp_folded_batch_mp,
)
from compound_shift_nf import build_atom_nf_mp        # noqa: E402
from qou_substrate.precision import set_compute_dps   # noqa: E402
from qou_substrate.witness import WitnessBuilder      # noqa: E402
from convolution_provenance import CONVOLUTION        # noqa: E402

DPS = 50
LP_PREC_BITS = 332
LP_OUT_DPS = 85
MAGIC = {2, 8, 20, 28, 50, 82, 126}



def _analyse(rows):
    """Magic-vs-nonmagic structure of the dual, over solved rows."""
    solved = [r for r in rows if r.get("lp_active_count") is not None]
    counts = sorted({r["lp_active_count"] for r in solved})
    chansets = sorted({tuple(r["lp_active_channels"]) for r in solved})
    # Magic-ness is a property of Z OR N independently, and of the two
    # separately for double-magic. 126 in particular is observed ONLY as a
    # NEUTRON number -- no element has Z = 126 -- so a Z-only test would
    # report a spurious zero for it and read as "unreachable" when the
    # question was never asked.
    def _mg(r):
        return (r["Z"] in MAGIC) or (r["N"] in MAGIC)
    by_magic = Counter(r["lp_active_count"] for r in solved if _mg(r))
    by_other = Counter(r["lp_active_count"] for r in solved if not _mg(r))
    dbl = Counter(r["lp_active_count"] for r in solved
                  if r["Z"] in MAGIC and r["N"] in MAGIC)
    reach = {}
    for m in sorted(MAGIC):
        for axis in ("Z", "N"):
            tot = [r for r in rows if r[axis] == m]
            got = [r for r in tot if r.get("lp_active_count") is not None]
            reach[f"{axis}={m}"] = {"solved": len(got), "nuclides": len(tot)}
    return {
        "distinct_active_counts": counts,
        "distinct_active_channel_sets": [list(c) for c in chansets],
        "active_count_hist_magic_Z": dict(by_magic),
        "active_count_hist_nonmagic_Z": dict(by_other),
        "active_count_hist_double_magic": dict(dbl),
        "magic_Z_reachability": reach,
        "dual_discriminates_magic": len(counts) > 1 and dict(by_magic) != dict(by_other),
    }


def _lp_batch_worker(a_values: list[int]) -> int:
    """Solve operator-selection LP for a batch of A values at 85 dps and exit.

    Uses the Karapetiants-Samko bar-involution 2x basis folding + Yudovich
    cosymmetry analytic face quotient (`qou-ca1y`) at `LP_OUT_DPS = 85` (`0` float64).
    """
    set_compute_dps(max(DPS + 10, LP_OUT_DPS + 18))
    t = gram.tr_m_mp(LP_OUT_DPS + 18)
    G = gram.gram_matrix_mp(LP_OUT_DPS + 18)
    out: dict[str, dict] = {}
    try:
        certs = solve_operator_selection_lp_folded_batch_mp(
            t, G, a_values, out_dps=LP_OUT_DPS
        )
        for a_val, cert in zip(a_values, certs):
            out[str(a_val)] = cert.to_decimal_dict(LP_OUT_DPS)
    except Exception:
        t_s = gram.tr_m_mp_strings(LP_OUT_DPS + 18)
        g_s = gram.gram_matrix_mp_strings(LP_OUT_DPS + 18)
        for a_val in a_values:
            try:
                lp = solve_operator_selection_lp(t_s, g_s, str(a_val), backend="auto")
                out[str(a_val)] = lp.to_dict()
            except Exception as e:
                out[str(a_val)] = {"_lp_error": str(e)[:120]}
    sys.stdout.write(json.dumps(out, default=_mpf_strict_json_default) + "\n")
    return 0


def _precompute_lp_by_a(distinct_a: list[int], batch_size: int = 8) -> dict[int, dict]:
    """Precompute 85-dps LP/SDP dual dicts keyed by A.

    Primary path (`qou-ca1y`): Karapetiants-Samko involutive 2x basis folding
    (`d = 6 -> 4` under outer diagram/bar involution) + Yudovich cosymmetry
    analytic face quotient (`karapetiants-yudovich-mp-85dps`), solving all
    `len(distinct_a)` mass numbers in-process at 85 dps with `< 10^-95` KKT
    residuals, zero subprocesses, and zero `float64`.

    Optional CLI path (`QOU_SDP_FORCE_GG_CLI=1`): delegates to `qou-gg-cli --lp-batch`
    when explicitly requested and compiled on disk.
    """
    if os.environ.get("QOU_SDP_FORCE_GG_CLI") == "1":
        gg_cli = _find_qou_gg_cli_bin()
        if gg_cli is not None:
            set_compute_dps(max(DPS + 10, LP_OUT_DPS + 18))
            t = gram.tr_m_mp_strings(LP_OUT_DPS + 18)
            G = gram.gram_matrix_mp_strings(LP_OUT_DPS + 18)
            results = solve_operator_selection_lp_batch(
                t,
                G,
                [str(a) for a in distinct_a],
                backend="clarabel",
                prec_bits=LP_PREC_BITS,
                out_dps=LP_OUT_DPS,
                qou_gg_cli_bin=gg_cli,
            )
            return {a_val: res.to_dict() for a_val, res in zip(distinct_a, results)}

    set_compute_dps(max(DPS + 10, LP_OUT_DPS + 18))
    t_mp = gram.tr_m_mp(LP_OUT_DPS + 18)
    g_mp = gram.gram_matrix_mp(LP_OUT_DPS + 18)
    certs = solve_operator_selection_lp_folded_batch_mp(
        t_mp, g_mp, distinct_a, out_dps=LP_OUT_DPS
    )
    _ = batch_size
    return {a_val: cert.to_decimal_dict(LP_OUT_DPS) for a_val, cert in zip(distinct_a, certs)}


def _precompute_atom_nfs_fast(
    pairs: list[tuple[int, int]], dps: int
) -> Optional[dict[tuple[int, int], tuple[str, Optional[str]]]]:
    """Batch-evaluate `(nf_net_str, nf_net_log10_abs_str)` via `qou-gg-cli --atom-nf-batch`
    when available (`~0.18 s` for 4,543 nuclides vs `~3,573 s` in Python `mpmath`)."""
    gg_cli = _find_qou_gg_cli_bin()
    if gg_cli is None:
        return None
    prec_bits = max(384, ((dps + 35) * 333) // 100)
    req = {
        "prec_bits": prec_bits,
        "nf_dps": max(80, dps),
        "net_dps": 30,
        "log10_dps": 20,
        "pairs": [[z, n] for z, n in pairs],
    }
    proc = subprocess.run(
        [gg_cli, "--atom-nf-batch"],
        input=json.dumps(req, default=_mpf_strict_json_default),
        capture_output=True,
        text=True,
        check=True,
    )
    resp = json.loads(proc.stdout, parse_float=str)
    return {
        (int(r["Z"]), int(r["N"])): (r["nf_net_str"], r["nf_net_log10_abs_str"])
        for r in resp["rows"]
    }


def main() -> int:
    if sys.argv[1:2] == ["--lp-batch"]:
        return _lp_batch_worker([int(x) for x in sys.argv[2:]])

    zmax = int(sys.argv[1]) if len(sys.argv) > 1 else 92
    nmax = int(sys.argv[2]) if len(sys.argv) > 2 else 146

    set_compute_dps(DPS + 10)
    # DECIMAL-STRING transport, not arrays. `solve_operator_selection_lp`
    # branches on the input type (lp_dual_solver.py:742): an np.ndarray — or
    # any sequence whose first element is not a str — is coerced
    # `np.asarray(t, dtype=float)` and enters the solver as f64, silently.
    # A list of decimal STRINGS takes the other branch and reaches the MPFR
    # solver intact. `n_target` goes through the same `_s()`, so it is passed
    # as a string too. Handing over `float(x)` here would have reintroduced
    # exactly the defect this producer exists to remove.
    t0 = time.time()
    distinct_a = sorted({
        Z + N
        for Z in range(0, zmax + 1)
        for N in range(0, nmax + 1)
        if 0 < (Z + N) <= 260 and (Z in MAGIC or N in MAGIC or (Z + N) % 4 == 0)
    })
    lp_by_a = _precompute_lp_by_a(distinct_a)
    print(f"  LP precomputed for {len(lp_by_a)} distinct A values in {time.time()-t0:.3f}s",
          flush=True)

    target_pairs = [
        (Z, N)
        for Z in range(0, zmax + 1)
        for N in range(0, nmax + 1)
        if 0 < (Z + N) <= 260 and (Z in MAGIC or N in MAGIC or (Z + N) % 4 == 0)
    ]
    fast_nf_map = _precompute_atom_nfs_fast(target_pairs, DPS)

    rows = []
    n_overflow = n_fail = 0
    for Z in range(0, zmax + 1):
        for N in range(0, nmax + 1):
            A = Z + N
            if A == 0 or A > 260:
                continue
            if Z not in MAGIC and N not in MAGIC and A % 4 != 0:
                continue  # keep every magic-Z or magic-N row; sample the rest
            if fast_nf_map is not None and (Z, N) in fast_nf_map:
                nf_net_str, nf_log10_str = fast_nf_map[(Z, N)]
                row = {
                    "Z": Z,
                    "N": N,
                    "A": A,
                    "nf_net_str": nf_net_str,
                    "nf_net_log10_abs_str": nf_log10_str,
                }
            else:
                try:
                    nf = build_atom_nf_mp(Z, N, DPS)
                    net = sum(nf)
                except Exception:
                    n_fail += 1
                    rows.append({"Z": Z, "N": N, "A": A, "build_fail": True})
                    continue
                if not mp.isfinite(net):
                    n_overflow += 1
                    rows.append({"Z": Z, "N": N, "A": A, "nf_overflow": True})
                    continue
                row = {"Z": Z, "N": N, "A": A,
                       "nf_net_str": mp.nstr(net, 30),
                       # mp.nstr, never float(): the raw-float64 ratchet rejects a
                       # bare float here, and rightly — a magnitude that reaches
                       # 1e+499 is the whole reason this producer exists.
                       "nf_net_log10_abs_str": (mp.nstr(mp.log10(abs(net)), 20)
                                                if net != 0 else None)}
            d = lp_by_a[A]
            if "_lp_error" in d:
                row["lp_error"] = d["_lp_error"]
            else:
                if "active_set" in d and d["active_set"] is not None:
                    act = [int(i) for i in d["active_set"]]
                else:
                    ys_raw = d.get("y_star_str") or d.get("y_star") or []
                    act = [
                        i
                        for i, y in enumerate(ys_raw)
                        if mp.mpf(str(y)) > mp.power(10, -9)
                    ]
                row["lp_active_count"] = len(act)
                row["lp_active_channels"] = [gram.NF_NAMES[i] for i in act]
                # Prefer the MPFR decimal companions. lp_dual_solver's own
                # comment records the trap: an earlier version read the *f64*
                # key `y0_star` while the genuine decimals sat beside it under
                # `y0_star_str`, so every `*_str` it emitted was "f64 wearing a
                # string". Read the _str key, and say so when it is absent
                # rather than silently substituting the f64 one.
                row["y0_star_str"] = d.get("y0_star_str")
                row["duality_gap_str"] = d.get("duality_gap_str")
                if d.get("y0_star_str") is None:
                    row["precision_note"] = (
                        "solver returned no MPFR decimals; backend="
                        f"{d.get('backend')} — dual is f64, not carried")
                row["backend"] = d.get("backend")
            rows.append(row)
        if Z % 10 == 0:
            print(f"  Z={Z:3d}  rows={len(rows):5d}  {time.time()-t0:6.1f}s", flush=True)

    analysis = _analyse(rows)
    print(json.dumps(analysis, indent=1, default=_mpf_strict_json_default)[:1400])

    w = WitnessBuilder("all-nuclides-sdp-admissibility-mp", engine="mpmath")
    w.set_description(
        "Operator-selection LP duals over the nuclide chart at q_0, NO FLOAT64 "
        f"(mpmath {DPS} dps NF + tr_m_mp/gram_matrix_mp), superseding the f64 "
        "producer whose native build_atom_nf overflowed for 37.6% of the chart "
        "(A>=163), making Z=82 and Z=126 unreachable. Records the q-convolution "
        "realisation used in generative isotope production, and flags its "
        "knot-operator identification as unresolved."
    )
    w.add_parameter("dps", DPS)
    w.add_parameter("zmax", zmax)
    w.add_parameter("nmax", nmax)
    w.add_data("convolution", CONVOLUTION)
    w.add_data("analysis", analysis)
    w.add_data("n_rows", len(rows))
    w.add_data("n_overflow", n_overflow)
    w.add_data("n_build_fail", n_fail)
    w.add_data("rows", rows)

    # qou-srvu drain. Every quantity below is already computed above and was
    # being discarded: the witness reported `allPassed: true` over an empty
    # `assertions` list, and `main()` returns 0 unconditionally, so a chart on
    # which every single row failed to build would still have read green.
    #
    # No threshold is invented here. Three of the four expect exactly 0, which
    # is this producer's stated reason to exist -- it supersedes an f64
    # producer whose `build_atom_nf` overflowed on 37.6% of the chart -- and
    # each can genuinely fail: a precision regression, a missing native build,
    # or an LP backend change moves them off 0.
    n_lp_error = sum(1 for r in rows if "lp_error" in r)
    n_mpfr_dual = sum(1 for r in rows if r.get("y0_star_str") is not None)
    w.add_assertion("nf_overflow_count", str(n_overflow), "0",
                    source="mp.isfinite(net) on every built NF; the f64 "
                           "producer this supersedes overflowed for A>=163")
    w.add_assertion("nf_build_fail_count", str(n_fail), "0",
                    source="build_atom_nf_mp raised on no row")
    w.add_assertion("lp_error_count", str(n_lp_error), "0",
                    source="solve_operator_selection_lp raised on no row")
    # The NO-FLOAT64 guard, and the one most likely to catch a real
    # regression. `y0_star_str` is the MPFR decimal dual; when the solver
    # falls back to f64 it is absent and the row instead carries
    # `precision_note`. Requiring it on EVERY row is what makes a silent
    # f64 fallback -- the defect this producer exists to remove -- loud.
    w.add_assertion("rows_carrying_mpfr_dual", str(n_mpfr_dual), str(len(rows)),
                    source="every row carries y0_star_str, i.e. no row's dual "
                           "silently degraded to f64")
    # Z=82 specifically: the description claims the f64 producer made it
    # unreachable. Assert BOTH that its shell is fully solved and that it is
    # NON-EMPTY -- `solved == nuclides` alone is vacuously true on an empty
    # shell, and Z=126 is exactly that (0 of 0, since it exceeds zmax=92).
    # Asserting the emptiness away would be a self-fulfilling pass, the
    # qou-3e5m defect this drain's sibling bean exists to remove.
    z82 = analysis.get("magic_Z_reachability", {}).get("Z=82", {})
    w.add_assertion("z82_nuclides_solved", str(z82.get("solved", -1)),
                    str(z82.get("nuclides", -2)),
                    source="Z=82 shell fully solved; guarded non-empty below")
    w.add_assertion("z82_shell_non_empty",
                    str(int(z82.get("nuclides", 0) > 0)), "1",
                    source="Z=82 is reached AT ALL -- the f64 producer could "
                           "not reach it. Asserted as a positivity flag, not "
                           "as the observed count: pinning the count would "
                           "fail on any legitimate change of scan range. It "
                           "is what stops the solved==nuclides check above "
                           "from passing vacuously on an empty shell, which "
                           "is exactly Z=126's state here (0 of 0)")
    w.save()
    print(f"\nrows={len(rows)}  overflow={n_overflow}  fail={n_fail}  "
          f"{time.time()-t0:.1f}s")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
