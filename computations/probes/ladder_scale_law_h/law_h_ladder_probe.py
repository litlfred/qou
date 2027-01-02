"""Pauli-ladder scale from the Law H density (local-density average of eps_F). See PREREGISTRATION.md.

Scope (a), nothing wired. g(A) = (1/A) * integral rho (rho/rho_core)^(2/3) d^3r for the Helm density (uniform core
R0 = c_fcc lambda_pi A^(1/3), Gaussian fold sigma from Law H's anchor c_eq(3) = q0^2). AME enters only via `need`.
"""
import json, os, random, sys
import mpmath as mp
here = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(here, "..", "..", ".."))
sys.path.insert(0, os.path.join(ROOT, "computations"))
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj  # noqa: E402,F401
from qou_substrate.witness import _mpf_strict_json_default, q0_stamped  # noqa: E402
set_compute_dps(80)
from coulomb_energy import cell_coefficient  # noqa: E402  (q0^2, production)

q0sq = mp.mpf(cell_coefficient("q0sq"))
c_fcc = (mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) ** (mp.mpf(1) / 3) * mp.mpf(3) / 2
s5 = mp.cbrt(9) * (q0sq ** 2 - c_fcc ** 2)          # 5 sigma^2 / lambda^2  (lambda units below)
sig = mp.sqrt(s5 / 5)
A_FCC = mp.mpf(json.load(open(os.path.join(ROOT, "computations/pauli-ladder-conditional.witness.json")))["data"]["inputs"]["a_kin_MeV"])

from flint import acb, arb, ctx  # noqa: E402  (certified ball integration; replaces plain quadrature)
ctx.prec = 280                                        # about 84 decimal digits
_m2a = lambda x: arb(mp.nstr(x, 90))
SIG = _m2a(sig); SQ2 = arb(2).sqrt(); PI = arb.pi()

def _helm(z, R0):                                     # Helm density / rho_core as an analytic function of z
    s2 = SQ2 * SIG
    # erf(a) + erf(b) written as erfc((z-R0)/s2) - erfc((z+R0)/s2): no cancellation of the 1s in the tail
    return (((z - R0) / s2).erfc() - ((z + R0) / s2).erfc()) / 2 + \
        SIG / ((2 * PI).sqrt() * z) * ((-(R0 + z) ** 2 / (2 * SIG ** 2)).exp() - (-(R0 - z) ** 2 / (2 * SIG ** 2)).exp())
EPS = arb("1e-30")
_g = {}
_CACHE = os.path.join(here, 'g-cache.json')
_disk = json.load(open(_CACHE)) if os.path.exists(_CACHE) else {}
def g(A):
    """g(A) = (1/A) int rho (rho/rho_core)^(2/3) as a certified ball. [0, EPS] is bounded by 4 pi EPS^3/3 (h <= 1);
    the tail beyond R0 + 40 sigma is below exp(-790) and added to the radius."""
    if A in _g: return _g[A]
    if str(A) in _disk:
        d = _disk[str(A)]; _g[A] = (mp.mpf(d[0]), mp.mpf(d[1]), arb(d[2])); return _g[A]
    R0 = _m2a(c_fcc) * arb(A).root(3); top = R0 + 40 * SIG
    def f53(z, an):
        h = _helm(z, acb(R0))
        if an and not (h.real > 0):                   # z^(5/3) is analytic only off the cut; signal it to acb
            return acb("nan")
        return 4 * PI * z * z * h ** (acb(5) / 3)
    f1 = lambda z, an: 4 * PI * z * z * _helm(z, acb(R0))
    vol = 4 * PI * R0 ** 3 / 3
    pad = 4 * PI * EPS ** 3 / 3 + arb("1e-300")
    cuts = [EPS, R0, R0 + 8 * SIG, top]
    I = lambda fn: sum((acb.integral(fn, acb(a), acb(b), eval_limit=10 ** 6, deg_limit=200).real
                        for a, b in zip(cuts, cuts[1:])), arb(0))
    num = I(f53) + arb(0, pad)
    norm = I(f1) + arb(0, pad)
    gb = num / vol
    _g[A] = (mp.mpf(gb.mid().str(85, radius=False)), mp.mpf((norm / vol).mid().str(85, radius=False)), gb.rad())
    _disk[str(A)] = [mp.nstr(_g[A][0], 85), mp.nstr(_g[A][1], 85), gb.rad().str(15, radius=False)]
    _awj(_CACHE, _disk, indent=0)
    return _g[A]

rows = json.load(open(os.path.join(ROOT, "computations/probes/g2_twist_isospin_slope/per_row.json")))
f = lambda x: mp.mpf(str(x))
r0 = [f(x["need"]) - f(x["model"]) for x in rows]; P = [f(x["pauli"]) for x in rows]
G = [g(x["A"])[0] for x in rows]
norm_err = max(abs(v[1] - 1) for v in _g.values())
LH = [p * gg for p, gg in zip(P, G)]
sse = lambda s: mp.fsum((y - v) ** 2 for y, v in zip(r0, s))
fixed = lambda a: [p * a / A_FCC for p in P]
K = {"K1_fcc": A_FCC, "K2_sphere": A_FCC * c_fcc ** 2}
rng = random.Random(20261207)
dec = [sse(fixed(mp.e ** (mp.log(30) * mp.mpf(rng.random())))) for _ in range(2000)]
sLH = sse(LH)
As = sorted(_g)
res = {"sigma_over_lambda": mp.nstr(sig, 20), "c_fcc": mp.nstr(c_fcc, 20), "max_normalisation_error": mp.nstr(norm_err, 5), "max_certified_radius_g": mp.nstr(max(mp.mpf(v[2].str(15, radius=False) if hasattr(v[2], "str") else str(v[2])) for v in _g.values()), 5),
       "g_by_A": {str(A): mp.nstr(_g[A][0], 10) for A in [a for a in As if a in (6, 16, 28, 40, 65, 100, 120, 150, 200, 250)] },
       "a_eff_mean_MeV": mp.nstr(A_FCC * mp.fsum(G) / len(G), 10),
       "SSE": {"L_H": mp.nstr(sLH, 8), **{k: mp.nstr(sse(fixed(a)), 8) for k, a in K.items()}, "none": mp.nstr(sse([0] * len(r0)), 8)},
       "pct_decoys_worse_L_H": mp.nstr(mp.mpf(sum(1 for d in dec if d > sLH)) / len(dec), 4)}
mono = all(_g[As[i]][0] < _g[As[i + 1]][0] for i in range(len(As) - 1))
held = {"H1": all(0 < _g[a][0] < 1 for a in As) and mono,
        "H2": 7 <= A_FCC * mp.fsum(G) / len(G) <= 10,
        "H3": sLH < sse(fixed(K["K1_fcc"])), "H4": not (sLH < sse(fixed(K["K2_sphere"]))),
        "H5": mp.mpf(res["pct_decoys_worse_L_H"]) >= mp.mpf("0.95")}
print(json.dumps(res, indent=1, default=_mpf_strict_json_default)); print(held)
_awj(os.path.join(here, "law-h-ladder.witness.json"), q0_stamped({"results": res, "predictions_held": held,
                      "inputs_note": "per_row.json float64 comparison rows; g(A) by certified ball integration (python-flint acb.integral, 280 bits); scoring at 80 dps",
                      "scope": "(a) diagnostic; nothing wired"}, "proton"), indent=1, default=_mpf_strict_json_default)
