"""
SnapPy-driven witness for the shared-denominator cusp-holonomy
conjecture.

For a small, well-known cusped hyperbolic 3-manifold (figure-eight
knot complement m004, the figure-eight sister m003, and the Borromean
rings L6a4), this script:

1. Reads SnapPy's tetrahedral shape parameters {z_i}, recognises them as
   elements of Q(sqrt(-3)) or Q(i), and proves them: the exact values satisfy
   every edge and cusp equation of Thurston's gluing system identically, every
   tetrahedron is positively oriented, and the angles sum to 2*pi around each
   edge and to 0 along each cusp curve. By Mostow rigidity these exact shapes
   are then the shapes of the complete structure, so nothing below depends on
   SnapPy's floating-point solution.
2. Computes the q-Pochhammer denominator zeros {q_0^{-k}} at the QOU
   substrate q_0 and lifts them to ℂ via a fixed imaginary
   perturbation (IM_PERTURBATION_STR, shared with `q_pochhammer_seed.py`).
3. Pairs each algebraic seed against the exact shape parameters by
   nearest distance in ℂ and records the pairing distances. Many shapes are
   equal, so every index that attains the minimum is recorded.

The output is a witness for `conj:shared-denominator-cusp-holonomy`
(it also once named `pl-jsj-mass-integration-equivalence`, which
has no carrier): it measures how far
the bare algebraic seeds sit from SnapPy's actual hyperbolic
shape parameters, bounding the conjecture's strong "literal numerical
identity" form. A genuine SnapPy-driven Newton-Raphson seeding test
(feeding the algebraic seeds into SnapPy's internal solver and
counting iterations to convergence) requires C-level access to the
SnapPea kernel and is left to a future witness.

Manuscript references:
  - conj:shared-denominator-cusp-holonomy
  - `pl-jsj-mass-integration-equivalence`          [REMOVED -- see below]
  - `denominator-zeros-as-sw-critical-points`  [no carrier]
  (The two labels marked [no carrier] were blocks in the removed
   `descartes-universe/` chapter; no file in the tree defines them.
   See bean qou-3kni.)

Removal record for `pl-jsj-mass-integration-equivalence` (owner ruling
"a1", relayed 2026-10-10: the carrier stays REMOVED and citations point at the
record). Deleted in f86ea9d7ac, 2026-05-18, "content(thimble): demote the
`picard-lefschetz-thimble` definition + delete redundant bridges" (subject paraphrased; full label in docs/audits/2026-10-11-retired-label-records.md) -- Phase C of the
thimble simplification, on the stated ground that "PL is no longer rigorously
needed after Tier 1+2 (algebraic-residue swap on principal Galois orbit +
Moebius-from-binomials derivation)". It was a REDUNDANT bridge, not a lost one.
Its chapter `descartes-universe/` has since been removed entirely, so there is
no longer anywhere for it to live. Do NOT restore it.

Retired-label note: a block named above with a backticked stem and no
`prop:`/`conj:` prefix has NO carrier in folio/ — it was demoted to
_deprecated/ and is recorded in docs/audits/2026-10-11-retired-label-records.md §A,
with the statement it carried and the command to recover its content.
"""
from __future__ import annotations
def _save_silent_witness(_wb, extra=None):
    """Write a descriptive/exploratory witness without a vacuous allPassed claim (qou-srvu)."""
    import json as _json
    from qou_substrate.witness import (
        _check_raw_float64,
        _witness_builder_json_default,
        atomic_write_json,
    )
    _out_path = _wb._output_dir / f"{_wb.name}.witness.json"
    _payload = _wb.build()
    if extra:
        _payload.update(extra)
    if _out_path.exists():
        try:
            _existing = _json.loads(_out_path.read_text(encoding="utf-8"))
            for _k, _v in _existing.items():
                if _k.startswith("q0") and _k not in _payload:
                    _payload[_k] = _v
        except Exception:
            pass
    if not _payload.get("assertions"):
        _payload.pop("allPassed", None)
        _payload.pop("assertions", None)
    _check_raw_float64(_payload, _out_path.name)
    return atomic_write_json(_out_path, _payload, default=_witness_builder_json_default)


import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import sys
import warnings
from fractions import Fraction
from pathlib import Path

import mpmath as mp

# Suppress the plink/tkinter warning emitted on every snappy import.
warnings.filterwarnings("ignore", message="Plink failed to import tkinter")

import snappy  # noqa: E402

sys.path.insert(0, str(Path(__file__).parent))

from q_parameter import Q_MP  # noqa: E402
from q_pochhammer_seed import IM_PERTURBATION_STR  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

# Manifolds to probe.  m004 = figure-eight = 4_1.  m003 = figure-eight
# sister.  L6a4 = Borromean rings (3 cusps, 8 ideal tetrahedra, the
# QOU baryon-piece archetype).
MANIFOLDS = ["m004", "m003", "L6a4"]


DPS = 60
OUT = 40

# Imaginary quadratic fields the shapes of MANIFOLDS lie in: Q(sqrt(-D)).
FIELDS = {"m004": 3, "m003": 3, "L6a4": 1}


def _fmt(x) -> str:
    return mp.nstr(mp.mpf(x), OUT, strip_zeros=False)


class Quad:
    """a + b*sqrt(-D) with rational a, b."""

    __slots__ = ("a", "b", "D")

    def __init__(self, a, b, D):
        self.a, self.b, self.D = Fraction(a), Fraction(b), D

    def __eq__(self, o):
        return (self.a, self.b, self.D) == (o.a, o.b, o.D)

    def __mul__(self, o):
        return Quad(self.a * o.a - self.D * self.b * o.b,
                    self.a * o.b + self.b * o.a, self.D)

    def inverse(self):
        n = self.a**2 + self.D * self.b**2
        return Quad(self.a / n, -self.b / n, self.D)

    def __pow__(self, k: int):
        base = self if k >= 0 else self.inverse()
        out = Quad(1, 0, self.D)
        for _ in range(abs(k)):
            out = out * base
        return out

    def one_minus(self):
        return Quad(1 - self.a, -self.b, self.D)

    def mpc(self):
        return mp.mpc(mp.mpf(self.a.numerator) / self.a.denominator,
                      mp.mpf(self.b.numerator) / self.b.denominator
                      * mp.sqrt(self.D))

    def __str__(self):
        return f"{self.a} + ({self.b})*sqrt(-{self.D})"


def exact_shapes(name: str) -> tuple[list[Quad], dict]:
    """The shapes of `name` in Q(sqrt(-D)), proved to be the complete structure.

    SnapPy only suggests the values. The proof is the three checks, and a
    failure of any of them raises.
    """
    D = FIELDS[name]
    M = snappy.Manifold(name)
    guesses = M.high_precision().tetrahedra_shapes("rect")
    shapes = [
        Quad(Fraction(str(z.real())).limit_denominator(50),
             Fraction(mp.nstr(mp.mpf(str(z.imag())) / mp.sqrt(D), 50))
             .limit_denominator(50), D)
        for z in guesses
    ]
    if not all(z.b > 0 for z in shapes):
        raise AssertionError(f"{name}: a tetrahedron is not positively oriented")
    # Exact: prod z^a (1 - z)^b = c, one equation per edge and per cusp curve.
    rect = M.gluing_equations("rect")
    for A, B, c in rect:
        value = Quad(1, 0, D)
        for z, i, j in zip(shapes, A, B):
            value = value * z**int(i) * z.one_minus()**int(j)
        if value != Quad(int(c), 0, D):
            raise AssertionError(f"{name}: gluing equation gives {value}, not {c}")
    # Logarithmic form: 2*pi around each edge, 0 along each cusp curve. The
    # exact check above makes each angle sum a multiple of pi, so an error
    # below 1 already decides it.
    n = len(shapes)
    rows = [[int(x) for x in row] for row in M.gluing_equations("log")]
    for k, row in enumerate(rows):
        total = mp.mpf(0)
        for t, z in enumerate(shapes):
            w = z.mpc()
            angles = (mp.arg(w), mp.arg(1 / (1 - w)), mp.arg((w - 1) / w))
            total += mp.fsum(e * x for e, x in zip(row[3 * t:3 * t + 3], angles))
        target = 2 * mp.pi if k < n else mp.mpf(0)
        if abs(total - target) > mp.mpf("1e-40"):
            raise AssertionError(f"{name}: angle sum {total} in row {k}")
    return shapes, {
        "field": f"Q(sqrt(-{D}))",
        "gluing_equations_checked_exactly": len(rect),
        "angle_sums_checked": len(rows),
    }


def bloch_wigner(z):
    """Volume of the ideal tetrahedron of shape z."""
    return mp.im(mp.polylog(2, z)) + mp.arg(1 - z) * mp.log(abs(z))


def algebraic_seeds(q, n: int) -> list:
    """The n simple roots of (x; q)_n, lifted to ℂ."""
    return [q ** (-k) for k in range(n)]


def probe_manifold(name: str, q0) -> dict:
    """Probe one manifold against the QOU algebraic seeds."""
    M = snappy.Manifold(name)
    exact, proof = exact_shapes(name)
    n = len(exact)
    shapes = [z.mpc() for z in exact]

    # Algebraic seeds.  Use real-line roots q^{-k} of the q-Pochhammer
    # denominator, lifted to ℂ by a small imaginary kick.
    seeds = [mp.mpc(s, mp.mpf(IM_PERTURBATION_STR)) for s in algebraic_seeds(q0, n)]

    # Pairing: for each seed find the closest shape.  The
    # `shared-denominator-cusp-holonomy` conjecture asserts that under
    # τ_arch the algebraic zero matches a unique cusp shape parameter.
    # The numerical distance |seed − shape| measures how far the
    # bare algebraic value is from the actual hyperbolic-completeness
    # solution; a small distance supports the conjecture, a large
    # distance shows τ_arch must be a non-trivial deformation of the
    # bare q^{-k}.
    pairings = []
    for k, seed in enumerate(seeds):
        # Equal shapes give identical distances, so ties are exact.
        dists = [abs(seed - z) for z in shapes]
        best = min(dists)
        idx = dists.index(best)
        others = [d for z, d in zip(exact, dists) if z != exact[idx]]
        if others and min(others) - best < mp.mpf("1e-30"):
            raise AssertionError(f"{name}: seed {k} has no strict nearest shape")
        pairings.append({
            "seed_index": k,
            "seed_real": _fmt(seed.real),
            "seed_imag": _fmt(seed.imag),
            "snappy_index": idx,
            "nearest_indices": [i for i, z in enumerate(exact) if z == exact[idx]],
            "snappy_real": _fmt(shapes[idx].real),
            "snappy_imag": _fmt(shapes[idx].imag),
            "distance": _fmt(best),
        })

    dist = [mp.mpf(p["distance"]) for p in pairings]
    return {
        "name": name,
        "num_tetrahedra": n,
        "num_cusps": M.num_cusps(),
        "volume": _fmt(mp.fsum(bloch_wigner(z) for z in shapes)),
        "shapes_proved": proof,
        "snappy_shapes": [
            {"exact": str(e), "real": _fmt(z.real), "imag": _fmt(z.imag)}
            for e, z in zip(exact, shapes)
        ],
        "algebraic_seeds": [
            {"real": _fmt(s.real), "imag": _fmt(s.imag)} for s in seeds
        ],
        "pairings": pairings,
        "max_pairing_distance": _fmt(max(dist)),
        "min_pairing_distance": _fmt(min(dist)),
    }


def main() -> None:
    mp.mp.dps = DPS
    q0 = mp.mpf(Q_MP)
    print(f"q_0 = {_fmt(q0)}")
    print()

    results = []
    for name in MANIFOLDS:
        r = probe_manifold(name, q0)
        results.append(r)
        print(
            f"{r['name']}: V={r['volume'][:12]}, "
            f"tets={r['num_tetrahedra']}, cusps={r['num_cusps']}"
        )
        print(
            f"  pairing distances: "
            f"min={r['min_pairing_distance'][:8]}, "
            f"max={r['max_pairing_distance'][:8]}"
        )
        for p in r["pairings"]:
            print(
                f"    seed[{p['seed_index']}] <-> shape {p['nearest_indices']}"
                f"  |Δ|={p['distance'][:8]}"
            )
        print()

    # Witness emission
    w = WitnessBuilder("snappy-cusp-seeding", engine="snappy")
    w.set_description(
        "SnapPy-driven test of `conj:shared-denominator-cusp-holonomy`. "
        "For a few cusped hyperbolic 3-manifolds, compares the QOU "
        "algebraic q-Pochhammer denominator zeros against the tetrahedral "
        "shape parameters of SnapPy's triangulations. The shapes are exact "
        "elements of Q(sqrt(-3)) or Q(i) and are proved: they satisfy the "
        "edge and cusp equations identically, with positive orientation and "
        "the right angle sums."
    )
    w.set_content_block("conj:shared-denominator-cusp-holonomy")
    w.add_parameter("q0", _fmt(q0))
    w.add_parameter("manifolds", MANIFOLDS)
    w.add_data("results", results)

    if results:
        all_dists = [
            mp.mpf(p["distance"]) for r in results for p in r["pairings"]
        ]
        w.add_data("summary", {
            "manifolds_tested": len(results),
            "min_pairing_distance": _fmt(min(all_dists)),
            "max_pairing_distance": _fmt(max(all_dists)),
            "mean_pairing_distance": _fmt(mp.fsum(all_dists) / len(all_dists)),
        })

    # exact_shapes raises unless every check passes, so reaching this line
    # with all manifolds present is the assertion.
    w.add_assertion("shapes proved exactly for every manifold",
                    computed=len(results), expected=len(MANIFOLDS), tolerance=0)
    vols = {r["name"]: mp.mpf(r["volume"]) for r in results}
    w.add_assertion("vol(m004) = vol(m003)", computed=_fmt(vols["m004"]),
                    expected=_fmt(vols["m003"]), tolerance="1e-35")
    w.add_assertion("vol(L6a4) = 8 * Catalan", computed=_fmt(vols["L6a4"]),
                    expected=_fmt(8 * mp.catalan), tolerance="1e-35")

    w.add_caveat(
        "Empirical finding: bare algebraic seeds q_0^{-k} + 0.1i sit "
        "at distance ~0.4–0.9 from SnapPy's tetrahedral shape parameters "
        "for m004, m003, and L6a4 (Borromean rings).  The "
        "shared-denominator-cusp-holonomy conjecture's pole-to-cusp "
        "bijection therefore cannot be a literal numerical equality "
        "between q_0^{-k} and SnapPy's z_k; it must be interpreted as a "
        "bijection of *labels* (algebraic pole index ↔ cusp index), "
        "with the actual shape parameter being a non-trivial function "
        "τ_arch(q_0^{-k}) that the present witness does not yet "
        "construct.  The companion q-pochhammer-seed.witness.json "
        "verifies the analogous claim for the simpler color-tube "
        "discriminant Δ(z) = 0 (Newton converges in 9–11 iterations), "
        "so the conjecture survives in that simpler setting."
    )
    w.add_caveat(
        "A genuine SnapPy-driven test would feed the algebraic seeds "
        "into SnapPy's internal Newton+tilt-2-3 solver and measure "
        "iteration count to convergence.  That requires C-level access "
        "to the SnapPea kernel and is left to a future witness."
    )

    _save_silent_witness(w)
    print("Witness written.")


if __name__ == "__main__":
    main()
