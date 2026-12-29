"""End-to-end binding wall-time vs A — the measurement bean `qou-sv7h`'s TITLE asks for.

`qou-sv7h` is titled "binding compute cannot scale". Every figure that arc has
produced is PER PARTITION (the dead-scipy census, the 25 `_matmul_dim` calls,
the dim-2310 kernel A/B at 18m26s vs 35.6s). None of them time
`binding_energy(Z, N)` itself, which is what the title is about.

This probe does. Kernel arm only; one timed call per isotope, A = 2..4.

MEASURED 2026-11-27 (main @ 22b1f41, pyhecke_native 0.9.0 built in-container
with `maturin build --release`, kernel asserted, COMPUTE_DPS = 70, defaults
k_exact = k_max = 11; ONE FRESH PROCESS PER ISOTOPE via `--iso`, rows from
`--out` checkpoint lines; 4-core cloud container):

    2H   A=2    49.652 s   ok   boot 2810f9a9
    3H   A=3    82.396 s   ok   boot 2810f9a9   <- the row 2026-09-12 never got
    3He  A=3    75.020 s   ok   boot 93c6c22a
    4He  A=4   112.754 s   ok   boot 93c6c22a
    6Li  A=6   191.28 s    ok   boot 93c6c22a   (opt-in: --iso 6Li)
    7Li  A=7   254.179 s   ok   boot fea0e408   (opt-in: --iso 7Li)

The container rebooted between the 3H and 3He runs (boot id changed). Each
row is one uninterrupted process on one boot, so every row is a complete
measurement; the two pairs are on different boots of the same container
class, so compare WITHIN a pair first.

2H is 16.5x faster than the 816.811 s row below at the same configuration.
The likely cause is code: the LP kernel was made
10-12x faster with byte-identical output on 2026-11-21 (`ffbcef8388`) and its
call was memoised on 2026-10-13 (`157032dffa`). Not separated here: how much of
the 16.5x is each, and how much is the container. The 2026-09-12 rows are
therefore NOT comparable to these as a scaling series; quote each set with its
date.

Scaling on the 2026-11-27 rows: A=2 -> A=3 is x1.66 (3H) / x1.51 (3He), and
A=3 -> A=4 is x1.37 (3H) / x1.50 (3He). That is four points at A <= 4. It does
not settle the bean title ("binding compute cannot scale"), which is a claim
about large A.

6Li and 7Li were added the same day on branch claude/sv7h-li-timing-2026-11-27
(probe file unchanged except EXTRA_ISOS). 4He -> 6Li is x1.70, 6Li -> 7Li is
x1.33. The added time per extra nucleon is 33 s (2H->3H), 30 s (3H->4He),
39 s (4He->6Li) and 63 s (6Li->7Li). That is six points, not a fitted law, and
it still says nothing about large A. 7Li needed four tries: three runs were
killed when the container restarted (boot ids 93c6c22a, 66e51947, 52454806;
no done line, so they give no result). Peak RSS on the third try was 0.93 GB
of 15 GB, so memory was not the cause. The fourth try ran as a session-tracked
job and finished. Lesson: a detached background job does not keep an idle
cloud container alive.

The `value` column printed by these runs is NOT a binding prediction: per the
2026-11-15 gamma-gamma ruling the old `atom_braid_word_3A` letters are
superseded for binding numbers. This is a TIMING measurement only.

Historical rows (2026-09-12), kept as recorded:

MEASURED (2026-09-12, this container, pyhecke_native 0.9.0, COMPUTE_DPS):

    2H   A=2   816.811 s   ok      (13.6 min)
    2H   A=2   818.807 s   ok      -- independent earlier run, 0.24 % apart
    3H   A=3   NO RESULT           -- see below

**The 2026-09-12 A=3 row was NOT a measurement and must not be quoted as one** (superseded by the 2026-11-27 rows above). The run
started 3H at 12:34:31 UTC and the process was gone by 18:04 with no output and
no traceback -- but the CONTAINER REBOOTED at 17:55 (`who -b`), and the script's
own `timeout 21000` would not have fired until ~18:11. So the arm was killed by
infrastructure, not by its own budget, and the session was idle across the
window so the process may not have been running throughout. It establishes
NEITHER "3H takes > 5 h" NOR "3H completes".

CONFIGURATION the numbers above were taken at -- state this whenever you quote
them (added 2026-09-12 after a sibling on #7245 reported an apparently
conflicting figure; bean `qou-sv7h`).

`binding_energy(Z, N)` takes no `k_exact`, so this probe runs the DEFAULTS,
and the defaults are the expensive end:

    k_exact = k_max = K_PARTITION_MAX = 11
    active EXACT set     193 partitions,  sum(dim) = 48926,  max dim = 2310
    active GAUSSIAN set    0 partitions   (the window k_exact < k <= k_max is
                                           empty when they are equal)

For contrast, k_exact=4 is 10 partitions / sum(dim) 16, and k_exact=5 is 17 /
42. So a cost measured at k_exact=4 is NOT comparable to the rows above, and
816.811 s is the FULLY-EXACT figure rather than a cheap configuration.

**The kernel arm is asserted, not assumed** (`assert H._HAS_LP_KERNEL`), and
that is the discriminator against the sibling's number. #7245 reports the same
default `k_exact = 11` not finishing its first atom in ~25 min; the dim-2310
A/B on this branch measured the Python fallback at 31.2x the kernel, and
13.6 min x 31.2 ~ 7.1 h, so a 25-minute non-finish is what the FALLBACK arm
predicts and is not in tension with 816.811 s. `pyhecke_native` is not on PyPI,
so a container without it is the default state -- print `H._HAS_LP_KERNEL`
before comparing any wall-time row to these.

SCOPE — what the timing is and is not a claim about (added after sibling
coordination on PR #7229, from #7221 / #7235 / #7236).

**The wall-time rows are convention-independent.** A second is a second; nothing
about `z` changes how long the accumulator runs.

**The `value` field is not**, and a reader should not lift it as a canonical
binding number. The sibling raised that the binding/mass channel is still
convention C. MEASURED against this probe's own cone rather than taken on
trust, and the answer is more specific than that:

  - the C literals the sibling names (`TRM`, `TRM["D"] = 0.38835725751524`)
    live in `computations/gap_a3_overshoot_robustness_check.py`, and
    `hecke_core_legacy` neither references them nor imports that module
    (AST scan of all 20 imports: no `gap_a3` / `overshoot`);
  - `hecke_core_legacy` carries convention-D markers in its own source --
    line ~1288 `q^3/(q^2+1) = z_D, the convention-D Markov parameter`, and
    line ~86 `G_INV is gone under convention D`.

So the C exposure the sibling found is in the A3-overshoot producers, NOT in
`binding_energy`'s cone. What this probe does NOT establish is that every
constant reached downstream of `binding_energy` is D-consistent -- the sibling
separately reports `Vol_hyp` and `B/m_e` as C-era assignments (`qou-e5jf`
open), and that was not audited here.

To finish the measurement, re-run this with a budget you can sit through, or
checkpoint per isotope so a reclaim leaves partial evidence rather than none.
Do NOT pipe it through `tail` -- a buffered pipe turns a partial result into a
blank file (that trap cost a 20-minute run on 2026-09-12; bean `qou-sv7h`).
"""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402
import sys, time, json
from pathlib import Path
# Resolve `computations/` from THIS file, never from an absolute container path.
# The original read `sys.path.insert(0, '/home/user/qou/computations')`, which
# works on exactly one machine; 425 probes in this tree already use the
# parent-of-parent form and 9 hardcode an absolute path. Repathed on salvage.
sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import mpmath as mp, hecke_core_legacy as H
from _precision import COMPUTE_DPS as DPS
mp.mp.dps = DPS
print(f"kernel: {H._HAS_LP_KERNEL}   dps: {DPS}", flush=True)
assert H._HAS_LP_KERNEL, (
    "REFUSING TO RUN: the LP accumulator kernel is not in use, so a wall-time "
    "row from this process would be the FALLBACK arm's and is not comparable "
    "to the rows in this docstring (measured at ~31.2x, i.e. ~7.1 h for 2H). "
    "This is the DEFAULT state of a fresh container -- pyhecke_native is not "
    "on PyPI. Build it: cd tools/pyhecke-native && maturin build --release && "
    "pip install --force-reinstall --no-deps target/wheels/*.whl"
)

ISOS = [(1, 1, "2H"), (1, 2, "3H"), (2, 1, "3He"), (2, 2, "4He")]
# Opt-in only (not in the default run): `--iso 6Li 7Li` extends the series past A = 4.
EXTRA_ISOS = [(3, 3, "6Li"), (3, 4, "7Li")]

# Per-isotope checkpointing (2026-11-27, bean `qou-sv7h`): a reclaim must leave
# partial evidence, not a blank file. `--iso 3H` picks isotopes (default: all
# four); `--out FILE.jsonl` appends one JSON line per event, flushed and
# fsynced: a `start` line, a `heartbeat` line every `--heartbeat` seconds while
# the call runs (elapsed seconds + kernel boot id, so a reboot is visible as a
# boot-id change or a heartbeat gap), and a `done` line with the row. The last
# heartbeat of an unfinished call is a LOWER BOUND on its wall time only if the
# heartbeats are contiguous and the boot id never changed.
import argparse, os, threading, socket
ap = argparse.ArgumentParser()
ap.add_argument("--iso", nargs="*", default=None)
ap.add_argument("--out", default=None)
ap.add_argument("--heartbeat", type=float, default=300.0)
args = ap.parse_args()
if args.iso:
    ISOS = [t for t in ISOS + EXTRA_ISOS if t[2] in args.iso]


def _boot_id():
    try:
        return Path("/proc/sys/kernel/random/boot_id").read_text().strip()
    except OSError:
        return None


def _log(rec):
    if not args.out:
        return
    rec = {"utc": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
           "pid": os.getpid(), "host": socket.gethostname(), "boot_id": _boot_id(), **rec}
    with open(args.out, "a") as f:
        f.write(json.dumps(rec, default=_mpf_strict_json_default) + "\n")
        f.flush()
        os.fsync(f.fileno())


out = []
for Z, N, name in ISOS:
    A = Z + N
    _log({"event": "start", "iso": name, "A": A, "kernel": bool(H._HAS_LP_KERNEL), "dps": DPS})
    t0 = time.perf_counter()
    stop = threading.Event()

    def _beat(name=name, A=A, t0=t0, stop=stop):
        while not stop.wait(args.heartbeat):
            _log({"event": "heartbeat", "iso": name, "A": A,
                  "elapsed_s": round(time.perf_counter() - t0, 1)})

    hb = threading.Thread(target=_beat, daemon=True)
    hb.start()
    try:
        r = H.binding_energy(Z, N)
        dt = time.perf_counter() - t0
        val = (mp.nstr(r, 25) if isinstance(r, mp.mpf)
               else {k: (mp.nstr(v, 25) if isinstance(v, mp.mpf) else repr(v)) for k, v in r.items()}
               if isinstance(r, dict) else repr(r))
        row = {"iso": name, "A": A, "sec": round(dt, 3), "ok": True, "value": val}
        print(f"  {name:>4}  A={A}  {dt:10.3f}s  ok", flush=True)
    except Exception as e:
        dt = time.perf_counter() - t0
        row = {"iso": name, "A": A, "sec": round(dt, 3), "ok": False,
               "error": f"{type(e).__name__}: {e}"}
        print(f"  {name:>4}  A={A}  {dt:10.3f}s  {type(e).__name__}: {e}", flush=True)
    stop.set()
    out.append(row)
    _log({"event": "done", **row})
print(json.dumps(out, indent=1, default=_mpf_strict_json_default), flush=True)
