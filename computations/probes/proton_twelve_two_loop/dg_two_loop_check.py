"""Exact check of the DG 2-loop formula on 4_1 (m004): Im S_2 is the same for every shape labelling and
flattening; Re S_2 moves only by multiples of 1/24 (the ambiguity of DG section 1.7). Exact in Q(sqrt -3)."""
import sys, itertools, warnings; warnings.filterwarnings("ignore")
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import snappy, sympy as sp
from proton_twelve_regular_exact import two_loop, im_part
M = snappy.Manifold(sys.argv[1] if len(sys.argv) > 1 else "m004")
vals = set()
for perm in itertools.product(range(3), repeat=M.num_tetrahedra()):
    s = two_loop(M, list(perm))
    if s is not None:
        vals.add(sp.nsimplify(s))
ims = {im_part(s) for s in vals}; res = sorted({sp.re(s) for s in vals})
print("Im S_2 values:", ims)
print("Re S_2 values:", res)
print("Re differences in (1/24)Z:", all((24 * (a - res[0])).is_integer for a in res))
