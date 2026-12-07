"""Post-hoc comparison (not a preregistered check): relative change of the total Coulomb energy
E_C^H(Z, A) / E_C^U(Z, A) - 1 for the members of the mirror pairs A = 5..11, H+ arm."""
import flint
import probe as p
mp = p.mp
flint.ctx.prec = p.PREC
q0 = p.P.q_at(dps=p.P.WORK_DPS)
qa = flint.arb(mp.nstr(q0, 120))
# E ratio is independent of the overall length scale when a scales with d: keep the main-arm ratio a/d = 1/3
d, a = flint.arb(3) / 2, flint.arb(1) / 2
one = flint.arb(1)
for A in (5, 7, 9, 11):
    pts = p.L.fcc_ball(A)
    V = {}
    for i in range(A):
        for j in range(i + 1, A):
            s = sum((pts[i][k] - pts[j][k]) ** 2 for k in range(3))
            V[i, j] = p.V_arb(d * (flint.arb(s) / 2).sqrt(), a, one, one)
    S = sum(V.values())
    for Z in ((A - 1) // 2, (A + 1) // 2):
        W, *_ = p.weights(A, Z, p.F_arb(qa))
        EH = sum(W[i][j] * v for (i, j), v in V.items())
        EU = flint.arb(Z * (Z - 1)) / (A * (A - 1)) * S
        print(f"A={A:>2} Z={Z}: E_H/E_U - 1 = {mp.nstr(100 * p.to_mp(EH / EU - 1), 4)} %", flush=True)
