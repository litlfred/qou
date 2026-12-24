"""Post-hoc (NOT preregistered) heavy-A estimate: product-form weights w_ij = wbar (1+δ_i)(1+δ_j)/norm
with the observed linear ramp δ_i = e_lo + (e_hi-e_lo) i/(A-1) along the fcc_ball strand order.
Validated against the exact Hecke E_C ratio at A = 11, 13 first. Point-sum geometry of the main arm."""
import probe as p
mp = p.mp
import flint
flint.ctx.prec = p.PREC
d, a = flint.arb(3) / 2, flint.arb(1) / 2
one = flint.arb(1)


def ratio(A, Z, e_lo, e_hi):
    pts = p.L.fcc_ball(A)
    dl = [e_lo + (e_hi - e_lo) * flint.arb(i) / (A - 1) for i in range(A)]
    num = den = S = flint.arb(0)
    for i in range(A):
        for j in range(i + 1, A):
            s = sum((pts[i][k] - pts[j][k]) ** 2 for k in range(3))
            v = p.V_arb(d * (flint.arb(s) / 2).sqrt(), a, one, one)
            f = (1 + dl[i]) * (1 + dl[j])
            num += f * v; den += f; S += v
    npairs = A * (A - 1) // 2
    return p.to_mp((num / den * npairs) / S - 1)   # total pair weight fixed (Lean theorem 1)


# exact end values observed (followups.out.txt): Z+1 member
for A, Z, lo, hi, exact in ((11, 6, "-0.0833", "0.0893", "-0.6327"), (13, 7, "-0.0857", "0.0919", None)):
    print(f"A={A} ramp estimate {mp.nstr(100 * ratio(A, Z, flint.arb(lo), flint.arb(hi)), 4)} %  exact {exact} %")
for A in (40, 90, 140, 208):
    print(f"A={A} ramp ±9 %: {mp.nstr(100 * ratio(A, A // 2, -flint.arb(9) / 100, flint.arb(9) / 100), 4)} %", flush=True)
