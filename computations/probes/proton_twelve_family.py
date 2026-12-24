"""Regular triangulations of M_{V^n} = exterior of closure(V^n) u axis, checked exactly (shared by the proton_twelve probes)."""
import warnings; warnings.filterwarnings("ignore")
from snappy import Link
from proton_twelve_regular_exact import regular_exact
Z6 = complex(0.5, 3 ** 0.5 / 2)    # selector only: candidates are then verified exactly

def regular_MVn(n, tries=800):
    M = Link(braid_closure=[1, -2] * n + [3, 2, 1, 1, 2, 3]).exterior(); M.canonize()
    for _ in range(tries):
        if M.num_tetrahedra() == 4 * n and all(abs(s - Z6) < 1e-6 for s in M.tetrahedra_shapes('rect')) \
           and regular_exact(M):
            return M
        M.randomize()
    raise RuntimeError(f"no exactly regular triangulation found for n={n}")
