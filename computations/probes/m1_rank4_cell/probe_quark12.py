"""M1 rank-4 cell at quark level (PREREGISTRATION_QUARK12.md): tau((x)P_(2,1) . z_min(3n)) on 3n spin-1/2 strands, by
exact SU(2) multiplicity counting (integers); tau(central idempotent of spin J, multiplicity m_J) = m_J [2J+1]/[2]^N.
Evaluated at q0 and q = 1 in ball arithmetic (flint arb), E0 of PR 13472.
Run from repo root: python3 -I computations/probes/m1_rank4_cell/probe_quark12.py"""
import sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "bond_word_cupcap"))
import bond_word_cupcap_probe as B  # noqa: E402
from flint import arb  # noqa: E402


def qi(n, q):
    return arb(n) if q is None else (q ** n - q ** (-n)) / (q - 1 / q)


def tensor(a, b):  # multiplicity dicts keyed by 2J
    out = {}
    for ja, ma in a.items():
        for jb, mb in b.items():
            for j in range(abs(ja - jb), ja + jb + 1, 2):
                out[j] = out.get(j, 0) + ma * mb
    return out


half = {1: 1}
three = tensor(tensor(half, half), half)
nucleon = {1: three[1]}
E0 = B.E0T
for name, q in (("q=1", None), ("q0", B.q)):
    d = qi(2, q)
    O = []
    for n in range(5):
        rep = {0: 1}
        for _ in range(n):
            rep = tensor(rep, nucleon)
        jmin = min(rep)
        O.append((arb(rep[jmin]) * qi(jmin + 1, q) / d ** (3 * n)).log())
    c = O[4] - 4 * O[3] + 6 * O[2] - 4 * O[1] + O[0]
    t5 = -3 * arb(2).log() - 8 * d.log()
    print(f"{name}: 12-strand singlet-closure cell = {c.str(14)}  T5 closed form = {t5.str(14)}  diff = {(c - t5).str(3)}"
          f"  -> {(E0*c).str(8)} MeV")
