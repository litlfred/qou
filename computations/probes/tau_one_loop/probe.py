"""PREREG.md: Dimofte-Garoufalidis 1-loop invariant of the mu and tau connector bundles, then the rule."""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import sys as _sys
from pathlib import Path as _Path
_sys.path.insert(0, str(_Path(__file__).resolve().parents[2] / "substrate"))
from _precision import set_compute_dps  # noqa: E402
import warnings; warnings.filterwarnings("ignore")
import snappy, mpmath as mp, sympy as sp
from sympy.matrices.normalforms import smith_normal_decomp
set_compute_dps()
INPUTS = {"q0": "1.109978582751380", "m_mu_over_m_e": "206.7682827", "m_tau_over_m_e": "3477.23", "sig_tau_over_m_e": "0.176"}


def int_solve(M, v):
    """Integer solution x of M x = v (M: n x m sympy Matrix)."""
    S, U, V = smith_normal_decomp(M)  # S = U M V
    w = U * v
    y = sp.zeros(M.shape[1], 1)
    for i in range(min(S.shape)):
        d = S[i, i]
        if d == 0:
            assert w[i] == 0
            continue
        assert w[i] % d == 0, "no integer solution"
        y[i] = w[i] // d
    for i in range(min(S.shape), S.shape[0]):
        assert w[i] == 0
    return V * y


def one_loop(M, row="meridian"):
    N = M.num_tetrahedra()
    G = M.gluing_equations()  # rows: N edges, then meridian, longitude; cols (a_j, b_j, c_j)
    rows = [list(G[i]) for i in range(N - 1)] + [list(G[N] if row == "meridian" else G[N + 1])]
    A = sp.zeros(N, N); B = sp.zeros(N, N); nu = sp.zeros(N, 1)
    for r, g in enumerate(rows):
        bsum = 0
        for j in range(N):
            a, b, c = g[3 * j], g[3 * j + 1], g[3 * j + 2]
            A[r, j] = a - b; B[r, j] = c - b; bsum += b
        nu[r] = (2 if r < N - 1 else 0) - bsum
    x = int_solve(A.row_join(B), nu)
    f = [int(x[j]) for j in range(N)]; f2 = [int(x[N + j]) for j in range(N)]
    z = [mp.mpc(mp.mpf(str(s.real())), mp.mpf(str(s.imag()))) for s in M.tetrahedra_shapes("rect")]
    z2 = [1 - 1 / zi for zi in z]
    Mat = mp.matrix(N, N)
    for i in range(N):
        for j in range(N):
            Mat[i, j] = int(A[i, j]) * z2[j] + int(B[i, j]) / z[j]
    mono = mp.mpf(1)
    for j in range(N):
        mono *= z[j] ** f2[j] * z2[j] ** (-f[j])
    return mp.det(Mat) * mono / 2


out = []
vals = {}
for name, word in (("mu RL", "LR"), ("tau R3L", "LLLR")):
    M = snappy.ManifoldHP("b++" + word)
    t0 = one_loop(M)
    R = M.copy(); R._two_to_three(0, 0)  # one 2-3 move: N -> N+1
    t1 = one_loop(R)
    tl = one_loop(M, "longitude")
    ok = abs(abs(t0) - abs(t1)) < mp.mpf("1e-20")
    out.append(f"{name}: N={M.num_tetrahedra()} tau={mp.nstr(t0, 15)} |tau|={mp.nstr(abs(t0), 18)}; after a 2-3 move N={R.num_tetrahedra()} |tau|={mp.nstr(abs(t1), 18)} invariant={ok}; longitude row |tau|={mp.nstr(abs(tl), 15)}")
    vals[name] = (abs(t0), mp.mpf(str(M.volume())), ok)
assert all(v[2] for v in vals.values()), "1-loop invariant failed the triangulation check; no comparison run"
meas = mp.mpf(INPUTS["m_tau_over_m_e"]) / mp.mpf(INPUTS["m_mu_over_m_e"])
sig = mp.mpf(INPUTS["sig_tau_over_m_e"]) / mp.mpf(INPUTS["m_mu_over_m_e"])
q0 = mp.mpf(INPUTS["q0"]); hb = 1 - 1 / q0
(tm, vm, _), (tt, vt, _) = vals["mu RL"], vals["tau R3L"]
out.append(f"|tau_tau/tau_mu| = {mp.nstr(tt/tm, 15)}; measured tau/mu = {mp.nstr(meas, 8)} +- {mp.nstr(sig, 2)}")
for e in (mp.mpf(-1) / 2, mp.mpf(0), mp.mpf(1) / 2):
    v = (vt / vm) / hb * (tt / tm) ** e
    err = v / meas - 1
    out.append(f"T({mp.nstr(e,2)}): {mp.nstr(v, 10)} err {mp.nstr(err*100, 5)} % ({mp.nstr(err*1e6, 6)} ppm, {mp.nstr((v-meas)/sig, 4)} sigma) {'PASS' if abs(err) < 0.01 else 'fail'}")
open("probe.out.txt", "w").write("\n".join(out) + "\n"); print("\n".join(out))
