"""Verify the CHAINED (pairwise) matrix-test bound g_chain for three bonded particles (A = 3) over a q-ball.

The chained relaxation replaces the full H_9 matrix test by its two pair images.  The Markov trace on
H_9 gives a conditional expectation E: H_9 -> H_6 onto the first six strands; in the Gelfand-Tsetlin
basis  E_mu(x) = (1/y6_mu) sum_lambda y9_lambda sum_tails (diagonal block of rho_lambda(x) at (mu, tail)),
with y the Jones-Ocneanu weights at convention D (SU(2) hook-content, y6_mu = sum over (lambda, tail)).
E_L(w) = E(w) keeps particles 0, 1 and bond 01; E_R(w) = E(phi w), phi the strand flip
sigma_g -> sigma_{7-g}, keeps particles 2, 1 and bond 12.  g_chain(q) is

    min sum_s z_s c(s)  over z >= 0, sum z = 1,
        alone characters sum_s z_s a(s) >= 0,  group characters sum_s z_s chi_lambda(w_s) >= 0,
        Sym E_L,mu(sum_s z_s w_s) >= 0  and  Sym E_R,mu(...) >= 0  on the live H_6 blocks.

The certificate (a3-chain-matrix-test-certificate.json, rationals only) holds a dual (mu, nu >= 0,
Y_L,mu, Y_R,mu PSD) and a primal mixture.  Everything is rebuilt in ball arithmetic (arb) for every
q in [qhat - r, qhat + r]: the seminormal form M_s, its Gram D^2 (certainly > 0), the 243 basis words per
side (V^3 = 1 + h^2 V - h^2 V^2), flipped words from the flipped generators, the orthogonal (Hoefsmit) form
O = D^-1 M_s D, the weights y9, y6, and E.  E is taken in the orthogonal frame, as chain_sdp.py does: the
orthogonal form restricts to every GT sub-block as the orthogonal form of mu, whereas the seminormal form
does not (its 1 / 1 + a a' placement follows the SYT index order, which a sub-block need not preserve).
The dual pairing is tr(Y E_mu) with Y the orthogonal-frame dual matrix.

  * Lower: L = min_s lower(c(s) - mu.a(s) - nu.chi(s) - sum_mu tr(Y_L E_L) - sum_mu tr(Y_R E_R))
    <= g_chain(q) for every q in the ball (weak duality).
  * Upper: the mixture is certainly feasible for every q in the ball, so g_chain(q) <= U = sum_s w_s c(s).

Model quantities; q enters as the rational 50-digit pin plus a declared radius.  No float.
usage: python3 collision_chain_cut_probe.py [radius exponent e, r = 10^-e; default 50]"""
import json
import pathlib
import sys
import time
from itertools import product

import flint
from flint import arb, arb_mat, fmpq

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[2]))
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[2] / "hecke"))
from hecke_characters import standard_young_tableaux  # noqa: E402

HERE = pathlib.Path(__file__).resolve().parent
CERT = HERE / "a3-chain-matrix-test-certificate.json"
flint.ctx.prec = 600
KEYS = [(abc, m) for abc in product(range(3), repeat=3) for m in product(range(1, 4), repeat=2)]


def Q(s):
    if "/" in s:
        a, b = s.split("/")
        return fmpq(int(a), int(b))
    return fmpq(int(s))


def ball(re, qs):
    num, _, frac = qs.partition(".")
    qhat = fmpq(int(num + frac), 10 ** len(frac))
    return arb(arb(qhat), arb(fmpq(1, 10 ** re)))


def eye(d):
    m = arb_mat(d, d)
    for i in range(d):
        m[i, i] = arb(1)
    return m


def tr(m):
    return sum((m[i, i] for i in range(m.nrows())), arb(0))


def seminormal(lam, q, h):
    one = arb(1)
    syts, _, cont = standard_young_tableaux(lam)
    n, d = sum(lam), len(syts)
    key = {tuple(sorted(T.items())): i for i, T in enumerate(syts)}
    sig, edges = [], []
    for k in range(1, n):
        m = arb_mat(d, d)
        for i in range(d):
            r = cont[syts[i][k + 1]] - cont[syts[i][k]]
            a = h / (1 - q ** (-2 * r)) if r else arb(0)
            ap = h / (1 - q ** (2 * r)) if r else arb(0)
            Ti = dict(syts[i])
            Ti[k], Ti[k + 1] = syts[i][k + 1], syts[i][k]
            j = key.get(tuple(sorted(Ti.items())))
            if j is None or j == i:
                m[i, i] = a
            elif i < j:
                m[i, i], m[j, j], m[i, j], m[j, i] = a, ap, one, one + a * ap
                edges.append((i, j, one + a * ap))
        sig.append(m)
    D2 = [None] * d
    D2[0] = one
    changed = True
    while changed:
        changed = False
        for i, j, b2 in edges:
            if D2[i] is not None and D2[j] is None:
                D2[j], changed = D2[i] * b2, True
            elif D2[j] is not None and D2[i] is None:
                D2[i], changed = D2[j] / b2, True
    return sig, d, D2


def hook_content_y(lam, q):
    """Unnormalised SU(2) weight s_lambda(1, q) = prod_c [2 + c]_q / prod_hooks [h]_q (balanced q-integers)."""
    def qi(m):
        return (q ** m - q ** (-m)) / (q - 1 / q)
    conj = [sum(1 for r in lam if r > j) for j in range(lam[0])]
    num, den = arb(1), arb(1)
    for i, row in enumerate(lam):
        for j in range(row):
            num *= qi(2 + j - i)
            den *= qi(row - j + conj[j] - i - 1)
    return num / den


def f_lambda(lam):
    syts, _, _ = standard_young_tableaux(lam)
    return len(syts)


def gt_blocks(lams):
    """mu -> [(lambda, order)], order[a] = index in lambda's SYT list of the a-th SYT of mu (one entry per tail)."""
    out = {}
    for lam in lams:
        syts, cells, _ = standard_young_tableaux(lam)
        groups = {}
        for i, T in enumerate(syts):
            sub = {e: cells[T[e]] for e in range(1, 7)}
            cnt = {}
            for r, _c in sub.values():
                cnt[r] = cnt.get(r, 0) + 1
            mu = tuple(cnt[r] for r in sorted(cnt))
            tail = tuple(cells[T[e]] for e in (7, 8, 9))
            groups.setdefault((mu, tail), []).append((i, tuple(sorted(sub.items()))))
        for (mu, _tail), lst in groups.items():
            syts6, cells6, _ = standard_young_tableaux(mu)
            key6 = {tuple(sorted((e, cells6[c]) for e, c in T6.items())): j for j, T6 in enumerate(syts6)}
            order = [None] * len(syts6)
            for i, sub in lst:
                order[key6[sub]] = i
            assert None not in order
            out.setdefault(mu, []).append((lam, order))
    return out


def build(re, qs, lams9, mus):
    """All q-dependent data in arb on the ball qhat +/- 10^-re."""
    q = ball(re, qs)
    h = q - 1 / q
    h2 = h * h
    s9 = {lam: hook_content_y(lam, q) for lam in lams9}
    Z = sum((s9[lam] * f_lambda(lam) for lam in lams9), arb(0))
    y9 = {lam: s9[lam] / Z for lam in lams9}
    gt = gt_blocks(lams9)
    y6 = {mu: sum((y9[lam] for lam, _ in gt[mu]), arb(0)) for mu in mus}
    dim6 = {mu: f_lambda(mu) for mu in mus}

    def words(sig, d, flip):
        def vm(g):
            if flip:
                return sig[7 - g] * (sig[6 - g] - h * eye(d))
            return sig[g] * (sig[g + 1] - h * eye(d))
        I = eye(d)
        V = [vm(3 * i) for i in range(3)]
        Vp = [[I, v, v * v] for v in V]
        B = [vm(3 * b + 2) * vm(3 * b + 1) for b in range(2)]
        Bp = [[I, b, b * b, b * b * b] for b in B]
        P3 = {abc: Vp[0][abc[0]] * Vp[1][abc[1]] * Vp[2][abc[2]] for abc in product(range(3), repeat=3)}
        Qm = {m: Bp[0][m[0]] * Bp[1][m[1]] for m in product(range(1, 4), repeat=2)}
        return {(abc, m): P3[abc] * Qm[m] for abc in P3 for m in Qm}

    def orth(Ws, Dr):
        out = {}
        for key, M in Ws.items():
            d = M.nrows()
            O = arb_mat(d, d)
            for i in range(d):
                for j in range(d):
                    O[i, j] = M[i, j] * Dr[j] / Dr[i]
            out[key] = O
        return out

    W, Wf, D2pos = {}, {}, True
    for lam in lams9:
        sig, d, D2 = seminormal(lam, q, h)
        D2pos = D2pos and all(x > 0 for x in D2)
        Dr = [x.sqrt() for x in D2]
        W[lam] = orth(words(sig, d, False), Dr)
        Wf[lam] = orth(words(sig, d, True), Dr)

    def expect(Wside, key):
        out = {}
        for mu in mus:
            d = dim6[mu]
            X = arb_mat(d, d)
            for lam, order in gt[mu]:
                M = Wside[lam][key]
                w = y9[lam] / y6[mu]
                for a, ia in enumerate(order):
                    for b, ib in enumerate(order):
                        X[a, b] += w * M[ia, ib]
            out[mu] = X
        return out

    EL = {key: expect(W, key) for key in KEYS}
    ER = {key: expect(Wf, key) for key in KEYS}
    cg = {key: [tr(W[lam][key]) for lam in lams9] for key in KEYS}
    cgf = {key: [tr(Wf[lam][key]) for lam in lams9] for key in KEYS}

    def chi3(k):
        out = []
        for lam in [(3,), (2, 1)]:
            sig, d, _ = seminormal(lam, q, h)
            m, v = eye(d), sig[0] * (sig[1] - h * eye(d))
            for _ in range(k):
                m = m * v
            out.append(tr(m))
        return out

    chi1 = {k: chi3(k) for k in range(7)}

    def pcoef(k):  # V^k = p0 + p1 V + p2 V^2 from V^3 = 1 + h^2 V - h^2 V^2
        p = (arb(1), arb(0), arb(0))
        for _ in range(k):
            p = (p[2], p[0] + h2 * p[2], p[1] - h2 * p[2])
        return p

    pc = {k: pcoef(k) for k in range(7)}
    return dict(q=q, y9=y9, y6=y6, dim6=dim6, D2pos=D2pos, EL=EL, ER=ER, cg=cg, cgf=cgf, chi1=chi1, pc=pc)


def coefs(B, s):
    pk = [B["pc"][s[i]] for i in range(3)]
    return {abc: pk[0][abc[0]] * pk[1][abc[1]] * pk[2][abc[2]] for abc in product(range(3), repeat=3)}


def alone(B, s):
    return B["chi1"][s[0]] + B["chi1"][s[1]] + B["chi1"][s[2]]


def ldl_psd_q(A):
    n = len(A)
    A = [row[:] for row in A]
    for k in range(n):
        p = A[k][k]
        if p < 0 or (p == 0 and any(A[k][j] != 0 for j in range(k + 1, n))):
            return False
        if p == 0:
            continue
        for i in range(k + 1, n):
            f = A[i][k] / p
            if f != 0:
                for j in range(k + 1, n):
                    A[i][j] -= f * A[k][j]
    return True


def ldl_pd_arb(A):
    n = A.nrows()
    A = [[A[i, j] for j in range(n)] for i in range(n)]
    for k in range(n):
        p = A[k][k]
        if not p > 0:
            return False
        for i in range(k + 1, n):
            f = A[i][k] / p
            for j in range(k + 1, n):
                A[i][j] -= f * A[k][j]
    return True


def tofq(a):
    m, e = a.man_exp()
    m, e = flint.fmpz(int(m)), int(e)
    return fmpq(m * flint.fmpz(2) ** e) if e >= 0 else fmpq(m, flint.fmpz(2) ** (-e))


def certainly_nonneg(a):
    return a > 0 or tofq(a.lower()) >= 0


def amat_q(Y):
    A = arb_mat(len(Y), len(Y))
    for i in range(len(Y)):
        for j in range(len(Y)):
            A[i, j] = arb(Y[i][j])
    return A


def mixture(cert, re):
    w0 = {tuple(map(int, k.split(","))): Q(v) for k, v in cert["weights_base"].items()}
    eps = Q(cert["blend_eps"][str(re)])
    s0 = tuple(cert["blend_state"])
    w = {s: (1 - eps) * v for s, v in w0.items()}
    w[s0] = w.get(s0, fmpq(0)) + eps
    return w, eps


def verify(cert, B, re):
    lams9 = [tuple(x) for x in cert["blocks9"]]
    mus = [tuple(x) for x in cert["blocks6"]]
    checks = {}
    # structural sanity of the rebuilt E (all contain-zero tests in the ball)
    tp = True
    for key in KEYS:
        for E, cgs in ((B["EL"][key], B["cg"][key]), (B["ER"][key], B["cgf"][key])):
            lhs = sum((B["y6"][mu] * tr(E[mu]) for mu in mus), arb(0))
            rhs = sum((B["y9"][lam] * x for lam, x in zip(lams9, cgs)), arb(0))
            tp = tp and (lhs - rhs).contains(0)
    checks["E_trace_preserving"] = tp
    checks["flip_preserves_characters"] = all((a - b).contains(0) for key in KEYS
                                              for a, b in zip(B["cg"][key], B["cgf"][key]))
    checks["gram_positive"] = B["D2pos"]
    checks["y9_positive"] = all(B["y9"][lam] > 0 for lam in lams9)
    checks["y9_normalised"] = (sum((B["y9"][lam] * f_lambda(lam) for lam in lams9), arb(0)) - 1).contains(0)

    mu_a = [Q(u) for u in cert["mu_alone"]]
    nu_g = [Q(u) for u in cert["nu_group"]]
    checks["multipliers_nonneg"] = all(u >= 0 for u in mu_a + nu_g)
    Yq = {side: [[[Q(x) for x in row] for row in Y] for Y in cert["Y"][side]] for side in ("L", "R")}
    checks["Y_symmetric"] = all(Y[i][j] == Y[j][i] for side in Yq for Y in Yq[side]
                                   for i in range(len(Y)) for j in range(len(Y)))
    checks["Y_psd_over_Q"] = all(ldl_psd_q(Y) for side in Yq for Y in Yq[side])
    Ya = {side: [amat_q(Y) for Y in Yq[side]] for side in Yq}
    tY = {}
    for key in KEYS:
        t = arb(0)
        for side, E in (("L", B["EL"][key]), ("R", B["ER"][key])):
            for bi, mu in enumerate(mus):
                t += tr(Ya[side][bi] * E[mu])
        t += sum((arb(u) * x for u, x in zip(nu_g, B["cg"][key])), arb(0))
        tY[key] = t
    cost = {tuple(map(int, k.split(","))): v for k, v in cert["cost"].items()}
    states = sorted(cost)
    low = {}
    for s in states:
        cf = coefs(B, s)
        m = (s[3], s[4])
        H = (arb(cost[s]) - sum((arb(u) * a for u, a in zip(mu_a, alone(B, s))), arb(0))
             - sum((cf[abc] * tY[(abc, m)] for abc in cf), arb(0)))
        low[s] = tofq(H.lower())
    L = min(low.values())
    argL = [list(s) for s in states if low[s] == L]

    w, eps = mixture(cert, re)
    checks["blend_eps_in_0_1"] = 0 <= eps <= 1
    checks["base_weights_sum_one"] = sum((Q(v) for v in cert["weights_base"].values()), fmpq(0)) == 1
    checks["weights_nonneg"] = all(v >= 0 for v in w.values())
    checks["weights_sum_one"] = sum(w.values(), fmpq(0)) == 1
    checks["weights_in_state_set"] = all(s in cost for s in w)
    al = [sum((arb(v) * alone(B, s)[i] for s, v in w.items()), arb(0)) for i in range(6)]
    checks["mixture_alone_nonneg"] = all(certainly_nonneg(a) for a in al)
    acc = {}
    for s, v in w.items():
        cf = coefs(B, s)
        m = (s[3], s[4])
        for abc, c in cf.items():
            acc[(abc, m)] = acc.get((abc, m), arb(0)) + arb(v) * c
    grp = [sum((v * B["cg"][key][i] for key, v in acc.items()), arb(0)) for i in range(len(lams9))]
    checks["mixture_group_nonneg"] = all(certainly_nonneg(g) for g in grp)
    pd = {}
    for side, Ek in (("L", B["EL"]), ("R", B["ER"])):
        for mu in mus:
            d = B["dim6"][mu]
            S = arb_mat(d, d)
            for key, v in acc.items():
                S += v * Ek[key][mu]
            pd[f"{side}{mu}"] = ldl_pd_arb((S + S.transpose()) / 2)
    checks["mixture_pd_every_block_both_sides"] = all(pd.values())
    U = sum((v * cost[s] for s, v in w.items()), fmpq(0))
    checks["cut_nonempty"] = U >= L
    return dict(checks=checks, L=L, U=U, argL=argL, pd=pd)


def main():
    t0 = time.time()
    re = int(sys.argv[1]) if len(sys.argv) > 1 else 50
    with open(CERT) as fh:
        cert = json.load(fh)
    lams9 = [tuple(x) for x in cert["blocks9"]]
    mus = [tuple(x) for x in cert["blocks6"]]
    B = build(re, cert["q_hat"], lams9, mus)
    t1 = time.time()
    res = verify(cert, B, re)
    checks, L, U = res["checks"], res["L"], res["U"]
    ok = all(checks.values())

    def dec(x, n=60):
        return (arb(x)).str(n, radius=False)

    print("checks", checks)
    print(f"q in qhat +/- 1e-{re}:  L_chain = {dec(L)}  <=  g_chain  <=  U_chain = {dec(U)}")
    print(f"width {dec(U - L, 5)}  argmin {res['argL']}  build {t1 - t0:.0f} s  wall {time.time() - t0:.0f} s")

    from qou_substrate.witness import WitnessBuilder  # noqa: PLC0415
    wb = WitnessBuilder("collision-chain-cut-probe", engine="python", start_time=t0)
    wb.set_description(
        "Exact rational cut {L_chain | U_chain} on the chained (pairwise) matrix-test value g_chain for three "
        "bonded particles in H_9(q): Sym E_L, Sym E_R >= 0 on the live H_6 blocks (Markov conditional expectation "
        "H_9 -> H_6 and its strand-flipped twin), alone and group characters >= 0. Valid for every q in a ball "
        "around the 50-digit proton pin; y9, y6 and E are rebuilt in ball arithmetic. Verified from a rational "
        "certificate by exact LDL^T over Q; no float; E in the orthogonal frame. Model units. g_chain is an outer relaxation, so "
        "L_chain is also a lower bound on the full matrix-test value g*. Lean: QOU.Confinement.CollisionSDP "
        "(weak_duality, symmPart_posSemidef_iff).")
    wb.add_parameter("q_hat", cert["q_hat"])
    wb.add_parameter("radius", f"1e-{re}")
    wb.add_parameter("arb_prec_bits", 600)
    wb.add_parameter("blend_eps", cert["blend_eps"][str(re)])
    wb.add_parameter("blend_state", cert["blend_state"])
    for name, passed in checks.items():
        wb.add_assertion(name, bool(passed), True)
    wb.add_data("checks", checks)
    wb.add_data("pd_per_block", res["pd"])
    wb.add_data("L_chain", str(L))
    wb.add_data("U_chain", str(U))
    wb.add_data("L_chain_decimal", dec(L))
    wb.add_data("U_chain_decimal", dec(U))
    wb.add_data("width_decimal", dec(U - L, 5))
    wb.add_data("argmin_lower", res["argL"])
    wb.add_data("all_checks_pass", ok)
    print(f"witness -> {wb.save({"q0Anchor": "independent", "q0AnchorReason": "exact fmpq/arb character arithmetic over Hecke tableaux; no q0 is read"})}")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
