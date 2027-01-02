"""Two geometry choices of the nuclear model: what the rules fix and what they leave free.

1. Polar placement above the 208-site core (`def:prolate-polar-placement`). The production ordering
   keeps only sites with (2x-1)^2 + (2y-1)^2 + (2z-1)^2 <= 135. The quadrupole deformation is
   recomputed for other bounds, for no bound, for the equatorial placement (opposite sign of the key),
   and for the radial placement that the binding energy uses.
2. Lithium-6. All 1,211 connected six-site clusters of the face-centred cubic lattice are listed up
   to symmetry. The production binding is evaluated on each, over the three axis choices and two
   translations of the proton-site rule and every choice it leaves between equal sites, and the alpha + d shape is ranked.

No measured mass or half-life is compared with anything here and no row is rescored. Exploratory: the
first run came before this description was written.
"""
from __future__ import annotations

import sys
from itertools import combinations, permutations, product
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parent.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/nuclear",
    "computations/probes",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402

from _precision import fmt, set_compute_dps  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
from q_parameter import Q_50_DIGIT_STR, q_at  # noqa: E402
from radial_star_qalpha_and_prolate_wkb_probe import (  # noqa: E402
    build_polar_valence_fcc_ordering,
    cluster_inertia_quadrupole_85dps,
)
from simplicial_regime_topological_splice_probe import (  # noqa: E402
    LI6_HALO_SITES,
    evaluate_sites_certified,
)
from tetrahedral_3d_simplicial_binding import (  # noqa: E402
    TetrahedralSimplicialEvaluator,
    build_fcc_shell_ordering,
)
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 85
CORE = 208
DAUGHTERS = (210, 214, 218, 222, 230, 234)
BOUNDS = (99, 107, 115, 123, 135, 147, 200, None)
NEIGHBOURS = tuple(d for d in product((-1, 0, 1), repeat=3) if sum(map(abs, d)) == 2)
Point = tuple[int, int, int]


def shift(p: Point, d: Point) -> Point:
    return (p[0] + d[0], p[1] + d[1], p[2] + d[2])


def dist4(p: Point) -> int:
    return sum((2 * c - 1) ** 2 for c in p)


def polar_key(p: Point) -> int:
    return dist4(p) - 3 * (2 * p[2] - 1) ** 2


def placement(core: list[Point], bound: int | None, sign: int = 1) -> list[Point]:
    """The production rule with the distance bound and the sign of the key as arguments."""
    out, seen = list(core), set(core)
    free = {shift(p, d) for p in core for d in NEIGHBOURS} - seen
    while len(out) < max(DAUGHTERS):
        allowed = (p for p in free if bound is None or dist4(p) <= bound)
        best = min(allowed, key=lambda p: (sign * polar_key(p), dist4(p), p))
        out.append(best)
        seen.add(best)
        free.discard(best)
        free |= {shift(best, d) for d in NEIGHBOURS} - seen
    return out


def canonical(cluster: frozenset[Point]) -> tuple[Point, ...]:
    """Least representative under lattice translations and the 48 cube symmetries."""
    images = []
    for perm in permutations(range(3)):
        for signs in product((1, -1), repeat=3):
            pts = [tuple(signs[i] * p[perm[i]] for i in range(3)) for p in cluster]
            m = min(pts)
            images.append(tuple(sorted((a - m[0], b - m[1], c - m[2]) for a, b, c in pts)))
    return min(images)


def six_site_clusters() -> list[tuple[Point, ...]]:
    level = {((0, 0, 0),)}
    for _ in range(5):
        level = {
            canonical(frozenset(c) | {q})
            for c in level
            for q in {shift(p, d) for p in c for d in NEIGHBOURS} - set(c)
        }
    return sorted(level)


def bonded(p: Point, q: Point) -> bool:
    return sum((a - b) ** 2 for a, b in zip(p, q)) == 2


def census(c: tuple[Point, ...]) -> tuple[int, int, tuple[int, ...]]:
    """(bonds, tetrahedra, sorted bond counts of the sites)."""
    edges = sum(bonded(p, q) for p, q in combinations(c, 2))
    tets = sum(all(bonded(p, q) for p, q in combinations(t, 2)) for t in combinations(c, 4))
    return edges, tets, tuple(sorted(sum(bonded(p, q) for q in c) for p in c))


def orientations(c: tuple[Point, ...]):
    for axis in range(3):
        for s in ((0, 0, 0), (1, 0, 1)):
            yield [shift((p[(axis + 1) % 3], p[(axis + 2) % 3], p[axis]), s) for p in c]


def proton_orders(c: list[Point]):
    """Every site order that the proton-site rule (z even first) can pick three protons from."""
    even = [p for p in c if p[2] % 2 == 0]
    odd = [p for p in c if p[2] % 2 != 0]
    if len(even) >= 3:
        picks = [list(t) for t in combinations(even, 3)]
    else:
        picks = [even + list(t) for t in combinations(odd, 3 - len(even))]
    for pick in picks:
        yield pick + [p for p in c if p not in pick]


def main() -> int:
    set_compute_dps(WORK_DPS)
    radial = build_fcc_shell_ordering(260)
    core = radial[:CORE]

    def betas(sites: list[Point]) -> dict[str, str]:
        return {str(a): fmt(cluster_inertia_quadrupole_85dps(sites[:a])["beta2_FCC"]) for a in DAUGHTERS}

    table = {("none" if b is None else str(b)): betas(placement(core, b)) for b in BOUNDS}
    production = build_polar_valence_fcc_ordering(radial, core_a=CORE, max_a=max(DAUGHTERS))
    same = placement(core, 135) == production

    q0 = q_at(WORK_DPS)
    m_p, _m_n = proton_neutron_mass_mev()
    ev = TetrahedralSimplicialEvaluator(q0, mp.mpf(str(M_E_MEV)), m_p, max_a=20)
    clusters = six_site_clusters()
    halo = canonical(frozenset(LI6_HALO_SITES))
    ranked = []
    for c in clusters:
        cen = census(c)
        vals = [evaluate_sites_certified(ev, s, 3)["b_pred_beta_MeV"]
                for o in orientations(c) for s in proton_orders(o)]
        ranked.append((max(vals), min(vals), cen, c))
    ranked.sort(key=lambda r: r[0], reverse=True)
    halo_rank = next(i for i, r in enumerate(ranked, 1) if r[3] == halo)
    halo_row = ranked[halo_rank - 1]
    nine_one = [r for r in ranked if r[2][0] == 9 and r[2][1] == 1]
    row = lambda r: {"bonds": r[2][0], "tetrahedra": r[2][1], "site_bonds": list(r[2][2]),  # noqa: E731
                     "binding_max_MeV": fmt(r[0]), "binding_min_MeV": fmt(r[1]), "sites": [list(p) for p in r[3]]}

    wb = WitnessBuilder("nuclear-geometry-choices", engine="mpmath", output_dir=HERE)
    wb.set_description("What the polar placement rule and the lithium-6 shape leave free: the placement needs a "
                 "distance bound, and the alpha + d shape is not the six-site cluster of greatest binding.")
    wb.add_data("polar_placement", {
        "beta2_by_bound": table, "beta2_equatorial_bound_135": betas(placement(core, 135, -1)),
        "beta2_radial": betas(radial)})
    wb.add_data("lithium_six", {
        "clusters": len(clusters), "evaluated": len(ranked), "halo_rank": halo_rank, "halo": row(halo_row),
        "top": [row(r) for r in ranked[:3]], "nine_bonds_one_tetrahedron": len(nine_one)})
    wb.add_assertion("bound_135_is_production_placement", int(same), 1, 0, source="build_polar_valence_fcc_ordering")
    wb.add_assertion("six_site_cluster_count", len(clusters), 1211, 0, source="enumeration up to symmetry")
    wb.add_assertion("nine_bond_one_tetrahedron_count", len(nine_one), 10, 0, source="enumeration up to symmetry")
    wb.add_assertion("glued_tetrahedra_bind_most", int(ranked[0][2][:2] == (11, 2) and ranked[0][1] > halo_row[0]), 1, 0,
                     source="QOU.Nuclear.LithiumSixGeometryEnergy.halo_lt_bitetra")
    print(f"witness -> {wb.save(extra={'q0Anchor': 'proton', 'q0Value': Q_50_DIGIT_STR})}")
    for k, v in table.items():
        print(k, [mp.nstr(mp.mpf(x), 4) for x in v.values()])
    print("halo rank", halo_rank, mp.nstr(halo_row[0], 6), "top", mp.nstr(ranked[0][0], 6))
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
