"""M1: u3 at the unitary shadow point q = exp(i log q0). SHADOW ONLY: q0 is unchanged and nothing is wired.

Every ingredient is the production formula read at the unitary point, with no new choice:
- nucleon words: X.shift(B9.NUC[Y]); each letter has d in {0, -h, -h/2}, i.e. (alpha, beta) in {(1,0), (0,1), (1/2,1/2)},
  and the engine letter alpha B s R + (beta/(B s)) R^{-1} with B s = 1/theta_k, theta_k the curl (ribbon twist) of R on
  V_k (x) V_k (checked against the engine's B and s_k = q^{k(k+2)/2} at real q0 below);
- coupler: F9c's B3-Bor with the R-letters;
- chart: x = |Sum [J+1] t_J|^2 / ([k+1]^9 Sum [J+1] |t_J|^2 / d_J), the E_Z^dagger E_Z form;
- slot f: the defining series f(x) = Sum_{n>=1} (-1)^{n-1} x^n / (n [n]_q) (Lean formalSlotFSeries), which converges for
  0 <= x < 1 at |q| = 1 ([n]_q = sin(n theta)/sin(theta) real); tower weights tau_k = [k+1]/[2]^k.
Run from computations/: python3 -I probes/mtower/m1_unitary_q_u3_probe.py [K]
"""
import os, sys
HERE = os.path.dirname(os.path.abspath(__file__))
K = int(sys.argv[1]) if len(sys.argv) > 1 else 4
src = open(os.path.join(HERE, "m1_unitary_q_probe.py")).read()
src = src[:src.index("# validation against the engine")]
sys.argv = [os.path.join(HERE, "m1_unitary_q_probe.py"), str(K)]
u = {"__file__": os.path.join(HERE, "m1_unitary_q_probe.py"), "__name__": "uq"}
exec(compile(src, "m1_unitary_q_probe.py", "exec"), u)
mp, MC, B9, tri, g = u["mp"], u["MC"], u["B9"], u["tri"], u["g"]
qn, lamc, Uc, apply3, reset, Qc = u["qn"], u["lamc"], u["Uc"], u["apply"], u["reset"], u["Qc"]
X, E = g["X"], g["E"]


def curl(k):
    return sum(qn(c + 1) * lamc(k, k, c, 1) for c in range(0, 2 * k + 1, 2)) / qn(k + 1)


def letter_apply(vec, gen, eig, k, J):
    out = {}
    if gen == 0:
        for e, v in vec.items():
            out[e] = out.get(e, 0) + eig(e) * v
        return out
    Uo = Uc(k, k, k, J)
    for e, v in vec.items():
        for f, w0 in Uo[e].items():
            w = w0 * eig(f) * v
            for e2, row in Uo.items():
                if f in row:
                    out[e2] = out.get(e2, 0) + row[f] * w
    return out


def nucleon(Y, k):
    th = curl(k)
    h = Qc[0] - 1 / Qc[0]
    letters = []
    for c, d, gen in X.shift(B9.NUC[Y])[0]:
        dm = mp.mpf(d) / (mp.mpf(q0) - 1 / mp.mpf(q0))  # d/h at q0: 0, -1 or -1/2 (exact form, q-independent)
        beta = -mp.nint(2 * dm) / 2
        alpha = 1 - beta
        letters.append((gen, lambda ch, a=alpha, b=beta: a * lamc(k, k, ch, 1) / th + b * th / lamc(k, k, ch, 1)))
    out = {}
    for J in range(0, 3 * k + 1):
        es = [e for e in range(0, 2 * k + 1, 2) if tri(e, k, J)]
        if not es:
            continue
        tot = 0
        for e0 in es:
            vec = {e0: mp.mpf(1)}
            for gen, eig in letters:
                vec = letter_apply(vec, gen, eig, k, J)
            tot += vec.get(e0, 0)
        out[J] = (len(es), tot)
    return out


def T(J1, J2, J3, J, word):
    es = [e for e in range(abs(J1 - J2), J1 + J2 + 1, 2) if tri(e, J3, J)]
    tot = 0
    for e0 in es:
        vec, cols = {e0: mp.mpf(1)}, (J1, J2, J3)
        for gen, s in word:
            vec, cols = apply3(vec, cols, gen, s, J)
        tot += vec.get(e0, 0)
    return tot, len(es)


def xs(order, k, word):
    chs = [nucleon(Y, k) for Y in order]
    tJ, dJ = {}, {}
    for J1, (d1, t1) in chs[0].items():
        for J2, (d2, t2) in chs[1].items():
            for J3, (d3, t3) in chs[2].items():
                for J in range(0, J1 + J2 + J3 + 1):
                    tr, m = T(J1, J2, J3, J, word) if word else (None, None)
                    es = [e for e in range(abs(J1 - J2), J1 + J2 + 1, 2) if tri(e, J3, J)]
                    if not es:
                        continue
                    tJ[J] = tJ.get(J, 0) + t1 * t2 * t3 * (tr if word else len(es))
                    dJ[J] = dJ.get(J, 0) + d1 * d2 * d3 * len(es)
    Jk = sum(qn(J + 1) * tJ[J] for J in tJ)
    num = sum(qn(J + 1) * abs(tJ[J]) ** 2 / dJ[J] for J in tJ)
    return mp.re(abs(Jk) ** 2 / (qn(k + 1) ** 9 * num))


def f_series(x):
    tot, xp = mp.mpf(0), mp.mpf(1)
    for n in range(1, 20000):
        xp *= -x
        term = -xp / (n * mp.re(qn(n)))
        tot += term
        if abs(term) < mp.mpf(10) ** -30 and n > 50:
            return tot
    raise ValueError("slot series did not converge")


q0 = g["q"]
# check B s = 1/curl at real q0 against the engine's framing
reset(mp.mpf(q0))
for k in (1, 2, 3):
    A, Bf = E.framing(k)
    s = mp.mpf(q0) ** (mp.mpf(k * (k + 2)) / 2)
    print(f"real q0 k={k}: B*s = {mp.nstr(MC.to_mp(Bf) * s, 12)}  1/curl = {mp.nstr(1 / curl(k), 12)}", flush=True)
# validate the nucleon traces against the engine at real q0 (up to the overall scalar A^3)
for Y in ("p", "n"):
    for k in (1, 2):
        mine, eng = nucleon(Y, k), g["nucleon"](Y, k)
        A, _ = E.framing(k)
        worst = max(abs(MC.to_mp(A) ** 3 * mine[J][1] - MC.to_mp(eng[J][1])) for J in eng)
        print(f"real q0 validate {Y} k={k}: max |A^3 mine - engine| = {mp.nstr(worst, 5)}", flush=True)

theta = mp.log(mp.mpf(q0))
reset(mp.expj(theta))
BOR = tuple(B9.COUPLERS["B3-Bor"][1])
for nm, order in (("3H", "pnn"), ("3He", "ppn")):
    u3 = mp.mpf(0)
    for k in range(1, K + 1):
        tau = mp.re(qn(k + 1) / qn(2) ** k)
        a, b = xs(order, k, None), xs(order, k, BOR)
        u3 += tau * (f_series(a) - f_series(b))
        print(f"unitary {nm} k={k}: tau={mp.nstr(tau, 6)} x(split)={mp.nstr(a, 8)} x(+Bor)={mp.nstr(b, 8)} u3 cum={mp.nstr(u3, 10)}", flush=True)
