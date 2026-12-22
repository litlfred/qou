"""F14c: binding from removed modes (F15c's third escape). Register: briefs/f14c_removed_modes_register.md;
Lean (first): f14c_removed_modes.lean.

Nucleon network M = T_N (diagonal q + 1/q, off-diagonal -1; F15c). Gluing grounds contact sites: in a nucleus each
nucleon a deletes the sites D_a = {k_ab}. F(X) = Sum_eigenvalues f, f = production (F15c's f). Removal energy of a
site set S in one nucleon: e(S) = F(M) - F(M with S deleted) (>= 0 by L1). Uniform assignment: in 2H each nucleon
clamps site k1; in the A-nucleus each clamps the ordered tuple (k1, .., k_(A-1)) (repeats collapse). So
E(2) = 2 e({k1}), E(A) = A e(set(tuple)). B_str = -E (stretch orientation), B_vac = +E. The contact tuple is a CHOICE:
the whole grid is reported, nothing adopted. mpmath 50 digits, no float64. AME ratios are comparison only.

Run from the repository root:  python3 computations/probes/mtower/f14c_removed_modes_probe.py
"""
import itertools
import mpmath as mp
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[2]))  # computations/
import _path_bridge  # noqa: E402, F401
from q_parameter import Q_MP  # noqa: E402
from codata_constants import (  # noqa: E402
    AME_B_DEUTERON_MEV_VALIDATION,
    AME_B_TRITIUM_MEV_VALIDATION,
    AME_B_HE3_MEV_VALIDATION,
    AME_B_HE4_MEV_VALIDATION,
)

with mp.workdps(max(50, mp.mp.dps)):
    q = +Q_MP  # proton pin, rounded to mp.dps
    h = q - 1 / q
    q2 = q ** 2


    def f(x):
        """Production f (verbatim from F15c's probe): direct sum while x eps_m > 1e-3, then the exact tail series."""
        tot, eps = mp.mpf(0), 1 / q
        while x * eps > mp.mpf("1e-3"):
            tot += mp.log(1 + x * eps)
            eps /= q2
        n, tail = 1, mp.mpf(0)
        while True:
            t = (-1) ** (n + 1) * (x * eps) ** n / n / (1 - q2 ** (-n))
            tail += t
            if abs(t) < mp.mpf(10) ** (-55):
                break
            n += 1
        return h * (tot + tail)


    def ladder(N):
        M = mp.zeros(N, N)
        for i in range(N):
            M[i, i] = q + 1 / q
            if i + 1 < N:
                M[i, i + 1] = M[i + 1, i] = -1
        return M


    def F(M):
        if M.rows == 0:
            return mp.mpf(0)
        ev = mp.eigsy(M, eigvals_only=True)
        assert min(ev[i] for i in range(M.rows)) > 0
        return mp.fsum(f(ev[i]) for i in range(M.rows))


    def delete(M, S):
        keep = [i for i in range(M.rows) if i not in S]
        R = mp.zeros(len(keep), len(keep))
        for a, i in enumerate(keep):
            for b, j in enumerate(keep):
                R[a, b] = M[i, j]
        return R


    def logdet_removal(M, S, eps):
        """One level of the Schur identity: -ln det (Y_SS), Y = (1 + eps M)^-1."""
        Y = mp.inverse(mp.eye(M.rows) + eps * M)
        S = sorted(S)
        Ys = mp.matrix([[Y[i, j] for j in S] for i in S])
        return -mp.log(mp.det(Ys))


    AME = {"2H": AME_B_DEUTERON_MEV_VALIDATION, "3H": AME_B_TRITIUM_MEV_VALIDATION, "4He": AME_B_HE4_MEV_VALIDATION}
    print(f"q0 = {mp.nstr(q, 25)}; AME 3H/2H = {mp.nstr(AME['3H'] / AME['2H'], 6)}, 4He/2H = {mp.nstr(AME['4He'] / AME['2H'], 6)}")

    # Schur-identity check: e(S) = h Sum_m -ln det(Y_m)_SS, levels eps_m = q^-(2m+1) (truncated where eps_m < 1e-60)
    M4 = ladder(4)
    S = {0, 2}
    lev = mp.fsum(logdet_removal(M4, S, q ** -(2 * m + 1)) for m in range(0, 2000) if q ** -(2 * m + 1) > mp.mpf(10) ** -60)
    print(f"Schur check N=4, S={{0,2}}: F(M)-F(M_R) = {mp.nstr(F(M4) - F(delete(M4, S)), 30)};  "
          f"h Sum_m -ln det Y_SS = {mp.nstr(h * lev, 30)}")

    rows = []
    neg_seen = False
    for N in (2, 3, 4, 6):
        M = ladder(N)
        FM = F(M)
        e = {}
        for r in range(0, min(3, N) + 1):
            for Sset in itertools.combinations(range(N), r):
                e[Sset] = FM - F(delete(M, set(Sset)))
                if e[Sset] < 0:
                    neg_seen = True
        # two-site excess (L2) for every pair
        exc = {(i, j): e[(i, j)] - e[(i,)] - e[(j,)] for i, j in itertools.combinations(range(N), 2)}
        print(f"\nN = {N}: e(single) = " + " ".join(f"{mp.nstr(e[(i,)], 8)}" for i in range(N))
              + "; two-clamp excess u (L2, >= 0): " + " ".join(f"{i}{j}:{mp.nstr(v, 6)}" for (i, j), v in exc.items()))
        for tup in itertools.product(range(N), repeat=3):   # partners 1..3; A = 3 uses tup[:2], A = 4 uses tup
            k1 = tup[0]
            E2 = 2 * e[(k1,)]
            E3 = 3 * e[tuple(sorted(set(tup[:2])))]
            E4 = 4 * e[tuple(sorted(set(tup)))]
            u3 = E3 - 3 * E2
            u4 = E4 - 6 * E2 - 4 * u3
            rows.append((N, tup, E2, E3 / E2, E4 / E2, u3, u4))

    print("\ncolumns: N, contact tuple (k1,k2,k3), E(2), E3/E2, E4/E2, u3, u4  [B_vac = +E, B_str = -E]")
    for N, tup, E2, r3, r4, u3, u4 in rows:
        if tup[0] <= tup[1] <= tup[2] or len(set(tup)) == 1:   # print the sorted representatives; the grid stats use all
            print(f"  N={N} k={tup}: E2={mp.nstr(E2, 10)}  E3/E2={mp.nstr(r3, 8)}  E4/E2={mp.nstr(r4, 8)}  "
                  f"u3={mp.nstr(u3, 6)}  u4={mp.nstr(u4, 6)}")

    r3s = [r[3] for r in rows]
    r4s = [r[4] for r in rows]
    print(f"\nGRID ({len(rows)} ordered contact tuples over N in 2,3,4,6):")
    print(f"  E3/E2 in [{mp.nstr(min(r3s), 8)}, {mp.nstr(max(r3s), 8)}]   (AME 3H/2H 3.813)")
    print(f"  E4/E2 in [{mp.nstr(min(r4s), 8)}, {mp.nstr(max(r4s), 8)}]   (AME 4He/2H 12.72)")
    print(f"  any negative removal energy e(S) on the grid: {neg_seen}  (L1 predicts False)")
    print(f"  stretch orientation: max B_str(4He) = max(-E4) = {mp.nstr(max(-r[2] * r[4] for r in rows), 8)}"
          f"  -> removed modes give kappa < 1 for 4He: {'YES' if any(-r[2] * r[4] > 0 for r in rows) else 'NO'}")
    print(f"  vacuum orientation: 4He/2H reaches 12.72 somewhere on the grid: {any(r[4] >= mp.mpf('12.720') for r in rows)}; "
          f"3H/2H reaches 3.813: {any(r[3] >= mp.mpf('3.813') for r in rows)}  (diagnostic; selects nothing)")
