"""The three-particle chain on the photon-pair polytope: exact characters, exact LP, exact threshold.

Owner (2026-11-29): polygon / polytope methods generalising Furey for three particles; then
"also transfer matrix. formalize definitions".  Lean: QOU.Confinement.PhotonPairPolygon.
KG: def:photon-pair-transfer, prop:photon-pair-cubic, rem:photon-pair-polygon.

Method (no float anywhere; python-flint fmpq is exact, mpmath only for printed digits):
  * q0 is the exact rational value of the 50-digit decimal pin Q_50_DIGIT_STR.
  * H_9 blocks with y_lambda > 0 (convention D) are built in Young's seminormal form with
    off-diagonal entries 1 and a a' + 1, so every entry is in Q; the quadratic and braid
    relations are asserted exactly.  Traces equal those of Hoefsmit's orthogonal form.
  * By prop:photon-pair-cubic every state word V0^k0 V1^k1 V2^k2 B0^m0 B1^m1 is a combination of
    the 27 basis words V0^a V1^b V2^c B (a,b,c in {0,1,2}) with coefficients in Z[h^2]; only the
    27 x 9 = 243 basis traces per block are computed.
  * Reading-3 LP (k in 1..6, m in 1..3, 1944 states, collision round 2): exact simplex with
    Bland's rule; the dual is checked feasible on every state and primal - dual = 0 exactly.
  * Mirror-pair threshold (k in 0..6, 3087 states, the collision thread's scan): height
    H = c - mu1 * sum_i chi_alone(k_i) + mu_g * vg, mu1 the exact single-particle LP dual
    (V^k, k = 1..12, cost 2k), vg the total negative group character mass.  The threshold is
    the max over escape paths of the min over interior states of (H(a) - red(i)) / vg(i),
    computed as an exact widest path.
Mathematics only; model units.
"""
from __future__ import annotations

import sys
import time
from itertools import product
from pathlib import Path

_ROOT = Path(__file__).resolve().parents[2]
for _p in ("tools/pyhecke/python", "tools/qou-substrate/python", "computations/substrate",
           "computations/hecke", "computations", "computations/probes"):
    sys.path.insert(0, str(_ROOT / _p))

import mpmath as mp  # noqa: E402
from flint import fmpq, fmpq_mat  # noqa: E402

from hecke_characters import standard_young_tableaux  # noqa: E402
from q_parameter import Q_50_DIGIT_STR  # noqa: E402
from y_lambda_su_n import partitions_of, y_lambda_su_n  # noqa: E402

def dec_to_q(s: str) -> fmpq:
    s = s.strip()
    neg = s.startswith("-")
    a, _, b = s.lstrip("-").partition(".")
    v = fmpq(int(a + b), 10 ** len(b))
    return -v if neg else v


Q = dec_to_q(Q_50_DIGIT_STR)
H = Q - 1 / Q
X = H * H


def show(v: fmpq, n: int = 20) -> str:
    with mp.workdps(max(60, mp.mp.dps)):
        return mp.nstr(mp.mpf(int(v.p)) / mp.mpf(int(v.q)), n)


def seminormal_exact(shape):
    syts, _cells, contents = standard_young_tableaux(shape)
    d, n = len(syts), sum(shape)
    keys = {tuple(sorted(T.items())): i for i, T in enumerate(syts)}
    sig = []
    for k in range(1, n):
        M = fmpq_mat(d, d)
        done = [False] * d
        for i in range(d):
            if done[i]:
                continue
            rho = contents[syts[i][k + 1]] - contents[syts[i][k]]
            a = H / (1 - Q ** (-2 * rho))
            ap = H / (1 - Q ** (2 * rho))
            Ti = dict(syts[i])
            Ti[k], Ti[k + 1] = syts[i][k + 1], syts[i][k]
            j = keys.get(tuple(sorted(Ti.items())))
            if j is None or j == i:
                M[i, i] = a
                done[i] = True
            else:
                M[i, i], M[j, j], M[i, j], M[j, i] = a, ap, 1, a * ap + 1
                done[i] = done[j] = True
        sig.append(M)
    return sig, d


def eye(d):
    M = fmpq_mat(d, d)
    for i in range(d):
        M[i, i] = 1
    return M


def Vw(g):
    return [(g, False), (g + 1, True)]  # sigma_g sigma_{g+1}^{-1}


def bondw(i):
    return Vw(3 * i + 2) + Vw(3 * i + 1)


def coeffs(k):
    A, B, C = fmpq(1), fmpq(0), fmpq(0)
    for _ in range(k):
        A, B, C = C, A + X * C, B - X * C
    return (A, B, C)


def chi21(k):
    A, B, C = coeffs(k)
    return 2 * A + B * (-(1 + X)) + C * ((1 + X) ** 2 - 2)


def _tr_prod(entries_A, mat_B_T) -> fmpq:
    """Exact trace tr(A * B) = sum_{(i,j,a)} a * B[j,i] using pre-extracted entries."""
    tot = fmpq(0)
    for i, j, aij in entries_A:
        bji = mat_B_T[i][j]
        if bji:
            tot += aij * bji
    return tot


def main() -> int:
    with mp.workdps(max(60, mp.mp.dps)):
        return _run_main()


def _run_main() -> int:
    t0 = time.time()
    ylam = {tuple(k): v for k, v in y_lambda_su_n(9, mp.mpf(Q_50_DIGIT_STR), 2).items()}
    blocks = [lam for lam in map(tuple, partitions_of(9)) if ylam[lam] > mp.mpf("1e-40")]
    rep = {lam: seminormal_exact(lam) for lam in blocks}
    hecke_relation_failures = 0
    for lam in blocks:
        s, d = rep[lam]
        for g in range(len(s)):
            hecke_relation_failures += not (s[g] * s[g] == H * s[g] + eye(d))
        for g in range(len(s) - 1):
            hecke_relation_failures += not (s[g] * s[g + 1] * s[g] == s[g + 1] * s[g] * s[g + 1])
    assert hecke_relation_failures == 0
    print(f"blocks {blocks}; exact relations hold", flush=True)

    def rho(word, lam):
        s, d = rep[lam]
        M, I = eye(d), eye(d)
        for g, inv in word:
            M = M * (s[g] - H * I if inv else s[g])
        return M

    MS = range(1, 4)
    BT = {}
    for lam in blocks:
        _, d = rep[lam]
        I = eye(d)
        v_pows = []
        for g in (0, 3, 6):
            vg = rho(Vw(g), lam)
            v_pows.append((I, vg, vg * vg))
        b0 = rho(bondw(0), lam)
        b1 = rho(bondw(1), lam)
        b0_pows = {1: b0, 2: b0 * b0}
        b0_pows[3] = b0_pows[2] * b0
        b1_pows = {1: b1, 2: b1 * b1}
        b1_pows[3] = b1_pows[2] * b1
        rP_nz = {}
        for a in range(3):
            ma = v_pows[0][a]
            for b in range(3):
                mab = ma * v_pows[1][b]
                for c in range(3):
                    mat = mab * v_pows[2][c]
                    rP_nz[(a, b, c)] = [
                        (i, j, mat[i, j])
                        for i in range(d)
                        for j in range(d)
                        if mat[i, j]
                    ]
        rB_T = {}
        for m0 in MS:
            for m1 in MS:
                mat = b0_pows[m0] * b1_pows[m1]
                rB_T[(m0, m1)] = [[mat[j, i] for j in range(d)] for i in range(d)]
        for kp, entries_p in rP_nz.items():
            for kb, mat_b_t in rB_T.items():
                BT[(lam,) + kp + kb] = _tr_prod(entries_p, mat_b_t)
    print(f"{len(BT)} exact basis traces, wall {time.time() - t0:.0f} s", flush=True)
    CO = {k: coeffs(k) for k in range(13)}

    # Factor the 3D contraction sum_{i,j,l} a0[i]*a1[j]*a2[l]*BT[(lam,i,j,l)+m]
    # over k0, k1, k2 in 0..6 once so both LP (1..6) and mirror scan (0..6) reuse it.
    ks_all = range(7)
    _T3 = {}
    for m in product(MS, repeat=2):
        for bi, lam in enumerate(blocks):
            t1 = {}
            for i in range(3):
                for j in range(3):
                    b0 = BT[(lam, i, j, 0) + m]
                    b1 = BT[(lam, i, j, 1) + m]
                    b2 = BT[(lam, i, j, 2) + m]
                    for k2 in ks_all:
                        c2 = CO[k2]
                        t1[(i, j, k2)] = c2[0] * b0 + c2[1] * b1 + c2[2] * b2
            t2 = {}
            for i in range(3):
                for k2 in ks_all:
                    v0 = t1[(i, 0, k2)]
                    v1 = t1[(i, 1, k2)]
                    v2 = t1[(i, 2, k2)]
                    for k1 in ks_all:
                        c1 = CO[k1]
                        t2[(i, k1, k2)] = c1[0] * v0 + c1[1] * v1 + c1[2] * v2
            for k1 in ks_all:
                for k2 in ks_all:
                    w0 = t2[(0, k1, k2)]
                    w1 = t2[(1, k1, k2)]
                    w2 = t2[(2, k1, k2)]
                    for k0 in ks_all:
                        c0 = CO[k0]
                        key = (k0, k1, k2) + m
                        val = c0[0] * w0 + c0[1] * w1 + c0[2] * w2
                        if bi == 0:
                            _T3[key] = [val]
                        else:
                            _T3[key].append(val)

    def group_chars(s):
        return _T3[s]

    # ---- reading-3 LP, k in 1..6 (collision round 2) ----
    states = [(k0, k1, k2, m0, m1) for k0, k1, k2 in product(range(1, 7), repeat=3)
              for m0, m1 in product(MS, repeat=2)]
    names = [f"group{lam}" for lam in blocks] + [f"alone{i}(2,1)" for i in range(3)]
    chi = {s: group_chars(s) + [chi21(k) for k in s[:3]] for s in states}
    cost = {s: fmpq(2 * sum(s[:3]) + 4 * sum(s[3:])) for s in states}
    nc, R = len(names), len(names) + 1
    cols = [chi[s] + [fmpq(1)] for s in states]
    cvec = [cost[s] for s in states]
    for i in range(nc):
        e = [fmpq(0)] * R
        e[i] = fmpq(-1)
        cols.append(e)
        cvec.append(fmpq(0))
    start = min((j for j, s in enumerate(states) if all(v > 0 for v in chi[s])), key=lambda j: cvec[j])
    basis = [start] + [len(states) + i for i in range(nc)]
    rhs = fmpq_mat([[fmpq(0)] for _ in range(nc)] + [[fmpq(1)]])
    while True:
        Binv = fmpq_mat([[cols[j][r] for j in basis] for r in range(R)]).inv()
        y = fmpq_mat([[cvec[j] for j in basis]]) * Binv
        yv = [y[0, r] for r in range(R)]
        enter = next((j for j in range(len(cols)) if j not in basis and
                      cvec[j] - sum((yv[r] * cols[j][r] for r in range(R)), fmpq(0)) < 0), None)
        if enter is None:
            break
        col = Binv * fmpq_mat([[cols[enter][r]] for r in range(R)])
        xb = Binv * rhs
        best = None
        for r in range(R):
            if col[r, 0] > 0:
                t = xb[r, 0] / col[r, 0]
                if best is None or t < best[0] or (t == best[0] and basis[r] < basis[best[1]]):
                    best = (t, r)
        basis[best[1]] = enter
    xb = Binv * rhs
    g_star, mu = yv[-1], yv[:nc]
    dual_ok = all(m >= 0 for m in mu) and all(
        g_star + sum((mu[i] * chi[s][i] for i in range(nc)), fmpq(0)) <= cost[s] for s in states)
    primal = sum((xb[r, 0] * cvec[basis[r]] for r in range(R)), fmpq(0))
    assert dual_ok and primal == g_star
    ilp = min(cost[s] for s in states if all(v >= 0 for v in chi[s]))
    lp = {"g_star": show(g_star, 30), "g_star_exact": str(g_star), "ilp": int(ilp),
          "mu_star": {names[i]: show(mu[i], 30) for i in range(nc) if mu[i] != 0},
          "mu_star_exact": {names[i]: str(mu[i]) for i in range(nc) if mu[i] != 0},
          "support": [[list(states[basis[r]]), show(xb[r, 0], 20)] for r in range(R)
                      if basis[r] < len(states) and xb[r, 0] != 0],
          "certificate": "dual feasible on all 1944 states; primal - dual = 0 exactly"}
    print(f"LP: g* {lp['g_star']}, mu* {lp['mu_star']}, ILP {ilp}", flush=True)

    # ---- mirror-pair threshold, k in 0..6 (collision thread's scan) ----
    ks = range(1, 13)
    chk = {k: chi21(k) for k in range(13)}
    cands = [fmpq(0)] + [fmpq(2 * i - 2 * j) / (chk[i] - chk[j]) for i in ks for j in ks
                         if i < j and chk[i] != chk[j] and fmpq(2 * i - 2 * j) / (chk[i] - chk[j]) >= 0]

    def g1(m):
        return min(2 * k - m * chk[k] for k in ks)

    mu1 = max(cands, key=g1)
    act = [k for k in ks if 2 * k - mu1 * chk[k] == g1(mu1)]
    S = [(k0, k1, k2, m0, m1) for k0, k1, k2 in product(range(7), repeat=3) for m0, m1 in product(MS, repeat=2)]
    grp = {s: group_chars(s) for s in S}
    vg = {s: sum((-v for v in grp[s] if v < 0), fmpq(0)) for s in S}
    va = {s: sum((-chk[k] for k in s[:3] if chk[k] < 0), fmpq(0)) for s in S}
    cst = {s: 2 * sum(s[:3]) + 4 * sum(s[3:]) for s in S}
    conf = {s for s in S if vg[s] == 0 and va[s] == 0}
    red = {s: fmpq(cst[s]) - sum((mu1 * chk[k] for k in s[:3]), fmpq(0)) for s in S}

    def nbrs(s):
        for i in range(5):
            lo, hi = (0, 6) if i < 3 else (1, 3)
            for d in (-1, 1):
                t = list(s)
                t[i] += d
                if lo <= t[i] <= hi:
                    yield tuple(t)

    INF, NINF = "inf", "ninf"

    def order(v):
        return (2, 0) if v == INF else ((0, 0) if v == NINF else (1, v))

    def mn(a, b):
        if NINF in (a, b):
            return NINF
        return b if a == INF else (a if b == INF else min(a, b))

    src = (3, 3, 3, 2, 1)
    ra = red[src]

    def wt(i):
        if vg[i] == 0:
            return INF if red[i] <= ra else NINF
        r = ra - red[i]
        return r / vg[i] if r >= 0 else NINF

    best, par, stack, res, arg = {src: INF}, {}, [src], None, None
    while stack:
        u = stack.pop()
        if u != src and u in conf and red[u] < ra:
            if res is None or order(best[u]) > order(res):
                res, arg = best[u], u
            continue
        for v in nbrs(u):
            nb = mn(best[u], INF if (v in conf and red[v] < ra) else wt(v))
            if nb != NINF and (v not in best or order(nb) > order(best[v])):
                best[v], par[v] = nb, u
                stack.append(v)
    path = [arg]
    while path[-1] != src:
        path.append(par[path[-1]])
    path.reverse()
    bott = [i for i in path[1:-1] if vg[i] > 0 and wt(i) == res]
    thr = {"mu1": show(mu1, 30), "mu1_active_k": act,
           "mu1_closed_form": f"(2*{act[0]} - 2*{act[1]}) / (chi21(V^{act[0]}) - chi21(V^{act[1]}))",
           "threshold": show(res, 30), "threshold_exact": str(res),
           "escape_path": [list(p) for p in path], "bottleneck": [list(b) for b in bott],
           "closed_form": "(red(a) - red(b)) / vg(b), b the bottleneck: "
                          "[6 - mu1*(chi21(V^3) - chi21(V^2))] / vg(3,3,2;1,1)",
           "n_states": len(S), "n_confined": len(conf)}
    print(f"threshold {thr['threshold']} via bottleneck {bott}, wall {time.time() - t0:.0f} s", flush=True)

    from qou_substrate.witness import WitnessBuilder  # noqa: PLC0415
    wb = WitnessBuilder("photon-pair-polygon-exact-lp-probe", engine="python", start_time=t0)
    wb.set_description(
        "Three-particle chain on the photon-pair polytope: exact rational H_9 characters through the "
        "27-word expansion (prop:photon-pair-cubic), the exact reading-3 LP dual and the exact "
        "mirror-pair metastability threshold. Convention D, proton pin as an exact rational. "
        "Model units. Lean: QOU.Confinement.PhotonPairPolygon.")
    wb.add_parameter("q0", Q_50_DIGIT_STR)
    wb.add_parameter("arithmetic", "exact rationals (python-flint fmpq)")
    wb.add_data("reading3_lp_k1_6", lp)
    wb.add_data("mirror_threshold_k0_6", thr)
    # Record the checks this probe already asserts (qou-srvu): the exact Hecke
    # relations in every seminormal block, and LP dual feasibility with zero gap.
    wb.add_assertion("hecke_relations_exact_in_every_seminormal_block", hecke_relation_failures, 0)
    wb.add_assertion("lp_dual_feasible_and_primal_equals_dual", bool(dual_ok and primal == g_star), True)
    print(f"witness -> {wb.save()}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
