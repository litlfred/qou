"""Uehling 5π/48 Lamb term at α(Zα)⁵: exact check of P2 and P3 (PREREGISTRATION.md).

Exact sympy; units m = 1, κ = Zα. The Uehling potential in spectral form,
    V_U(r) = -(κ/r)(2α/3π) ∫₁^∞ du e^{-2ur} w(u)/u²,  w(u) = (1 + 1/(2u²)) √(u² - 1),
is averaged over the exact Schrödinger-Coulomb densities |ψ_nl|² and expanded in κ.
No measured value enters P2. P3 converts to MHz with comparison-scale constants, in `arb` balls (python-flint), so its
error bound is proved.
"""
import json
from pathlib import Path
import sys
import sympy as sp
from sympy.physics.hydrogen import R_nl

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
_SUBSTRATE_PY = ROOT / "tools" / "qou-substrate" / "python"
if _SUBSTRATE_PY.is_dir() and str(_SUBSTRATE_PY) not in sys.path:
    sys.path.insert(0, str(_SUBSTRATE_PY))
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402

u, r, s, th, k = sp.symbols("u r s theta kappa", positive=True)
w = (1 + 1 / (2 * u**2)) * sp.sqrt(u**2 - 1)

# P2a: the two u-moments, directly and by u = 1/s.
contact_moment = sp.simplify(sp.integrate(w / u**4, (u, 1, sp.oo)))
J = sp.simplify(sp.integrate(w / u**5, (u, 1, sp.oo)))
J_s = sp.simplify(sp.integrate((1 + s**2 / 2) * s**2 * sp.sqrt(1 - s**2), (s, 0, 1)))
# s = sin θ, √(1 - s²) ds = cos²θ dθ
A = sp.integrate(sp.sin(th)**2 * sp.cos(th)**2, (th, 0, sp.pi / 2))
B = sp.integrate(sp.sin(th)**4 * sp.cos(th)**2, (th, 0, sp.pi / 2))

# P2b: ring certificates of L2 with D θ = 1, D s = c, D c = -s.
# F2 as preregistered, 24θ - 12(sc³ - s³c) - 64s³c³, is NOT an antiderivative (algebra slip in the
# preregistration; its endpoint value 12π was right). The corrected certificate is used here and in
# the Lean; the preregistered form is kept, checked, and reported as failed.
S, C = sp.sin(th), sp.cos(th)
F1 = 4 * th - 4 * (S * C**3 - S**3 * C)
F2_prereg = 24 * th - 12 * (S * C**3 - S**3 * C) - 64 * S**3 * C**3
F2 = 24 * th + 64 * S**5 * C - 32 * S * C + 8 * (S * C**3 - S**3 * C)
cert2_prereg = sp.simplify(sp.diff(F2_prereg, th) - 384 * S**4 * C**2) == 0
cert1 = sp.simplify(sp.diff(F1, th) - 32 * S**2 * C**2) == 0
cert2 = sp.simplify(sp.diff(F2, th) - 384 * S**4 * C**2) == 0
end1 = sp.simplify(F1.subs(th, sp.pi / 2) - F1.subs(th, 0))
end2 = sp.simplify(F2.subs(th, sp.pi / 2) - F2.subs(th, 0))


def coeffs(n, l):
    """Coefficients of κ⁴ and κ⁵ in ⟨V_U⟩ / α, in units κ^p/(π n³)."""
    dens = R_nl(n, l, r, k) ** 2 / (4 * sp.pi)          # angular average of |ψ|²
    # ∫ d³r |ψ|² e^{-2ur}/r, closed form in u and κ
    inner = sp.integrate(4 * sp.pi * r * dens * sp.exp(-2 * u * r), (r, 0, sp.oo))
    ser = sp.series(inner, k, 0, 6).removeO()
    out = {}
    for p in (4, 5):
        c_k = sp.simplify(ser.coeff(k, p - 1))           # V_U carries one more κ
        val = sp.simplify(-sp.Rational(2, 3) / sp.pi * sp.integrate(sp.expand(c_k * w / u**2), (u, 1, sp.oo)))
        out[p] = sp.nsimplify(sp.simplify(val * sp.pi * n**3))
    return out


states = {"1S": (1, 0), "2S": (2, 0), "3S": (3, 0), "2P": (2, 1)}
co = {name: coeffs(*nl) for name, nl in states.items()}

# P3: size for 2S1/2 - 2P1/2 in hydrogen, comparison scale only.
from flint import arb, ctx
ctx.dps = 40
inv_alpha = arb("137.03599917369576068")   # corpus Form C value
alpha = 1 / inv_alpha
mp_me = arb("1836.15267343")               # CODATA 2022, comparison scale
mec2_h_Hz = arb("1.2355899651e20")         # m_e c^2 / h, CODATA 2022, comparison scale
red = (mp_me / (1 + mp_me)) ** 3
unit5_MHz = alpha * alpha**5 * mec2_h_Hz * red / (arb.pi() * 8) / arb(10) ** 6
ratio = sp.Rational(sp.simplify((co["2S"][5] - co["2P"][5]) / sp.pi))      # 5/48, exact
dE5 = unit5_MHz * arb.pi() * arb(ratio.p) / ratio.q
lamb_lo = arb("1050.559")                  # repo-derived α(Zα)⁴ order (thread budget)

out = {
    "q0Anchor": "independent",
    "contact_moment": str(contact_moment),
    "J": str(J), "J_by_s": str(J_s), "A": str(A), "B": str(B),
    "cert_L2": [bool(cert1), str(end1), bool(cert2), str(end2)],
    "cert_L2_F2_as_preregistered": bool(cert2_prereg),
    "coefficients": {n: {"Za4": str(v[4]), "Za5": str(v[5])} for n, v in co.items()},
    "dE5_2S_minus_2P_MHz": dE5.str(12, radius=False),
    "dE5_arithmetic_error_bound_MHz": (dE5.rad() * arb("1.01")).str(3, radius=False),
    "lamb_derived_before_MHz": lamb_lo.str(7, radius=False),
    "lamb_derived_after_MHz": (lamb_lo + dE5).str(10, radius=False),
    "experiment_MHz": "1057.845(9)",
}
five = 5 * sp.pi / 48
out["P2_held"] = (J == 5 * sp.pi / 64 and A == sp.pi / 16 and B == sp.pi / 32 and J_s == J and contact_moment == sp.Rational(2, 5)
                  and cert1 and cert2 and end1 == 2 * sp.pi and end2 == 12 * sp.pi
                  and all(sp.simplify(co[n][5] - five) == 0 for n in ("1S", "2S", "3S"))
                  and all(co[n][4] == sp.Rational(-4, 15) for n in ("1S", "2S", "3S"))
                  and co["2P"][4] == 0 and co["2P"][5] == 0)
out["P3_held"] = bool(abs(dE5 - arb("0.2425")) <= arb("0.0005"))
out["scriptFile"] = "computations/probes/lamb_uehling_a50/uehling_a50_probe.py"
out["q0AnchorReason"] = (
    "exact SymPy Uehling moments plus comparison-scale CODATA/Form-C MHz conversion; never reads q0"
)
WitnessBuilder.stamp_staleness_metadata(
    out, script_path=__file__, engine="sympy", q0_anchor=False
)
print(json.dumps(out, indent=2, ensure_ascii=False))
atomic_write_json(HERE / "uehling-a50.witness.json", out, indent=2, ensure_ascii=False)
