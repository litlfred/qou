"""M1 rank-4 cell at quark level (PREREGISTRATION_QUARK12.md): tau( (x)P_(2,1) . z_min(3n) ) on 3n spin-1/2 strands,
by direct SU(2) multiplicity counting. tau(central idempotent of spin J restricted to a subspace with multiplicity m_J)
= m_J [2J+1]/[2]^N (normalised Markov trace, loop [2]). P_(2,1) keeps the spin-1/2 isotypic part of each 3-strand block.
Run from computations/: python3 -I probes/m1_rank4_cell/probe_quark12.py"""
import os, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "mtower"))
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))
import mtower_colour_fidelity as MC  # noqa: E402
from mpmath import mp, mpf, log, nstr  # noqa: E402
mp.dps = 50
q0 = mpf(MC.load_q_50dps()[0])


def qi(n, q):
    return mpf(n) if q == 1 else (q ** n - q ** (-n)) / (q - 1 / q)


def tensor(a, b):  # multiplicity dicts keyed by 2J
    out = {}
    for ja, ma in a.items():
        for jb, mb in b.items():
            for j in range(abs(ja - jb), ja + jb + 1, 2):
                out[j] = out.get(j, 0) + ma * mb
    return out


half = {1: 1}
three = tensor(tensor(half, half), half)          # {1: 2, 3: 1}
nucleon = {1: three[1]}                           # P_(2,1): spin-1/2 isotypic part, multiplicity 2
E0 = mpf("2.953") / log(qi(2, q0))
for name, q in (("q=1", mpf(1)), ("q0", q0)):
    d = qi(2, q)
    O = []
    for n in range(5):
        rep = {0: 1}
        for _ in range(n):
            rep = tensor(rep, nucleon)
        jmin = min(rep)
        O.append(log(rep[jmin] * qi(jmin + 1, q) / d ** (3 * n)))
    c = O[4] - 4 * O[3] + 6 * O[2] - 4 * O[1] + O[0]
    print(f"{name}: 12-strand singlet-closure cell = {nstr(c, 14)}  T5 exact = {nstr(-3*log(2)-8*log(d), 14)}"
          f"  diff = {nstr(c - (-3*log(2)-8*log(d)), 3)}  -> {nstr(E0*c, 8)} MeV")
