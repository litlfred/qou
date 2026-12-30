"""Check Vol_M(b) = 2 Vol_T(b) on random 3-braids (not only lepton connectors). Uses connector_volumes.py."""
import random, sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import snappy
from connector_volumes import phi, positive_word, braid_axis_complement
random.seed(20261229)
n = 0
while n < 12:
    b = [random.choice([1, -1, 2, -2]) for _ in range(random.randint(3, 9))]
    m = phi(b); tr = m[0][0] + m[1][1]
    if tr <= 2: continue          # need trace > 2 so the + bundle is Anosov
    w = positive_word(m)
    if not w: continue
    VT = snappy.Manifold("b++" + w).volume(); VM = braid_axis_complement(b).volume()
    print(b, "trace", tr, w, "Vol_T", VT, "Vol_M", VM, "ratio", VM / VT); n += 1
