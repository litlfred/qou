"""M1 rank-4 cell, T5/T6 (PREREGISTRATION_FOUR_STRAND.md): Moebius cell of O(n) = ln tau(z(n)) over four spin-1/2 nucleon
lines, TL Markov trace with loop [2]. Exact formulas evaluated at q0 (proton pin) and q = 1.
Run from computations/: python3 -I probes/m1_rank4_cell/probe_four_strand.py"""
import os, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "mtower"))
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))
import mtower_colour_fidelity as MC  # noqa: E402
from mpmath import mp, mpf, log, nstr  # noqa: E402
mp.dps = 50
q0 = mpf(MC.load_q_50dps()[0])


def qi(n, q):
    return mpf(n) if q == 1 else (q ** n - q ** (-n)) / (q - 1 / q)


def cell(O):
    return O[4] - 4 * O[3] + 6 * O[2] - 4 * O[1] + O[0]


E0 = mpf("2.953") / log(qi(2, q0))
for name, q in (("q=1", mpf(1)), ("q0", q0)):
    d = qi(2, q)
    mult_min = {0: 1, 1: 1, 2: 1, 3: 2, 4: 2}
    dim_min = {0: 1, 1: 2, 2: 1, 3: 2, 4: 1}  # [2J+1] index for lowest spin
    O5 = [log(mult_min[n] * qi(dim_min[n], q) / d ** n) for n in range(5)]
    O6 = [log(qi(n + 1, q) / d ** n) for n in range(5)]
    c5, c6 = cell(O5), cell(O6)
    print(f"{name}: T5 ground channel cell = {nstr(c5, 12)} (exact -3ln2-8ln[2] = {nstr(-3*log(2)-8*log(d), 12)})"
          f"  -> {nstr(E0*c5, 8)} MeV")
    print(f"{name}: T6 Jones-Wenzl channel cell = {nstr(c6, 12)}  -> {nstr(E0*c6, 8)} MeV")
