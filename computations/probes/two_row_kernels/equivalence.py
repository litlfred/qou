#!/usr/bin/env python3
"""Equivalence run for the two-row cap on the trace kernels (2026-12-08).

Executes `PREREGISTRATION.md` in this directory, as committed before any code
change or run:

* for each atom, compute every chi^lambda of the bound word (include_inter=True)
  and the free word (include_inter=False) through
  `chi_general_word.chi_all_lambda_any` at dps=50, once with the default
  (`max_rows=None`, every lambda |- n) and once with `max_rows=2`;
* compare every <=2-row chi^lambda between the two arms;
* form tr_M = sum_lambda y_lambda chi^lambda from both arms with the
  convention-D weights `wedderburn_jones_markov.y_lambda_at` and compare;
* check the production entry point `tr_m_atom_zn` (default, and `max_rows=2`)
  against the uncapped arm;
* record wall time per arm.

PASS: |difference| <= 1e-48 relative on every value. FAIL: anything larger.
A zero reference value is compared absolutely against the same 1e-48.

All values are mpmath; the only floats are wall-clock durations, which are
timings, not results. Atoms default to the preregistered six; extra atoms can
be named on the command line (e.g. `9Be 10B`).

    python3 -u computations/probes/two_row_kernels/equivalence.py [extra atoms] \
        2>&1 | tee computations/probes/two_row_kernels/equivalence.out.txt

`--monotone` runs a supplementary check (appended to the same file) of the two
monotone kernels on the grouped word, which the production path does not use.
"""
from __future__ import annotations

import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
sys.path.insert(0, str(COMP))
sys.path.insert(0, str(COMP / "substrate"))

import _path_bridge  # noqa: E402, F401

import mpmath as mp  # noqa: E402

# Module-scope imports: `chi_general_word` sets the global dps at import, so it
# must not be imported lazily inside a precision context (see the auditor's
# import-reassigns-dps trap).
from chi_general_word import chi_all_lambda_any  # noqa: E402
from mass_at_3A_proper import atom_braid_word_3A  # noqa: E402
from q_parameter import Q_MP as Q0  # noqa: E402
from tr_m_atom_via_transfer import tr_m_atom_zn  # noqa: E402
from wedderburn_jones_markov import y_lambda_at  # noqa: E402

DPS = 50
TOL = mp.mpf("1e-48")
ATOMS = {"D": (1, 1), "T": (1, 2), "3He": (2, 1), "4He": (2, 2),
         "6Li": (3, 3), "7Li": (3, 4), "9Be": (4, 5), "10B": (5, 5),
         "11B": (5, 6), "12C": (6, 6)}
PREREG = ["D", "T", "3He", "4He", "6Li", "7Li"]


def rel(a, b):
    """|a - b| / |b|, or |a - b| when b == 0 (stated, not hidden)."""
    d = abs(a - b)
    return d / abs(b) if b != 0 else d


def max_rel_chi(capped, full):
    """Max relative difference over every <=2-row lambda, plus key-set checks."""
    two = {lam for lam in full if len(lam) <= 2}
    missing = sorted(two - set(capped))
    extra = sorted(lam for lam in capped if len(lam) > 2)
    worst = mp.mpf(0)
    n_bitwise = 0
    for lam in two:
        if lam not in capped:
            continue
        r = rel(capped[lam], full[lam])
        if r > worst:
            worst = r
        if capped[lam] == full[lam]:
            n_bitwise += 1
    return worst, len(two), n_bitwise, missing, extra


def trM(chi, y):
    return mp.fsum(y[lam] * chi.get(lam, mp.mpf(0)) for lam in y)


def run_atom(name):
    Z, N = ATOMS[name]
    n = 3 * (Z + N)
    y = {tuple(k): mp.mpf(str(v)) for k, v in y_lambda_at(n, Q0).items()}
    y3 = [lam for lam, v in y.items() if len(lam) > 2 and v != 0]
    words = {
        "atom": atom_braid_word_3A(Z, N, include_inter=True),
        "free": atom_braid_word_3A(Z, N, include_inter=False),
    }
    res = {"name": name, "n": n, "n_partitions": len(y),
           "nonzero_y_3row": len(y3), "ok": True}
    t_full = t_cap = 0.0
    chi = {}
    for key, w in words.items():
        t0 = time.perf_counter()
        full = chi_all_lambda_any(w, n, dps=DPS)
        t1 = time.perf_counter()
        cap = chi_all_lambda_any(w, n, dps=DPS, max_rows=2)
        t2 = time.perf_counter()
        t_full += t1 - t0
        t_cap += t2 - t1
        worst, n_two, n_bit, missing, extra = max_rel_chi(cap, full)
        tr_full, tr_cap = trM(full, y), trM(cap, y)
        tr_rel = rel(tr_cap, tr_full)
        res[key] = {"chi_max_rel": worst, "n_two_row": n_two, "n_bitwise": n_bit,
                    "missing": missing, "extra": extra, "n_states_full": len(full),
                    "tr_full": tr_full, "tr_cap": tr_cap, "tr_rel": tr_rel}
        if worst > TOL or tr_rel > TOL or missing or extra:
            res["ok"] = False
        chi[key] = full
    res["t_full"], res["t_cap"] = t_full, t_cap

    # Production entry point: the default keeps the full chi_atom and caps only
    # the internal free chi; max_rows=2 caps both.
    t0 = time.perf_counter()
    ta, tf, chi_atom, _ = tr_m_atom_zn(Z, N, dps=DPS)
    t1 = time.perf_counter()
    ta2, tf2, chi_atom2, _ = tr_m_atom_zn(Z, N, dps=DPS, max_rows=2)
    t2 = time.perf_counter()
    res["t_entry_default"], res["t_entry_cap"] = t1 - t0, t2 - t1
    full_keys_same = set(chi_atom) == set(chi["atom"])
    chi_atom_worst = max((rel(chi_atom[l], chi["atom"][l]) for l in chi["atom"]),
                         default=mp.mpf(0))
    entry = {
        "default_atom_rel": rel(ta, res["atom"]["tr_full"]),
        "default_free_rel": rel(tf, res["free"]["tr_full"]),
        "default_chi_atom_keys_same": full_keys_same,
        "default_chi_atom_max_rel": chi_atom_worst,
        "cap_atom_rel": rel(ta2, res["atom"]["tr_full"]),
        "cap_free_rel": rel(tf2, res["free"]["tr_full"]),
        "cap_chi_atom_n": len(chi_atom2),
    }
    res["entry"] = entry
    if (not full_keys_same or chi_atom_worst > TOL
            or any(entry[k] > TOL for k in ("default_atom_rel", "default_free_rel",
                                            "cap_atom_rel", "cap_free_rel"))):
        res["ok"] = False
    return res


def s(x, k=3):
    return mp.nstr(x, k) if isinstance(x, mp.mpf) else str(x)


def monotone_check() -> int:
    """Supplementary: the two MONOTONE kernels (not on the production path,
    which takes the window transfer for the Borromean word) on the grouped
    word, capped vs uncapped, every <=2-row chi^lambda."""
    from chi_monotone_transfer import chi_all_lambda
    from reduced_block_kernel import chi_all_lambda_reduced_block
    ok = True
    print("monotone kernels, grouped word (supplementary to the preregistration)")
    for name in PREREG:
        Z, N = ATOMS[name]
        n = 3 * (Z + N)
        for inter in (True, False):
            w = atom_braid_word_3A(Z, N, include_inter=inter, intra_order="grouped")
            for label, fn in (("chi_all_lambda", chi_all_lambda),
                              ("reduced_block", chi_all_lambda_reduced_block)):
                t0 = time.perf_counter()
                full = fn(w, n, dps=DPS)
                t1 = time.perf_counter()
                cap = fn(w, n, dps=DPS, max_rows=2)
                t2 = time.perf_counter()
                worst, n_two, n_bit, missing, extra = max_rel_chi(cap, full)
                good = worst <= TOL and not missing and not extra
                ok &= good
                print(f"  {name:4s} inter={inter!s:5s} {label:15s} <=2-row={n_two:3d} "
                      f"bitwise={n_bit:3d} max rel={s(worst)}  uncapped "
                      f"{t1 - t0:.3f} s capped {t2 - t1:.3f} s  "
                      f"{'PASS' if good else 'FAIL'}")
    print(f"MONOTONE VERDICT: {'PASS' if ok else 'FAIL'}")
    return 0 if ok else 1


def main() -> int:
    if "--monotone" in sys.argv[1:]:
        return monotone_check()
    extra = [a for a in sys.argv[1:] if a in ATOMS and a not in PREREG]
    atoms = PREREG + extra
    print(f"two-row cap equivalence; dps={DPS} requested, ambient mp.dps="
          f"{mp.mp.dps}; tolerance {s(TOL)} relative; q0 = {mp.nstr(Q0, 30)}")
    all_ok = True
    rows = []
    for a in atoms:
        r = run_atom(a)
        rows.append(r)
        all_ok &= r["ok"]
        print(f"\n== {a}  n={r['n']}  partitions={r['n_partitions']}  "
              f"nonzero y on >=3 rows: {r['nonzero_y_3row']}")
        for key in ("atom", "free"):
            d = r[key]
            print(f"  {key}: <=2-row lambda={d['n_two_row']}  bitwise-equal="
                  f"{d['n_bitwise']}  max rel chi diff={s(d['chi_max_rel'])}  "
                  f"missing={d['missing']} extra(>2 rows)={d['extra']}")
            print(f"        tr_M full ={mp.nstr(d['tr_full'], 50)}")
            print(f"        tr_M capped={mp.nstr(d['tr_cap'], 50)}  rel={s(d['tr_rel'])}")
        e = r["entry"]
        print(f"  tr_m_atom_zn default: atom rel={s(e['default_atom_rel'])} free rel="
              f"{s(e['default_free_rel'])} chi_atom keys same="
              f"{e['default_chi_atom_keys_same']} chi_atom max rel="
              f"{s(e['default_chi_atom_max_rel'])}")
        print(f"  tr_m_atom_zn max_rows=2: atom rel={s(e['cap_atom_rel'])} free rel="
              f"{s(e['cap_free_rel'])} chi_atom entries={e['cap_chi_atom_n']}")
        print(f"  wall (atom+free words): uncapped {r['t_full']:.3f} s, capped "
              f"{r['t_cap']:.3f} s; entry point default {r['t_entry_default']:.3f} s, "
              f"max_rows=2 {r['t_entry_cap']:.3f} s;  {'PASS' if r['ok'] else 'FAIL'}",
              flush=True)

    print("\n| atom | n | max rel diff (chi <=2-row, tr_M, entry point) | "
          "uncapped s | capped s | entry default s | entry max_rows=2 s |")
    print("|---|---|---|---|---|---|---|")
    for r in rows:
        e = r["entry"]
        worst = max(r["atom"]["chi_max_rel"], r["free"]["chi_max_rel"],
                    r["atom"]["tr_rel"], r["free"]["tr_rel"],
                    e["default_atom_rel"], e["default_free_rel"],
                    e["default_chi_atom_max_rel"], e["cap_atom_rel"],
                    e["cap_free_rel"])
        print(f"| {r['name']} | {r['n']} | {s(worst)} | {r['t_full']:.3f} | "
              f"{r['t_cap']:.3f} | {r['t_entry_default']:.3f} | "
              f"{r['t_entry_cap']:.3f} |")
    print(f"\nVERDICT: {'PASS' if all_ok else 'FAIL'} (preregistered tolerance "
          f"{s(TOL)} relative)")
    return 0 if all_ok else 1


if __name__ == "__main__":
    sys.exit(main())
