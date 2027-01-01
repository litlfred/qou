"""F10p: search bivariate recursions of C_{n,m} over rectangular shift sets {0..I} x {0..J} and degree D.
Usage: python3 f10p_bisearch.py OMEGA.json WORD [CAP]   (CAP = max unknowns, default 1600)"""
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from f10p_biguess import try_shape  # noqa: E402
from f10p_binewton import binewton  # noqa: E402

if __name__ == "__main__":
    T = json.loads(Path(sys.argv[1]).read_text())
    nm = sys.argv[2]
    cap = int(sys.argv[3]) if len(sys.argv) > 3 else 1600
    P, A = T["P"], T["A"]
    C, bmax, nmax = binewton(T, nm)
    # extend by zeros in n (true zeros: omega_n(b) = 0 for n > W b / 2) so that try_shape's square range is defined
    for n in range(nmax + 1, bmax + 3):
        for m in range(bmax + 1):
            C[(n, m)] = 0
    for n in range(nmax + 1):
        for m in range(bmax + 1):
            C.setdefault((n, m), 0)
    print(f"word {nm}, A = {A}, m <= {bmax}; rows use n <= {bmax}", flush=True)
    for I, J in ((2, 2), (3, 2), (2, 3), (4, 2), (3, 3), (2, 4), (4, 3), (4, 4)):
        S = [(i, j) for i in range(I + 1) for j in range(J + 1)]
        for D in range(0, 20):
            if len(S) * (D + 1) ** 2 > cap:
                print(f"box {I}x{J}: none up to D = {D - 1}", flush=True)
                break
            nul, nr, ncol, v = try_shape(C, bmax, A, P, S, D)
            if nul:
                nz = sorted({S[t // (D + 1) ** 2] for t, x in enumerate(v) if int(x) % P})
                print(f"box {I}x{J}, D = {D}: rows {nr}, unknowns {ncol}, nullity {nul}, spare {nr - ncol}; "
                      f"shifts used {nz}; monomials {sum(1 for x in v if int(x) % P)}", flush=True)
                break
