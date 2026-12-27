"""Rust (MPFR) back end for ``hecke_tl.sweep_trace`` (bean qou-sv7h).

``hecke_tl.sweep_trace(program, R)`` evaluates the convention-D trace of a sweep program in
pure Python over a ring ``R`` (arb balls, fmpq, ...). This module runs the SAME programs
through ``hecke_engine::tl_sweep_mpfr`` (CLI ``tl-sweep-mpfr``) and returns ``mpmath.mpf``
values. The programs are unchanged; only the evaluator differs.

Use:

    import hecke_tl as T, hecke_tl_rust as TR
    vals = TR.sweep_traces({"atom": T.atom_program(order, bonds, "over")}, q="1.10997...", prec=256)

Precision. MPFR carries no error bound. Certify a result the way the probe does: run it at two
precisions (``prec`` and ``2*prec``) and take the agreement as the number of correct digits
(``sweep_traces_checked``). The binding-scale probe's gates R1 (exact fmpq at q = 3/2) and R2
(the arb witness) established the engine against ``hecke_tl``; see
``computations/probes/binding_scale_tl_rust/PREREGISTRATION.md``.

Build: ``cargo build --release --features mpfr --bin tl-sweep-mpfr`` in ``crates/hecke-engine``,
or point ``TL_SWEEP_BIN`` at an existing binary. No float64 anywhere: q goes in as a decimal
string, values come back as decimal strings.
"""
from __future__ import annotations

import json
import os
import subprocess

import mpmath as mp

BIN = os.environ.get("TL_SWEEP_BIN", "/tmp/qou-shared-cargo-target/release/tl-sweep-mpfr")


def _refuse(o):
    raise TypeError(f"not JSON-serialisable without a decimal string: {type(o).__name__}")


def encode(program):
    """hecke_tl program items -> the CLI's op tags."""
    tag = {"open": "o", "close": "c", "lclose": "l"}
    out = []
    for it in program:
        if it[0] in tag:
            out.append([tag[it[0]]])
        else:
            kind, i = it
            if kind not in ("S", "I", "A"):
                raise ValueError(f"unknown letter {kind!r}")
            out.append([kind, int(i)])
    return out


def sweep_traces_raw(programs, q, prec=256, digits=None, log_every=0):
    """Run {name: program} in one process. Returns {name: result dict from the CLI}."""
    if not isinstance(q, str):
        raise TypeError("q must be a decimal string (no float64 path)")
    if not os.path.exists(BIN):
        raise FileNotFoundError(f"{BIN} not found: build tl-sweep-mpfr or set TL_SWEEP_BIN")
    digits = digits or max(60, (prec * 30103) // 100000 - 5)
    payload = json.dumps(default=_refuse, obj={
        "prec": int(prec), "q": q, "digits": int(digits), "log_every": int(log_every),
        "jobs": [{"name": n, "program": encode(p)} for n, p in programs.items()]})
    res = subprocess.run([BIN], input=payload, stdout=subprocess.PIPE, text=True,
                         stderr=None if log_every else subprocess.PIPE)
    if res.returncode != 0:
        raise RuntimeError(f"tl-sweep-mpfr exit {res.returncode}: {(res.stderr or '')[-2000:]}")
    return {r["name"]: r for r in json.loads(res.stdout)["results"]}


def sweep_traces(programs, q, prec=256, **kw):
    """{name: program} -> {name: mpmath.mpf}. Parse at a working precision above prec."""
    raw = sweep_traces_raw(programs, q, prec, **kw)
    with mp.workdps((prec * 30103) // 100000 + 20):
        return {n: +mp.mpf(r["value"]) for n, r in raw.items()}


def sweep_trace(program, q, prec=256, **kw):
    """Single program, same shape as hecke_tl.sweep_trace: (value, stats)."""
    r = sweep_traces_raw({"p": program}, q, prec, **kw)["p"]
    with mp.workdps((prec * 30103) // 100000 + 20):
        v = +mp.mpf(r["value"])
    return v, {k: r[k] for k in ("peak_terms", "peak_width", "final_width", "steps")} | {"seconds": r["secs"]}


def sweep_traces_checked(programs, q, prec=256, **kw):
    """Run at prec and 2*prec. Returns {name: (value at 2*prec, agreeing decimal digits)}."""
    lo = sweep_traces(programs, q, prec, **kw)
    hi = sweep_traces(programs, q, 2 * prec, **kw)
    out = {}
    with mp.workdps((2 * prec * 30103) // 100000 + 20):
        for n in programs:
            a, b = lo[n], hi[n]
            d = mp.inf if a == b else -mp.log10(abs(a - b) / abs(b))
            out[n] = (b, d)
    return out
