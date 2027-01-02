#!/usr/bin/env python3
"""The production pairing table solved at each nucleus's own mass number (diagnostic, not wired).

Runs the production script with its reference mass number replaced. See PREREGISTRATION.md.
Usage: own_mass_pairing_probe.py {own|150} OUT.json
"""
from __future__ import annotations

import json
import multiprocessing as mpc
import os
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
PRODUCER = HERE.parents[1] / "nuclear" / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
START = "    a_ref_ln = mp.mpf(150)\n"
END = "    def get_ln_sph(m_val: int, a_val: int)"
LN_DPS = 30


def once(src: str, old: str, new: str) -> str:
    if src.count(old) != 1:
        raise SystemExit(f"patch target found {src.count(old)} times: {old[:60]!r}")
    return src.replace(old, new)


def patched(mode: str) -> str:
    src = PRODUCER.read_text()
    i, j = src.index(START), src.index(END)
    body = src[i:j]
    body = once(body, START, "    a_ref_ln = mp.mpf(a_ref_int)\n")
    body = once(body, "for m_even in range(4, 192, 2):", "for m_even in (m_only,):")
    body = once(body, "ln_tol = mp.mpf(10) ** (-40)", "ln_tol = mp.mpf(10) ** (-15)")
    # the 1e-65 cut on the lambda_2 denominator stays: at a closed shell the gap sits on its 1e-6 floor and
    # that denominator is tiny but not zero
    # the chemical-potential bisection starts from the same bracket; nothing else is touched
    fn = (
        "    def ln_entry(m_only: int, a_ref_int: int) -> dict:\n"
        "        with mp.workdps(_OWN_DPS):\n"
        + "".join(("        " + ln if ln.strip() else ln) for ln in body.splitlines(True))
        + "            return ln_unit_even_tbl[m_only]\n\n"
        "    ln_steps_max = 0\n"
        "    _ln_memo: dict = {}\n"
        "    def ln_lookup(m_even: int, a_val: int) -> dict:\n"
        "        key = (m_even, _OWN_REF(a_val))\n"
        "        if key not in _ln_memo:\n"
        "            _ln_memo[key] = ln_entry(*key)\n"
        "        return _ln_memo[key]\n\n"
        "    _keys = set()\n"
        "    for _z, _n in needed_zn:\n"
        "        for _m in (_z, _n):\n"
        "            if _m > 2:\n"
        "                _c = min(_m, 190)\n"
        "                for _e in ((_c,) if _c % 2 == 0 else (_c - 1, min(190, _c + 1))):\n"
        "                    if _e >= 4:\n"
        "                        _keys.add((_e, _OWN_REF(_z + _n)))\n"
        "    _ln_memo.update(_OWN_POOL(ln_entry, sorted(_keys)))\n\n"
    )
    src = src[:i] + fn + src[j:]
    src = once(src, "u_d = ln_unit_even_tbl[m_clamped]", "u_d = ln_lookup(m_clamped, a_val)")
    src = once(src, "u_lo = ln_unit_even_tbl[m_clamped - 1]", "u_lo = ln_lookup(m_clamped - 1, a_val)")
    src = once(src, "u_hi = ln_unit_even_tbl[min(190, m_clamped + 1)]",
               "u_hi = ln_lookup(min(190, m_clamped + 1), a_val)")
    src = once(src, "out_path = wb.save()", "_OWN_DONE(arms_out); return 0")
    return src


_FN = None


def _call(key):
    import mpmath as mp
    with mp.workdps(40):
        return key, {k: mp.nstr(mp.mpf(v), 38) for k, v in _FN(*key).items()}


def pool(fn, keys):
    global _FN
    _FN = fn
    t0 = time.time()
    print(f"{len(keys)} table solves", flush=True)
    with mpc.get_context("fork").Pool(os.cpu_count()) as p:
        raw = dict(p.imap_unordered(_call, keys, chunksize=8))
    import mpmath as mp
    out = {k: {f: mp.mpf(v) for f, v in d.items()} for k, d in raw.items()}
    print(f"table solves done in {time.time() - t0:.0f} s", flush=True)
    return out


def main() -> int:
    mode, out = sys.argv[1], Path(sys.argv[2])
    if mode not in ("own", "150"):
        raise SystemExit(__doc__)

    def done(arms):
        def plain(x):
            if isinstance(x, dict):
                return {str(k): plain(v) for k, v in x.items() if not str(k).startswith("_raw")}
            return str(x)[:24]
        out.write_text(json.dumps({"mode": mode, "arms": plain(arms)}, indent=1, sort_keys=True) + "\n")
        print("wrote", out)

    ns = {
        "__name__": "own_mass_pairing_producer",
        "__file__": str(PRODUCER),
        "_OWN_DPS": LN_DPS,
        "_OWN_REF": (lambda a: a) if mode == "own" else (lambda a: 150),
        "_OWN_POOL": pool,
        "_OWN_DONE": done,
    }
    exec(compile(patched(mode), str(PRODUCER), "exec"), ns)
    return ns["main"]()


if __name__ == "__main__":
    raise SystemExit(main())
