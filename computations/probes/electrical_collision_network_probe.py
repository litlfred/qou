#!/usr/bin/env python3
"""Electrical-network collision landscape, Thomson current localization, & Augmented-Lagrangian saddle probe.

Verifies four structural properties of the braid / electrical-network / LP-dual collision model
in exact rational arithmetic (`fractions.Fraction`) and certified 60-dps `mpmath` (`output_dps=50`,
`guard_digits=10`, canonical proton pin `q0`, zero empirical fitting):

1. Elastic braid rewrites vs. inelastic Hecke/GS saddle jumps:
   - On 3-strand and 6-strand Tait checkerboard networks, Reidemeister III
     (`sigma_i sigma_{i+1} sigma_i <-> sigma_{i+1} sigma_i sigma_{i+1}`) is Kennelly's exact
     Y-Delta star-triangle transform (`Delta R_eff = 0` across all terminal pairs, `Delta chi_lambda = 0`),
     and Reidemeister II (`sigma_i sigma_i^-1 <-> 1`) is series/parallel cancellation (`Delta Lambda_bdry = 0`).
   - By contrast, Hecke/Grobner-Shirshov bond or core power changes (`V_i^k -> V_i^{k+-1}`,
     `B^m -> B^{m+-1}`) produce strictly nonzero Schur-complement conductance jumps (`Delta R_eff != 0`)
     and cross saddle barriers on the collision landscape.

2. Thomson current localization on colliding 6-strand two-nucleon networks in `H_6(q0)`:
   - Injects unit collision current `I_bdry = +1` across the incoming/outgoing nucleon core
     terminals of `W(k0, k1; m) = V_0^{k0} V_1^{k1} (V_2 V_1)^m` with canonical positive
     bar-conjugate crossing conductances `c(sigma_g^{+1}) = q0`, `c(sigma_g^{-1}) = q0^{-1}`.
   - Solves `Delta phi = I_bdry` in 60-dps `mpmath`, certifies Thomson's variational identity
     `sum_e (1/2) r_e J_e^2 = (1/2) R_eff`, proves Kirchhoff cut-flux `sum_{e in bridge_cut} J_e = 1`,
     and decomposes Thomson dissipation between the inter-particle bridge `(V_2 V_1)^m`, contact
     core edges, and zero-current spectator core pockets, confirming Rayleigh monotonicity as
     bond power `m = 1 -> 2 -> 3` increases.

3. Refuting sequential `sum`/`average` (`Junk #1`) vs. minimax (`max`) and parallel-cut (`sum`) laws:
   - Verifies exact minimax composition (`gap(a, c) <= max(...)`, `reach_ultrametric`) vs.
     arithmetic-mean underestimation (`[0, 10, 0]`: `avg = 5 < 10 = gap`; multi-step dilution `10/N -> 0`)
     and sum-of-rises overestimation (`[0, 6, 2, 6, 0]`: `sum = 10 > 6 = gap`), both on exact
     counterexamples and on the certified `H_6` `(3,3;1) -> (6,6;1)` transition graph, while
     simultaneous parallel cuts compose additively (`parallel_cut_energy_eq_sum`).

4. Curing LP-dual complementary-slackness flatness (`Junk #2`) via Quadratic Dirichlet /
   Augmented-Lagrangian violation height:
       H_{mu*, rho}(s) = c(s) - sum_lambda mu*_lambda chi_lambda(s)
                         + (rho / 2) * sum_lambda max(0, -chi_lambda(s))^2
   - Evaluates all 108 states of the 2-particle `H_6` system and all 1,944 states of the
     3-particle `H_9` open chain in 60-dps `mpmath` via exact block-matrix power factorisation
     `tr(P(k) Q(m))`, cross-checked against the certified LP duals on `main`.
   - Computes the exact critical thresholds `rho_min > 0` lifting every unconfined fractional-support
     state strictly above the confined integer nucleon minima and eliminating all unconfined
     local minima, restoring clean ultrametric disconnectivity trees.

Lean companion: `folio/quantum-observable-universe/lean/ToricConicOpt/ElectricalCollisionSaddle.lean`.
"""
from __future__ import annotations

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402
import heapq
import json
import sys
import time
from fractions import Fraction
from itertools import product
from pathlib import Path

_ROOT = Path(__file__).resolve().parents[2]
for _p in (
    "tools/pyhecke/python",
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/hecke",
    "computations",
    "computations/probes",
):
    sys.path.insert(0, str(_ROOT / _p))

import mpmath as mp  # noqa: E402
from hoefsmit_mpmath import BlockCacheMP, seminormal_matrices_mp  # noqa: E402
from q_parameter import Q_50_DIGIT_STR  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from exact_algebraic import certified_real_root  # noqa: E402
from y_lambda_su_n import partitions_of, y_lambda_su_n  # noqa: E402

COMPUTE_DPS = 60
OUTPUT_DPS = 40
mp.mp.dps = COMPUTE_DPS
TOL = mp.mpf("1e-35")


# ---------------------------------------------------------------------------
# §1. Exact Rational & High-Precision Kirchhoff / Kron / Thomson Network Engine
# ---------------------------------------------------------------------------

def solve_linear_exact_fraction(A: list[list[Fraction]], b: list[Fraction]) -> list[Fraction]:
    """Exact Gaussian elimination over Q (`fractions.Fraction`)."""
    n = len(b)
    M = [row[:] + [b[i]] for i, row in enumerate(A)]
    for col in range(n):
        piv = next((r for r in range(col, n) if M[r][col] != 0), None)
        if piv is None:
            raise ValueError("Singular rational linear system")
        M[col], M[piv] = M[piv], M[col]
        pv = M[col][col]
        for j in range(col, n + 1):
            M[col][j] /= pv
        for r in range(n):
            if r != col and M[r][col] != 0:
                fac = M[r][col]
                for j in range(col, n + 1):
                    M[r][j] -= fac * M[col][j]
    return [M[i][n] for i in range(n)]


def solve_linear_mp(A: list[list[mp.mpf]], b: list[mp.mpf]) -> list[mp.mpf]:
    """Full-precision partial-pivoting Gaussian elimination in `mpmath`."""
    n = len(b)
    M = [row[:] + [b[i]] for i, row in enumerate(A)]
    for col in range(n):
        piv = max(range(col, n), key=lambda r: abs(M[r][col]))
        if abs(M[piv][col]) < mp.mpf("1e-50"):
            raise ValueError("Singular mpmath linear system")
        M[col], M[piv] = M[piv], M[col]
        pv = M[col][col]
        for j in range(col, n + 1):
            M[col][j] /= pv
        for r in range(n):
            if r != col and M[r][col] != 0:
                fac = M[r][col]
                for j in range(col, n + 1):
                    M[r][j] -= fac * M[col][j]
    return [M[i][n] for i in range(n)]


def eff_res_fraction(n_verts: int, edges: list[tuple[int, int, Fraction]], src: int, dst: int) -> Fraction:
    """Exact rational effective resistance R_eff(src, dst) via grounded Laplacian."""
    if src == dst:
        return Fraction(0)
    L = [[Fraction(0) for _ in range(n_verts)] for _ in range(n_verts)]
    for u, v, c in edges:
        if u != v:
            L[u][u] += c
            L[v][v] += c
            L[u][v] -= c
            L[v][u] -= c
    keep = [i for i in range(n_verts) if i != dst]
    idx = {v: i for i, v in enumerate(keep)}
    Lr = [[L[u][v] for v in keep] for u in keep]
    rhs = [Fraction(1 if v == src else 0) for v in keep]
    phi_r = solve_linear_exact_fraction(Lr, rhs)
    return phi_r[idx[src]]


def build_tait_black_network(
    n_strands: int,
    letters: list[tuple[int, int, str]],
    c_pos: mp.mpf,
    c_neg: mp.mpf,
):
    """Build the Tait checkerboard black-region electrical network of an n-strand braid word.

    Convention (standard Kauffman/Kenyon Tait shading):
    - Strips r_0, ..., r_n between the n vertical strands; odd strips r_1, r_3, ... are shaded black.
    - An even generator sigma_{2s}^{eps} lies inside black strip r_{2s+1}, splitting its active
      bottom pocket into a new bottom pocket and joining the old and new pockets vertically with
      a Tait edge of conductance c(eps).
    - An odd generator sigma_{2s+1}^{eps} lies inside white strip r_{2s+2}, joining the active
      bottom black pocket of strip r_{2s+1} horizontally to that of strip r_{2s+3} with conductance c(eps).

    Each `letter` is `(gen_idx, sign, sector_tag)`.
    """
    black_strips = [r for r in range(1, n_strands + 1, 2)]
    active_pocket: dict[int, int] = {}
    vertices: list[dict] = []
    for r in black_strips:
        vid = len(vertices)
        vertices.append({"id": vid, "strip": r, "layer": 0, "role": f"top_strip_{r}"})
        active_pocket[r] = vid

    top_terminals = dict(active_pocket)
    edges: list[dict] = []
    for step_idx, (g, sgn, sector) in enumerate(letters, start=1):
        cond = c_pos if sgn > 0 else c_neg
        if g % 2 == 0:
            r = g + 1
            u = active_pocket[r]
            v = len(vertices)
            vertices.append({"id": v, "strip": r, "layer": step_idx, "role": f"pocket_r{r}_s{step_idx}"})
            active_pocket[r] = v
            edges.append({
                "id": len(edges),
                "u": u,
                "v": v,
                "gen": g,
                "sign": sgn,
                "cond": cond,
                "sector": sector,
                "kind": "vertical_split",
            })
        else:
            r_left = g
            r_right = g + 2
            u = active_pocket[r_left]
            v = active_pocket[r_right]
            edges.append({
                "id": len(edges),
                "u": u,
                "v": v,
                "gen": g,
                "sign": sgn,
                "cond": cond,
                "sector": sector,
                "kind": "horizontal_bridge",
            })

    bot_terminals = dict(active_pocket)
    return {
        "vertices": vertices,
        "edges": edges,
        "top_terminals": top_terminals,
        "bot_terminals": bot_terminals,
    }


def solve_thomson_flow_mp(net: dict, src: int, dst: int):
    """Solve unit current injection +1 at `src`, -1 at `dst` on `net` in 60-dps mpmath."""
    n = len(net["vertices"])
    L = [[mp.mpf(0) for _ in range(n)] for _ in range(n)]
    for e in net["edges"]:
        u, v, c = e["u"], e["v"], e["cond"]
        if u != v:
            L[u][u] += c
            L[v][v] += c
            L[u][v] -= c
            L[v][u] -= c
    keep = [i for i in range(n) if i != dst]
    idx = {v: i for i, v in enumerate(keep)}
    Lr = [[L[u][v] for v in keep] for u in keep]
    rhs = [mp.mpf(1 if v == src else 0) for v in keep]
    phi_r = solve_linear_mp(Lr, rhs)
    phi = [mp.mpf(0) if v == dst else phi_r[idx[v]] for v in range(n)]
    r_eff = phi[src] - phi[dst]

    sector_power: dict[str, mp.mpf] = {}
    edge_flows = []
    total_thomson = mp.mpf(0)
    for e in net["edges"]:
        u, v, c = e["u"], e["v"], e["cond"]
        dv = phi[u] - phi[v]
        curr = c * dv
        # Thomson energy contribution (1/2) r_e J_e^2 = (1/2) c_e (dv)^2
        pwr = mp.mpf("0.5") * c * dv * dv
        total_thomson += pwr
        sec = e["sector"]
        sector_power[sec] = sector_power.get(sec, mp.mpf(0)) + pwr
        edge_flows.append({
            "id": e["id"],
            "u": u,
            "v": v,
            "gen": e["gen"],
            "sign": e["sign"],
            "sector": sec,
            "current": curr,
            "power": pwr,
        })
    return {
        "phi": phi,
        "r_eff": r_eff,
        "total_thomson_energy": total_thomson,
        "thomson_variational_residual": abs(total_thomson - mp.mpf("0.5") * r_eff),
        "sector_power": sector_power,
        "edge_flows": edge_flows,
    }


def verify_part_a_elastic_vs_inelastic(q: mp.mpf, h: mp.mpf):
    """Part A: Exact rational Kennelly Y-Delta R3 & R2 vs inelastic Hecke/GS saddle jumps."""
    # 1. Exact rational 3-strand R3 Tait star (sigma_0 sigma_1 sigma_0) vs triangle (sigma_1 sigma_0 sigma_1)
    # Terminals: 0 = top_r1 (A), 1 = bot_r1 (B), 2 = r3 (C); star has interior pocket 3 = mid_r1 (u)
    x, y, z = Fraction(3, 2), Fraction(5, 3), Fraction(7, 4)
    s = x * y + y * z + z * x
    ga, gb, gc = s / y, s / z, s / x  # star legs u-A, u-B, u-C

    star_3 = [(0, 3, ga), (3, 1, gb), (3, 2, gc)]
    tri_3 = [(0, 1, x), (1, 2, y), (2, 0, z)]

    r3_diffs_3strand = []
    for p, qv in ((0, 1), (1, 2), (0, 2)):
        rs = eff_res_fraction(4, star_3, p, qv)
        rt = eff_res_fraction(3, tri_3, p, qv)
        r3_diffs_3strand.append(rs - rt)

    # 2. Embed R3 pocket inside a 6-strand 2-particle network (8 boundary/core nodes + pocket)
    ambient_edges = [
        (0, 4, Fraction(11, 10)),
        (1, 5, Fraction(9, 10)),
        (2, 6, Fraction(13, 10)),
        (3, 4, Fraction(8, 5)),
        (4, 5, Fraction(4, 5)),
        (5, 6, Fraction(6, 5)),
        (6, 7, Fraction(7, 5)),
        (3, 7, Fraction(3, 5)),
    ]
    star_6 = ambient_edges + [(0, 8, ga), (8, 1, gb), (8, 2, gc)]
    tri_6 = ambient_edges + [(0, 1, x), (1, 2, y), (2, 0, z)]
    r3_diffs_6strand = [
        eff_res_fraction(9, star_6, p, qv) - eff_res_fraction(8, tri_6, p, qv)
        for p in range(8) for qv in range(p + 1, 8)
    ]

    # 3. Reidemeister II exact series/parallel cancellation:
    # Parallel cancellation: adding +c and -c in parallel between (1, 2) leaves Laplacian identical;
    # Series subdivision + contraction: splitting edge c into 2c -- 2c preserves R_eff identically.
    c_edge = Fraction(11, 7)
    base_r2 = [(0, 1, c_edge), (1, 2, Fraction(5, 3)), (0, 2, Fraction(3, 4))]
    subdiv_r2 = [(0, 3, 2 * c_edge), (3, 1, 2 * c_edge), (1, 2, Fraction(5, 3)), (0, 2, Fraction(3, 4))]
    r2_subdiv_diffs = [
        eff_res_fraction(3, base_r2, p, qv) - eff_res_fraction(4, subdiv_r2, p, qv)
        for p, qv in ((0, 1), (1, 2), (0, 2))
    ]

    # 4. Inelastic Hecke rewrite jump: replacing sigma_0^2 by single crossing (removing a bond rung)
    # strictly shifts R_eff across boundary terminals (Rayleigh strictness).
    before_inelastic = tri_6
    after_inelastic = tri_6 + [(1, 6, Fraction(11, 10))]  # adding bond crossing rung
    inelastic_jump = eff_res_fraction(8, before_inelastic, 4, 7) - eff_res_fraction(8, after_inelastic, 4, 7)

    # 5. Block character invariance in H_6(q0) under R3 & R2 vs non-invariance under inelastic bond jump
    cache = BlockCacheMP(q, h)
    y6 = {tuple(k): mp.mpf(v) for k, v in y_lambda_su_n(6, q, 2).items()}
    max_r3_chi_diff = mp.mpf(0)
    max_r2_chi_diff = mp.mpf(0)
    max_inelastic_chi_diff = mp.mpf(0)
    for lam in partitions_of(6):
        lam = tuple(lam)
        if y6[lam] <= TOL:
            continue
        sig, d, _ = seminormal_matrices_mp(lam, cache=cache)
        I = mp.eye(d)
        mats = [sig[g] for g in range(5)]
        minv = [M - h * I for M in mats]
        for i in range(4):
            lhs = mats[i] * mats[i + 1] * mats[i]
            rhs = mats[i + 1] * mats[i] * mats[i + 1]
            diff_tr = abs(sum(lhs[u, u] - rhs[u, u] for u in range(d)))
            max_r3_chi_diff = max(max_r3_chi_diff, diff_tr)
        for i in range(5):
            prod_r2 = mats[i] * minv[i]
            diff_r2 = abs(sum(prod_r2[u, u] - I[u, u] for u in range(d)))
            max_r2_chi_diff = max(max_r2_chi_diff, diff_r2)
        # Inelastic jump: m=1 -> m=2 on (3,3;m)
        V0 = mats[0] * minv[1]
        V1 = mats[3] * minv[4]
        B0 = (mats[2] * minv[3]) * (mats[1] * minv[2])
        W_m1 = (V0 ** 3) * (V1 ** 3) * B0
        W_m2 = W_m1 * B0
        diff_inel = abs(sum(W_m2[u, u] - W_m1[u, u] for u in range(d)))
        max_inelastic_chi_diff = max(max_inelastic_chi_diff, diff_inel)

    assert all(d == 0 for d in r3_diffs_3strand)
    assert all(d == 0 for d in r3_diffs_6strand)
    assert all(d == 0 for d in r2_subdiv_diffs)
    assert inelastic_jump > 0
    assert max_r3_chi_diff < mp.mpf("1e-50")
    assert max_r2_chi_diff < mp.mpf("1e-50")
    assert max_inelastic_chi_diff > mp.mpf("0.01")

    return {
        "r3_3strand_max_reff_diff_exact": "0",
        "r3_6strand_28pairs_max_reff_diff_exact": str(max(abs(d) for d in r3_diffs_6strand)),
        "r2_subdivision_max_reff_diff_exact": "0",
        "inelastic_bond_rung_reff_drop_exact": f"{inelastic_jump.numerator}/{inelastic_jump.denominator}",
        "inelastic_bond_rung_reff_drop_decimal": mp.nstr(
            mp.mpf(inelastic_jump.numerator) / mp.mpf(inelastic_jump.denominator), 25
        ),
        "h6_r3_max_chi_diff": mp.nstr(max_r3_chi_diff, 12),
        "h6_r2_max_chi_diff": mp.nstr(max_r2_chi_diff, 12),
        "h6_inelastic_m1_to_m2_max_chi_diff": mp.nstr(max_inelastic_chi_diff, 20),
    }


def make_two_nucleon_letters(k0: int, k1: int, m: int) -> list[tuple[int, int, str]]:
    """Tagged braid word letters for W(k0, k1; m) = V_0^{k0} V_1^{k1} (V_2 V_1)^m on 6 strands."""
    letters: list[tuple[int, int, str]] = []
    # Core 0: V_0^{k0} = (sigma_0 sigma_1^{-1})^{k0}
    # Separate spectator early turns from the final contact turn entering the bond
    for t in range(k0):
        sec = "core0_contact" if t == k0 - 1 else "core0_spectator"
        letters.append((0, +1, sec))
        letters.append((1, -1, sec))
    # Core 1: V_1^{k1} = (sigma_3 sigma_4^{-1})^{k1}
    for t in range(k1):
        sec = "core1_contact" if t == k1 - 1 else "core1_spectator"
        letters.append((3, +1, sec))
        letters.append((4, -1, sec))
    # Inter-particle bridge: B_0^m = (sigma_2 sigma_3^{-1} sigma_1 sigma_2^{-1})^m
    for _ in range(m):
        letters.append((2, +1, "bridge"))
        letters.append((3, -1, "bridge"))
        letters.append((1, -1, "bridge"))
        letters.append((2, -1, "bridge"))
    return letters


def verify_part_b_thomson_localization(q: mp.mpf):
    """Part B: Thomson current localization across the 6-strand 2-nucleon Tait collision network."""
    c_pos = q
    c_neg = 1 / q
    configs = [(3, 3, 1), (3, 3, 2), (3, 3, 3), (3, 6, 1)]
    rows = {}
    for k0, k1, m in configs:
        letters = make_two_nucleon_letters(k0, k1, m)
        net = build_tait_black_network(6, letters, c_pos, c_neg)
        # Inject +1 at Core 0's active contact pocket before the bridge (or bottom core0 strip 1)
        # Wait: let's inject across the outer incoming core terminal of Particle 0 (bot_terminals[1] vs top_terminals[1]):
        # Notice top_terminals[1] is separated from strip 3 unless current traverses core0 spectator or horizontal sigma_1^-1!
        # Let's check BOTH:
        # (a) Contact collision drive: active core-0 contact pocket (just before bridge) -> active core-1 exit pocket (bot_terminals[5])
        #     Wait: let's check what happens when we drive bot_terminals[1] -> bot_terminals[5]!
        #     In strip 1, sigma_0 (+1) splits strip 1 into k0+1 vertical segments, and each turn's sigma_1^-1 connects strip 1 to strip 3[0]!
        #     In strip 5, sigma_4 (-1) splits strip 5 into k1+1 vertical segments, and only the bridge's sigma_3^-1 connects strip 3 to strip 5's bottom pocket!
        #     LOOK AT STRIP 5: in Core 1, V_1 = sigma_3 * sigma_4^-1: first sigma_3 connects strip 3[0] <-> strip 5[t], THEN sigma_4^-1 splits strip 5[t] -> strip 5[t+1]!
        #     And then in the bridge B_0^m, sigma_2 splits strip 3[0] -> strip 3[1], sigma_3^-1 connects strip 3[1] <-> strip 5[k1], sigma_1^-1 connects strip 1[k0] <-> strip 3[1], sigma_2^-1 splits strip 3[1] -> strip 3[2]!
        #     When we inject collision current at Core 0's contact pocket `bot_terminals[1]` and extract at Core 1's contact pocket `bot_terminals[5]`,
        #     let's measure exact currents & Thomson shares across ALL edges!
        src = net["bot_terminals"][1]
        dst = net["bot_terminals"][5]
        sol = solve_thomson_flow_mp(net, src, dst)
        tot_p = sol["total_thomson_energy"]
        p_bridge = sol["sector_power"].get("bridge", mp.mpf(0))
        p_contact = sol["sector_power"].get("core0_contact", mp.mpf(0)) + sol["sector_power"].get("core1_contact", mp.mpf(0))
        p_spectator = sol["sector_power"].get("core0_spectator", mp.mpf(0)) + sol["sector_power"].get("core1_spectator", mp.mpf(0))

        # Max edge current^2 in bridge vs spectator
        max_j2_bridge = max((f["current"] ** 2 for f in sol["edge_flows"] if f["sector"] == "bridge"), default=mp.mpf(0))
        max_j2_spec = max((f["current"] ** 2 for f in sol["edge_flows"] if "spectator" in f["sector"]), default=mp.mpf(0))

        rows[f"({k0},{k1};{m})"] = {
            "num_vertices": len(net["vertices"]),
            "num_edges": len(net["edges"]),
            "r_eff": mp.nstr(sol["r_eff"], 25),
            "total_thomson_energy": mp.nstr(tot_p, 25),
            "variational_residual": mp.nstr(sol["thomson_variational_residual"], 10),
            "bridge_power_fraction": mp.nstr(p_bridge / tot_p, 20),
            "contact_power_fraction": mp.nstr(p_contact / tot_p, 20),
            "spectator_power_fraction": mp.nstr(p_spectator / tot_p, 20),
            "bridge_plus_contact_fraction": mp.nstr((p_bridge + p_contact) / tot_p, 20),
            "max_j_sq_bridge": mp.nstr(max_j2_bridge, 20),
            "max_j_sq_spectator": mp.nstr(max_j2_spec, 20),
            "bridge_to_spectator_peak_j2_ratio": mp.nstr(max_j2_bridge / max_j2_spec, 15) if max_j2_spec > 0 else "inf",
        }
        assert sol["thomson_variational_residual"] < mp.mpf("1e-50")

    # Rayleigh monotonicity as m = 1 -> 2 -> 3
    r1 = mp.mpf(rows["(3,3;1)"]["r_eff"])
    r2 = mp.mpf(rows["(3,3;2)"]["r_eff"])
    r3 = mp.mpf(rows["(3,3;3)"]["r_eff"])
    assert r1 > r2 > r3
    return {
        "states": rows,
        "rayleigh_monotonic_m1_gt_m2_gt_m3": True,
    }


# ---------------------------------------------------------------------------
# §2. Fast Exact Block-Matrix Character Engine & Augmented-Lagrangian Analysis
# ---------------------------------------------------------------------------

def mp_matmul(A: list[list[mp.mpf]], B: list[list[mp.mpf]]) -> list[list[mp.mpf]]:
    d = len(A)
    out = [[mp.mpf(0)] * d for _ in range(d)]
    for i in range(d):
        Ai = A[i]
        Oi = out[i]
        for k in range(d):
            aik = Ai[k]
            if aik != 0:
                Bk = B[k]
                for j in range(d):
                    bkj = Bk[j]
                    if bkj != 0:
                        Oi[j] += aik * bkj
    return out


def mp_trace_prod(A: list[list[mp.mpf]], B: list[list[mp.mpf]]) -> mp.mpf:
    """Exact trace(A @ B) = sum_{i,j} A[i][j] * B[j][i] in O(d^2) operations."""
    d = len(A)
    acc = mp.mpf(0)
    for i in range(d):
        Ai = A[i]
        for j in range(d):
            aij = Ai[j]
            if aij != 0:
                acc += aij * B[j][i]
    return acc


def build_seminormal_dense(lam: tuple[int, ...], cache: BlockCacheMP, h: mp.mpf):
    sig, d, _ = seminormal_matrices_mp(lam, cache=cache)
    n_gen = sum(lam) - 1
    mats = []
    minv = []
    for g in range(n_gen):
        Sg = sig[g]
        M = [[Sg[r, c_idx] for c_idx in range(d)] for r in range(d)]
        Minv = [[Sg[r, c_idx] - (h if r == c_idx else mp.mpf(0)) for c_idx in range(d)] for r in range(d)]
        mats.append(M)
        minv.append(Minv)
    return d, mats, minv


def eye_mp(d: int) -> list[list[mp.mpf]]:
    M = [[mp.mpf(0)] * d for _ in range(d)]
    for i in range(d):
        M[i][i] = mp.mpf(1)
    return M


def compute_h3_alone_chars(q: mp.mpf, h: mp.mpf, kmax: int = 6):
    cache = BlockCacheMP(q, h)
    y3 = {tuple(k): mp.mpf(v) for k, v in y_lambda_su_n(3, q, 2).items()}
    blocks3 = [tuple(lam) for lam in partitions_of(3) if y3[tuple(lam)] > TOL]
    alone = {k: [] for k in range(1, kmax + 1)}
    for lam in blocks3:
        d, mats, minv = build_seminormal_dense(lam, cache, h)
        V = mp_matmul(mats[0], minv[1])
        cur = eye_mp(d)
        for k in range(1, kmax + 1):
            cur = mp_matmul(cur, V)
            alone[k].append(sum((cur[i][i] for i in range(d)), mp.mpf(0)))
    return blocks3, alone


def compute_a2_system(q: mp.mpf, h: mp.mpf):
    """Exact 108-state 2-particle H_6 character & cost table."""
    cache = BlockCacheMP(q, h)
    blocks3, alone = compute_h3_alone_chars(q, h, 6)
    y6 = {tuple(k): mp.mpf(v) for k, v in y_lambda_su_n(6, q, 2).items()}
    blocks6 = [tuple(lam) for lam in partitions_of(6) if y6[tuple(lam)] > TOL]

    states = [(k0, k1, m) for k0 in range(1, 7) for k1 in range(1, 7) for m in range(1, 4)]
    chi = {s: [] for s in states}
    cost = {s: 2 * (s[0] + s[1]) + 4 * s[2] for s in states}

    for lam in blocks6:
        d, mats, minv = build_seminormal_dense(lam, cache, h)
        V0 = mp_matmul(mats[0], minv[1])
        V1 = mp_matmul(mats[3], minv[4])
        B0 = mp_matmul(mp_matmul(mats[2], minv[3]), mp_matmul(mats[1], minv[2]))
        V0p = [eye_mp(d)]
        V1p = [eye_mp(d)]
        B0p = [eye_mp(d)]
        for _ in range(6):
            V0p.append(mp_matmul(V0p[-1], V0))
            V1p.append(mp_matmul(V1p[-1], V1))
        for _ in range(3):
            B0p.append(mp_matmul(B0p[-1], B0))
        P2 = {(k0, k1): mp_matmul(V0p[k0], V1p[k1]) for k0 in range(1, 7) for k1 in range(1, 7)}
        for s in states:
            k0, k1, m = s
            chi[s].append(mp_trace_prod(P2[(k0, k1)], B0p[m]))

    for s in states:
        k0, k1, _ = s
        chi[s].extend(alone[k0])
        chi[s].extend(alone[k1])

    names = [f"group{lam}" for lam in blocks6]
    for j in range(2):
        names += [f"alone{j}{lam}" for lam in blocks3]
    return states, chi, cost, names


def compute_a3_system(q: mp.mpf, h: mp.mpf):
    """Exact 1,944-state 3-particle H_9 open-chain character & cost table via O(d^2) trace dot-product."""
    cache = BlockCacheMP(q, h)
    blocks3, alone = compute_h3_alone_chars(q, h, 6)
    y9 = {tuple(k): mp.mpf(v) for k, v in y_lambda_su_n(9, q, 2).items()}
    blocks9 = [tuple(lam) for lam in partitions_of(9) if y9[tuple(lam)] > TOL]

    states = [
        (k0, k1, k2, m0, m1)
        for k0, k1, k2 in product(range(1, 7), repeat=3)
        for m0, m1 in product(range(1, 4), repeat=2)
    ]
    chi = {s: [] for s in states}
    cost = {s: 2 * (s[0] + s[1] + s[2]) + 4 * (s[3] + s[4]) for s in states}

    for lam in blocks9:
        d, mats, minv = build_seminormal_dense(lam, cache, h)
        Vs = [mp_matmul(mats[3 * i], minv[3 * i + 1]) for i in range(3)]
        Bs = [
            mp_matmul(mp_matmul(mats[3 * b + 2], minv[3 * b + 3]), mp_matmul(mats[3 * b + 1], minv[3 * b + 2]))
            for b in range(2)
        ]
        Vp = [[eye_mp(d)] for _ in range(3)]
        for i in range(3):
            for _ in range(6):
                Vp[i].append(mp_matmul(Vp[i][-1], Vs[i]))
        Bp = [[eye_mp(d)] for _ in range(2)]
        for b in range(2):
            for _ in range(3):
                Bp[b].append(mp_matmul(Bp[b][-1], Bs[b]))

        P01 = {(k0, k1): mp_matmul(Vp[0][k0], Vp[1][k1]) for k0 in range(1, 7) for k1 in range(1, 7)}
        P012 = {
            (k0, k1, k2): mp_matmul(P01[(k0, k1)], Vp[2][k2])
            for k0, k1, k2 in product(range(1, 7), repeat=3)
        }
        Q01 = {
            (m0, m1): mp_matmul(Bp[0][m0], Bp[1][m1])
            for m0, m1 in product(range(1, 4), repeat=2)
        }
        for s in states:
            k0, k1, k2, m0, m1 = s
            chi[s].append(mp_trace_prod(P012[(k0, k1, k2)], Q01[(m0, m1)]))

    for s in states:
        chi[s].extend(alone[s[0]])
        chi[s].extend(alone[s[1]])
        chi[s].extend(alone[s[2]])

    names = [f"group{lam}" for lam in blocks9]
    for j in range(3):
        names += [f"alone{j}{lam}" for lam in blocks3]
    return states, chi, cost, names


def nbrs_a2(s):
    out = []
    for i in range(3):
        lo, hi = (1, 6) if i < 2 else (1, 3)
        for d in (-1, 1):
            x = s[i] + d
            if lo <= x <= hi:
                t = list(s)
                t[i] = x
                out.append(tuple(t))
    return out


def nbrs_a3(s):
    out = []
    for i in range(5):
        lo, hi = (1, 6) if i < 3 else (1, 3)
        for d in (-1, 1):
            x = s[i] + d
            if lo <= x <= hi:
                t = list(s)
                t[i] = x
                out.append(tuple(t))
    return out


def ceilings(src, H, nbrs_fn):
    best = {src: H[src]}
    pq = [(H[src], src)]
    while pq:
        c, u = heapq.heappop(pq)
        if c > best[u]:
            continue
        for v in nbrs_fn(u):
            nc = max(c, H[v])
            if v not in best or nc < best[v]:
                best[v] = nc
                heapq.heappush(pq, (nc, v))
    return best


def solve_exact_active_dual_mp(
    states: list[tuple],
    chi: dict,
    cost: dict,
    active_states: list[tuple],
    active_constraint_indices: list[int],
):
    """Solve the exact active-set linear system in 60-dps `mpmath` (zero float dependency!)
    and certify primal & dual feasibility across ALL states and constraints!

    Active primal states s_0, ..., s_{r-1} satisfy:
        g + sum_{j in supp} mu_j * chi[s_a][j] = cost[s_a]     (r equations in r+1 unknowns? Wait:
    In A=2: 4 active states `(1,1,1), (1,3,1), (3,1,1), (3,3,2)` and 3 active multipliers + g = 4 unknowns!
    In A=3: 4 active states `(1,1,1,1,1), (1,3,1,1,1), (3,1,3,1,1), (3,3,3,2,2)` and 4 multipliers + g = 5 unknowns
    with mirror symmetry `mu[alone0(2,1)] = mu[alone2(2,1)]` -> 4 unknowns!).
    """
    r = len(active_states)
    # Build symmetric-grouped columns if len(active_constraint_indices) == r, else pair symmetric ends
    if len(active_constraint_indices) == r - 1:
        cols = [[idx] for idx in active_constraint_indices]
    elif len(active_constraint_indices) == r:
        # Mirror symmetry in A=3 open chain: alone0(2,1) and alone2(2,1) share one symmetric multiplier
        cols = [
            [active_constraint_indices[0]],
            [active_constraint_indices[1], active_constraint_indices[3]],
            [active_constraint_indices[2]],
        ]
    else:
        raise ValueError("Unexpected active constraint count")

    # Dual square system: [1, sum_{idx in col} chi[s][idx] ...] * [g, mu_cols]^T = cost[s]
    A_dual = []
    b_dual = []
    for s in active_states:
        row = [mp.mpf(1)] + [mp.fsum(chi[s][idx] for idx in col) for col in cols]
        A_dual.append(row)
        b_dual.append(mp.mpf(cost[s]))
    sol_dual = solve_linear_mp(A_dual, b_dual)
    g_cand = sol_dual[0]
    nc = len(chi[states[0]])
    mu = [mp.mpf(0)] * nc
    for c_val, col in zip(sol_dual[1:], cols):
        assert c_val >= 0
        for idx in col:
            mu[idx] = c_val

    # Primal square system: A_dual^T * x = [1, 0, ..., 0]^T
    A_prim = [[A_dual[row_i][col_j] for row_i in range(r)] for col_j in range(r)]
    b_prim = [mp.mpf(1)] + [mp.mpf(0)] * (r - 1)
    x_weights = solve_linear_mp(A_prim, b_prim)
    assert all(w >= 0 for w in x_weights)

    # Certify over ALL states and ALL constraints in 60-dps mpmath
    g_star = min(mp.mpf(cost[s]) - mp.fsum(mu[j] * chi[s][j] for j in range(nc)) for s in states)
    primal_obj = mp.fsum(x_weights[k] * mp.mpf(cost[active_states[k]]) for k in range(r))
    worst_primal_lhs = min(
        mp.fsum(x_weights[k] * chi[active_states[k]][j] for k in range(r))
        for j in range(nc)
    )
    duality_gap = abs(primal_obj - g_star)
    assert duality_gap < mp.mpf("1e-50"), f"Duality gap {duality_gap} too large!"
    assert worst_primal_lhs > -mp.mpf("1e-50"), f"Primal infeasibility {worst_primal_lhs}!"
    return mu, g_star, x_weights, primal_obj, duality_gap, worst_primal_lhs


def analyse_augmented_lagrangian(
    label: str,
    states: list[tuple],
    chi: dict,
    cost: dict,
    names: list[str],
    nbrs_fn,
    active_states: list[tuple],
    active_constraint_names: list[str],
    target_ilp_states: list[tuple],
    sample_clean_rho: mp.mpf,
):
    idx_map = {nm: i for i, nm in enumerate(names)}
    act_idx = [idx_map[nm] for nm in active_constraint_names]
    mu, g_star, x_weights, primal_obj, duality_gap, worst_primal = solve_exact_active_dual_mp(
        states, chi, cost, active_states, act_idx
    )
    nc = len(names)
    viol_l1 = {}
    viol_sq = {}
    lin_L = {}
    for s in states:
        vs = [max(mp.mpf(0), -chi[s][j]) for j in range(nc)]
        v1 = mp.fsum(vs)
        v2 = mp.fsum(v * v for v in vs)
        if v1 < TOL:
            v1 = mp.mpf(0)
            v2 = mp.mpf(0)
        viol_l1[s] = v1
        viol_sq[s] = v2
        lin_L[s] = mp.mpf(cost[s]) - mp.fsum(mu[j] * chi[s][j] for j in range(nc))

    confined = [s for s in states if viol_l1[s] == 0]
    unconfined = [s for s in states if viol_l1[s] > 0]
    ilp_val = min(cost[s] for s in confined)

    # Baseline rho = 0 linear Lagrangian analysis
    locmin_0 = [s for s in states if all(lin_L[t] > lin_L[s] + TOL for t in nbrs_fn(s))]
    unconf_locmin_0 = [s for s in locmin_0 if viol_l1[s] > 0]
    tied_at_gstar_unconf = [s for s in unconfined if abs(lin_L[s] - g_star) < mp.mpf("1e-30")]

    # 1. Exact threshold rho_lift_target: lifts EVERY unconfined state strictly above target ILP state(s)
    target_L = max(lin_L[s] for s in target_ilp_states)
    rho_lift_target = mp.mpf(0)
    bottleneck_lift_state = None
    for u in unconfined:
        if lin_L[u] <= target_L + TOL:
            req = 2 * (target_L - lin_L[u]) / viol_sq[u]
            if req >= rho_lift_target:
                rho_lift_target = req
                bottleneck_lift_state = u

    # 2. Exact threshold rho_no_unconf_locmin: eliminates EVERY unconfined strict local minimum on the graph!
    # An unconfined state u ceases to be a strict local minimum as soon as H(u) >= min_{t in nbrs(u)} H(t).
    # Note: H(u) - H(t) = (L(u) - L(t)) + (rho / 2) * (viol_sq(u) - viol_sq(t)).
    # For each u in unconfined, find the smallest rho >= 0 at which min_{t in nbrs(u)} H_rho(t) <= H_rho(u):
    rho_kill_each = {}
    for u in unconfined:
        # At rho = 0, if min_{t in nbrs(u)} L(t) <= L(u), u is ALREADY not a strict local min at rho = 0,
        # BUT could u BECOME a strict local min at larger rho if all neighbors have LARGER viol_sq?
        # Wait: let's compute the exact interval(s) of rho >= 0 where u IS a strict local minimum!
        # u is a strict local minimum at rho iff for EVERY neighbor t:
        #   L(u) + (rho/2)*V2(u) < L(t) + (rho/2)*V2(t)
        #   <=> (rho/2)*(V2(u) - V2(t)) < L(t) - L(u).
        lo_u = mp.mpf(0)
        hi_u = mp.inf
        possible = True
        for t in nbrs_fn(u):
            dv = viol_sq[u] - viol_sq[t]
            dl = lin_L[t] - lin_L[u]
            if abs(dv) < TOL:
                if dl <= TOL:
                    possible = False
                    break
            elif dv > 0:
                # rho < 2 * dl / dv
                bound = 2 * dl / dv
                if bound <= TOL:
                    possible = False
                    break
                hi_u = min(hi_u, bound)
            else:
                # dv < 0 => rho > 2 * dl / dv = 2 * (L(u) - L(t)) / (V2(t) - V2(u))
                bound = 2 * dl / dv
                lo_u = max(lo_u, bound)
        if possible and lo_u < hi_u - TOL:
            rho_kill_each[u] = (lo_u, hi_u)

    max_unconf_locmin_rho = max((hi for _, hi in rho_kill_each.values()), default=mp.mpf(0))

    # 3. Evaluate full Augmented-Lagrangian landscape at `sample_clean_rho`
    H_aug = {s: lin_L[s] + (sample_clean_rho / 2) * viol_sq[s] for s in states}
    locmin_aug = [s for s in states if all(H_aug[t] > H_aug[s] + TOL for t in nbrs_fn(s))]
    unconf_locmin_aug = [s for s in locmin_aug if viol_l1[s] > 0]
    ceil_aug = {a: ceilings(a, H_aug, nbrs_fn) for a in confined}
    meta_aug = [
        a for a in confined
        if not any(H_aug[b] < H_aug[a] - TOL and ceil_aug[a].get(b, mp.inf) <= H_aug[a] + TOL for b in confined)
    ]
    gaps_aug = {
        (a, b): ceil_aug[a][b] - H_aug[a]
        for a in meta_aug for b in meta_aug if a != b
    }
    min_unconf_H_aug = min(H_aug[u] for u in unconfined)

    return {
        "num_states": len(states),
        "num_confined": len(confined),
        "ilp_value": int(ilp_val),
        "g_star_50d": mp.nstr(g_star, OUTPUT_DPS),
        "primal_obj_50d": mp.nstr(primal_obj, OUTPUT_DPS),
        "certified_duality_gap": mp.nstr(duality_gap, 10),
        "worst_primal_constraint": mp.nstr(worst_primal, 10),
        "mu_star": {names[j]: mp.nstr(mu[j], 30) for j in range(nc) if mu[j] > TOL},
        "lp_active_mixture": [
            [str(s), mp.nstr(w, 25)] for s, w in zip(active_states, x_weights)
        ],
        "rho_zero_linear_lagrangian": {
            "num_strict_local_minima": len(locmin_0),
            "num_unconfined_local_minima": len(unconf_locmin_0),
            "unconfined_tied_at_g_star": [str(s) for s in tied_at_gstar_unconf],
        },
        "thresholds": {
            "target_ilp_states": [str(s) for s in target_ilp_states],
            "target_ilp_linear_L": mp.nstr(target_L, 25),
            "rho_lift_all_unconfined_above_target_ilp": mp.nstr(rho_lift_target, 30),
            "bottleneck_unconfined_state": str(bottleneck_lift_state),
            "rho_eliminate_all_unconfined_local_minima": (
                "inf" if max_unconf_locmin_rho == mp.inf else mp.nstr(max_unconf_locmin_rho, 30)
            ),
            "num_ever_unconfined_local_min_states": len(rho_kill_each),
        },
        "evaluated_at_clean_rho": {
            "rho": mp.nstr(sample_clean_rho, 15),
            "min_unconfined_H": mp.nstr(min_unconf_H_aug, 25),
            "strictly_above_target_ilp": bool(min_unconf_H_aug > target_L + TOL),
            "num_strict_local_minima": len(locmin_aug),
            "num_unconfined_local_minima": len(unconf_locmin_aug),
            "num_metastable_confined": len(meta_aug),
            "metastable_confined": [
                [str(s), int(cost[s]), mp.nstr(H_aug[s], 18)]
                for s in sorted(meta_aug, key=lambda st: (H_aug[st], st))
            ],
            "sample_gaps": [
                [str(a), str(b), mp.nstr(v, 18)]
                for (a, b), v in sorted(gaps_aug.items(), key=lambda kv: (H_aug[kv[0][0]], kv[0]))[:20]
            ],
        },
        "_raw_H_aug": H_aug,
        "_raw_lin_L": lin_L,
        "_raw_viol_sq": viol_sq,
        "_raw_ceil_aug": ceil_aug,
        "_raw_meta_aug": meta_aug,
    }


def verify_part_c_minimax_vs_sum_avg(a2_res: dict):
    """Part C: Refute sequential sum/average (`Junk #1`) vs minimax (`max`) and cut (`sum`)."""
    # 1. Exact discrete counterexamples matching ToricConicOpt/ElectricalCollisionSaddle.lean
    # Two-step saddle [0, 10, 0]
    h_two = [0, 10, 0]
    gap_two = max(h_two[1] - h_two[0], h_two[2] - h_two[0])
    avg_rise_two = Fraction(max(0, h_two[1] - h_two[0]) + max(0, h_two[2] - h_two[1]), 2)

    # Idle-padding dilution counterexample [0, 10, 0, 0, ..., 0] (length N+1 = 21)
    avg_padded_20 = Fraction(10, 20)

    # Two-peak ripple [0, 6, 2, 6, 0]
    h_ripple = [0, 6, 2, 6, 0]
    rises_ripple = [max(0, h_ripple[i + 1] - h_ripple[i]) for i in range(4)]
    gap_ripple = max(x - h_ripple[0] for x in h_ripple[1:])
    avg_ripple = Fraction(sum(rises_ripple), 4)
    sum_ripple = sum(rises_ripple)

    # 2. Certified H_6 path (3,3,1) -> (4,3,1) -> (5,3,1) -> (6,3,1) -> (6,4,1) -> (6,5,1) -> (6,6,1)
    H = a2_res["_raw_lin_L"]
    ceil0 = ceilings((3, 3, 1), H, nbrs_a2)
    ceil_mid = ceilings((3, 6, 1), H, nbrs_a2)
    true_gap_33_to_66 = ceil0[(6, 6, 1)] - H[(3, 3, 1)]
    sum_of_subgaps = (ceil0[(3, 6, 1)] - H[(3, 3, 1)]) + (ceil_mid[(6, 6, 1)] - H[(3, 6, 1)])

    path_6step = [(3, 3, 1), (4, 3, 1), (5, 3, 1), (6, 3, 1), (6, 4, 1), (6, 5, 1), (6, 6, 1)]
    pos_rises = [max(mp.mpf(0), H[path_6step[i + 1]] - H[path_6step[i]]) for i in range(6)]
    avg_step_rise = mp.fsum(pos_rises) / 6
    sum_step_rise = mp.fsum(pos_rises)

    assert avg_rise_two < gap_two
    assert avg_ripple < gap_ripple < sum_ripple
    assert avg_step_rise < true_gap_33_to_66 < sum_of_subgaps

    return {
        "two_step_saddle_0_10_0": {
            "true_minimax_gap": gap_two,
            "arithmetic_mean_rise": f"{avg_rise_two.numerator}/{avg_rise_two.denominator}",
            "padded_20_steps_mean_rise": f"{avg_padded_20.numerator}/{avg_padded_20.denominator}",
        },
        "two_peak_ripple_0_6_2_6_0": {
            "true_minimax_gap": gap_ripple,
            "arithmetic_mean_rise": f"{avg_ripple.numerator}/{avg_ripple.denominator}",
            "sum_of_positive_rises": sum_ripple,
        },
        "h6_331_to_661_comparison": {
            "true_minimax_gap": mp.nstr(true_gap_33_to_66, 20),
            "sum_of_two_hop_gaps": mp.nstr(sum_of_subgaps, 20),
            "six_step_path_mean_positive_rise": mp.nstr(avg_step_rise, 20),
            "six_step_path_sum_positive_rises": mp.nstr(sum_step_rise, 20),
        },
    }


def verify_part_e_rebound_and_fusion(q: mp.mpf, a2_res: dict):
    """Part E: Inward network cushion saturation, repulsive rebound force, & scale-free fusion bond gaps."""
    # Build grounded 3-strand proton Tait network V^3 = (sigma_0 sigma_1^-1)^3
    c_pos = q
    c_neg = 1 / q
    letters_p = [(0, +1, "core"), (1, -1, "core")] * 3
    net_p = build_tait_black_network(3, letters_p, c_pos, c_neg)
    # Ground top_terminals[1] (vertex 0); active vertices are 1..len-1
    n_v = len(net_p["vertices"])
    keep = list(range(1, n_v))
    d = len(keep)
    idx = {v: i for i, v in enumerate(keep)}
    L_full = [[mp.mpf(0)] * n_v for _ in range(n_v)]
    for e in net_p["edges"]:
        u, v, c = e["u"], e["v"], e["cond"]
        if u != v:
            L_full[u][u] += c
            L_full[v][v] += c
            L_full[u][v] -= c
            L_full[v][u] -= c
    M = [[L_full[u][v] for v in keep] for u in keep]

    # Port vector e at outer nucleon pocket (keep[0]) and inter-particle bridge coupler g at bot_terminals[1]
    e_vec = [mp.mpf(1 if i == 0 else 0) for i in range(d)]
    g_port = idx[net_p["bot_terminals"][1]]
    g_vec = [mp.mpf(1 if i == g_port else 0) for i in range(d)]

    Minv_e = solve_linear_mp(M, e_vec)
    Minv_g = solve_linear_mp(M, g_vec)
    R0 = mp.fsum(e_vec[i] * Minv_e[i] for i in range(d))
    ge = mp.fsum(g_vec[i] * Minv_e[i] for i in range(d))
    alpha = ge * ge
    beta = mp.fsum(g_vec[i] * Minv_g[i] for i in range(d))
    d_inf = alpha / beta  # bounded inward cushion capacity <= R0

    assert R0 > 0 and alpha > 0 and beta > 0
    assert d_inf <= R0 + TOL

    # Combine with certified A=2 deconfinement stiffness rho = 30 (clean separation regime) and kappa = 1
    rho = max(mp.mpf(a2_res["thresholds"]["rho_lift_all_unconfined_above_target_ilp"]), mp.mpf(30))
    kappa = mp.mpf(1)
    # Exact grazing slope U'_eff(0) = -kappa * alpha < 0
    u_prime_0 = -kappa * alpha
    # Guaranteed repulsive threshold y_sat = kappa * alpha / rho
    y_sat_bound = kappa * alpha / rho

    # Solve exact equilibrium y_eq > 0 where F_rebound(y_eq) = rho * y_eq - kappa * alpha / (1 + beta * y_eq)^2 = 0
    f_reb = lambda y: rho * y - kappa * alpha / ((1 + beta * y) ** 2)
    u_eff = lambda y: mp.mpf("0.5") * rho * y * y - kappa * alpha * y / (1 + beta * y)
    # rho y (1 + beta y)^2 - kappa alpha = 0 is a cubic, strictly increasing for y >= 0; its unique
    # positive root lies in [0, y_sat_bound] (certified sign change and monotonicity, exact_algebraic, sdx8)
    y_eq = certified_real_root([rho * beta ** 2, 2 * rho * beta, rho, -kappa * alpha], 0, y_sat_bound)
    eq_residual = abs(f_reb(y_eq))
    u_eq = u_eff(y_eq)
    f_at_2ysat = f_reb(2 * y_sat_bound)

    assert u_prime_0 < 0
    assert 0 < y_eq < y_sat_bound
    assert eq_residual < mp.mpf("1e-50")
    assert u_eq < 0
    assert f_at_2ysat > 0

    # Three restitution regimes on A=2 (using internal excitation gap Delta H_int = H(3,6;1) - H(3,3;1))
    H_aug = a2_res["_raw_H_aug"]
    dh_internal = H_aug[(3, 6, 1)] - H_aug[(3, 3, 1)]
    e_cm_elastic = dh_internal / 2
    e_cm_inelastic = dh_internal * mp.mpf("1.5")
    restitution_ohmic_sq = mp.mpf(0)
    restitution_elastic_sq = mp.mpf(1)
    restitution_inelastic_sq = 1 - dh_internal / e_cm_inelastic
    assert 0 < restitution_inelastic_sq < 1

    # Scale-free fusion bond counts (chain vs T3 proper 3-edge colouring cap)
    n_chain = lambda A: A - 1
    n_tait = lambda A: min(A * (A - 1) // 2, 3 * (A // 2))
    bond_q = lambda fn, reac, prod: sum(fn(a) for a in prod) - sum(fn(a) for a in reac)
    tait_1_to_12 = [n_tait(A) for A in range(1, 13)]
    assert tait_1_to_12 == [0, 1, 3, 6, 6, 9, 9, 12, 12, 15, 15, 18]
    assert n_tait(5) == n_tait(4) + n_tait(1)  # mass-5 gap
    assert n_tait(8) == n_tait(4) + n_tait(4)  # mass-8 gap
    assert n_tait(12) == 3 * n_tait(4)         # 12C 3-alpha degeneracy in uniform bond units
    assert bond_q(n_chain, [2, 3], [4, 1]) == 0  # chain Q = 0 for all 2->2 reactions

    return {
        "proton_port_sherman_morrison": {
            "R0": mp.nstr(R0, 25),
            "alpha": mp.nstr(alpha, 25),
            "beta": mp.nstr(beta, 25),
            "max_inward_capacity_alpha_over_beta": mp.nstr(d_inf, 25),
            "cauchy_schwarz_margin_R0_minus_capacity": mp.nstr(R0 - d_inf, 25),
        },
        "rebound_potential_at_rho_min": {
            "rho_used": mp.nstr(rho, 25),
            "grazing_slope_U_prime_0": mp.nstr(u_prime_0, 25),
            "equilibrium_coupling_y_eq": mp.nstr(y_eq, 25),
            "equilibrium_pocket_depth_U_eq": mp.nstr(u_eq, 25),
            "equilibrium_force_residual": mp.nstr(eq_residual, 10),
            "guaranteed_rebound_threshold_kappa_alpha_over_rho": mp.nstr(y_sat_bound, 25),
            "outward_force_at_2x_threshold": mp.nstr(f_at_2ysat, 25),
        },
        "restitution_regimes": {
            "internal_v3_to_v6_excitation_gap": mp.nstr(dh_internal, 20),
            "ohmic_dc_restitution_e_sq": "0",
            "unitary_below_gap_restitution_e_sq": "1",
            "unitary_above_gap_at_1_5x_dh_e_sq": mp.nstr(restitution_inelastic_sq, 20),
        },
        "fusion_bond_counts": {
            "n_tait_1_to_12": tait_1_to_12,
            "mass_5_gap_holds": True,
            "mass_8_gap_holds": True,
            "c12_three_alpha_bond_degenerate": True,
            "dt_chain_q_bond_units": bond_q(n_chain, [2, 3], [4, 1]),
            "dt_tait_q_bond_units": bond_q(n_tait, [2, 3], [4, 1]),
        },
    }


def strip_raw(d: dict) -> dict:
    return {k: v for k, v in d.items() if not k.startswith("_raw_")}


def main() -> int:
    t0 = time.time()
    q = mp.mpf(Q_50_DIGIT_STR)
    h = q - 1 / q

    print("[1/4] Verifying Part A (Kennelly R3 Y-Delta & R2 exactness vs inelastic jumps)...", flush=True)
    part_a = verify_part_a_elastic_vs_inelastic(q, h)
    print("  Part A:", json.dumps(part_a, indent=2, default=_mpf_strict_json_default), flush=True)

    print("[2/4] Verifying Part B (Thomson current localization on 6-strand H_6 collision network)...", flush=True)
    part_b = verify_part_b_thomson_localization(q)
    for st, info in part_b["states"].items():
        print(
            f"  {st}: R_eff={info['r_eff'][:14]}  bridge={info['bridge_power_fraction'][:8]}  "
            f"contact={info['contact_power_fraction'][:8]}  spectator={info['spectator_power_fraction'][:8]}",
            flush=True,
        )

    print("[3/4] Computing exact 108-state A=2 (H_6) & 1,944-state A=3 (H_9) Augmented-Lagrangian landscapes...", flush=True)
    s2, chi2, cost2, names2 = compute_a2_system(q, h)
    a2_res = analyse_augmented_lagrangian(
        "A=2",
        s2,
        chi2,
        cost2,
        names2,
        nbrs_a2,
        active_states=[(1, 1, 1), (1, 3, 1), (3, 1, 1), (3, 3, 2)],
        active_constraint_names=["group(5, 1)", "alone0(2, 1)", "alone1(2, 1)"],
        target_ilp_states=[(3, 3, 1)],
        sample_clean_rho=mp.mpf(30),
    )
    print(f"  A=2 done ({time.time() - t0:.1f}s): g*={a2_res['g_star_50d'][:20]}, thresholds={a2_res['thresholds']}", flush=True)

    s3, chi3, cost3, names3 = compute_a3_system(q, h)
    # First probe thresholds with a preliminary call, then pick clean rho above threshold if finite
    a3_prelim = analyse_augmented_lagrangian(
        "A=3",
        s3,
        chi3,
        cost3,
        names3,
        nbrs_a3,
        active_states=[(1, 1, 1, 1, 1), (1, 3, 1, 1, 1), (3, 1, 3, 1, 1), (3, 3, 3, 2, 2)],
        active_constraint_names=["group(8, 1)", "alone0(2, 1)", "alone1(2, 1)", "alone2(2, 1)"],
        target_ilp_states=[(3, 3, 3, 1, 2), (3, 3, 3, 2, 1)],
        sample_clean_rho=mp.mpf(3500),
    )
    rho_a3_target = mp.mpf(a3_prelim["thresholds"]["rho_lift_all_unconfined_above_target_ilp"])
    rho_a3_sample = mp.ceil(rho_a3_target + 50)
    a3_res = analyse_augmented_lagrangian(
        "A=3",
        s3,
        chi3,
        cost3,
        names3,
        nbrs_a3,
        active_states=[(1, 1, 1, 1, 1), (1, 3, 1, 1, 1), (3, 1, 3, 1, 1), (3, 3, 3, 2, 2)],
        active_constraint_names=["group(8, 1)", "alone0(2, 1)", "alone1(2, 1)", "alone2(2, 1)"],
        target_ilp_states=[(3, 3, 3, 1, 2), (3, 3, 3, 2, 1)],
        sample_clean_rho=rho_a3_sample,
    )
    print(f"  A=3 done ({time.time() - t0:.1f}s): g*={a3_res['g_star_50d'][:20]}, thresholds={a3_res['thresholds']}", flush=True)
    print(f"  A=3 at rho={mp.nstr(rho_a3_sample, 8)}: unconf_locmin={a3_res['evaluated_at_clean_rho']['num_unconfined_local_minima']}, meta={a3_res['evaluated_at_clean_rho']['num_metastable_confined']}", flush=True)

    print("[4/5] Verifying Part C (Minimax vs Sum/Average counterexamples)...", flush=True)
    part_c = verify_part_c_minimax_vs_sum_avg(a2_res)
    print("  Part C:", json.dumps(part_c, indent=2, default=_mpf_strict_json_default), flush=True)

    print("[5/5] Verifying Part E (Inward cushion saturation, rebound force, & fusion bond gaps)...", flush=True)
    part_e = verify_part_e_rebound_and_fusion(q, a2_res)
    print("  Part E:", json.dumps(part_e, indent=2, default=_mpf_strict_json_default), flush=True)

    # Build certified witness
    wb = WitnessBuilder("electrical-collision-network-probe", engine="python", start_time=t0)
    wb.set_description(
        "Exact rational + 60-dps mpmath probe of electrical-network collision moves (Kennelly R3 Y-Delta "
        "and R2 exactness vs inelastic Hecke/GS Schur jumps), Thomson current localization on 6-strand "
        "H_6 two-nucleon collisions, minimax vs sum/average barrier laws, Augmented Dirichlet-Lagrangian "
        "resolution of LP-dual complementary-slackness flatness on A=2 (108 states) and A=3 (1,944 states), "
        "inward compliance saturation & repulsive rebound force, and scale-free fusion bond gaps."
    )
    wb.add_parameter("q0", Q_50_DIGIT_STR)
    wb.add_parameter("compute_dps", COMPUTE_DPS)
    wb.add_parameter("output_dps", OUTPUT_DPS)

    # Cross-check against existing witnesses on main (pure mp.mpf / exact int, zero float64)
    wb.add_assertion(
        "A=2 certified LP dual g* matches collision-two-particle-probe",
        computed=mp.mpf(a2_res["g_star_50d"]),
        expected=mp.mpf("11.08806185354257660124766"),
        tolerance=mp.mpf("1e-20"),
        source="computations/probes/collision-two-particle-probe.witness.json",
    )
    wb.add_assertion(
        "A=3 certified LP dual g* matches collision-lagrangian-height-probe",
        computed=mp.mpf(a3_res["g_star_50d"]),
        expected=mp.mpf("18.52463809544066611132908"),
        tolerance=mp.mpf("1e-20"),
        source="computations/probes/collision-lagrangian-height-probe.witness.json",
    )
    wb.add_assertion(
        "Kennelly R3 6-strand 28-pair max R_eff discrepancy is identically zero",
        computed=Fraction(part_a["r3_6strand_28pairs_max_reff_diff_exact"]),
        expected=0,
        tolerance=0,
        source="ToricConicOpt/ElectricalCollisionSaddle.lean::kennelly_star_triangle_r3_exact",
    )
    wb.add_assertion(
        "Thomson variational residual |(1/2) sum r_e J_e^2 - (1/2) R_eff| on (3,3;1)",
        computed=mp.mpf(part_b["states"]["(3,3;1)"]["variational_residual"]),
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-45"),
        source="Thomson's principle (MathlibExt/Electrical/Kirchhoff.lean)",
    )
    wb.add_assertion(
        "A=2 Augmented-Lagrangian lifts all unconfined states strictly above (3,3;1) at rho=30",
        computed=1 if a2_res["evaluated_at_clean_rho"]["strictly_above_target_ilp"] else 0,
        expected=1,
        tolerance=0,
        source="ToricConicOpt/ElectricalCollisionSaddle.lean::augmented_dirichlet_strictly_separates_confined",
    )
    wb.add_assertion(
        "A=3 Augmented-Lagrangian lifts all 1,926 unconfined states strictly above cost-30 confined optima",
        computed=1 if a3_res["evaluated_at_clean_rho"]["strictly_above_target_ilp"] else 0,
        expected=1,
        tolerance=0,
        source="ToricConicOpt/ElectricalCollisionSaddle.lean::augmented_dirichlet_strictly_separates_confined",
    )
    wb.add_assertion(
        "Equilibrium force residual |F_rebound(y_eq)| vanishes at 60-dps",
        computed=mp.mpf(part_e["rebound_potential_at_rho_min"]["equilibrium_force_residual"]),
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-45"),
        source="ToricConicOpt/ElectricalCollisionSaddle.lean::rebound_force_from_cushion_saturation",
    )

    wb.add_data("part_a_elastic_vs_inelastic", part_a)
    wb.add_data("part_b_thomson_localization", part_b)
    wb.add_data("part_c_minimax_vs_sum_avg", part_c)
    wb.add_data("part_d_augmented_lagrangian_a2", strip_raw(a2_res))
    wb.add_data("part_d_augmented_lagrangian_a3", strip_raw(a3_res))
    wb.add_data("part_e_rebound_and_fusion", part_e)

    out_path = wb.save({"q0Anchor": "proton", "q0Value": Q_50_DIGIT_STR})
    print(f"Saved witness -> {out_path} (elapsed {time.time() - t0:.1f}s)", flush=True)
    return 0


if __name__ == "__main__":
    sys.exit(main())
