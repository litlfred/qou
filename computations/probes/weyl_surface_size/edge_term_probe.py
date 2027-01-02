"""POST-HOC (added after S2 failed; see audit, deviations): edge (wedge) term of the Weyl expansion from the exposed edges of the cell complex.
Rhombic-dodecahedron cells of the first A FCC sites (site coordinates with nn distance^2 = 2, unit u = b/sqrt2). Each cell has 24 edges, each
edge is shared by 3 cells; an edge met by m cluster cells (m = 1, 2) lies on the boundary with interior wedge angle alpha = m 2 pi / 3.
Wedge term of the counting function, same for Dirichlet and Neumann: N_edge(k) = k L (pi^2 - alpha^2) / (24 pi^2 alpha) (from the 2D corner heat-trace constant (pi^2 - alpha^2)/(24 pi alpha)).
Exact algebra, mpmath only. Usage: python3 edge_term_probe.py   (writes edge-term.witness.json)"""
from qou_substrate.witness import q0_stamped
from qou_substrate.witness import _mpf_strict_json_default
import os, sys, json
H = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(H, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate")]
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
import tetrahedral_3d_simplicial_binding as T
pts = T.build_fcc_shell_ordering(270)
SQ = [(sx, sy, sz) for sx in (1, -1) for sy in (1, -1) for sz in (1, -1)]
def edges_of(p):
    c = tuple(2 * x for x in p); out = []
    for s in SQ:
        cube = (c[0] + s[0], c[1] + s[1], c[2] + s[2])
        for ax in range(3):
            o = list(c); o[ax] += 2 * s[ax]; out.append(tuple(sorted((cube, tuple(o)))))
    return out
def edge_coeff(A):
    cnt = {}
    for p in pts[:A]:
        for e in edges_of(p): cnt[e] = cnt.get(e, 0) + 1
    L = mp.sqrt(3) / (2 * mp.sqrt(2))       # edge length in units of b
    n1 = sum(1 for m in cnt.values() if m == 1); n2 = sum(1 for m in cnt.values() if m == 2); n3 = sum(1 for m in cnt.values() if m == 3)
    def g(m): al = m * 2 * mp.pi / 3; return (mp.pi ** 2 - al ** 2) / al
    Ce = L * (n1 * g(1) + n2 * g(2)) / (24 * mp.pi ** 2)
    return {"n_edges_m1": n1, "n_edges_m2": n2, "n_edges_interior": n3, "C_edge (N_edge = C_edge * k, k in 1/b)": mp.nstr(Ce, 8)}
out = {}
for A in range(2, 271):
    out[A] = edge_coeff(A); Req = (3 * A / (4 * mp.pi * mp.sqrt(2))) ** (mp.mpf(1) / 3)
    out[A]["curvature coefficient R_eq/(3 pi)"] = mp.nstr(Req / (3 * mp.pi), 8)
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(out, "independent", "exact algebra from the complex; never reads q0")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="independent")
json.dump(_payload, open(os.path.join(H, "edge-term.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
