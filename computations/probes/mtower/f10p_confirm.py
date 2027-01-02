"""F10p confirmation (register, amendment 2): word a, A = 7, b <= 80. Fixed in advance: shifts S7, degree 7,
and the 218-monomial support found at A = 3 (recomputed here from the A = 3 table, b <= 60)."""
import json
import sys
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from f10n_guess import nullspace_modp  # noqa: E402
from f10p_biguess import try_shape  # noqa: E402
from f10p_binewton import binewton  # noqa: E402

S7 = [(0, 0), (0, 1), (0, 2), (1, 0), (1, 1), (1, 2), (2, 2)]
D = 7
T3 = json.loads((HERE / "f10p_omega_A3_P1073741789.json").read_text())
C3, b3, _ = binewton(T3, "a")
nul, nr, nc, v = try_shape(C3, b3, T3["A"], T3["P"], S7, D)
supp = [i for i, x in enumerate(v) if int(x) % T3["P"]]
print(f"A = 3, b <= {b3}: nullity {nul}, support {len(supp)} monomials")
T7 = json.loads((HERE / "f10p_omega_A7_P1073741789.json").read_text())
P, A = T7["P"], T7["A"]
C7, b7, _ = binewton(T7, "a")
nul7, nr7, nc7, v7 = try_shape(C7, b7, A, P, S7, D)
supp7 = [i for i, x in enumerate(v7 if v7 is not None else []) if int(x) % P]
print(f"A = {A}, b <= {b7}, full degree-7 system on S7: rows {nr7}, unknowns {nc7}, nullity {nul7}, spare {nr7 - nc7}")
print(f"support at A = {A} equals the A = 3 support: {supp7 == supp}")
# restricted system: only the 218 fixed monomials
zp = [pow(A, 4 * t, P) for t in range(b7 + 1)]
rows = []
for n in range(0, b7 - 1):
    for m in range(0, b7 - 1):
        vals = [C7[(n + i, m + j)] for i, j in S7]
        if not any(vals):
            continue
        row = []
        for idx in supp:
            si, r = divmod(idx, (D + 1) ** 2)
            dn, dm = divmod(r, D + 1)
            row.append(vals[si] * pow(zp[n], dn, P) % P * pow(zp[m], dm, P) % P)
        rows.append(row)
M = np.array(rows, dtype=np.int64)
ns = nullspace_modp(M, P)
print(f"restricted to the fixed support: rows {M.shape[0]}, unknowns {M.shape[1]}, nullity {len(ns)}")
ok = nul7 == 1 and len(ns) == 1 and supp7 == supp
print("CONFIRMATION", "PASSES" if ok else "FAILS")
