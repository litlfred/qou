"""High-precision (SnapPy ManifoldHP, ~212-bit) check of Vol_M = 2 Vol_T for the lepton connectors g = 2..6."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import snappy
from connector_volumes import connector, phi, positive_word
for g in range(2, 7):
    c = connector(g); w = positive_word(phi(c))
    VT = snappy.ManifoldHP("b++" + w).volume()
    VM = snappy.Link(braid_closure=list(c) + [3, 2, 1, 1, 2, 3]).exterior().high_precision().volume()
    print(f"g={g} {w} Vol_T={VT} Vol_M={VM} Vol_M-2Vol_T={VM-2*VT}")
