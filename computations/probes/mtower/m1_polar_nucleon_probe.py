"""M1: the polar reading applied to the nucleon words as well as the coupler. SHADOW ONLY.

The engine's nucleon word (E.channel_traces_hecke on X.shift(B9.NUC[Y]), n = 3) is a product of letters
L = (alpha B) sigma_E + (beta / B) sigma_E^{-1} with sigma_E = s_k R, s_k = q^{k(k+2)/2} (checked: the engine's one-letter
channel traces equal s_k times the block route's R traces at k = 1, 2), times A^3. On channel c of the strand pair a letter
is the scalar L_c = alpha B s_k lam_c + beta/(B s_k) lam_c^{-1}, so its polar part is sign(L_c) (polar decomposition
of the letter operator, the same reading as for the coupler letters sigma -> sign(lam)).
Step 1 validates the real nucleon traces against the engine (every channel, k = 1, 2). Step 2 computes u3 for 3H, 3He with
polar nucleons and the polar Brunnian coupler, the split read with polar nucleons, on the same block route.
Run from computations/: python3 -I probes/mtower/m1_polar_nucleon_probe.py [K]
"""
import os, sys
from functools import lru_cache
HERE = os.path.dirname(os.path.abspath(__file__))
K = int(sys.argv[1]) if len(sys.argv) > 1 else 6
src = open(os.path.join(HERE, "m1_brunnian_block_probe.py")).read()
src = src[:src.index("BOR = tuple(")]
sys.argv = [os.path.join(HERE, "m1_brunnian_block_probe.py"), str(K)]
g = {"__file__": os.path.join(HERE, "m1_brunnian_block_probe.py"), "__name__": "b"}
exec(compile(src, "m1_brunnian_block_probe.py", "exec"), g)
E, X, B9, MC, mp, arb = g["E"], g["X"], g["B9"], g["MC"], g["mp"], g["arb"]
lam, U, tri, br, f, tau, H, q = g["lam"], g["U"], g["tri"], g["br"], g["f"], g["tau"], g["H"], g["q"]
Qa = g["Qa"]


def apply_letter(vec, gen, eig, k, J):
    """Apply a letter that is the scalar eig(c) on channel c of strands (gen, gen+1), all colours k."""
    out = {}
    if gen == 0:
        for e, v in vec.items():
            out[e] = out.get(e, 0) + eig(e) * v
        return out
    Uo = U(k, k, k, J)
    for e, v in vec.items():
        for gg, u in Uo[e].items():
            w = u * eig(gg) * v
            for e2, row in Uo.items():
                if gg in row:
                    out[e2] = out.get(e2, 0) + row[gg] * w
    return out


def nucleon_traces(Y, k, polar):
    A, Bf = E.framing(k)
    s = Qa ** (arb(k * (k + 2)) / 2)
    letters = []
    for c, d, gen in X.shift(B9.NUC[Y])[0]:
        beta = -arb(mp.nstr(mp.mpf(d), MC.WORK_DPS)) / H
        alpha = 1 - beta
        cp, cm = alpha * Bf * s, beta / (Bf * s)

        def eig(ch, cp=cp, cm=cm):
            l = lam(k, k, ch, 1)
            v = cp * l + cm / l
            if polar:
                return arb(1) if MC.to_mp(v) > 0 else arb(-1)
            return v
        letters.append((gen, eig))
    out = {}
    for J in range(0, 3 * k + 1):
        es = [e for e in range(0, 2 * k + 1, 2) if tri(e, k, J)]
        if not es:
            continue
        tot = arb(0)
        for e0 in es:
            vec = {e0: arb(1)}
            for gen, eig in letters:
                vec = apply_letter(vec, gen, eig, k, J)
            tot += vec.get(e0, arb(0))
        out[J] = (len(es), (A ** 3) * tot)
    return out


# ---- step 1: validation of the real nucleon against the engine ----
for Y in ("p", "n"):
    for k in (1, 2):
        mine = nucleon_traces(Y, k, False)
        eng = g["nucleon"](Y, k)
        worst = max(abs(MC.to_mp(mine[J][1]) - MC.to_mp(eng[J][1])) for J in eng)
        print(f"validate {Y} k={k}: channels {sorted(eng)} max |mine - engine| = {mp.nstr(worst, 5)}", flush=True)

# ---- step 2: u3 with polar nucleons and the polar coupler ----
@lru_cache(maxsize=None)
def lam_u(a, b, c, s):
    return arb(-1) if ((a + b - c) // 2) % 2 else arb(1)


g["lam"] = lam_u
g["T"].cache_clear()
pol = {}
g["nucleon"] = lambda Y, k: pol.setdefault((Y, k), nucleon_traces(Y, k, True))
BOR = tuple(B9.COUPLERS["B3-Bor"][1])
xs = g["xs"]
for nm, order in (("3H", "pnn"), ("3He", "ppn")):
    u3 = mp.mpf(0)
    for k in range(1, K + 1):
        a, b = xs(order, k, None), xs(order, k, BOR)
        u3 += tau[k] * (f(a) - f(b))
        print(f"{nm} k={k}: polar split x={mp.nstr(a, 8)} polar coupled x={mp.nstr(b, 8)} u3 cum={mp.nstr(u3, 10)}", flush=True)
