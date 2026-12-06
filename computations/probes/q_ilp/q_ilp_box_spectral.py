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
from qou_substrate.precision import f64_repr_strings  # noqa: E402
from qou_substrate.witness import q0_stamped  # noqa: E402
_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE.parent)); sys.path.insert(0, str(_HERE))
import photon_pair_chain_hadic_probe as B  # noqa: E402
from flint import arb, arb_mat, ctx, fmpz_poly  # noqa: E402
from reading3_closed_form import passing_ks  # noqa: E402
ctx.prec = int(os.environ.get("QILP_PREC", "256"))
import q_ilp_box_fast as F  # noqa: E402  (char_table_arb, same tables)

KMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 12
MMAX = int(sys.argv[2]) if len(sys.argv) > 2 else 4


def char_table_proj(q, mmax):
    """Bp[(li, a, b, c, m0, m1)] = chi_li(V0^a V3^b V6^c Bd0^m0 Bd1^m1) from the exact bond cubic
    (B - 1)(B + q^2)(B + q^-2) = 0: Bd^m = sum_j lam_j^m P_j, so the table is 9 terms per entry,
    sum_{j,l} lam_j^m0 lam_l^m1 tr(L P_j Q_l). Same table as F.char_table_arb, no matrix powers in m."""
    N, D = int(q.p), int(q.q)
    qa = arb(N) / arb(D)
    lams = [arb(1), -qa * qa, -1 / (qa * qa)]
    out = {}
    for li in range(5):
        def wm(word):
            return arb_mat(F.word_matrix(9, li, word, N, D)) / (arb(N) * arb(D)) ** len(word)
        V = [wm(B.Vw(g)) for g in (0, 3, 6)]
        Bd = [wm(B.bondw(i)) for i in (0, 1)]
        d = V[0].nrows()
        I = arb_mat(d, d)
        for i in range(d):
            I[i, i] = 1
        def pw(M, e):
            R = I
            for _ in range(e):
                R = R * M
            return R
        def projs(Bm):
            res = []
            for j, lj in enumerate(lams):
                P = I; den = arb(1)
                for l2, ll in enumerate(lams):
                    if l2 != j:
                        P = P * (Bm - I * ll); den *= (lj - ll)
                res.append(P / den)
            return res
        P0, P1 = projs(Bd[0]), projs(Bd[1])
        pows = [[l_ ** m for m in range(mmax + 1)] for l_ in lams]
        for a, b, c in product(range(3), repeat=3):
            L = pw(V[0], a) * pw(V[1], b) * pw(V[2], c)
            cf = [[(L * P0[j] * P1[l]).trace() for l in range(3)] for j in range(3)]
            for m0 in range(1, mmax + 1):
                for m1 in range(1, mmax + 1):
                    out[(li, a, b, c, m0, m1)] = sum((pows[j][m0] * (cf[j][0] + cf[j][1] * pows[1][m1] + cf[j][2] * pows[2][m1]) for j in range(3)), arb(0))
    return out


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
    Bp = char_table_proj(Q0, MMAX) if os.environ.get("QILP_CHAR", "proj") == "proj" else F.char_table_arb(Q0, MMAX)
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
    pref, prefC, prefS = [arb(0)], [arb(0)], [arb(0)]
    for (phi_, k_), w_ in zip(k2s, wts):
        vk = vec(k_)
        pref.append(pref[-1] + w_)
        prefC.append(prefC[-1] + w_ * vk[1])
        prefS.append(prefS[-1] + w_ * vk[2])
    # P7 probe B ring weight (same as q_ilp_box_fast): y_lam hook-content, sum y_lam f^lam = 1
    from math import comb
    def qi(n_):
        return (qa ** n_ - qa ** (-n_)) / (qa - 1 / qa)
    def ylam(lam):
        v = arb(1)
        for i, row in enumerate(lam):
            for j in range(row):
                arm = row - j - 1
                leg = sum(1 for r in lam[i + 1:] if r > j)
                v *= qi(2 + j - i) / qi(arm + leg + 1)
        return v
    fl = [comb(9, lam[1] if len(lam) > 1 else 0) - (comb(9, lam[1] - 1) if len(lam) > 1 else 0) for lam in B.BLOCKS]
    raw = [ylam(lam) for lam in B.BLOCKS]
    nrm = sum((raw[i] * fl[i] for i in range(5)), arb(0))
    yw = [r / nrm for r in raw]
    TRN = arb(0)   # sum over feasible states of q^-cost * tr_D (probe B numerator, weight 1)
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
                dv = tuple(sum((yw[li] * cs[li][t] for li in range(5)), arb(0)) for t in range(3))
                def trterm(idx):
                    v_ = V[k2s[idx][1]]
                    return wts[idx] * (dv[0] + dv[1] * v_[1] + dv[2] * v_[2])
                if fallback:
                    ambiguous += 1
                    for idx, (_, k2) in enumerate(k2s):
                        r = direct(cs, k2)
                        assert r is not None, f"undecided {k0, k1, k2, m}"
                        if r:
                            n_feas += 1; Z += w01 * wts[idx]; TRN += w01 * trterm(idx)
                    continue
                # error radius of arc ends must be below half the minimal angular gap
                rad = max((e.rad() for e in ends), default=arb(0))
                assert rad < min_gap / 4
                ranges = []
                for (lo, hi) in intervals:   # disjoint by construction
                    a_ = bisect_left(mids, lo); b_ = bisect_right(mids, hi)
                    if a_ < b_:
                        ranges.append((a_, b_))
                zs, cS, sS, cnt = arb(0), arb(0), arb(0), 0
                for a_, b_ in ranges:
                    zs += pref[b_] - pref[a_]; cS += prefC[b_] - prefC[a_]; sS += prefS[b_] - prefS[a_]
                    cnt += b_ - a_
                # re-check the neighbours of every interval end directly; correct the range sums
                check = set()
                for (lo, hi) in intervals:
                    for x in (lo, hi):
                        j = bisect_left(mids, x)
                        check.update(i for i in (j - 1, j) if 0 <= i < len(mids))
                for i in check:
                    r = direct(cs, k2s[i][1])
                    assert r is not None, f"undecided {k0, k1, k2s[i][1], m}"
                    rechecked += 1
                    inb = any(a_ <= i < b_ for a_, b_ in ranges)
                    sgn = 1 if (r and not inb) else (-1 if (inb and not r) else 0)
                    if sgn:
                        v_ = V[k2s[i][1]]
                        zs += sgn * wts[i]; cS += sgn * wts[i] * v_[1]; sS += sgn * wts[i] * v_[2]
                        cnt += sgn
                Z += w01 * zs
                TRN += w01 * (dv[0] * zs + dv[1] * cS + dv[2] * sS)
                n_feas += cnt
    # ---- certified tail bound for the probe-B numerator (all states outside the box, feasible or not) ----
    # |tr_D(s)| <= sum_li |y_li| sum_abc u_a u_b u_c |tr(L_abc R_m)|, u_a = sum_p |U[a][p]| (|cos|,|sin| <= 1),
    # |tr(L R)| <= ||L||_F ||Bd0^m0||_F ||Bd1^m1||_F, ||Bd^m||_F <= G N^floor(m/c) (submultiplicative).
    def umax(a, b):
        a, b = arb(a.upper()), arb(b.upper())
        return a if a > b else b
    def fro(M):
        return sum((M[i, j] * M[i, j] for i in range(M.nrows()) for j in range(M.ncols())), arb(0)).sqrt()
    # Per block li: Wb[i] = sum_{r<=M} q^-4r ||Bd_i^r||_F (exact norms in the box), N_i = ||Bd_i^M||_F;
    # for m = jM + r (j >= 1): ||Bd^m|| <= N^j ||Bd^r||, so sum_{m>M} q^-4m ||Bd^m|| <= Wb * rho/(1-rho), rho = N q^-4M.
    # |U0 + U1 cos + U2 sin| <= |U0| + sqrt(U1^2 + U2^2)
    uu = [abs(U[a][0]) + (U[a][1] * U[a][1] + U[a][2] * U[a][2]).sqrt() for a in range(3)]
    Nq, Dq = int(Q0.p), int(Q0.q)
    num_all = arb(0); num_box = arb(0); rat = []
    # k sums over single-strand passers only (a feasible state has every k passing), geometric beyond KTOP
    KTOP = max(2 * KMAX, 400)
    ks_top = passing_ks(Q0, KTOP)
    a2 = qa ** (-2)
    Ak_box = sum((a2 ** k for k in ks_top if k <= KMAX), arb(0))
    Ak_all = sum((a2 ** k for k in ks_top), arb(0)) + a2 ** (KTOP + 1) / (1 - a2)
    # Each bond matrix satisfies (B - 1)(B + q^2)(B + q^-2) = 0 exactly over Q (checked in
    # q_ilp_bond_minpoly). Hence B^m = P_1 + (-q^2)^m P_+ + (-q^-2)^m P_- with Lagrange projectors, and
    # chi(L B0^m0 B1^m1) = sum_{j,l} lam_j^m0 lam_l^m1 c_jl, c_jl = tr(L P_j Q_l): the m direction is the
    # hyperbolic twin of the strand's elliptic (cos k theta) form.
    q2 = qa * qa
    lams = [arb(1), -q2, -1 / q2]
    b4 = qa ** (-4)
    G_all = [abs(l_) * b4 / (1 - abs(l_) * b4) for l_ in lams]
    G_box = [sum(((abs(l_) * b4) ** m for m in range(1, MMAX + 1)), arb(0)) for l_ in lams]
    rat = [abs(l_) * b4 for l_ in lams]
    assert all(r_ < 1 for r_ in rat)
    for li in range(5):
        def wm(word):
            return arb_mat(F.word_matrix(9, li, word, Nq, Dq)) / (arb(Nq) * arb(Dq)) ** len(word)
        Vw = [wm(B.Vw(g)) for g in (0, 3, 6)]
        Bd = [wm(B.bondw(i)) for i in (0, 1)]
        d = Vw[0].nrows()
        I = arb_mat(d, d)
        for i in range(d):
            I[i, i] = 1
        def pw(M, e):
            R = I
            for _ in range(e):
                R = R * M
            return R
        def projs(Bm):
            out_ = []
            for j, lj in enumerate(lams):
                P = I
                den = arb(1)
                for l2, ll in enumerate(lams):
                    if l2 != j:
                        P = P * (Bm - I * ll)
                        den *= (lj - ll)
                out_.append(P / den)
            return out_
        PB = [projs(Bd[0]), projs(Bd[1])]
        # check the closed form against a direct power at m = 7
        chk = PB[0][0] + PB[0][1] * lams[1] ** 7 + PB[0][2] * lams[2] ** 7 - pw(Bd[0], 7)
        assert all(chk[a_, b_].contains(0) for a_ in range(d) for b_ in range(d))
        csum_all = arb(0); csum_box = arb(0)
        for a, b, c in product(range(3), repeat=3):
            L = pw(Vw[0], a) * pw(Vw[1], b) * pw(Vw[2], c)
            wabc = uu[a] * uu[b] * uu[c]
            for j in range(3):
                LP = L * PB[0][j]
                for l2 in range(3):
                    cj = abs((LP * PB[1][l2]).trace())
                    csum_all += wabc * cj * G_all[j] * G_all[l2]
                    csum_box += wabc * cj * G_box[j] * G_box[l2]
        num_all += abs(yw[li]) * Ak_all ** 3 * csum_all
        num_box += abs(yw[li]) * Ak_box ** 3 * csum_box
    num_tail = num_all - num_box
    # Z tail: free (area) geometric sums over all states outside the box, the horn tail of q_ilp_horn_tail.py
    b4 = qa ** (-4)
    z_tail = Ak_all ** 3 * (b4 / (1 - b4)) ** 2 - Ak_box ** 3 * (sum((b4 ** m for m in range(1, MMAX + 1)), arb(0))) ** 2
    mean_box = TRN / Z
    mean_err = (num_tail + abs(mean_box) * z_tail) / Z if z_tail is not None else None
    out = {"KMAX": KMAX, "MMAX": MMAX, "prec_bits": ctx.prec, "theta": theta.str(20, radius=False),
           "cos_theta": ct.str(20, radius=False), "n_passing_k": len(ks), "n_feasible": n_feas,
           "Z_box_q0": Z.str(20, radius=False), "Z_box_q0_rad": Z.rad().str(3),
           "probeB_trD_numerator": TRN.str(20, radius=False), "probeB_trD_mean_box": (TRN / Z).str(12, radius=False),
           "probeB_numerator_tail_le": num_tail.upper().str(6), "m_block_ratio_le": max(float(r_.upper()) for r_ in rat),
           "Z_tail_le": (z_tail.upper().str(6) if z_tail is not None else None),
           "probeB_trD_mean_certified_err_le": (mean_err.upper().str(6) if mean_err is not None else None),
           "pairs_needing_direct_scan": ambiguous, "endpoint_rechecks": rechecked,
           "seconds_char_tables": round(t1 - t0, 1), "seconds_states": round(time.time() - t1, 1)}
    txt = json.dumps(q0_stamped(f64_repr_strings(out), "proton"), indent=1)
    print(txt)
    (_HERE / f"q_ilp_box_spectral_k{KMAX}_m{MMAX}.witness.json").write_text(txt + "\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
