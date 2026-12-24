"""M1: u3 with M5's Cauchy-Schwarz share s_k as the Brunnian mixture weight. SHADOW ONLY.

M5 (PR #11701, QOU/MassTheory/CouplerShareCauchySchwarz.lean, probe m5_coupler_cs_share_probe.py) defines
  s_k = tau(S beta)^2 / (tau(S S^T) tau(beta^T beta))  in [0, 1]
in the Markov state, which is positive at real q0 (letters symmetric, block weights [J+1] > 0). Values below are copied
from M5's runs (k <= 7 for 3H, k <= 4 for 3He), not recomputed here. Mixture: split.((1 - s_k) 1 + s_k beta), linear in t_J.
Run from computations/: python3 -I probes/mtower/m1_brunnian_share_weight_probe.py
"""
import os, sys
HERE = os.path.dirname(os.path.abspath(__file__))
src = open(os.path.join(HERE, "m1_brunnian_weight_probe.py")).read()
src = src[:src.index("for nm, order in")]
sys.argv = [os.path.join(HERE, "m1_brunnian_weight_probe.py"), "7"]
g = {"__file__": os.path.join(HERE, "m1_brunnian_weight_probe.py"), "__name__": "m1_w"}
exec(compile(src, "m1_brunnian_weight_probe.py", "exec"), g)
mp, tj, x_of, f, tau = g["mp"], g["tj"], g["x_of"], g["f"], g["tau"]
S = {"3H": ("pnn", ["4.06e-3", "2.09e-9", "5.26e-12", "3.507e-19", "7.456e-30", "6.295e-44", "1.570e-61"]), "3He": ("ppn", ["5.62e-3", "1.32e-9", "2.00e-10", "2.772e-16"])}
for nm, (order, ss) in S.items():
    u = u1 = mp.mpf(0)
    for k, sv in enumerate(ss, start=1):
        w = mp.mpf(sv)
        t0, t1, d = tj(order, k)
        x0 = x_of(t0, d, k)
        tw = {J: (1 - w) * t0[J] + w * t1[J] for J in t0}
        u += tau[k] * (f(x0) - f(x_of(tw, d, k)))
        u1 += tau[k] * (f(x0) - f(x_of(t1, d, k)))
        print(f"{nm} k={k}: s_k={sv}  u3 cum (w=s_k) = {mp.nstr(u, 8)}   (w=1: {mp.nstr(u1, 8)})", flush=True)
