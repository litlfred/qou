"""R1, Breit-Pauli contact part: two-body Darwin plus Fermi spin-spin contact,
core-valence, configuration centroid. Per antiparallel pair the two terms sum to
+pi alpha^2 delta(r12); averaged over the valence m and summed over a closed core
this is (alpha^2/4) sum_b (2 l_b + 1) int R_b^2 R_v^2 r^2 dr, with Z = 1
hydrogenic radial functions (scales as Z^3). Exact rationals (sympy).
Orbit-orbit, spin-other-orbit and spin-spin tensor are not included here."""
import json
from pathlib import Path
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-3f7a)
from qou_substrate.witness import atomic_write_json  # writes the witness itself (I14 scriptFile)
import sys
import sympy as sp
from sympy.physics.hydrogen import R_nl

r = sp.symbols("r", positive=True)
CORES = {"1s2": [(1, 0)], "ne": [(1, 0), (2, 0), (2, 1)]}


def contact(core, n, l):
    tot = 0
    for (nb, lb) in CORES[core]:
        tot += (2 * lb + 1) * sp.integrate(R_nl(nb, lb, r, 1) ** 2 * R_nl(n, l, r, 1) ** 2 * r ** 2, (r, 0, sp.oo))
    return sp.simplify(tot / 4)


if __name__ == "__main__":
    out = {"description": __doc__.split("\n")[0], "IP_term": "-alpha^2 Z^3 C (raises the energy)",
           "lithium_like": {}, "sodium_like": {}}
    for (n, l) in [(2, 0), (2, 1)]:
        out["lithium_like"]["%d%s" % (n, "spdf"[l])] = str(contact("1s2", n, l))
    for (n, l) in [(3, 0), (3, 1), (3, 2)]:
        out["sodium_like"]["%d%s" % (n, "spdf"[l])] = str(contact("ne", n, l))
    from qou_substrate.witness import WitnessBuilder as _WB
    _payload = q0_stamped(out, "independent", reason="reads no value of q0: exact symbolic Breit-Pauli contact matrix elements on hydrogenic orbitals")
    _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="sympy", q0_anchor="independent")
    atomic_write_json(Path(__file__).resolve().parent / "r1_contact.witness.json", _payload, indent=1)
