"""M1: why the split nucleus's centre chart is high at k >= 4 (fusion gain). SHADOW ONLY.

For 3H (pnn) at k = 1..K prints each nucleon's own 3-strand centre chart x(p), x(n), the product x(p) x(n)^2 and the chart
of the split word p (x) n (x) n on 9 strands. Data processing (Lean CentreFusionDataProcessing.chiSum_fused_le_mul) gives
x(split) >= x(p) x(n)^2; the ratio is the fusion gain. Also prints the proton's block coefficients r_J = t_J/d_J.
Run from computations/: python3 -I probes/mtower/m1_split_chart_fusion_gain_probe.py [K]
"""
import os, sys
HERE = os.path.dirname(os.path.abspath(__file__))
K = int(sys.argv[1]) if len(sys.argv) > 1 else 8
src = open(os.path.join(HERE, "m1_brunnian_weight_probe.py")).read()
src = src[:src.index("for nm, order in")]
sys.argv = [os.path.join(HERE, "m1_brunnian_weight_probe.py"), str(K)]
g = {"__file__": os.path.join(HERE, "m1_brunnian_weight_probe.py"), "__name__": "m1_w"}
exec(compile(src, "w", "exec"), g)
mp, tj, br, nucleon, MC = g["mp"], g["tj"], g["br"], g["nucleon"], g["MC"]
def xn(Y, k):
    ch = nucleon(Y, k)
    S1 = S0 = S2 = mp.mpf(0); rs = {}
    for J, (d, t) in ch.items():
        d, t = (mp.mpf(d) if isinstance(d, int) else MC.to_mp(d)), MC.to_mp(t); mu = br(J + 1) * d; r = t / d; rs[J] = r
        S1 += mu * r; S0 += mu; S2 += mu * r * r
    return S1 ** 2 / (S0 * S2), rs
for k in range(1, K + 1):
    xp, rp = xn("p", k); xnn, rn = xn("n", k)
    t0, t1, d = tj("pnn", k)
    mu = {J: br(J + 1) * d[J] for J in t0}; r = {J: t0[J] / d[J] for J in t0}
    x = sum(mu[J]*r[J] for J in r)**2/(sum(mu.values())*sum(mu[J]*r[J]**2 for J in r))
    print(f"3H k={k}: gain={mp.nstr(x/(xp*xnn*xnn),4)} x(p)={mp.nstr(xp,5)} x(n)={mp.nstr(xnn,5)} prod={mp.nstr(xp*xnn*xnn,5)} x(split pnn)={mp.nstr(x,5)}  r(p)=" + " ".join(f"{J}:{mp.nstr(v,3)}" for J, v in sorted(rp.items())), flush=True)
