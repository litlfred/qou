"""Spectral q-ILP box sum: the block test as arcs on the circle, one strand summed by prefix sums.

The strand recurrence (A, B, C) -> (C, A + X C, B - X C) has characteristic polynomial
(l - 1)(l^2 + (X + 1) l + 1); at q0 (X = h^2, h = q - 1/q) its roots are 1, e^{+-i theta} with
cos theta = -(X + 1)/2. Hence CO[k] = U (1, cos k theta, sin k theta)^T, and each block value
P_lam = sum_ijl a_i(k0) a_j(k1) a_l(k2) B_lam(ijl, m) is, for fixed (m, k0, k1), of the form
c0 + c1 cos(k2 theta) + c2 sin(k2 theta): feasible k2 lie in an intersection of five arcs.
Feasible k2 (single-strand passers) are sorted by angle; the weight sum over the arcs is two bisections
on prefix sums. Points within the endpoint error of an arc end are re-checked directly.
arb balls throughout (QILP_PREC bits, default 256); ambiguous cases are counted, never guessed.
Usage: q_ilp_box_spectral.py KMAX MMAX. Mathematics only; model units.
"""
from __future__ import annotations
import json, math, os, sys, time
from bisect import bisect_left, bisect_right
from itertools import product
from pathlib import Path
_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE.parent)); sys.path.insert(0, str(_HERE))
import photon_pair_chain_hadic_probe as B  # noqa: E402
from flint import arb, arb_mat, ctx, fmpz_poly  # noqa: E402
from reading3_closed_form import passing_ks  # noqa: E402
ctx.prec = int(os.environ.get("QILP_PREC", "256"))
import q_ilp_box_fast as F  # noqa: E402  (char_table_arb, same tables)

KMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 12
MMAX = int(sys.argv[2]) if len(sys.argv) > 2 else 4


def main() -> int:
    t0 = time.time()
    Q0 = B.Q0
    qa = arb(Q0.p) / arb(Q0.q)
    ks = passing_ks(Q0, KMAX)
    Xq = B.L(fmpz_poly([1, 0, -2, 0, 1]), 2).ev(Q0)
    X = arb(Xq.p) / arb(Xq.q)
    ct = -(X + 1) / 2
    assert abs(ct) < 1, "eigenvalues not on the unit circle"
    st = (1 - ct * ct).sqrt()
    theta = arb.atan2(st, ct)
    two_pi = 2 * arb.pi()
    # CO[k] = (A, B, C)(k); solve U from k = 0, 1, 2
    CO = []
    A, Bc, C = arb(1), arb(0), arb(0)
    for k in range(3):
        CO.append((A, Bc, C))
        A, Bc, C = C, A + X * C, Bc - X * C
    Vm = arb_mat([[1, (theta * k).cos(), (theta * k).sin()] for k in range(3)])
    U = []  # U[i] = (u0, u1, u2) for component i
    for i in range(3):
        rhs = arb_mat([[CO[k][i]] for k in range(3)])
        sol = Vm.solve(rhs)
        U.append((sol[0, 0], sol[1, 0], sol[2, 0]))
    def vec(k):
        return (arb(1), (theta * k).cos(), (theta * k).sin())
    # sanity: CO via U matches recurrence at k = 7
    A, Bc, C = arb(1), arb(0), arb(0)
    for _ in range(7):
        A, Bc, C = C, A + X * C, Bc - X * C
    v7 = vec(7)
    for i, val in enumerate((A, Bc, C)):
        assert (sum((U[i][p] * v7[p] for p in range(3)), arb(0)) - val).contains(0)
    Bp = F.char_table_arb(Q0, MMAX)
    t1 = time.time()
    # strand-2 data, sorted by angle
    k2s = []
    for k in ks:
        phi = theta * k
        n = int(math.floor(float((phi / two_pi).mid())))
        phi = phi - two_pi * n
        k2s.append((phi, k))
    k2s.sort(key=lambda t: t[0].mid())
    mids = [t[0].mid() for t in k2s]
    wts = [qa ** (-2 * t[1]) for t in k2s]
    pref = [arb(0)]
    for w_ in wts:
        pref.append(pref[-1] + w_)
    gaps = [mids[i + 1] - mids[i] for i in range(len(mids) - 1)]
    min_gap = min(gaps) if gaps else arb(1)
    V = {k: vec(k) for k in ks}
    Z = arb(0)
    n_feas = 0
    ambiguous = 0
    rechecked = 0
    def direct(cs, k2):
        v = V[k2]
        vals = [cs[li][0] + cs[li][1] * v[1] + cs[li][2] * v[2] for li in range(5)]
        if any(x.contains(0) for x in vals):
            return None
        return all(x > 0 for x in vals)
    for m in product(range(1, MMAX + 1), repeat=2):
        # T[li][p][r][t] = sum_ijl U[i][p] U[j][r] U[l][t] B[ijl]
        T = []
        for li in range(5):
            Bt = {(i, j, l): Bp[(li, i, j, l) + m] for i, j, l in product(range(3), repeat=3)}
            T1 = {(p, j, l): sum((U[i][p] * Bt[(i, j, l)] for i in range(3)), arb(0)) for p in range(3) for j in range(3) for l in range(3)}
            T2 = {(p, r, l): sum((U[j][r] * T1[(p, j, l)] for j in range(3)), arb(0)) for p in range(3) for r in range(3) for l in range(3)}
            T3 = {(p, r, t): sum((U[l][t] * T2[(p, r, l)] for l in range(3)), arb(0)) for p in range(3) for r in range(3) for t in range(3)}
            T.append(T3)
        wm = qa ** (-4 * (m[0] + m[1]))
        for k0 in ks:
            v0 = V[k0]
            S = [{(r, t): sum((v0[p] * T[li][(p, r, t)] for p in range(3)), arb(0)) for r in range(3) for t in range(3)} for li in range(5)]
            for k1 in ks:
                v1 = V[k1]
                cs = [tuple(sum((v1[r] * S[li][(r, t)] for r in range(3)), arb(0)) for t in range(3)) for li in range(5)]
                # arcs
                intervals = [(arb(0), two_pi.mid())]   # current feasible set as list of [a, b] mids
                ends = []
                empty = False
                fallback = False
                for c0, c1, c2 in cs:
                    R2 = c1 * c1 + c2 * c2
                    Rup = arb(R2.upper()).sqrt()   # rigorous upper bound on |(c1, c2)|
                    if c0 - Rup > 0:
                        continue                   # block positive for every angle
                    if c0 + Rup < 0:
                        empty = True               # block negative for every angle
                        break
                    if R2.contains(0):
                        fallback = True
                        break
                    R = R2.sqrt()
                    if (c0 - R).contains(0) or (c0 + R).contains(0) or R.contains(0):
                        fallback = True
                        break
                    psi = arb.atan2(c2, c1)
                    al = (-c0 / R).acos()
                    a, b = psi - al, psi + al
                    ends += [a, b]
                    # arc [a, b] mod 2pi as up to two intervals in [0, 2pi)
                    am, bm = a.mid(), b.mid()
                    tp = two_pi.mid()
                    while am < 0:
                        am += tp; bm += tp
                    while am >= tp:
                        am -= tp; bm -= tp
                    arc = [(am, bm)] if bm <= tp else [(am, tp), (arb(0), bm - tp)]
                    new = []
                    for (x0, x1) in intervals:
                        for (y0, y1) in arc:
                            lo = x0 if x0 > y0 else y0
                            hi = x1 if x1 < y1 else y1
                            if lo < hi:
                                new.append((lo, hi))
                    intervals = new
                    if not intervals:
                        empty = True
                        break
                if empty:
                    continue
                w01 = wm * qa ** (-2 * (k0 + k1))
                if fallback:
                    ambiguous += 1
                    for idx, (_, k2) in enumerate(k2s):
                        r = direct(cs, k2)
                        assert r is not None, f"undecided {k0, k1, k2, m}"
                        if r:
                            n_feas += 1; Z += w01 * wts[idx]
                    continue
                # error radius of arc ends must be below half the minimal angular gap
                rad = max((e.rad() for e in ends), default=arb(0))
                assert rad < min_gap / 4
                chosen = set()
                for (lo, hi) in intervals:
                    i0 = bisect_left(mids, lo); i1 = bisect_right(mids, hi)
                    chosen.update(range(i0, i1))
                # re-check the neighbours of every interval end directly
                check = set()
                for (lo, hi) in intervals:
                    for x in (lo, hi):
                        j = bisect_left(mids, x)
                        check.update(i for i in (j - 1, j) if 0 <= i < len(mids))
                for i in check:
                    r = direct(cs, k2s[i][1])
                    assert r is not None, f"undecided {k0, k1, k2s[i][1], m}"
                    rechecked += 1
                    if r:
                        chosen.add(i)
                    else:
                        chosen.discard(i)
                for i in chosen:
                    Z += w01 * wts[i]
                n_feas += len(chosen)
    out = {"KMAX": KMAX, "MMAX": MMAX, "prec_bits": ctx.prec, "theta": theta.str(20, radius=False),
           "cos_theta": ct.str(20, radius=False), "n_passing_k": len(ks), "n_feasible": n_feas,
           "Z_box_q0": Z.str(20, radius=False), "Z_box_q0_rad": Z.rad().str(3),
           "pairs_needing_direct_scan": ambiguous, "endpoint_rechecks": rechecked,
           "seconds_char_tables": round(t1 - t0, 1), "seconds_states": round(time.time() - t1, 1)}
    txt = json.dumps(out, indent=1)
    print(txt)
    (_HERE / f"q_ilp_box_spectral_k{KMAX}_m{MMAX}.witness.json").write_text(txt + "\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
