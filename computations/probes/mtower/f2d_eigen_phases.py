"""F2d: eigenvalue phases of the gamma-gamma bond words on the Hecke irreps at q0.

Owner 2026-11-30: "look at eigenvalues of knot operators" (relayed by the lead; F3c tests whether
the phases are Kenyon isoradial angles).  For every one of the 408 Phase A bond words K (product
of V(s) = s_s s_{s+1}^-1 on six strands) and every irrep lambda |- 6 of H_6(q0), the eigenvalues
of rho_lambda(K) and their phases arg/pi.  Descriptive only: no selection, no adoption.

Representation: Hoefsmit / Young seminormal form for sigma^2 = h sigma + 1 (eigenvalues q, -1/q),
built in mpmath at COMPUTE_DPS (not the float64 seminormal cache).  On the pair (T, s_i T) with
axial distance d = c(i+1) - c(i): diagonal q^d/[d], -q^-d/[d]; off-diagonal 1 and
[d+1][d-1]/[d]^2; same row (d = 1) -> q, same column (d = -1) -> -1/q.  Checked against
HoefsmitRep.lean's S0, S1 for (2,1), the Hecke relation and the braid relations.
Eigenvalues are numeric (mpmath eig, 70 digits); closed algebraic forms are not attempted
(blocks up to 16 x 16).

Run from the repository root:
    python3 computations/probes/mtower/f2d_eigen_phases.py
"""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import json
import sys
from itertools import permutations  # noqa: F401
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent.parent)); sys.path.insert(0, str(HERE.parent.parent / "substrate"))
from _precision import COMPUTE_DPS, set_compute_dps  # noqa: E402
set_compute_dps(COMPUTE_DPS)
import mpmath as mp  # noqa: E402
from _li_2_q_util import load_q_50dps  # noqa: E402

try:
    import flint as _flint  # noqa: E402
except ImportError:
    _flint = None

q, qi, _ = load_q_50dps()
h = q - qi
N = 6
WIT = HERE.parent / "gg_deuteron_bond" / "gg-deuteron-all-bonds.witness.json"


def qn(d):
    return (q ** d - q ** (-d)) / h


def partitions(n, mx=None):
    mx = n if mx is None else mx
    if n == 0:
        yield ()
        return
    for k in range(min(n, mx), 0, -1):
        for p in partitions(n - k, k):
            yield (k,) + p


def syt(shape):
    n = sum(shape)
    out = []

    def rec(t, filled):
        if len(t) == n:
            out.append(tuple(t))
            return
        for r in range(len(shape)):
            c = filled[r]
            if c < shape[r] and (r == 0 or filled[r - 1] > c):
                filled[r] += 1
                rec(t + [(r, c)], filled)
                filled[r] -= 1
    rec([], [0] * len(shape))
    return out           # tableau = tuple of cells, entry k at cells[k]


def rep(shape, n=None):
    n = N if n is None else n
    T = syt(shape)
    idx = {t: i for i, t in enumerate(T)}
    d = len(T)
    mats = []
    for i in range(n - 1):
        Mx = mp.zeros(d, d)
        for t in T:
            a = idx[t]
            (r1, c1), (r2, c2) = t[i], t[i + 1]
            ax = (c2 - r2) - (c1 - r1)
            if ax == 1 and r1 == r2:
                Mx[a, a] = q
            elif ax == -1 and c1 == c2:
                Mx[a, a] = -qi
            else:
                s = list(t); s[i], s[i + 1] = s[i + 1], s[i]
                b = idx[tuple(s)]
                Mx[a, a] = q ** ax / qn(ax)
                Mx[a, b] = 1 if ax > 0 else qn(ax + 1) * qn(ax - 1) / qn(ax) ** 2
        mats.append(Mx)
    return mats


FALLBACK = [0]
UNRESOLVED = [0]


def charpoly(M):
    """Faddeev-LeVerrier: coefficients of det(xI - M), leading first."""
    n = M.rows
    I = mp.eye(n)
    c = [mp.mpf(1)]
    Mk = mp.zeros(n, n)
    for k in range(1, n + 1):
        Mk = M * (Mk + c[-1] * I)
        c.append(-sum(Mk[i, i] for i in range(n)) / k)
    return c


def _flint_eigvals_certified(Mf, dps: int):
    """Compute eigenvalues of a flint.arb_mat via high-prec acb_mat.eig(algorithm='approx')
    and certify against exact Mf.charpoly() to < 10^-(dps - 10)."""
    d = Mf.nrows()
    if d == 1:
        return [mp.mpf(Mf[0, 0].mid().str(dps + 10, radius=False))]
    evs = _flint.acb_mat(Mf).eig(algorithm="approx")
    if len(evs) != d:
        return None
    # Certify: monic prod(x - e_i) must match exact Mf.charpoly()
    cp = _flint.acb_poly(Mf.charpoly())
    prod_p = _flint.acb_poly([_flint.acb(1)])
    for e_val in evs:
        prod_p = prod_p * _flint.acb_poly([-e_val, _flint.acb(1)])
    diff_p = prod_p - cp
    cp_scale = max((abs(cp[k]).mid() for k in range(d + 1)), default=_flint.arb(1))
    if cp_scale == 0:
        cp_scale = _flint.arb(1)
    tol_scaled = (_flint.arb(10) ** (-(dps - 12))) * cp_scale
    for k in range(d + 1):
        dk = abs(diff_p[k])
        if not ((dk.mid() + dk.rad()) < tol_scaled):
            return None
    out = []
    im_tol = mp.mpf(10) ** (-(dps - 10))
    for e_val in evs:
        re = mp.mpf(e_val.real.mid().str(dps + 10, radius=False))
        im = mp.mpf(e_val.imag.mid().str(dps + 10, radius=False))
        out.append(mp.mpc(re, mp.mpf(0) if abs(im) < im_tol else im))
    return out


def eigvals(M):
    if M.rows == 1:
        return [M[0, 0]]
    try:
        return list(mp.eig(M, left=False, right=False))
    except Exception:
        pass
    FALLBACK[0] += 1
    n = M.rows
    for seed in range(1, 6):          # fixed rational similarity P M P^-1 (eigenvalues unchanged)
        P = mp.matrix(n, n)
        for i in range(n):
            for j in range(n):
                P[i, j] = mp.mpf(1) if i == j else mp.mpf(((i + 2) * (j + 3) * seed) % 7 - 3) / 11
        try:
            with mp.workdps(2 * mp.mp.dps):
                return list(mp.eig(P * M * mp.inverse(P), left=False, right=False))
        except Exception:
            continue
    UNRESOLVED[0] += 1
    return []


def check(mats):
    d = mats[0].rows
    I = mp.eye(d)
    dev = mp.mpf(0)
    for i, S in enumerate(mats):
        dev = max(dev, mp.mnorm(S * S - h * S - I, 1))
        if i + 1 < len(mats):
            T2 = mats[i + 1]
            dev = max(dev, mp.mnorm(S * T2 * S - T2 * S * T2, 1))
        for j in range(i + 2, len(mats)):
            dev = max(dev, mp.mnorm(S * mats[j] - mats[j] * S, 1))
    return dev


def _canon_cyclic(idx: list[int]) -> tuple[int, ...]:
    t = tuple(idx)
    n = len(t)
    return min(t[r:] + t[:r] for r in range(n)) if n else t


def main():
    with mp.workdps(max(COMPUTE_DPS, mp.mp.dps)):
        _run_main()


def _run_main():
    shapes = list(partitions(N))
    reps = {s: rep(s) for s in shapes}
    print(f"q0 = {mp.nstr(q, 25)}; irreps of H_6: {[(s, reps[s][0].rows) for s in shapes]}")
    print(f"  max relation deviation (Hecke, braid, far commutation) over all irreps: "
          f"{mp.nstr(max(check(m) for m in reps.values()), 3)}")
    # Hoefsmit check on (2,1) of H_3 against HoefsmitRep.lean
    m21 = rep((2, 1), 3)
    S1L = mp.matrix([[-1 / (q ** 3 + q), 1], [(q ** 4 + q ** 2 + 1) / (q ** 2 + 1) ** 2, q ** 3 / (q ** 2 + 1)]])
    print(f"  (2,1) check vs HoefsmitRep.lean: |S0 - diag(q,-1/q)| = "
          f"{mp.nstr(mp.mnorm(m21[0] - mp.diag([q, -qi]), 1), 3)}, |S1 - S1_lean| = "
          f"{mp.nstr(mp.mnorm(m21[1] - S1L, 1), 3)}")

    wit = json.load(open(WIT))["data"]["results"]["V^3"]["passing"]
    inv = {}
    vmat = {}
    for s, ms in reps.items():
        inv[s] = [S - h * mp.eye(S.rows) for S in ms]       # sigma^-1 = sigma - h
        vmat[s] = [ms[v] * inv[s][v + 1] for v in range(N - 2)]
    dps = max(COMPUTE_DPS, mp.mp.dps)
    guard_dps = dps + 40
    flint_vmat = None
    if _flint is not None:
        old_dps = _flint.ctx.dps
        try:
            _flint.ctx.dps = guard_dps
            flint_vmat = {
                s: [
                    _flint.arb_mat([
                        [_flint.arb(mp.nstr(V[i, j], guard_dps)) for j in range(V.cols)]
                        for i in range(V.rows)
                    ])
                    for V in vs
                ]
                for s, vs in vmat.items()
            }
        finally:
            _flint.ctx.dps = old_dps
    print(f"\n== eigenvalue phases arg/pi of rho_lambda(K), K = bond word, all lambda |- 6 ==")
    print("  word            | #distinct phases | phases arg/pi (distinct, 10 digits; 0 and 1 = real)")
    allrows = []
    ev_cache: dict[tuple, list] = {}
    for p in sorted(wit, key=lambda p: (p["length"], p["word"])):
        ws = p["word"]
        idx = [int(ws[i + 1]) for i in range(0, len(ws), 2)]
        ckey = _canon_cyclic(idx)
        phases = set()
        detail = {}
        for s, ms in reps.items():
            cache_k = (s, ckey)
            ev = ev_cache.get(cache_k)
            if ev is None:
                if flint_vmat is not None:
                    old_dps = _flint.ctx.dps
                    try:
                        _flint.ctx.dps = guard_dps
                        d = ms[0].rows
                        Mf = _flint.arb_mat([[1 if i == j else 0 for j in range(d)] for i in range(d)])
                        for v in idx:
                            Mf = Mf * flint_vmat[s][v]
                        ev = _flint_eigvals_certified(Mf, dps)
                    except Exception:
                        ev = None
                    finally:
                        _flint.ctx.dps = old_dps
                if ev is None:
                    M = mp.eye(ms[0].rows)
                    for v in idx:
                        M = M * vmat[s][v]
                    ev = eigvals(M)
                ev_cache[cache_k] = ev
            ph = sorted(mp.nstr(mp.arg(x) / mp.pi, 10) for x in ev)
            detail[str(s)] = [(mp.nstr(abs(x), 12), mp.nstr(mp.arg(x) / mp.pi, 12)) for x in ev]
            phases.update(mp.nstr(abs(mp.arg(x) / mp.pi), 10) for x in ev)
        allrows.append((ws, detail))
        print(f"  {ws:<15} | {len(phases):>16} | {sorted(phases, key=lambda t: mp.mpf(t))}")
    print("\n== detail for the ruled bond V2V2V2 and the other pure-junction words ==")
    for ws, detail in allrows:
        if all(c in "V12" for c in ws) and set(ws[1::2]) <= {"1", "2"}:
            print(f"  {ws}:")
            for s, evs in detail.items():
                print(f"    {s:<18} (|eig|, arg/pi): {evs}")
    phi = mp.acos(-(1 + h ** 2) / 2)
    psi = 3 * phi - 2 * mp.pi
    print("\n== closed form for the ruled bond V(s)^3 ==")
    print("  On the (2,1) block of the bond's three strands V = s_s s_{s+1}^-1 has det 1 and trace")
    print("  chi21(s0 s1) - h chi21(s) = -1 - h^2, so eigenvalues e^{+-i phi}, cos phi = -(1 + h^2)/2;")
    print("  on (3) and (1^3) V = 1.  Hence V^3 has eigenvalues 1, e^{+-i psi}, psi = 3 phi - 2 pi,")
    print(f"  psi/pi = {mp.nstr(psi / mp.pi, 25)}  (h = 0 gives phi = 2 pi/3, V^3 = 1: V(s)^3 = 1 + O(h^2)).")
    vd = dict(allrows)["V2V2V2"]
    got = max(mp.mpf(a[1]) for evs in vd.values() for a in evs)
    print(f"  measured max phase over all irreps of H_6 (12 digits printed): {mp.nstr(got, 12)};"
          f"  |measured - closed| = {mp.nstr(abs(got - psi / mp.pi), 3)} (limited by the 12 printed digits)")
    print(f"\nblocks solved by the characteristic-polynomial fallback (QR did not converge): {FALLBACK[0]};"
          f" (similarity-conjugated QR at 2x digits); still unresolved (omitted, not guessed): {UNRESOLVED[0]}")
    print("Descriptive only.  Kenyon isoradial comparison is F3c's.")


if __name__ == "__main__":
    main()
