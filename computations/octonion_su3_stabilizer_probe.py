#!/usr/bin/env python3
"""su(3) = stabilizer of a unit imaginary octonion in g2 = Der(O) -- exact Q.

Cross-checks the sibling dim Der(O)=14 (main: QOU/MathlibExt/OctonionDerivations)
and computes the NEW result: the derivations fixing a chosen imaginary unit e_i
form an 8-dimensional subalgebra su(3) (colour SU(3) subset G2, Guenaydin-Gursey),
so 14 - 8 = 6 = dim S^6 = dim G2/SU(3). Exact rational linear algebra.

Emits computations/octonion-su3-stabilizer.witness.json.
"""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import time as _time  # noqa: E402 — wall-clock anchor for witness durationMs
_T0 = _time.monotonic()
import json
from sympy import Matrix, Rational, zeros

# Baez octonion structure constants (same octMul as the sibling's Fin 8 -> Q file):
# C[k][i][j] = coeff of e_k in e_i * e_j.
rows = [
 {(0,0):1,(1,1):-1,(2,2):-1,(3,3):-1,(4,4):-1,(5,5):-1,(6,6):-1,(7,7):-1},   #0
 {(0,1):1,(1,0):1,(2,4):1,(3,7):1,(4,2):-1,(5,6):1,(6,5):-1,(7,3):-1},        #1
 {(0,2):1,(1,4):-1,(2,0):1,(3,5):1,(4,1):1,(5,3):-1,(6,7):1,(7,6):-1},        #2
 {(0,3):1,(1,7):-1,(2,5):-1,(3,0):1,(4,6):1,(5,2):1,(6,4):-1,(7,1):1},        #3
 {(0,4):1,(1,2):1,(2,1):-1,(3,6):-1,(4,0):1,(5,7):1,(6,3):1,(7,5):-1},        #4
 {(0,5):1,(1,6):-1,(2,3):1,(3,2):-1,(4,7):-1,(5,0):1,(6,1):1,(7,4):1},        #5
 {(0,6):1,(1,5):1,(2,7):-1,(3,4):1,(4,3):-1,(5,1):-1,(6,0):1,(7,2):1},        #6
 {(0,7):1,(1,3):1,(2,6):1,(3,1):-1,(4,5):1,(5,4):-1,(6,2):-1,(7,0):1},        #7
]
def C(k,i,j): return rows[k].get((i,j),0)

# sanity: e0 is a two-sided unit
for i in range(8):
    assert all(C(k,0,i)==(1 if k==i else 0) for k in range(8)), "e0 not left unit"
    assert all(C(k,i,0)==(1 if k==i else 0) for k in range(8)), "e0 not right unit"

# Leibniz linear system on D (8x8), flat var p = r*8 + c :  512 eqs x 64 vars.
A = zeros(8*8*8, 64)
row = 0
for i in range(8):
  for j in range(8):
    for k in range(8):
      # sum_m C[m][i][j] D[k][m] - sum_a C[k][a][j] D[a][i] - sum_b C[k][i][b] D[b][j]
      for m in range(8): A[row, k*8+m] += C(m,i,j)
      for a in range(8): A[row, a*8+i] -= C(k,a,j)
      for b in range(8): A[row, b*8+j] -= C(k,i,b)
      row += 1
ns = A.nullspace()              # basis of Der(O)  (each a 64-vector, flattened D)
dimDer = len(ns)
# stabilizer of e_t: ev_t(D) = D.e_t = column t of D = (D[k][t])_k = flat idx k*8+t
def stab_dim(t):
    # image matrix M (8 x dimDer): M[k][i] = ns[i][k*8 + t]
    M = Matrix(8, dimDer, lambda k, i: ns[i][k*8 + t])
    r = M.rank()
    # structural: rows 0 (e0 comp) and t (e_t comp) of M should vanish
    e0_zero  = all(M[0, i] == 0 for i in range(dimDer))
    et_zero  = all(M[t, i] == 0 for i in range(dimDer))
    return r, dimDer - r, e0_zero, et_zero

res = {}
for t in [1, 2, 4]:   # a few unit imaginaries; G2 acts transitively on S^6 -> all equal
    r, kerdim, e0z, etz = stab_dim(t)
    res[f"e_{t}"] = {"rank_ev": r, "dim_stabilizer": kerdim,
                     "im_perp_e0": bool(e0z), "im_perp_et": bool(etz)}

verdict = (f"dim Der(O) = {dimDer} (cross-checks sibling dim=14). Stabilizer of a "
           f"unit imaginary octonion in g2=Der(O) has dim 8 = dim su(3) = dim SU(3) "
           f"(colour, Guenaydin-Gursey); rank(ev)=6=dim S^6=dim G2/SU(3). im(ev) lies "
           f"in <e0,e_t>-perp (6-dim) as required (D kills 1, D preserves norm). "
           f"Orbit-independent across e_1,e_2,e_4 (G2 transitivity on S^6). Exact Q.")

witness = {
  "schema": "probe/v0",
  "description": "su(3) stabilizer of a unit imaginary octonion in g2=Der(O): dim 8, so 14-8=6=dim S^6=dim G2/SU(3). Exact rational linear algebra.",
  "computation": "computations/octonion_su3_stabilizer_probe.py",
  "octonion_convention": "Baez (same octMul as QOU/MathlibExt/OctonionDerivations)",
  "dim_Der_O": dimDer,
  "stabilizer_by_unit": res,
  "verdict": verdict,
  "scope": "exact-arithmetic; cross-checks sibling dim Der=14; NEW: su(3) subset g2 realised, S^6=G2/SU(3) dim. Anti-laundering: exact linear algebra, not a fit.",
}
import os as _os, sys as _sys  # noqa: E402
_REPO = _os.path.dirname(_os.path.dirname(_os.path.abspath(__file__)))
_sys.path.insert(0, _os.path.join(_REPO, "tools", "qou-substrate", "python"))
_sys.path.insert(0, _os.path.join(_os.path.dirname(_os.path.abspath(__file__)), "substrate"))
from _precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402 — P30 rollup (bean cmiy)
set_compute_dps(85)
_wb = WitnessBuilder.wrap_legacy(
    "octonion-su3-stabilizer", witness,
    script_path=__file__, engine="python", start_time=_T0,
)
_wb.add_assertion(
    "dim_Der_O_equals_14_g2",
    computed=dimDer,
    expected=14,
    tolerance=0,
    source="Exact rational nullspace of 512x64 Leibniz derivation system over Q (dim g_2 = 14)",
)
_wb.add_assertion(
    "stabilizer_of_unit_imaginary_octonions_has_dim_8_su3",
    computed=1 if all(
        res[f"e_{t}"]["dim_stabilizer"] == 8
        and res[f"e_{t}"]["rank_ev"] == 6
        and res[f"e_{t}"]["im_perp_e0"]
        and res[f"e_{t}"]["im_perp_et"]
        for t in (1, 2, 4)
    ) else 0,
    expected=1,
    tolerance=0,
    source="Stab_{G_2}(e_t) = su(3) has dim 8 and evaluation rank 6 = dim S^6 across t in {1, 2, 4}",
)
_payload = _wb.build()
_payload["q0Anchor"] = "independent"
_payload["q0AnchorReason"] = (
    "Exact rational linear algebra over Q on Baez octonion derivations Der(O); "
    "independent of q_0."
)
atomic_write_json(
    _os.path.join(_os.path.dirname(_os.path.abspath(__file__)), "octonion-su3-stabilizer.witness.json"),
    _payload,
)
print("dim Der(O) =", dimDer, "(expect 14)")
for t,v in res.items(): print(f"  stab({t}): rank(ev)={v['rank_ev']} dim su3={v['dim_stabilizer']} im_perp(e0,e_t)={v['im_perp_e0']},{v['im_perp_et']}")
print("\nVERDICT:", verdict)
