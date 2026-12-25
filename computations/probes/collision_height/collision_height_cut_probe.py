"""Verify the matrix-test collision-height certificate for three bonded particles (A = 3) over a q-ball.

The certificate (a3-matrix-test-certificate.json, rationals only) holds a dual (mu >= 0, Yhat_lambda) and a
primal mixture (weights).  This probe checks it without trusting the solver that produced it:

  * Yhat_lambda is PSD exactly over Q (LDL^T with rational pivots), mu >= 0, weights >= 0 summing to 1.
  * The seminormal form M_s(q), Gram form G = D^2 and the 243 basis words V0^a V1^b V2^c B0^m0 B1^m1 are
    rebuilt in ball arithmetic (arb) for every q in [qhat - r, qhat + r]; the cubic V^3 = 1 + h^2 V - h^2 V^2
    is used to expand V^k.  By the seminormal congruence (QOU.Confinement.CollisionSDP.symmPart_posSemidef_iff)
    the matrix test is sym(M_s G) >= 0.
  * Lower bound: g_L = min_s lower(c(s) - mu.a(s) - sum_lambda tr(Yhat W_s G)), valid for every q in the ball
    (weak_duality).
  * Upper bound: the mixture is certainly positive definite on every live block and its alone characters are
    certainly >= 0 for every q in the ball, so g*(q) <= g_R = sum_s w_s c(s).

Model quantities; q enters as the rational 50-digit pin plus a declared radius.  No float.
usage: python3 collision_height_cut_probe.py [radius exponent e, r = 10^-e; default 50]"""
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
flint.ctx.prec = 600


def Q(s):
    if "/" in s:
        a, b = s.split("/")
        return fmpq(int(a), int(b))
    return fmpq(int(s))


def main():
    t0 = time.time()
    RE = int(sys.argv[1]) if len(sys.argv) > 1 else 50
    cert = json.load(open(HERE / "a3-matrix-test-certificate.json"))
    num, _, frac = cert["q_hat"].partition(".")
    qhat = fmpq(int(num + frac), 10 ** len(frac))
    q = arb(arb(qhat), arb(fmpq(1, 10 ** RE)))
    h = q - 1 / q
    h2 = h * h
    one = arb(1)

    def eye(d):
        m = arb_mat(d, d)
        for i in range(d):
            m[i, i] = one
        return m

    def tr(m):
        return sum((m[i, i] for i in range(m.nrows())), arb(0))

    def seminormal(lam):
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

    def vmat(sig, d, g):
        return sig[g] * (sig[g + 1] - h * eye(d))

    live = [tuple(b) for b in cert["blocks"]]
    blocks = []
    for lam in live:
        sig, d, D2 = seminormal(lam)
        G = arb_mat(d, d)
        for i in range(d):
            G[i, i] = D2[i]
        I = eye(d)
        V = [vmat(sig, d, 3 * i) for i in range(3)]
        Vp = [[I, v, v * v] for v in V]
        B = [vmat(sig, d, 3 * b + 2) * vmat(sig, d, 3 * b + 1) for b in range(2)]
        Bp = [[I, b, b * b, b * b * b] for b in B]
        P3 = {abc: Vp[0][abc[0]] * Vp[1][abc[1]] * Vp[2][abc[2]] for abc in product(range(3), repeat=3)}
        Qm = {m: Bp[0][m[0]] * Bp[1][m[1]] for m in product(range(1, 4), repeat=2)}
        blocks.append(dict(d=d, G=G, W={(abc, m): P3[abc] * Qm[m] for abc in P3 for m in Qm}))

    def chi3(k):
        out = []
        for lam in [(3,), (2, 1)]:
            sig, d, _ = seminormal(lam)
            m, v = eye(d), vmat(sig, d, 0)
            for _ in range(k):
                m = m * v
            out.append(tr(m))
        return out

    chi1 = {k: chi3(k) for k in range(7)}

    def pcoef(k):  # V^k = p0 + p1 V + p2 V^2 from V^3 = 1 + h^2 V - h^2 V^2
        p = (one, arb(0), arb(0))
        for _ in range(k):
            p = (p[2], p[0] + h2 * p[2], p[1] - h2 * p[2])
        return p

    def coefs(s):
        pk = [pcoef(s[i]) for i in range(3)]
        return {abc: pk[0][abc[0]] * pk[1][abc[1]] * pk[2][abc[2]] for abc in product(range(3), repeat=3)}

    def alone(s):
        return chi1[s[0]] + chi1[s[1]] + chi1[s[2]]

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

    checks = {}
    mu = [Q(u) for u in cert["mu"]]
    checks["mu_nonneg"] = all(u >= 0 for u in mu)
    Yq = [[[Q(x) for x in row] for row in Y] for Y in cert["Yhat"]]
    checks["Yhat_symmetric"] = all(Y[i][j] == Y[j][i] for Y in Yq for i in range(len(Y)) for j in range(len(Y)))
    checks["Yhat_psd_over_Q"] = all(ldl_psd_q(Y) for Y in Yq)
    Ya = []
    for Y in Yq:
        A = arb_mat(len(Y), len(Y))
        for i in range(len(Y)):
            for j in range(len(Y)):
                A[i, j] = arb(Y[i][j])
        Ya.append(A)
    cost = {tuple(map(int, k.split(","))): v for k, v in cert["cost"].items()}
    states = sorted(cost)
    tW = {key: sum((tr(Ya[b] * blk["W"][key] * blk["G"]) for b, blk in enumerate(blocks)), arb(0)) for key in blocks[0]["W"]}
    low = {}
    for s in states:
        cf = coefs(s)
        m = (s[3], s[4])
        H = arb(cost[s]) - sum((arb(u) * a for u, a in zip(mu, alone(s))), arb(0)) - sum((cf[abc] * tW[(abc, m)] for abc in cf), arb(0))
        low[s] = tofq(H.lower())
    gL = min(low.values())
    argL = [list(s) for s in states if low[s] == gL]
    w = {tuple(map(int, k.split(","))): Q(v) for k, v in cert["weights"].items()}
    checks["weights_nonneg"] = all(v >= 0 for v in w.values())
    checks["weights_sum_one"] = sum(w.values(), fmpq(0)) == 1
    checks["weights_in_state_set"] = all(s in cost for s in w)
    al = [sum((arb(v) * alone(s)[i] for s, v in w.items()), arb(0)) for i in range(6)]
    checks["mixture_alone_nonneg"] = all(a > 0 or tofq(a.lower()) >= 0 for a in al)
    acc = {}
    for s, v in w.items():
        cf = coefs(s)
        m = (s[3], s[4])
        for abc, c in cf.items():
            acc[(abc, m)] = acc.get((abc, m), arb(0)) + arb(v) * c
    pd = []
    for blk in blocks:
        S = arb_mat(blk["d"], blk["d"])
        for key, v in acc.items():
            S += v * blk["W"][key]
        T = S * blk["G"]
        pd.append(ldl_pd_arb((T + T.transpose()) / 2))
    checks["mixture_pd_every_block"] = all(pd)
    gR = sum((v * cost[s] for s, v in w.items()), fmpq(0))
    checks["cut_nonempty"] = gR >= gL
    ok = all(checks.values())

    def dec(x, n=60):
        return (arb(x)).str(n, radius=False)

    print("checks", checks)
    print(f"q in qhat +/- 1e-{RE}:  g_L = {dec(gL)}  <=  g*  <=  g_R = {dec(gR)}")
    print(f"width {dec(gR - gL, 5)}  argmin {argL}  wall {time.time() - t0:.0f} s")

    from qou_substrate.witness import WitnessBuilder  # noqa: PLC0415
    wb = WitnessBuilder("collision-height-cut-probe", engine="python", start_time=t0)
    wb.set_description(
        "Exact rational cut {g_L | g_R} on the matrix-test (reading 2) dual value g* for three bonded particles "
        "in H_9(q), valid for every q in a ball around the 50-digit proton pin. Verified from a rational "
        "certificate by exact LDL^T over Q and ball arithmetic in q; no float. Model units. "
        "Lean: QOU.Confinement.CollisionSDP (weak_duality, symmPart_posSemidef_iff).")
    wb.add_parameter("q_hat", cert["q_hat"])
    wb.add_parameter("radius", f"1e-{RE}")
    wb.add_parameter("arb_prec_bits", 600)
    wb.add_parameter("blend_eps", cert["blend_eps"])
    wb.add_data("checks", checks)
    for name, ok_ in checks.items():          # the checks are the claim (qou-vfy1)
        wb.add_assertion(name, "true" if ok_ else "false", "true")
    wb.add_data("g_L", str(gL))
    wb.add_data("g_R", str(gR))
    wb.add_data("g_L_decimal", dec(gL))
    wb.add_data("g_R_decimal", dec(gR))
    wb.add_data("width_decimal", dec(gR - gL, 5))
    wb.add_data("argmin_lower", argL)
    wb.add_data("all_checks_pass", ok)
    print(f"witness -> {wb.save({"q0Anchor": "independent", "q0AnchorReason": "exact fmpq/arb character arithmetic over Hecke tableaux; no q0 is read"})}")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
