"""R0: hydrogenic alpha^2 Z^4 coefficient of the ionisation energy of a valence
level nl, (2J+1)-weighted centroid, exact rational. Gate G1 checks it against
the alpha^2 term of the exact Dirac energy, expanded symbolically."""
import json
from pathlib import Path
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-3f7a)
from qou_substrate.witness import atomic_write_json  # writes the witness itself (I14 scriptFile)
from fractions import Fraction as F
import sympy as sp


def r0(n, l):
    c = F(1) if l == 0 else F(2, 2 * l + 1)
    return F(1, 2 * n ** 3) * (c - F(3, 4 * n))


def dirac_alpha2(n, j):
    """alpha^2 Z^4 coefficient of -(E_Dirac - E_Schr) in hartree (binding increase)."""
    a, Z = sp.symbols("a Z", positive=True)
    k = j + sp.Rational(1, 2)
    nr = n - k
    E = (1 / sp.sqrt(1 + (a * Z) ** 2 / (nr + sp.sqrt(k ** 2 - (a * Z) ** 2)) ** 2) - 1) / a ** 2
    c = sp.series(E, a, 0, 4).removeO().coeff(a, 2)
    return -sp.nsimplify(c / Z ** 4)


def g1(n, l):
    js = [sp.Rational(1, 2)] if l == 0 else [l - sp.Rational(1, 2), l + sp.Rational(1, 2)]
    w = sum((2 * j + 1) * dirac_alpha2(n, j) for j in js) / sum(2 * j + 1 for j in js)
    return F(int(sp.numer(w)), int(sp.denom(w)))


if __name__ == "__main__":
    out = {"description": "R0 = alpha^2 Z^4 coefficient of the IP (centroid), exact", "rows": []}
    ok = True
    for n in (2, 3, 4):
        for l in range(n):
            a, b = r0(n, l), g1(n, l)
            ok &= a == b
            out["rows"].append({"n": n, "l": l, "R0": str(a), "dirac_check": str(b), "equal": a == b})
    out["G1"] = "holds" if ok else "fails"
    from qou_substrate.witness import WitnessBuilder as _WB
    _payload = q0_stamped(out, "independent", reason="reads no value of q0: exact rational Dirac alpha^2 Z^4 centroid coefficients")
    _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="sympy", q0_anchor="independent")
    atomic_write_json(Path(__file__).resolve().parent / "r0.witness.json", _payload, indent=1)
