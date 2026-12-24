"""Check the fusion engine against the cabled engine (f6b_framed_mass_probe values) at q0, k <= 4."""
import sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent)); sys.path.insert(0, str(HERE))
import f3_presentation_invariance_probe as F  # noqa: E402
import f6b_colored_trace_probe as C  # noqa: E402
import f6b_growth_probe as G  # noqa: E402
from fusion_engine import Fusion  # noqa: E402
mp, X, M = F.mp, F.X, F.M
q = X.q
KM = int(sys.argv[1]) if len(sys.argv) > 1 else 3
EN = G.Engine(q); FU = Fusion(q)
for nm, Z, N in (("p", 1, 0), ("n", 0, 1)):
    terms = C.lift(M.atom_braid_word_3A(Z, N, q=q))
    print(nm, [w for _, w in terms][:1])
    for k in range(1, KM + 1):
        a = (q + 1 / q) ** k
        cab = mp.fsum(c * a ** 3 * EN.W(w, 3, k) for c, w in terms)
        fus = mp.fsum(c * FU.Jfr(w, k) for c, w in terms)
        print(f"  k={k}  cabled {mp.nstr(cab, 20)}  fusion {mp.nstr(fus, 20)}  rel {mp.nstr(abs(fus/cab-1), 3)}")
