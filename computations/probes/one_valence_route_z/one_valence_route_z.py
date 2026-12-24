#!/usr/bin/env python3
"""One valence electron over a closed core: route Z at first order in 1/Z.

Preregistration: PREREGISTRATION.md beside this file (written before this script).

Model (no measured value enters): nuclear charge Z, closed hydrogenic core,
valence orbital nl,
    E_v(nl) = -Z^2/(2 n^2) + Z C(nl),
    C(nl)   = sum_core (4l'+2) [F^0(n'l', nl) - 1/2 sum_k (l k l'; 0 0 0)^2 G^k(n'l', nl)],
with Slater integrals of Z = 1 hydrogenic orbitals computed as exact rationals
(Fractions; no floating point anywhere in the model). Same route as
computations/p_shell_term_ratio.py (prop:p-shell-term-ratio), extended to one
valence electron over any closed core.

Comparison (boundary only): NIST ASD levels in library/nist-asd-2026-12/source/levels,
cm^-1 -> hartree with the CODATA 2022 hartree in library/codata-2022.
Comparison arithmetic is exact too: NIST and CODATA decimals are read as
Fractions, and the one irrational step (the square root in the quantum defect)
is an integer-square-root cut with remainder below 10^-30.

Usage: python3 one_valence_route_z.py [--write]
"""
import csv, json, math, pathlib, re, sys
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-3f7a)
from decimal import Decimal, ROUND_HALF_EVEN
from fractions import Fraction as Fr
from functools import lru_cache

from sympy.physics.wigner import wigner_3j

HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parents[2]
LEVELS = ROOT / "library" / "nist-asd-2026-12" / "source" / "levels"
CODATA = ROOT / "library" / "codata-2022" / "values.json"
WITNESS = HERE / "one-valence-route-z.witness.json"
L_LETTER = "spdfghi"

# ---------------------------------------------------------------- exact kernel
# A radial function is a list of terms (coef, power, rate): coef * r^power * exp(-rate r).


@lru_cache(None)
def radial(n, l):
    """Unnormalised Z = 1 hydrogenic P_nl(r) = r^(l+1) L_{n-l-1}^{2l+1}(2r/n) e^(-r/n), and N^2."""
    m, a = n - l - 1, 2 * l + 1
    terms = []
    for i in range(m + 1):
        c = Fr((-1) ** i * math.comb(m + a, m - i), math.factorial(i)) * Fr(2, n) ** i
        terms.append((c, l + 1 + i, Fr(1, n)))
    norm2 = 1 / integrate(mul(terms, terms))
    return tuple(terms), norm2


def mul(f, g):
    out = {}
    for c1, p1, a1 in f:
        for c2, p2, a2 in g:
            key = (p1 + p2, a1 + a2)
            out[key] = out.get(key, 0) + c1 * c2
    return [(c, p, a) for (p, a), c in out.items() if c != 0]


def integrate(f):
    """int_0^inf f dr, exact."""
    s = Fr(0)
    for c, p, a in f:
        assert p >= 0, "divergent term"
        s += c * Fr(math.factorial(p)) / a ** (p + 1)
    return s


def slater(k, f, g):
    """R^k = int int f(r1) g(r2) r<^k / r>^(k+1), f and g products of two radials."""
    inner = []
    for c, m, b in g:
        M = m + k  # int_0^r t^M e^-bt = M!/b^(M+1) [1 - e^-br sum_j (br)^j/j!]
        pref = c * Fr(math.factorial(M)) / b ** (M + 1)
        inner.append((pref, -(k + 1), Fr(0)))
        for j in range(M + 1):
            inner.append((-pref * b**j / math.factorial(j), j - (k + 1), b))
        Mp = m - k - 1  # int_r^inf t^Mp e^-bt = Mp!/b^(Mp+1) e^-br sum_j (br)^j/j!
        assert Mp >= 0
        pref = c * Fr(math.factorial(Mp)) / b ** (Mp + 1)
        for j in range(Mp + 1):
            inner.append((pref * b**j / math.factorial(j), j + k, b))
    return integrate(mul(f, inner))


@lru_cache(None)
def F(k, a, b):
    (pa, na), (pb, nb) = radial(*a), radial(*b)
    return na * nb * slater(k, mul(pa, pa), mul(pb, pb))


@lru_cache(None)
def G(k, a, b):
    (pa, na), (pb, nb) = radial(*a), radial(*b)
    return na * nb * slater(k, mul(pa, pb), mul(pa, pb))


def threej_sq(l1, k, l2):
    w = wigner_3j(l1, k, l2, 0, 0, 0)
    return Fr(str(w**2))


def C_coeff(core, val):
    """First-order interaction of valence orbital val=(n,l) with closed shells in core."""
    n, l = val
    s = Fr(0)
    for cn, cl in core:
        ex = sum(threej_sq(l, k, cl) * G(k, (cn, cl), val) for k in range(abs(l - cl), l + cl + 1))
        s += (4 * cl + 2) * (F(0, (cn, cl), val) - ex / 2)
    return s


def kernel_check():
    want = {
        "F0(1s,1s)": (F(0, (1, 0), (1, 0)), Fr(5, 8)),
        "F0(1s,2s)": (F(0, (1, 0), (2, 0)), Fr(17, 81)),
        "G0(1s,2s)": (G(0, (1, 0), (2, 0)), Fr(16, 729)),
        "F0(2s,2p)": (F(0, (2, 0), (2, 1)), Fr(83, 512)),
        "G1(2s,2p)": (G(1, (2, 0), (2, 1)), Fr(45, 512)),
        "F2(2p,2p)": (F(2, (2, 1), (2, 1)), Fr(45, 512)),
    }
    out = {k: {"computed": str(c), "expected": str(e), "passed": c == e} for k, (c, e) in want.items()}
    assert all(v["passed"] for v in out.values()), out
    return out


# ---------------------------------------------------------------- systems
CORE_1s = [(1, 0)]
CORE_Ne = [(1, 0), (2, 0), (2, 1)]
CORE_Ar = [(1, 0), (2, 0), (2, 1), (3, 0), (3, 1)]
SYSTEMS = [  # (spectrum, file stem, Z, core, core config tag)
    ("Li I", "Li_I", 3, CORE_1s, "1s2"),
    ("Be II", "Be_II", 4, CORE_1s, "1s2"),
    ("B III", "B_III", 5, CORE_1s, "1s2"),
    ("C IV", "C_IV", 6, CORE_1s, "1s2"),
    ("N V", "N_V", 7, CORE_1s, "1s2"),
    ("O VI", "O_VI", 8, CORE_1s, "1s2"),
    ("F VII", "F_VII", 9, CORE_1s, "1s2"),
    ("Ne VIII", "Ne_VIII", 10, CORE_1s, "1s2"),
    ("Na I", "Na_I", 11, CORE_Ne, "2p6"),
    ("K I", "K_I", 19, CORE_Ar, "3p6"),
    ("Ca II", "Ca_II", 20, CORE_Ar, "3p6"),
]
N_MAX = 7


def clean(x):
    return x.replace('"', "").replace("=", "").strip()


def fmt(x, sig):
    """Exact Fraction x rounded to sig significant digits (half-even), as text."""
    x = Fr(x)
    if x == 0:
        return "0.0"
    e = math.floor(math.log10(abs(x.numerator)) - math.log10(x.denominator))
    for e0 in (e - 1, e, e + 1):  # make 10^e0 <= |x| < 10^(e0+1) exact
        if Fr(10) ** e0 <= abs(x) < Fr(10) ** (e0 + 1):
            e = e0
            break
    q = Fr(10) ** (e - sig + 1)
    n = x / q
    r = round(n)  # Python rounds Fractions half-even, exactly
    d = Decimal(r).scaleb(e - sig + 1)
    out = format(d.quantize(Decimal(1).scaleb(e - sig + 1), rounding=ROUND_HALF_EVEN), "f")
    if e < -4 or e >= sig:  # mpmath nstr switches to e-notation here
        m = format(Decimal(r).scaleb(1 - sig), "f").rstrip("0").rstrip(".")
        m = m + ".0" if "." not in m else m
        return f"{m}e{e:+d}"
    if "." in out:
        out = out.rstrip("0")
    return out + "0" if out.endswith(".") else (out if "." in out else out + ".0")


def sqrt_cut(x, d=30):
    """floor(sqrt(x) * 10^d) / 10^d for Fraction x >= 0: within 10^-d of sqrt(x), below it."""
    x = Fr(x)
    return Fr(math.isqrt(x.numerator * 10 ** (2 * d) // x.denominator), 10 ** d)


def observed(stem, tag):
    """(limit, {(n,l): centroid}) in cm^-1 as mpf, from the NIST CSV (comparison only)."""
    rows = list(csv.reader(open(LEVELS / f"{stem}.csv")))[1:]
    limit, acc = None, {}
    pat = re.compile(re.escape(tag) + r"\.(\d+)([spdfghi])$")
    for r in rows:
        if len(r) < 5:
            continue
        conf, term, J, lev = clean(r[0]), clean(r[1]), clean(r[2]), clean(r[4])
        num = re.sub(r"[^0-9.]", "", lev)
        if term == "Limit":
            if limit is None:
                limit = Fr(num)
            continue
        m = pat.match(conf)
        if not m or not num or not J or "," in J:
            continue
        nl = (int(m.group(1)), L_LETTER.index(m.group(2)))
        if nl[0] > N_MAX:
            continue
        w = 2 * Fr(J) + 1
        s, ws = acc.get(nl, (Fr(0), 0))
        acc[nl] = (s + w * Fr(num), ws + w)
    return limit, {k: s / w for k, (s, w) in acc.items()}


def main():
    hartree_cm = Fr(str(json.load(open(CODATA))["hartree-inverse-meter-relationship"]["value"])) / 100
    w = {
        "preregistration": "computations/probes/one_valence_route_z/PREREGISTRATION.md",
        "measured_inputs_in_model": "none",
        "comparison_source": "library/nist-asd-2026-12 (NIST ASD ver. 5.12, fetched 2026-12-19)",
        "hartree_cm-1": fmt(hartree_cm, 15),
        "kernel_check": kernel_check(),
        "systems": [],
    }
    for name, stem, Z, core, tag in SYSTEMS:
        limit, obs = observed(stem, tag)
        zion = Z - 2 * sum(2 * l + 1 for _, l in core)
        rows = []
        for (n, l) in sorted(obs, key=lambda x: (obs[x])):
            C = C_coeff(core, (n, l))
            Ev = Fr(-Z * Z, 2 * n * n) + Z * C  # exact, hartree
            ip_pred = -Ev
            ip_obs = (limit - obs[(n, l)]) / hartree_cm
            nstar_obs = zion / sqrt_cut(2 * ip_obs)
            row = {
                "level": f"{n}{L_LETTER[l]}",
                "C_exact": str(C),
                "E_v_exact_hartree": str(Ev),
                "IP_pred_hartree": fmt(ip_pred, 12),
                "IP_obs_hartree": fmt(ip_obs, 12),
                "residual_obs_minus_pred_hartree": fmt(ip_obs - ip_pred, 8),
                "rel_error_pct": fmt(100 * (ip_pred - ip_obs) / ip_obs, 6),
                "delta_obs": fmt(n - nstar_obs, 6),
            }
            if ip_pred > 0:
                row["delta_pred"] = fmt(n - zion / sqrt_cut(2 * ip_pred), 6)
            else:
                row["delta_pred"] = "unbound at first order"
            rows.append(row)
        order_pred = sorted(rows, key=lambda r: Fr(r["E_v_exact_hartree"]))
        w["systems"].append(
            {
                "spectrum": name,
                "Z": Z,
                "core": " ".join(f"{n}{L_LETTER[l]}^{4*l+2}" for n, l in core),
                "Z_ion": zion,
                "limit_cm-1": fmt(limit, 12),
                "levels": rows,
                "observed_order": [r["level"] for r in rows],
                "predicted_order": [r["level"] for r in order_pred],
            }
        )
    print(json.dumps(w, indent=1, ensure_ascii=False))
    if "--write" in sys.argv:
        WITNESS.write_text(json.dumps(q0_stamped(w, "independent",
            reason="reads no value of q0: exact hydrogenic 1/Z Coulomb perturbation coefficients and CODATA/NIST comparison"), indent=1, ensure_ascii=False) + "\n")


if __name__ == "__main__":
    main()
