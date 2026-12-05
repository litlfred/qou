"""M1: why the Brunnian coupler drives the coupled centre chart to ~0 at high colour. SHADOW ONLY.

The centre chart is x = (Sum mu r)^2 / ((Sum mu)(Sum mu r^2)), with r_J = t_J/d_J (the E_Z block coefficient) and
mu_J = [J+1] d_J. For 3H (pnn) at colours k = 1..K it prints, for the split word, the coupled word with the real coupler, and
the coupled word with the polar coupler (each R-letter replaced by sign(lambda), q-6j recoupling kept):
  x, the cancellation ratio |Sum mu r| / (Sum_{r>0} mu r - Sum_{r<0} mu r), and S2(coupled)/S2(split) with S2 = Sum mu r^2.
Run from computations/: python3 -I probes/mtower/m1_brunnian_channel_anatomy_probe.py [K]
"""
import os, sys
from functools import lru_cache
HERE = os.path.dirname(os.path.abspath(__file__))
K = int(sys.argv[1]) if len(sys.argv) > 1 else 6
src = open(os.path.join(HERE, "m1_brunnian_weight_probe.py")).read()
src = src[:src.index("for nm, order in")]


def load():
    sys.argv = [os.path.join(HERE, "m1_brunnian_weight_probe.py"), str(K)]
    ns = {"__file__": os.path.join(HERE, "m1_brunnian_weight_probe.py"), "__name__": "m1_w"}
    exec(compile(src, "m1_brunnian_weight_probe.py", "exec"), ns)
    return ns


real, polar = load(), load()
inner = polar["g"]  # namespace of the block route inside the weight probe
arb = inner["arb"]


@lru_cache(maxsize=None)
def lam_u(a, b, c, s):
    return arb(-1) if ((a + b - c) // 2) % 2 else arb(1)


inner["lam"] = lam_u
inner["T"].cache_clear()
mp, br = real["mp"], real["br"]


def stats(t, d, ref_S2=None):
    mu = {J: br(J + 1) * d[J] for J in t}
    r = {J: t[J] / d[J] for J in t}
    S1 = sum(mu[J] * r[J] for J in r)
    S0 = sum(mu.values())
    S2 = sum(mu[J] * r[J] ** 2 for J in r)
    pos = sum(mu[J] * r[J] for J in r if r[J] > 0)
    neg = sum(mu[J] * r[J] for J in r if r[J] < 0)
    return S1 ** 2 / (S0 * S2), abs(S1) / (pos - neg), S2


for k in range(1, K + 1):
    t0, t1, d = real["tj"]("pnn", k)
    _, tu, _ = polar["tj"]("pnn", k)
    x0, c0, s0 = stats(t0, d)
    x1, c1, s1 = stats(t1, d)
    xu, cu, su = stats(tu, d)
    print(f"3H k={k}: split x={mp.nstr(x0, 5)} | real coupler x={mp.nstr(x1, 5)} cancel={mp.nstr(c1, 4)} S2 ratio={mp.nstr(s1 / s0, 4)}"
          f" | polar coupler x={mp.nstr(xu, 5)} cancel={mp.nstr(cu, 4)} S2 ratio={mp.nstr(su / s0, 4)}", flush=True)
