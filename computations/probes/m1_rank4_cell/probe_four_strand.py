"""M1 rank-4 cell, T5/T6 (PREREGISTRATION_FOUR_STRAND.md): Moebius cell of O(n) = ln tau(z(n)) over four spin-1/2 nucleon
lines, TL Markov trace with loop [2]. The cells are exact closed forms in [n]_q (stated below); they are evaluated at q0
and q = 1 in ball arithmetic (flint arb) with the E0 of PR 13472.
Run from repo root: python3 -I computations/probes/m1_rank4_cell/probe_four_strand.py"""
import sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "bond_word_cupcap"))
import bond_word_cupcap_probe as B  # noqa: E402
from flint import arb  # noqa: E402


def qi(n, q):
    return arb(n) if q is None else (q ** n - q ** (-n)) / (q - 1 / q)


def cell(O):
    return O[4] - 4 * O[3] + 6 * O[2] - 4 * O[1] + O[0]


E0 = B.E0T
mult_min = {0: 1, 1: 1, 2: 1, 3: 2, 4: 2}
dim_min = {0: 1, 1: 2, 2: 1, 3: 2, 4: 1}
for name, q in (("q=1", None), ("q0", B.q)):
    d = qi(2, q)
    O5 = [(arb(mult_min[n]) * qi(dim_min[n], q) / d ** n).log() for n in range(5)]
    O6 = [(qi(n + 1, q) / d ** n).log() for n in range(5)]
    c5, c6 = cell(O5), cell(O6)
    exact5 = -3 * arb(2).log() - 8 * d.log()
    print(f"{name}: T5 ground channel cell = {c5.str(12)} (closed form -3ln2-8ln[2] = {exact5.str(12)}) -> {(E0*c5).str(8)} MeV")
    print(f"{name}: T6 Jones-Wenzl channel cell = {c6.str(12)} (closed form ln([5][3]^6/[4]^4)-4ln[2]) -> {(E0*c6).str(8)} MeV")
