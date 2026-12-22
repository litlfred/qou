#!/usr/bin/env python3
"""Reference values for the qou-tower gate (bean qou-9c5t, issue #11112).

Writes the data that `crates/qou-tower/tests/reference_engines.rs` checks the Rust kernels
against. Both references are existing Python engines, used unchanged, at q = 3/2:

  temperley_lieb.txt   exact fractions from hecke_tl.sweep_trace over flint.fmpq, on the
                       programs of hecke_tl.atom_program (A = 2, 3, 4);
  coloured.txt         arb balls from mtower_fusion_engine.qtrace, as exact dyadic
                       midpoint and radius.

Tests and pass rule: PREREGISTRATION.md in this directory. Exact and ball arithmetic only; no
measured value enters. Needs python-flint.
Run: python3 computations/probes/tower_mod_p_gate/tower_mod_p_gate_probe.py [--check]
"""
from __future__ import annotations

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
for p in ("computations", "computations/probes/light_nuclei_a2_a3"):
    sys.path.insert(0, str(ROOT / p))

import flint  # noqa: E402

import hecke_tl as T  # noqa: E402
import mtower_fusion_engine as M  # noqa: E402

DATA = ROOT / "crates" / "qou-tower" / "tests" / "data"
NUCLEI = {"2H": (1, 1), "3H": (1, 2), "3He": (2, 1), "4He": (2, 2)}
# Generators from 1; a minus sign is the inverse.
WORDS = {
    2: ["1", "-1 -1", "1 1 1"],
    3: ["1 -2 1 -2", "1 -2 1 -2 1 -2", "1 1 2 -1 2"],
    4: ["1 2 3", "1 -2 3 -2 1 3", "-3 2 1 1 -2 3"],
}
COLOURS = (1, 2, 3, 4)


def temperley_lieb():
    ring = T.Ring(flint.fmpq(3, 2), flint.fmpq)
    for name, (z, n) in NUCLEI.items():
        a = z + n
        order = "p" * z + "n" * n
        chain = [(j - 1, j) for j in range(1, a)]
        sequential = [(i, j) for j in range(1, a) for i in range(j - 1, -1, -1)]
        cells = [("chain", chain, "over"), ("sequential over", sequential, "over"),
                 ("sequential under", sequential, "under")]
        for route, bonds, variant in cells:
            program = T.atom_program(order, bonds, variant)
            value, _ = T.sweep_trace(program, ring)
            short = {"open": "o", "close": "c", "lclose": "l"}
            tokens = " ".join(short.get(s[0]) or f"{s[0]}{s[1]}" for s in program)
            yield f"{name} {route}|{tokens}|{value.p}/{value.q}"


def coloured():
    M.set_q("1.5")
    one, zero = flint.arb(1), flint.arb(0)
    for n, words in WORDS.items():
        for word in words:
            gens = [int(x) for x in word.split()]
            letters = [(abs(g) - 1, one if g > 0 else zero, zero if g > 0 else one) for g in gens]
            for k in COLOURS:
                ball = M.qtrace(k, n, letters)
                (m, e), (r, f) = ball.mid().man_exp(), ball.rad().man_exp()
                yield f"{k}|{n}|{word}|{m} {e}|{r} {f}"


def main():
    stale = []
    for name, rows in (("temperley_lieb.txt", temperley_lieb()), ("coloured.txt", coloured())):
        text = "\n".join(rows) + "\n"
        path = DATA / name
        if "--check" in sys.argv:
            if not path.exists() or path.read_text() != text:
                stale.append(name)
        else:
            DATA.mkdir(parents=True, exist_ok=True)
            path.write_text(text)
        print(f"{name}: {text.count(chr(10))} rows")
    if stale:
        sys.exit(f"stale: {', '.join(stale)}")


if __name__ == "__main__":
    main()
