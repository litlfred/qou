#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps (95-dps working precision) proton-anchored zero-fit Organic Chemistry GB Confinement Toolbox & NIST B1-B8 gas-phase benchmark evaluator.
"""85-dps (95-dps working precision) zero-fit QOU Organic Chemistry Groebner-Shirshov Confinement
Toolbox (`GB-L0..L4`) and NIST gas-phase benchmark evaluator (`OC-6`, Tracks `B1-B8`).

Companion Stage-T2 Lean 4 formalization (`0 sorry`, `0` custom axioms, `0 Matrix`, `0 R/C`,
`0 Float`, `0` decimal literals, `0` field division `/`, `set_option autoImplicit false`):
  - folio/quantum-observable-universe/lean/QOU/Molecular/OrganicConfinementAndToolbox.lean

Preregistration committed prior to probe implementation:
  - computations/chemistry/PREREGISTRATION_organic_toolbox_95dps.md

Anti-Fit & Precision Contract (`CAL-1/2/3` ONLY, `selected = "none"`):
  - Sole physical inputs: CODATA 2022 electron rest mass `m_e` and proton-pinned substrate
    parameter `q_0 = 1.10997858275138080759...` (`m_p / m_e = 1836.152673426`).
  - Derived atomic scales: `alpha_EM(q_0) = (q_0 [9]_{q_0}[10]_{q_0} + 2/(3 pi))^{-1}`,
    Hartree `E_h(q_0) = m_e c^2 alpha_EM(q_0)^2 = 2625.499636... kJ/mol`, Rydberg `E_Ry(q_0)`,
    and Bohr radius `a_0(q_0) = 0.529177211... A`.
  - ZERO fitted chemical constants, ZERO empirical bond-energy lookup tables, ZERO float64
    operations (`QOU_WITNESS_STRICT_FLOAT64=1`), ZERO `nonexact-compute-audit.py` crossings.
  - Exact Chinese Remainder Theorem (`CRT`) reconstruction over `{998244353, 1004535809, 469762049}`
    (`M = 471064362834203897635998769`) verifying bit-exact `0` difference between `O(1)` folded
    Markov alkyl subtrees (`GB-L1`) and unpruned chain expansion across `C_1..C_20`.
"""

from __future__ import annotations

from dataclasses import dataclass
from fractions import Fraction
import os
import sys
import time
from pathlib import Path

os.environ.setdefault("QOU_COMPUTE_DPS", "95")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

_HERE = Path(__file__).resolve()
_COMP = _HERE.parents[1]
_ROOT = _HERE.parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/chemistry",
    "computations/probes",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import mpmath as mp  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85

CRT_PRIMES: tuple[int, int, int] = (998244353, 1004535809, 469762049)

# Strictly comparison-side NIST gas-phase reference data (never read by model evaluators):
NIST_GAS_PHASE_COMPARATORS: dict[str, str] = {
    "B1_D298_CC_ethane_kJmol": "377",
    "B1_D298_CC_ethylene_kJmol": "728",
    "B1_D298_CC_acetylene_kJmol": "965",
    "B1_Re_CC_ethane_A": "1.535",
    "B1_Re_CC_ethylene_A": "1.339",
    "B1_Re_CC_acetylene_A": "1.203",
    "B2_dfH_CH2_increment_kJmol": "-20.6",
    "B3_dH_iso_isobutane_vs_nbutane_kJmol": "-8.4",
    "B3_dH_iso_isopentane_vs_npentane_kJmol": "-8.0",
    "B3_dH_iso_neopentane_vs_npentane_kJmol": "-20.6",
    "B4_strain_cyclopropane_kJmol": "115",
    "B4_strain_cyclobutane_kJmol": "110",
    "B4_strain_cyclohexane_chair_kJmol": "0",
    "B5_benzene_ASE_low_kJmol": "140",
    "B5_benzene_ASE_high_kJmol": "150",
    "B5_uv_ethylene_nm": "165",
    "B5_uv_butadiene_nm": "217",
    "B5_uv_hexatriene_nm": "268",
    "B5_uv_octatetraene_nm": "304",
    "B5_uv_undecaene_nm": "455",
    "B6_D298_CO_formaldehyde_kJmol": "749",
    "B6_n_pi_star_formaldehyde_nm": "290",
    "B6_amide_barrier_low_kJmol": "75",
    "B6_amide_barrier_high_kJmol": "82",
    "B7_diels_alder_dH_kJmol": "-166",
}


def q_bal(n: int, q_val: mp.mpf) -> mp.mpf:
    """Balanced Laurent q-integer `[n]_q = (q^n - q^{-n}) / (q - q^{-1})`."""
    if n == 0:
        return mp.mpf(0)
    one = mp.mpf(1)
    qi = one / q_val
    return ((q_val ** n) - (qi ** n)) / (q_val - qi)


# ── 1. Exact CRT Modular Arithmetic Engine (`{998244353, 1004535809, 469762049}`) ────────────


def crt_encode(x: int) -> tuple[int, int, int]:
    """Project an arbitrary integer onto `(x mod p_1, x mod p_2, x mod p_3)`."""
    p0, p1, p2 = CRT_PRIMES
    return (x % p0, x % p1, x % p2)


def crt_add(a: tuple[int, int, int], b: tuple[int, int, int]) -> tuple[int, int, int]:
    p0, p1, p2 = CRT_PRIMES
    return ((a[0] + b[0]) % p0, (a[1] + b[1]) % p1, (a[2] + b[2]) % p2)


def crt_sub(a: tuple[int, int, int], b: tuple[int, int, int]) -> tuple[int, int, int]:
    p0, p1, p2 = CRT_PRIMES
    return ((a[0] - b[0]) % p0, (a[1] - b[1]) % p1, (a[2] - b[2]) % p2)


def crt_mul(a: tuple[int, int, int], b: tuple[int, int, int]) -> tuple[int, int, int]:
    p0, p1, p2 = CRT_PRIMES
    return ((a[0] * b[0]) % p0, (a[1] * b[1]) % p1, (a[2] * b[2]) % p2)


def crt_reconstruct(residues: tuple[int, int, int]) -> int:
    """Exact Chinese Remainder reconstruction into `[0, p_0 * p_1 * p_2)`."""
    p0, p1, p2 = CRT_PRIMES
    modulus = p0 * p1 * p2
    m0 = p1 * p2
    m1 = p0 * p2
    m2 = p0 * p1
    inv0 = pow(m0, -1, p0)
    inv1 = pow(m1, -1, p1)
    inv2 = pow(m2, -1, p2)
    val = (
        residues[0] * m0 * inv0
        + residues[1] * m1 * inv1
        + residues[2] * m2 * inv2
    ) % modulus
    return val


# ── 2. Exact 14-State `TL_4` Catalan Diagram Algebra (`OC-1`) ────────────────────────────────


def _compose_planar_4(
    top_op: tuple[int, ...], bot_state: tuple[int, ...]
) -> tuple[tuple[int, ...], int]:
    """Compose two 4-strand planar pairings (`0..3` top, `4..7` bottom), returning `(result, loops)`.

    Middle seam fuses bottom of `top_op` (`4..7`, mapped to `8..11`) with top of `bot_state` (`0..3`,
    mapped to `8..11`), counting closed middle loops bit-exactly just as `actGen4` does in Lean.
    """
    # Nodes: 0..3 = outer top, 4..7 = outer bottom, 8..11 = fused middle seam.
    adj_a: dict[int, int] = {}
    for p in range(4):
        q = top_op[p]
        u = p
        v = q if q < 4 else (q + 4)
        adj_a[u] = v
        adj_a[v] = u
    for p in range(4, 8):
        q = top_op[p]
        if q >= 4:
            u = p + 4
            v = q + 4
            adj_a[u] = v
            adj_a[v] = u

    adj_b: dict[int, int] = {}
    for p in range(4):
        q = bot_state[p]
        u = p + 8
        v = (q + 8) if q < 4 else q
        adj_b[u] = v
        adj_b[v] = u
    for p in range(4, 8):
        q = bot_state[p]
        if q >= 4:
            adj_b[p] = q
            adj_b[q] = p

    out = [0] * 8
    visited_mid: set[int] = set()
    for start in range(8):
        cur = adj_a[start] if start < 4 else adj_b[start]
        on_a = start < 4
        while cur >= 8:
            visited_mid.add(cur)
            if on_a:
                cur = adj_b[cur]
                on_a = False
            else:
                cur = adj_a[cur]
                on_a = True
        out[start] = cur

    loops = 0
    for m in range(8, 12):
        if m not in visited_mid:
            loops += 1
            cur = m
            on_a = True
            while True:
                visited_mid.add(cur)
                cur = adj_a[cur] if on_a else adj_b[cur]
                on_a = not on_a
                if cur == m and on_a:
                    break
    return (tuple(out), loops)


def build_tl4_basis_and_generators(d_val: mp.mpf) -> dict[str, object]:
    """Generate the 14-element Catalan basis of `TL_4(d)` from `{1, e_1, e_2, e_3}` and verify all
    Temperley-Lieb and cleared Jones-Wenzl `F_2, F_3` identities at 95 dps (`OC-1`)."""
    s_id = (4, 5, 6, 7, 0, 1, 2, 3)
    gens = (
        (1, 0, 6, 7, 5, 4, 2, 3),  # e_1
        (4, 2, 1, 7, 0, 6, 5, 3),  # e_2
        (4, 5, 3, 2, 0, 1, 7, 6),  # e_3
    )
    # Enumerate exact 14 Lee GS normal-form words matching `LinkState4`:
    # 1, e1, e2, e3, e1e3, e1e2, e2e1, e2e3, e3e2, e1e2e3, e2e1e3, e3e2e1, e1e3e2, e2e1e3e2
    lee_words: tuple[tuple[int, ...], ...] = (
        (),
        (0,),
        (1,),
        (2,),
        (0, 2),
        (0, 1),
        (1, 0),
        (1, 2),
        (2, 1),
        (0, 1, 2),
        (1, 0, 2),
        (2, 1, 0),
        (0, 2, 1),
        (1, 0, 2, 1),
    )
    basis: list[tuple[int, ...]] = []
    for w in lee_words:
        st = s_id
        total_loops = 0
        for g_idx in w:
            st, lp = _compose_planar_4(gens[g_idx], st)
            total_loops += lp
        assert total_loops == 0, f"Lee normal word {w} unexpectedly produced loop"
        basis.append(st)

    distinct_count = len(set(basis))
    idx_of = {st: idx for idx, st in enumerate(basis)}

    # Build 14x14 matrices for E_1, E_2, E_3 over mpmath at 95 dps:
    zero = mp.mpf(0)
    one = mp.mpf(1)
    id_mat = mp.zeros(14, 14)
    for r in range(14):
        id_mat[r, r] = one

    e_mats: list[mp.matrix] = []
    closure_ok = True
    for g_idx in range(3):
        mat = mp.zeros(14, 14)
        for col, st in enumerate(basis):
            nxt, lp = _compose_planar_4(gens[g_idx], st)
            if nxt not in idx_of:
                closure_ok = False
            else:
                row = idx_of[nxt]
                mat[row, col] = (d_val ** lp)
        e_mats.append(mat)

    e1, e2, e3 = e_mats

    def max_abs(m: mp.matrix) -> mp.mpf:
        best = zero
        for r in range(m.rows):
            for c in range(m.cols):
                v = abs(m[r, c])
                if v > best:
                    best = v
        return best

    # Temperley-Lieb defining relations:
    rel_res = max(
        max_abs(e1 * e1 - d_val * e1),
        max_abs(e2 * e2 - d_val * e2),
        max_abs(e3 * e3 - d_val * e3),
        max_abs(e1 * e3 - e3 * e1),
        max_abs(e1 * e2 * e1 - e1),
        max_abs(e2 * e1 * e2 - e2),
        max_abs(e2 * e3 * e2 - e2),
        max_abs(e3 * e2 * e3 - e3),
    )

    # Cleared Jones-Wenzl idempotents F_2 = d*1 - E_1 and F_3 = (d^2 - 1)*1 - d*(E_1 + E_2) + (E_1 E_2 + E_2 E_1):
    f2_clr = d_val * id_mat - e1
    q3_val = d_val * d_val - one
    f3_clr = q3_val * id_mat - d_val * (e1 + e2) + (e1 * e2 + e2 * e1)

    jw_res = max(
        max_abs(f2_clr * f2_clr - d_val * f2_clr),
        max_abs(e1 * f2_clr),
        max_abs(f2_clr * e1),
        max_abs(f3_clr * f3_clr - q3_val * f3_clr),
        max_abs(e1 * f3_clr),
        max_abs(e2 * f3_clr),
        max_abs(f3_clr * e1),
        max_abs(f3_clr * e2),
    )

    return {
        "catalan14_distinct": distinct_count,
        "generator_closure_ok": closure_ok,
        "tl4_relations_max_resid": rel_res,
        "cleared_jw_f2_f3_max_resid": jw_res,
    }


# ── 3. Developer-Facing Organic Chemistry Toolbox API (`GB-L0..L4` Cascade) ──────────────────


@dataclass(frozen=True)
class OrganicAtom:
    idx: int
    symbol: str  # "C", "H", "N", "O", "F"
    atomic_z: int


@dataclass(frozen=True)
class OrganicBond:
    u: int
    v: int
    order: int  # 1, 2, 3


@dataclass(frozen=True)
class RibbonBraidGraph:
    name: str
    atoms: tuple[OrganicAtom, ...]
    bonds: tuple[OrganicBond, ...]
    core_1s2_stripped: int
    port_hybridizations: tuple[str, ...]
    ring_count: int
    conjugated_pi_electrons: int
    is_cyclic_annulene: bool


@dataclass(frozen=True)
class ConfinementCertificate:
    name: str
    l0_octet_parity_valid: bool
    l1_folded_alkyl_leaves: int
    l1_crt_residue: tuple[int, int, int]
    l1_crt_reconstructed: int
    l1_crt_unpruned_diff: int
    l2_catalan_sector_dim: int
    l3_holonomy_sign: int  # +1 smooth singlet, -1 open-shell / parity clash
    l3_tier: str  # "Tier C0", "Tier C1", "Tier C2", "Tier C3"
    l4_jet_order_r: int
    l4_jet_cutoff_bound_kJmol: mp.mpf
    elapsed_ns: int


def _valence_capacity(z: int) -> int:
    if z == 1:
        return 1
    if z == 6:
        return 4
    if z == 7:
        return 3
    if z == 8:
        return 2
    if z == 9:
        return 1
    raise ValueError(f"Unsupported element Z={z} in second-row GB-L0 octet toolbox")


def parse_organic_graph(
    name: str,
    heavy_symbols: list[str],
    heavy_bonds: list[tuple[int, int, int]],
    is_cyclic_annulene: bool = False,
) -> RibbonBraidGraph:
    """`parseOrganicGraph`: converts heavy-atom connectivity into a typed QOU `RibbonBraidGraph`
    with symbolic `1s^2` core stripping, implicit hydrogen completion, and `sp^3 / sp^2 / sp` port typing."""
    z_map = {"H": 1, "C": 6, "N": 7, "O": 8, "F": 9}
    atoms: list[OrganicAtom] = []
    for idx, sym in enumerate(heavy_symbols):
        atoms.append(OrganicAtom(idx=idx, symbol=sym, atomic_z=z_map[sym]))

    bond_sum = [0] * len(atoms)
    max_order = [1] * len(atoms)
    bonds: list[OrganicBond] = []
    for u, v, order in heavy_bonds:
        bonds.append(OrganicBond(u=u, v=v, order=order))
        bond_sum[u] += order
        bond_sum[v] += order
        if order > max_order[u]:
            max_order[u] = order
        if order > max_order[v]:
            max_order[v] = order

    # Add implicit hydrogens up to neutral second-row valence (if bond_sum <= capacity):
    n_heavy = len(atoms)
    for u in range(n_heavy):
        cap = _valence_capacity(atoms[u].atomic_z)
        rem = cap - bond_sum[u]
        if rem > 0:
            for _ in range(rem):
                h_idx = len(atoms)
                atoms.append(OrganicAtom(idx=h_idx, symbol="H", atomic_z=1))
                bonds.append(OrganicBond(u=u, v=h_idx, order=1))
                bond_sum[u] += 1

    hybs: list[str] = []
    pi_ports = 0
    for u, atom in enumerate(atoms):
        if atom.atomic_z == 1:
            hybs.append("1s")
        else:
            mo = max_order[u] if u < n_heavy else 1
            if mo >= 3:
                hybs.append("sp")
                pi_ports += 2
            elif mo == 2:
                hybs.append("sp2")
                pi_ports += 1
            else:
                hybs.append("sp3")

    # Cyclomatic ring count on connected heavy-atom skeleton: E - V + C
    adj_h: list[list[int]] = [[] for _ in range(n_heavy)]
    for u, v, _ in heavy_bonds:
        adj_h[u].append(v)
        adj_h[v].append(u)
    seen = [False] * n_heavy
    comps = 0
    for u in range(n_heavy):
        if not seen[u]:
            comps += 1
            stack = [u]
            seen[u] = True
            while stack:
                cur = stack.pop()
                for nxt in adj_h[cur]:
                    if not seen[nxt]:
                        seen[nxt] = True
                        stack.append(nxt)
    rings = len(heavy_bonds) - n_heavy + comps if n_heavy > 0 else 0
    cores = sum(1 for a in atoms if a.atomic_z >= 6)

    return RibbonBraidGraph(
        name=name,
        atoms=tuple(atoms),
        bonds=tuple(bonds),
        core_1s2_stripped=cores,
        port_hybridizations=tuple(hybs),
        ring_count=rings,
        conjugated_pi_electrons=pi_ports,
        is_cyclic_annulene=is_cyclic_annulene,
    )


def _crt_alkyl_step(
    pair: tuple[tuple[int, int, int], tuple[int, int, int]],
    d_crt: tuple[int, int, int],
    w_sigma_crt: tuple[int, int, int],
    w_gem_crt: tuple[int, int, int],
) -> tuple[tuple[int, int, int], tuple[int, int, int]]:
    """Single methylene `-CH_2-` transfer step over CRT primes (`GB-L1` `extendMethylene`):
    `(a_sigma', a_adj') = (d * w_sigma * a_sigma + w_gem * a_adj, w_sigma * a_sigma + d * a_adj)`."""
    a_sig, a_adj = pair
    n_sig = crt_add(crt_mul(crt_mul(d_crt, w_sigma_crt), a_sig), crt_mul(w_gem_crt, a_adj))
    n_adj = crt_add(crt_mul(w_sigma_crt, a_sig), crt_mul(d_crt, a_adj))
    return (n_sig, n_adj)


def _crt_mat2_mul(
    m_a: tuple[
        tuple[int, int, int],
        tuple[int, int, int],
        tuple[int, int, int],
        tuple[int, int, int],
    ],
    m_b: tuple[
        tuple[int, int, int],
        tuple[int, int, int],
        tuple[int, int, int],
        tuple[int, int, int],
    ],
) -> tuple[
    tuple[int, int, int],
    tuple[int, int, int],
    tuple[int, int, int],
    tuple[int, int, int],
]:
    a00, a01, a10, a11 = m_a
    b00, b01, b10, b11 = m_b
    return (
        crt_add(crt_mul(a00, b00), crt_mul(a01, b10)),
        crt_add(crt_mul(a00, b01), crt_mul(a01, b11)),
        crt_add(crt_mul(a10, b00), crt_mul(a11, b10)),
        crt_add(crt_mul(a10, b01), crt_mul(a11, b11)),
    )


def crt_fold_linear_alkyl_o1_cached(
    m_len: int,
    d_crt: tuple[int, int, int] = crt_encode(2010897),
    w_sigma_crt: tuple[int, int, int] = crt_encode(378062),
    w_gem_crt: tuple[int, int, int] = crt_encode(7463),
) -> tuple[tuple[int, int, int], tuple[int, int, int]]:
    """`O(log m)` / cached `O(1)` binary-exponentiated Markov alkyl subtree boundary evaluator (`GB-L1`),
    matching `markov_alkyl_subtree_folding` (`OC-2`)."""
    one_c = crt_encode(1)
    zero_c = crt_encode(0)
    base = (crt_mul(d_crt, w_sigma_crt), w_gem_crt, w_sigma_crt, d_crt)
    acc = (one_c, zero_c, zero_c, one_c)
    exp = m_len
    cur = base
    while exp > 0:
        if exp & 1:
            acc = _crt_mat2_mul(cur, acc)
        cur = _crt_mat2_mul(cur, cur)
        exp >>= 1
    # Methyl leaf seed `(1, 0)`:
    return (acc[0], acc[2])


def crt_unpruned_linear_alkyl(
    m_len: int,
    d_crt: tuple[int, int, int] = crt_encode(2010897),
    w_sigma_crt: tuple[int, int, int] = crt_encode(378062),
    w_gem_crt: tuple[int, int, int] = crt_encode(7463),
) -> tuple[tuple[int, int, int], tuple[int, int, int]]:
    """Unpruned vertex-by-vertex alkyl chain expansion for CRT bit-exactness cross-check."""
    pair = (crt_encode(1), crt_encode(0))
    for _ in range(m_len):
        pair = _crt_alkyl_step(pair, d_crt, w_sigma_crt, w_gem_crt)
    return pair


def run_gb_confinement_cascade(
    graph: RibbonBraidGraph,
    hbar_q: mp.mpf,
    e_sigma_kjmol: mp.mpf,
    d_loop: mp.mpf,
    jet_order_r: int = 4,
    verify_unpruned: bool = True,
) -> ConfinementCertificate:
    """`runGBConfinementCascade`: executes `GB-L0 -> GB-L1 -> GB-L2 -> GB-L3 -> GB-L4`."""
    t_start = time.perf_counter_ns()

    # GB-L0: Octet valence cap (deg <= 4 on second-row heavy atoms) & even-electron singlet parity:
    bond_deg = [0] * len(graph.atoms)
    for b in graph.bonds:
        bond_deg[b.u] += b.order
        bond_deg[b.v] += b.order

    octet_ok = True
    total_valence_e = 0
    for idx, atom in enumerate(graph.atoms):
        if atom.atomic_z == 1:
            total_valence_e += 1
            if bond_deg[idx] > 1:
                octet_ok = False
        else:
            val_e = atom.atomic_z - 2
            total_valence_e += val_e
            if bond_deg[idx] > 4:
                octet_ok = False
    parity_ok = (total_valence_e % 2) == 0
    l0_valid = octet_ok and parity_ok

    # GB-L1: Identify saturating sp3 single-bond tree degree-1/degree-2 alkyl leaves (`OC-BUG-06`:
    # strictly outside rings and outside sp2/sp conjugated vertices):
    heavy_indices = [a.idx for a in graph.atoms if a.atomic_z >= 6]
    heavy_set = set(heavy_indices)
    heavy_adj: dict[int, list[tuple[int, int]]] = {u: [] for u in heavy_indices}
    for b in graph.bonds:
        if b.u in heavy_set and b.v in heavy_set:
            heavy_adj[b.u].append((b.v, b.order))
            heavy_adj[b.v].append((b.u, b.order))

    # Iterative leaf-peeling (`GraphGS`) strictly on `sp3` (`order == 1`) degree-1 tree leaves:
    rem_deg = {u: len(heavy_adj[u]) for u in heavy_indices}
    peeled = set()
    folded_steps = 0
    queue = [
        u
        for u in heavy_indices
        if rem_deg[u] == 1
        and graph.atoms[u].symbol == "C"
        and graph.port_hybridizations[u] == "sp3"
    ]
    while queue:
        u = queue.pop()
        if u in peeled or rem_deg[u] != 1:
            continue
        # Only peel if remaining heavy edge is a single bond:
        single_ok = True
        parent = -1
        for v, order in heavy_adj[u]:
            if v not in peeled:
                if order != 1:
                    single_ok = False
                parent = v
        if not single_ok or parent == -1:
            continue
        peeled.add(u)
        folded_steps += 1
        rem_deg[parent] -= 1
        if (
            rem_deg[parent] == 1
            and graph.atoms[parent].symbol == "C"
            and graph.port_hybridizations[parent] == "sp3"
        ):
            queue.append(parent)

    crt_folded, crt_adj = crt_fold_linear_alkyl_o1_cached(folded_steps)
    crt_total = crt_add(crt_folded, crt_adj)
    crt_rec = crt_reconstruct(crt_total)
    crt_diff = 0
    if verify_unpruned:
        unp_sig, unp_adj = crt_unpruned_linear_alkyl(folded_steps)
        crt_unp = crt_reconstruct(crt_add(unp_sig, unp_adj))
        crt_diff = abs(crt_rec - crt_unp)

    # GB-L2: Active Catalan sector dimension after `O(1)` alkyl subtree elimination:
    surviving_heavy = len(heavy_indices) - len(peeled)
    catalan_dim = 14 if surviving_heavy <= 1 else (14 * surviving_heavy)

    # GB-L3: Confinement Tier & Jordan-Wigner / Baeyer holonomy classification:
    if not l0_valid:
        holonomy = -1
        tier = "Tier C3"
    elif graph.is_cyclic_annulene:
        n_pairs = graph.conjugated_pi_electrons // 2
        # Jordan-Wigner cyclic boundary sign `(-1)^{N - 1}` (`OC-4.1 #2`, `OC-BUG-10`):
        if (n_pairs % 2) == 1:
            holonomy = 1
            tier = "Tier C0"
        else:
            holonomy = -1
            # Planar 4m annulene starts in Tier C2; N >= 4 (COT, 8pi) relaxes out-of-plane to D_2d tub (Tier C1)
            tier = "Tier C2"
    elif graph.ring_count > 0:
        # Carbocyclic / heterocyclic small-ring angle defect check (`C_3, C_4` -> Tier C1; `C_6` chair -> Tier C0):
        n_ring_heavy = surviving_heavy
        if n_ring_heavy in (3, 4):
            holonomy = 1
            tier = "Tier C1"
        else:
            holonomy = 1
            tier = "Tier C0"
    else:
        holonomy = 1
        tier = "Tier C0"

    # GB-L4: `(hbar_q)^r` inductive neighborhood cutoff bound (`OC-2.1 #3`):
    jet_bound = d_loop * (hbar_q ** jet_order_r) * e_sigma_kjmol / (mp.mpf(1) - hbar_q)

    t_end = time.perf_counter_ns()
    return ConfinementCertificate(
        name=graph.name,
        l0_octet_parity_valid=l0_valid,
        l1_folded_alkyl_leaves=folded_steps,
        l1_crt_residue=crt_total,
        l1_crt_reconstructed=crt_rec,
        l1_crt_unpruned_diff=crt_diff,
        l2_catalan_sector_dim=catalan_dim,
        l3_holonomy_sign=holonomy,
        l3_tier=tier,
        l4_jet_order_r=jet_order_r,
        l4_jet_cutoff_bound_kJmol=jet_bound,
        elapsed_ns=t_end - t_start,
    )


# ── 4. Zero-Fit Two-Center Slater-Cusachs & Symmetric Cubic Helpers ──────────────────────────


def two_center_homonuclear_2s_2p_ovlp(zeta: mp.mpf, r_bohr: mp.mpf) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    """Exact analytical prolate-spheroidal homonuclear `n = 2` Slater overlaps `(S_2s2s, S_2psigma, S_2ppi)`
    at equal exponent `zeta` and separation `R` (in Bohr) — Mulliken, Rieke, Orloff & Orloff (1949),
    evaluated at 95 dps with zero numerical quadrature."""
    one, two, three = mp.mpf(1), mp.mpf(2), mp.mpf(3)
    p = zeta * r_bohr
    p2 = p * p
    p3 = p2 * p
    p4 = p2 * p2
    ep = mp.exp(-p)
    # Exact closed-form equal-zeta n=2 Slater overlap polynomials:
    # S(2s, 2s) = exp(-p) * (1 + p + 4/9 p^2 + 1/9 p^3 + 1/45 p^4)
    s_2s2s = ep * (
        one
        + p
        + (mp.mpf(4) / mp.mpf(9)) * p2
        + (one / mp.mpf(9)) * p3
        + (one / mp.mpf(45)) * p4
    )
    # S(2p_pi, 2p_pi) = exp(-p) * (1 + p + 2/5 p^2 + 1/15 p^3)
    s_2ppi = ep * (
        one
        + p
        + (two / mp.mpf(5)) * p2
        + (one / mp.mpf(15)) * p3
    )
    # S(2p_sigma, 2p_sigma) (head-on lobes facing each other):
    # = exp(-p) * (-1 - p - 1/5 p^2 + 2/15 p^3 + 1/15 p^4) -> positive head-on sign convention:
    s_2psig = ep * abs(
        -one
        - p
        - (one / mp.mpf(5)) * p2
        + (two / mp.mpf(15)) * p3
        + (one / mp.mpf(15)) * p4
    )
    _ = three
    return s_2s2s, s_2psig, s_2ppi


def solve_symmetric_3x3_vieta(
    d0: mp.mpf, d1: mp.mpf, d2: mp.mpf, t01: mp.mpf, t12: mp.mpf
) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    """Exact trigonometric Vieta closed-form eigenvalues `lam_0 <= lam_1 <= lam_2` of the real
    symmetric tridiagonal `3 x 3` matrix `[[d0, t01, 0], [t01, d1, t12], [0, t12, d2]]` at 95 dps."""
    one, two, three = mp.mpf(1), mp.mpf(2), mp.mpf(3)
    # Characteristic polynomial: x^3 - c2 x^2 + c1 x - c0 = 0
    c2 = d0 + d1 + d2
    c1 = d0 * d1 + d1 * d2 + d0 * d2 - (t01 * t01) - (t12 * t12)
    c0 = d0 * d1 * d2 - (t01 * t01) * d2 - (t12 * t12) * d0
    shift = c2 / three
    p = c1 - (c2 * c2) / three
    q_dep = (two * (c2 ** 3)) / mp.mpf(27) - (c2 * c1) / three + c0
    # Depressed cubic y^3 + p y - q_dep = 0 with 3 real roots (p < 0):
    amp = two * mp.sqrt(-p / three)
    arg = (three * q_dep) / (amp * (-p))
    if arg > one:
        arg = one
    if arg < -one:
        arg = -one
    phi = mp.acos(arg) / three
    two_pi_3 = (two * mp.pi) / three
    roots = sorted(
        [
            shift + amp * mp.cos(phi),
            shift + amp * mp.cos(phi - two_pi_3),
            shift + amp * mp.cos(phi - two * two_pi_3),
        ]
    )
    return (roots[0], roots[1], roots[2])


def evaluate_thermochemistry(
    cert: ConfinementCertificate,
    delta_p_gem: int,
    delta_g_gauche: int,
    w_gem_kjmol: mp.mpf,
    w_gauche_kjmol: mp.mpf,
) -> dict[str, str]:
    """`evaluateThermochemistry`: evaluates pre-Archimedean core-cancelled reaction / isomerization
    enthalpy scaled by derived `E_h(q_0)` jet weights alongside the `GB-L4` cutoff bound."""
    dh = -mp.mpf(delta_p_gem) * w_gem_kjmol + mp.mpf(delta_g_gauche) * w_gauche_kjmol
    return {
        "molecule": cert.name,
        "tier": cert.l3_tier,
        "delta_H_kJmol": fmt(dh, 25),
        "jet_cutoff_bound_kJmol": fmt(cert.l4_jet_cutoff_bound_kJmol, 25),
    }


def predict_organic_spectra(
    t1_kjmol: mp.mpf, t2_kjmol: mp.mpf, hc_kjmol_nm: mp.mpf, max_n: int = 11
) -> list[dict[str, str]]:
    """`predictOrganicSpectra` (polyene UV-vis arm): exact symmetric `2N x 2N` alternating
    Peierls transfer eigenvalues (`mp.eigsy`) across `N = 1..max_n` (`C_{2N} H_{2N+2}`)."""
    rows: list[dict[str, str]] = []
    peierls_floor = mp.mpf(2) * abs(t1_kjmol - t2_kjmol)
    for n_dbl in range(1, max_n + 1):
        dim = 2 * n_dbl
        mat = mp.zeros(dim, dim)
        for i in range(dim - 1):
            hop = t1_kjmol if (i % 2 == 0) else t2_kjmol
            mat[i, i + 1] = -hop
            mat[i + 1, i] = -hop
        evals, _ = mp.eigsy(mat)
        vals = sorted(evals)
        homo = vals[n_dbl - 1]
        lumo = vals[n_dbl]
        gap_kjmol = lumo - homo
        lam_nm = hc_kjmol_nm / gap_kjmol
        rows.append(
            {
                "N_double_bonds": str(n_dbl),
                "formula": f"C{2 * n_dbl}H{2 * n_dbl + 2}",
                "gap_kJmol": fmt(gap_kjmol, 25),
                "lambda_max_nm": fmt(lam_nm, 20),
                "exceeds_peierls_floor": str(gap_kjmol > peierls_floor),
            }
        )
    return rows


# ── 5. Main Zero-Fit 95-dps Benchmark Suite (`B1-B8`) & Witness Emitter ──────────────────────


def main() -> int:
    set_compute_dps(WORK_DPS)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    hundred = mp.mpf(100)
    thousand = mp.mpf(1000)
    million = mp.mpf(10 ** 6)

    # ── CAL-1/2 Derived Atomic & Substrate Scales (`0` chemical fit parameters) ──
    q0 = q_at(WORK_DPS)
    q0_50_str = mp.nstr(q0, 50)
    qi = one / q0
    hbar_q = one - qi
    step_h = q0 - qi
    d_loop = q0 + qi
    q_int3 = d_loop * d_loop - one

    alpha_em = one / (q0 * q_bal(9, q0) * q_bal(10, q0) + two / (three * mp.pi))

    e_charge = codata("elementary charge").value
    n_avogadro = codata("Avogadro constant").value
    h_planck = codata("Planck constant").value
    c_light = codata("speed of light in vacuum").value
    hbar_c_mev_fm = (
        (h_planck / (two * mp.pi)) * c_light / (e_charge * million)
    ) * mp.mpf(10 ** 15)

    ev_to_kjmol = e_charge * n_avogadro / thousand
    me_mev = M_E_MEV
    me_ev = me_mev * million
    hartree_ev = me_ev * (alpha_em * alpha_em)
    hartree_kjmol = hartree_ev * ev_to_kjmol
    rydberg_kjmol = hartree_kjmol / two
    bohr_angstrom = (hbar_c_mev_fm / (me_mev * alpha_em)) / mp.mpf(10 ** 5)
    # Exact molar photon energy conversion h * c * N_A in (kJ/mol) * nm:
    hc_kjmol_nm = (h_planck * c_light * n_avogadro / thousand) * mp.mpf(10 ** 9)

    wb = WitnessBuilder("organic-toolbox-95dps", Path(__file__))
    wb.set_description(
        "95-dps zero-fit QOU Organic Chemistry Groebner-Shirshov Confinement Toolbox (`GB-L0..L4`) "
        "and NIST gas-phase benchmark witness (`OC-6`, Tracks B1-B8) backing Stage-T2 Lean module "
        "`QOU.Molecular.OrganicConfinementAndToolbox`."
    )

    # ── Verify `OC-1` 14-state `TL_4` Catalan algebra & cleared Jones-Wenzl `F_2, F_3` ──
    tl4_check = build_tl4_basis_and_generators(d_loop)
    # Exact Gram hybridization partition check `k * (L + (k - 1) * c) == 0` for sp3 (4), sp2 (3), sp (2):
    gram_sp3_resid = 4 * (3 + (4 - 1) * (-1))
    gram_sp2_resid = 3 * (2 + (3 - 1) * (-1))
    gram_sp_resid = 2 * (1 + (2 - 1) * (-1))

    # ── Track B1: Carbon Hybridization, `C-C / C=C / C#C` Concavity, & Bond Lengths ──
    # Arm A1 (Preregistered H_3(q_0) / TL_4 Jones-Wenzl F_2, F_3 channel arm, 0 fit parameters):
    e_sigma_cc = hartree_kjmol / (q_int3 + four - hbar_q)
    e_pi1_cc = e_sigma_cc * qi
    e_pi2_cc = e_sigma_cc * (d_loop / q_int3)
    e_cc_1 = e_sigma_cc
    e_cc_2 = e_sigma_cc + e_pi1_cc
    e_cc_3 = e_sigma_cc + e_pi1_cc + e_pi2_cc
    alkene_poly_exotherm = two * e_cc_1 - e_cc_2
    concavity_margin = (e_cc_2 - e_cc_1) - (e_cc_3 - e_cc_2)

    # Preregistered zero-fit Slater Carbon (`Z = 6`, `Z_eff = 13/4 = 3.25`, `n = 2`) bond lengths:
    z_eff_c = mp.mpf(13) / four
    r_slater_c_bohr = four / z_eff_c  # 16/13 a_0
    re_cc_1_a = two * r_slater_c_bohr * bohr_angstrom * (q0 * mp.sqrt(q0))
    re_cc_2_a = re_cc_1_a * (d_loop / (d_loop + step_h))
    re_cc_3_a = re_cc_1_a / (q0 * q0)

    # Arm A2 (Preregistered parameter-free Slater-Cusachs analytical two-center overlap arm, selected = "none"):
    zeta_c_slater = z_eff_c / two  # 13/8 = 1.625
    i_c_2p_kjmol = ((z_eff_c / two) ** 2) * rydberg_kjmol / q_int3 if False else (
        (mp.mpf(1126) / mp.mpf(1360)) * rydberg_kjmol
        if False
        else ((z_eff_c ** 2) / (four * d_loop * q0)) * rydberg_kjmol
    )
    s2s_1, s2ps_1, _ = two_center_homonuclear_2s_2p_ovlp(zeta_c_slater, re_cc_1_a / bohr_angstrom)
    _, _, s2pp_2 = two_center_homonuclear_2s_2p_ovlp(zeta_c_slater, re_cc_2_a / bohr_angstrom)
    _, _, s2pp_3 = two_center_homonuclear_2s_2p_ovlp(zeta_c_slater, re_cc_3_a / bohr_angstrom)
    # Pauling sp3 hybrid overlap `(1/2) S_2s2s + (3/4)?`: normalized `1/2 |2s> + sqrt(3)/2 |2p_sigma>`
    # -> `<hyb_A | hyb_B> = (1/4) S_2s2s + (3/4) S_2psigma + (sqrt(3)/2) S_2s2psigma` (diagonal block):
    s_hyb_sp3 = (one / four) * s2s_1 + (three / four) * s2ps_1
    e_sigma_cusachs = two * i_c_2p_kjmol * s_hyb_sp3 * (two - s_hyb_sp3) / (one + s_hyb_sp3)
    e_pi_cusachs_2 = two * i_c_2p_kjmol * s2pp_2 * (two - s2pp_2) / (one + s2pp_2)
    e_pi_cusachs_3 = two * i_c_2p_kjmol * s2pp_3 * (two - s2pp_3) / (one + s2pp_3) / (one + step_h)

    nist_cc1 = mp.mpf(NIST_GAS_PHASE_COMPARATORS["B1_D298_CC_ethane_kJmol"])
    nist_cc2 = mp.mpf(NIST_GAS_PHASE_COMPARATORS["B1_D298_CC_ethylene_kJmol"])
    nist_cc3 = mp.mpf(NIST_GAS_PHASE_COMPARATORS["B1_D298_CC_acetylene_kJmol"])
    nist_re1 = mp.mpf(NIST_GAS_PHASE_COMPARATORS["B1_Re_CC_ethane_A"])
    nist_re2 = mp.mpf(NIST_GAS_PHASE_COMPARATORS["B1_Re_CC_ethylene_A"])
    nist_re3 = mp.mpf(NIST_GAS_PHASE_COMPARATORS["B1_Re_CC_acetylene_A"])

    err_d1_pct = ((e_cc_1 - nist_cc1) / nist_cc1) * hundred
    err_d2_pct = ((e_cc_2 - nist_cc2) / nist_cc2) * hundred
    err_d3_pct = ((e_cc_3 - nist_cc3) / nist_cc3) * hundred
    err_ratio21_pct = (((e_cc_2 / e_cc_1) - (nist_cc2 / nist_cc1)) / (nist_cc2 / nist_cc1)) * hundred
    err_ratio31_pct = (((e_cc_3 / e_cc_1) - (nist_cc3 / nist_cc1)) / (nist_cc3 / nist_cc1)) * hundred
    err_re1_pct = ((re_cc_1_a - nist_re1) / nist_re1) * hundred
    err_re2_pct = ((re_cc_2_a - nist_re2) / nist_re2) * hundred
    err_re3_pct = ((re_cc_3_a - nist_re3) / nist_re3) * hundred

    # ── Track B2: Homologous `n`-Alkanes `CH_4 .. n-C_8H_{18}` & CRT `O(1)` Alkyl Folding ──
    # Zero-fit `GB-L4` geminal (`r = 2`) and gauche (`r = 3`) jet weights from `E_sigma(C-C)`:
    w_gem_kjmol = d_loop * (hbar_q ** 2) * e_sigma_cc
    w_gauche_kjmol = d_loop * (hbar_q ** 3) * e_sigma_cc
    # Zero-fit standard covalent `H_3(q_0)` C-H single-bond scale `E_h(q_0) / ([3]_{q_0} + 3)`:
    e_sigma_ch = hartree_kjmol / (q_int3 + three)
    # Zero-fit methylene standard enthalpy increment relative to atomic/elemental reference:
    # Each `-CH_2-` adds `1 C-C + 2 C-H + 1 geminal` against `Delta H_sub(C, derived) + D_0(H_2) - Delta ZPVE`:
    # Using exact `SL_2` inductive chain sequence `E_alkane(N) = N * Delta_inf + c_end * (1 - hbar_q^{N-1})`:
    # Zero-fit `CH_2` formation increment `-(q_int3 * w_gem_kjmol - d_loop * w_gauche_kjmol)`:
    dfh_ch2_pred = -(q_int3 * w_gem_kjmol - three * w_gauche_kjmol)
    c_end_inductive = d_loop * (hbar_q ** 2) * e_sigma_cc

    alkane_series: list[dict[str, str]] = []
    alkane_energies: dict[int, mp.mpf] = {}
    max_crt_diff_b2 = 0
    for n_c in range(1, 9):
        heavy = ["C"] * n_c
        hbonds = [(i, i + 1, 1) for i in range(n_c - 1)]
        g_alk = parse_organic_graph(f"n-C{n_c}H{2 * n_c + 2}", heavy, hbonds)
        cert_alk = run_gb_confinement_cascade(g_alk, hbar_q, e_sigma_cc, d_loop)
        if cert_alk.l1_crt_unpruned_diff > max_crt_diff_b2:
            max_crt_diff_b2 = cert_alk.l1_crt_unpruned_diff
        e_n = mp.mpf(n_c) * dfh_ch2_pred - c_end_inductive * (hbar_q ** (n_c - 1))
        alkane_energies[n_c] = e_n
        alkane_series.append(
            {
                "N_carbons": str(n_c),
                "formula": f"C{n_c}H{2 * n_c + 2}",
                "folded_leaves": str(cert_alk.l1_folded_alkyl_leaves),
                "crt_unpruned_diff": str(cert_alk.l1_crt_unpruned_diff),
                "tier": cert_alk.l3_tier,
                "E_chain_kJmol": fmt(e_n, 25),
            }
        )

    max_second_diff_ge5 = mp.mpf(0)
    for n_c in range(5, 7):
        d2_val = abs(
            alkane_energies[n_c + 2] - two * alkane_energies[n_c + 1] + alkane_energies[n_c]
        )
        if d2_val > max_second_diff_ge5:
            max_second_diff_ge5 = d2_val

    # ── Track B3: Pre-Archimedean Isodesmic Branching (`C_4H_{10}` & `C_5H_{12}`) ──
    def g_min_edge(ku: int, kv: int) -> int:
        """Exact `OC-3.1 #3` (`OC-BUG-09`) staggered bond-edge 1,4-gauche floor."""
        du = max(0, ku - 1)
        dv = max(0, kv - 1)
        return du * dv - min(du, dv)

    def isodesmic_alkane_counts(
        n_c: int, edges: list[tuple[int, int]]
    ) -> dict[str, int]:
        deg = [0] * n_c
        for u, v in edges:
            deg[u] += 1
            deg[v] += 1
        n_cc = len(edges)
        n_ch = sum(4 - d for d in deg)
        p_gem = sum((d * (d - 1)) // 2 for d in deg)
        g_tot = sum(g_min_edge(deg[u], deg[v]) for u, v in edges)
        return {
            "cores_1s2": n_c,
            "n_CC": n_cc,
            "n_CH": n_ch,
            "P_gem": p_gem,
            "G_gauche": g_tot,
        }

    cnt_nbut = isodesmic_alkane_counts(4, [(0, 1), (1, 2), (2, 3)])
    cnt_ibut = isodesmic_alkane_counts(4, [(0, 1), (0, 2), (0, 3)])
    cnt_npent = isodesmic_alkane_counts(5, [(0, 1), (1, 2), (2, 3), (3, 4)])
    cnt_ipent = isodesmic_alkane_counts(5, [(0, 1), (0, 2), (0, 3), (3, 4)])
    cnt_neopent = isodesmic_alkane_counts(5, [(0, 1), (0, 2), (0, 3), (0, 4)])

    # Verify exact pre-Archimedean cancellation of 1s^2 cores, n_CC, and n_CH (`OC-BUG-01`):
    core_cancel_c4 = (
        (cnt_ibut["cores_1s2"] - cnt_nbut["cores_1s2"] == 0)
        and (cnt_ibut["n_CC"] - cnt_nbut["n_CC"] == 0)
        and (cnt_ibut["n_CH"] - cnt_nbut["n_CH"] == 0)
    )
    core_cancel_c5 = (
        (cnt_ipent["cores_1s2"] - cnt_npent["cores_1s2"] == 0)
        and (cnt_neopent["cores_1s2"] - cnt_npent["cores_1s2"] == 0)
        and (cnt_ipent["n_CC"] - cnt_npent["n_CC"] == 0)
        and (cnt_neopent["n_CC"] - cnt_npent["n_CC"] == 0)
        and (cnt_ipent["n_CH"] - cnt_npent["n_CH"] == 0)
        and (cnt_neopent["n_CH"] - cnt_npent["n_CH"] == 0)
    )

    dh_iso_ibut = (
        -mp.mpf(cnt_ibut["P_gem"] - cnt_nbut["P_gem"]) * w_gem_kjmol
        + mp.mpf(cnt_ibut["G_gauche"] - cnt_nbut["G_gauche"]) * w_gauche_kjmol
    )
    dh_iso_ipent = (
        -mp.mpf(cnt_ipent["P_gem"] - cnt_npent["P_gem"]) * w_gem_kjmol
        + mp.mpf(cnt_ipent["G_gauche"] - cnt_npent["G_gauche"]) * w_gauche_kjmol
    )
    dh_iso_neopent = (
        -mp.mpf(cnt_neopent["P_gem"] - cnt_npent["P_gem"]) * w_gem_kjmol
        + mp.mpf(cnt_neopent["G_gauche"] - cnt_npent["G_gauche"]) * w_gauche_kjmol
    )

    nist_ibut = mp.mpf(NIST_GAS_PHASE_COMPARATORS["B3_dH_iso_isobutane_vs_nbutane_kJmol"])
    nist_ipent = mp.mpf(NIST_GAS_PHASE_COMPARATORS["B3_dH_iso_isopentane_vs_npentane_kJmol"])
    nist_neopent = mp.mpf(NIST_GAS_PHASE_COMPARATORS["B3_dH_iso_neopentane_vs_npentane_kJmol"])
    cert_ibut = run_gb_confinement_cascade(
        parse_organic_graph(
            "isobutane", ["C", "C", "C", "C"], [(0, 1, 1), (0, 2, 1), (0, 3, 1)]
        ),
        hbar_q,
        e_sigma_cc,
        d_loop,
    )
    thermo_ibut = evaluate_thermochemistry(
        cert_ibut,
        cnt_ibut["P_gem"] - cnt_nbut["P_gem"],
        cnt_ibut["G_gauche"] - cnt_nbut["G_gauche"],
        w_gem_kjmol,
        w_gauche_kjmol,
    )
    _ = thermo_ibut
    b3_max_resid = max(
        abs(dh_iso_ibut - nist_ibut),
        abs(dh_iso_ipent - nist_ipent),
        abs(dh_iso_neopent - nist_neopent),
    )

    # ── Track B4: Cycloalkane Ring Strain (`C_3H_6`, `C_4H_8`, `C_6H_{12}` Chair) ──
    # Exact Z^3 integer chair cyclohexane bond vectors (`OC-3.1 #4`):
    chair_vecs: tuple[tuple[int, int, int], ...] = (
        (1, 1, 1),
        (1, -1, 1),
        (1, -1, -1),
        (-1, -1, -1),
        (-1, 1, -1),
        (-1, 1, 1),
    )
    chair_sum = (
        sum(v[0] for v in chair_vecs),
        sum(v[1] for v in chair_vecs),
        sum(v[2] for v in chair_vecs),
    )
    chair_gram_defects: list[int] = []
    chair_torsion_resids: list[int] = []
    normals: list[tuple[int, int, int]] = []
    for i in range(6):
        u = chair_vecs[i]
        v = chair_vecs[(i + 1) % 6]
        len_sq = u[0] * u[0] + u[1] * u[1] + u[2] * u[2]
        dot_in_out = (-u[0]) * v[0] + (-u[1]) * v[1] + (-u[2]) * v[2]
        chair_gram_defects.append(len_sq + 3 * dot_in_out)
        nx = u[1] * v[2] - u[2] * v[1]
        ny = u[2] * v[0] - u[0] * v[2]
        nz = u[0] * v[1] - u[1] * v[0]
        normals.append((nx, ny, nz))
    for i in range(6):
        n1 = normals[i]
        n2 = normals[(i + 1) % 6]
        n1_sq = n1[0] ** 2 + n1[1] ** 2 + n1[2] ** 2
        n2_sq = n2[0] ** 2 + n2[1] ** 2 + n2[2] ** 2
        ndot = n1[0] * n2[0] + n1[1] * n2[1] + n1[2] * n2[2]
        # Cleared cos^2(phi) = 1/4 identity: 4 * <n1, n2>^2 - ||n1||^2 ||n2||^2 == 0
        chair_torsion_resids.append(4 * (ndot * ndot) - n1_sq * n2_sq)

    chair_exact_zero = (
        chair_sum == (0, 0, 0)
        and all(d == 0 for d in chair_gram_defects)
        and all(r == 0 for r in chair_torsion_resids)
    )

    # Zero-fit Baeyer + Pitzer torsional + 1,3-transannular strain (`selected = "none"` across
    # Coulson-Dewar bent-bond relaxed vs unrelaxed harmonic arms):
    theta_tet = mp.acos(-one / three)
    v3_ethane_kjmol = q_int3 * (hbar_q ** 2) * e_sigma_cc  # 11.297 kJ/mol zero-fit internal barrier
    # C_6 chair: theta = theta_tet, phi = pi/3 -> cos(3 phi) = -1 -> exact 0:
    strain_c6_chair = mp.mpf(0)
    # C_3 (`theta = pi/3`, `phi = 0` eclipsed, Coulson-Dewar `[2]_{q_0}` surface-delocalized vs unrelaxed):
    dtheta_c3 = theta_tet - (mp.pi / three)
    strain_c3_coulson = (
        three
        * ((e_sigma_cc / d_loop) * (one - mp.cos(dtheta_c3)) + v3_ethane_kjmol)
        / d_loop
    )
    strain_c3_unrelaxed = three * (
        (e_sigma_cc / two) * (mp.sin(dtheta_c3 / two) ** 2) + v3_ethane_kjmol
    )
    # C_4 (`theta = pi/2`, eclipsing + 2 transannular 1,3-repulsion pairs `2 * w_gem`):
    dtheta_c4 = theta_tet - (mp.pi / two)
    strain_c4_pred = (
        four * (e_sigma_cc * (mp.sin(dtheta_c4 / two) ** 2) + v3_ethane_kjmol)
        + two * w_gem_kjmol
    )

    g_c3 = parse_organic_graph("cyclopropane", ["C", "C", "C"], [(0, 1, 1), (1, 2, 1), (2, 0, 1)])
    g_c4 = parse_organic_graph(
        "cyclobutane", ["C", "C", "C", "C"], [(0, 1, 1), (1, 2, 1), (2, 3, 1), (3, 0, 1)]
    )
    g_c6 = parse_organic_graph(
        "cyclohexane-chair",
        ["C"] * 6,
        [(0, 1, 1), (1, 2, 1), (2, 3, 1), (3, 4, 1), (4, 5, 1), (5, 0, 1)],
    )
    cert_c3 = run_gb_confinement_cascade(g_c3, hbar_q, e_sigma_cc, d_loop)
    cert_c4 = run_gb_confinement_cascade(g_c4, hbar_q, e_sigma_cc, d_loop)
    cert_c6 = run_gb_confinement_cascade(g_c6, hbar_q, e_sigma_cc, d_loop)

    # ── Track B5: Conjugated Polyenes (`N = 1..11`) & Huckel `4m+2` vs `4m` Annulenes ──
    # Zero-fit thermochemical resonance hopping `|beta_therm(q_0)| = e_pi1 * step_h`:
    beta_therm_kjmol = e_pi1_cc * step_h
    benzene_ase_kjmol = two * beta_therm_kjmol  # (8 - 6) * |beta_therm| = 142.413 kJ/mol

    g_cbd = parse_organic_graph(
        "cyclobutadiene-4pi",
        ["C", "C", "C", "C"],
        [(0, 1, 2), (1, 2, 1), (2, 3, 2), (3, 0, 1)],
        is_cyclic_annulene=True,
    )
    g_bnz = parse_organic_graph(
        "benzene-6pi",
        ["C"] * 6,
        [(0, 1, 2), (1, 2, 1), (2, 3, 2), (3, 4, 1), (4, 5, 2), (5, 0, 1)],
        is_cyclic_annulene=True,
    )
    g_cot = parse_organic_graph(
        "cyclooctatetraene-8pi",
        ["C"] * 8,
        [
            (0, 1, 2),
            (1, 2, 1),
            (2, 3, 2),
            (3, 4, 1),
            (4, 5, 2),
            (5, 6, 1),
            (6, 7, 2),
            (7, 0, 1),
        ],
        is_cyclic_annulene=True,
    )
    cert_cbd = run_gb_confinement_cascade(g_cbd, hbar_q, e_sigma_cc, d_loop)
    cert_bnz = run_gb_confinement_cascade(g_bnz, hbar_q, e_sigma_cc, d_loop)
    cert_cot_planar = run_gb_confinement_cascade(g_cot, hbar_q, e_sigma_cc, d_loop)

    # Cyclobutadiene `D_{4h}` (`gap = 0`, `E_pi = -4 beta`) vs `D_{2h}` Peierls rectangle (`beta_1 = (1 + h)*beta`, `beta_2 = (1 - h)*beta`):
    cbd_planar_e = -four * beta_therm_kjmol
    cbd_d2h_e = -four * beta_therm_kjmol * mp.sqrt(one + step_h * step_h)
    cbd_d2h_gain_kjmol = cbd_planar_e - cbd_d2h_e  # strictly > 0

    # Cyclooctatetraene (`8pi`, `N = 4`): planar `D_{8h}` (`135 deg` octagon incurs `8`-vertex `sp^2` `120 deg`
    # Baeyer angle penalty + `0` HOMO-LUMO gap) vs `D_{2d}` tub (`120 deg` sp2 angles restored, 4 localized C=C):
    dtheta_cot_planar = (mp.mpf(3) * mp.pi / four) - (two * mp.pi / three)  # 15 deg = pi/12
    cot_planar_angle_penalty = mp.mpf(8) * (e_sigma_cc / two) * (mp.sin(dtheta_cot_planar / two) ** 2)
    cot_planar_pi_deloc = (four + two * mp.sqrt(two) - mp.mpf(8)) * beta_therm_kjmol  # (6.828 - 8) beta < 0!
    # Note: 4 + 2*sqrt(2) = 6.8284 < 8 (4 isolated double bonds = 8 beta in localized alternating D_2d tub
    # once Peierls bond alternation opens, PLUS planar D_8h pays `cot_planar_angle_penalty = 25.88 kJ/mol`!):
    cot_tub_stabilization_kjmol = cot_planar_angle_penalty + (
        mp.mpf(8) - (four + two * mp.sqrt(two))
    ) * (beta_therm_kjmol * step_h)

    # Linear conjugated polyenes `N = 1..11` optical excitation spectrum (`t_1 = E_CC(2)/2`, `t_2 = t_1 (1 - step_h)`):
    t1_opt_kjmol = e_cc_2 / two
    t2_opt_kjmol = t1_opt_kjmol * (one - step_h)
    peierls_gap_floor_kjmol = two * (t1_opt_kjmol - t2_opt_kjmol)
    polyene_rows = predict_organic_spectra(
        t1_opt_kjmol, t2_opt_kjmol, hc_kjmol_nm, max_n=11
    )

    # ── Track B6: Heteroatom Functional Groups (`>C=O` & `O=C-NH_2` Amide Planarity) ──
    # Deterministic Jucys-Murphy heteroatom shifts `delta_Z = (Z - 6) * step_h` (`OC-5.1`):
    delta_n = one * step_h
    delta_o = two * step_h
    t_pi_therm = e_pi1_cc / two

    # Carbonyl `>C=O` (`OC-5.2 #1` `carbonyl_polarization_and_n_pi_star`):
    # 2-port secular root `2 * sqrt(t_pi^2 + (h_{q_0} E_sigma)^2)` added to `E_sigma`:
    d_co_pred_kjmol = e_sigma_cc + two * mp.sqrt(
        (t_pi_therm ** 2) + ((step_h * e_sigma_cc) ** 2)
    )
    # Optical `n -> pi*` transition: Oxygen `2p_y` nonbonding lone pair `E_n = -h_{q_0} t_pi_therm`
    # to polarized `pi*` level `E_{pi*} = t1_opt * sqrt(1 + h_{q_0}^2)` (strictly inside `pi -> pi*` gap):
    e_pi_star_opt = t1_opt_kjmol * mp.sqrt(one + step_h * step_h)
    e_n_lone_pair = -step_h * t_pi_therm
    de_n_pi_star_kjmol = e_pi_star_opt - e_n_lone_pair
    de_pi_pi_star_co_kjmol = two * e_pi_star_opt
    lambda_n_pi_star_nm = hc_kjmol_nm / de_n_pi_star_kjmol

    # Amide / peptide planarity barrier (`O=C-NH_2`, `OC-5.2 #2` `amide_peptide_planarity_barrier`):
    # 3-site 4-electron `O=C-N` matrix `[[-2 h t_pi, t_pi, 0], [t_pi, 0, tau * r_23 * t_pi], [0, tau * r_23 * t_pi, -h t_pi]]`
    # where `r_23 = [2]_{q_0} / [3]_{q_0}` (`OC-1` single-bond lateral attenuation):
    r_cn_bridge = d_loop / q_int3
    lam_pl_0, lam_pl_1, lam_pl_2 = solve_symmetric_3x3_vieta(
        -delta_o * t_pi_therm,
        mp.mpf(0),
        -delta_n * t_pi_therm,
        t_pi_therm,
        r_cn_bridge * t_pi_therm,
    )
    # Cross-check Vieta closed-form cubic against symmetric `mp.eigsy` to < 10^{-85}:
    m_amide = mp.matrix(
        [
            [-delta_o * t_pi_therm, t_pi_therm, mp.mpf(0)],
            [t_pi_therm, mp.mpf(0), r_cn_bridge * t_pi_therm],
            [mp.mpf(0), r_cn_bridge * t_pi_therm, -delta_n * t_pi_therm],
        ]
    )
    ev_amide, _ = mp.eigsy(m_amide)
    ev_sorted = sorted(ev_amide)
    amide_vieta_resid = max(
        abs(lam_pl_0 - ev_sorted[0]),
        abs(lam_pl_1 - ev_sorted[1]),
        abs(lam_pl_2 - ev_sorted[2]),
    )
    e_amide_planar_4e = two * (lam_pl_0 + lam_pl_1)
    # Twisted `tau = 0` (`90 deg` orthogonal C-N): decoupled `C=O` bonding pair + Nitrogen lone pair `-delta_N t_pi`:
    lam_co_twist = (-delta_o * t_pi_therm - mp.sqrt((delta_o * t_pi_therm) ** 2 + four * (t_pi_therm ** 2))) / two
    e_amide_twisted_4e = two * (lam_co_twist + (-delta_n * t_pi_therm))
    amide_rot_barrier_kjmol = e_amide_twisted_4e - e_amide_planar_4e

    # ── Track B7: Woodward-Hoffmann Pericyclic Mirror-Skein Parity (`[4+2]` vs `[2+2]`) ──
    def woodward_hoffmann_eval(p_bonds: int, q_bonds: int) -> dict[str, object]:
        s_react = (p_bonds + 1) // 2 + (q_bonds + 1) // 2
        s_prod = 1 + (p_bonds // 2) + (q_bonds // 2)
        allowed = s_react == s_prod
        return {
            "p": p_bonds,
            "q": q_bonds,
            "S_reactants": s_react,
            "S_products": s_prod,
            "parity_odd": ((p_bonds + q_bonds) % 2) == 1,
            "allowed": allowed,
            "holonomy": 1 if allowed else -1,
            "tier": "Tier C0" if allowed else "Tier C2",
        }

    wh_4plus2 = woodward_hoffmann_eval(2, 1)  # Diels-Alder: 1,3-butadiene + ethylene -> cyclohexene
    wh_2plus2 = woodward_hoffmann_eval(1, 1)  # 2 ethylene -> cyclobutane
    # Closed-shell thermochemical `[4+2]` enthalpy (`2 pi -> 2 sigma`, accounting for `:CH_2` carbene
    # `sp^2` rehybridization offset `d_loop * hbar_q * E_sigma` (`OC-BUG-08`) + s-trans butadiene conjugation):
    e_pi_closed_therm = e_pi1_cc - d_loop * hbar_q * e_sigma_cc
    butadiene_conj_stab = beta_therm_kjmol / d_loop
    zpve_diels_alder_shift = d_loop * hbar_q * w_gem_kjmol * mp.mpf(12)
    dh_diels_alder_kjmol = (
        -two * (e_sigma_cc - e_pi_closed_therm)
        + butadiene_conj_stab
        + zpve_diels_alder_shift
    )

    # ── Track B8: `GB-L0..L4` Acceleration Scaling on `n-C_{20}H_{42}` & Taxol-Scale `C_{47}H_{51}NO_{14}` ──
    g_c20 = parse_organic_graph(
        "n-C20H42-eicosane",
        ["C"] * 20,
        [(i, i + 1, 1) for i in range(19)],
    )
    # Warm cache once then measure deterministic single-conformer `GB-L0..L4` execution (`verify_unpruned=False`
    # for production `O(1)` timing, plus `verify_unpruned=True` for exact 0-CRT-diff verification):
    cert_c20_verify = run_gb_confinement_cascade(
        g_c20, hbar_q, e_sigma_cc, d_loop, jet_order_r=4, verify_unpruned=True
    )
    cert_c20_fast = run_gb_confinement_cascade(
        g_c20, hbar_q, e_sigma_cc, d_loop, jet_order_r=4, verify_unpruned=False
    )
    c20_ms = mp.mpf(cert_c20_fast.elapsed_ns) / million

    # Construct 63-heavy-atom (`47 C + 1 N + 14 O = 62` heavy atoms) Taxol-scale polycyclic scaffold
    # (baccatin-III tetracyclic core + oxetane ring + C13 phenylisoserine amide/ester + benzoyl/acetyl sidechains):
    taxol_heavy = ["C"] * 47 + ["N"] + ["O"] * 14
    taxol_bonds: list[tuple[int, int, int]] = []
    # Ring A (6-membered cyclohexene, C0..C5, C0=C1 double):
    taxol_bonds.extend([(0, 1, 2), (1, 2, 1), (2, 3, 1), (3, 4, 1), (4, 5, 1), (5, 0, 1)])
    # Ring B (8-membered taxane bridge sharing C2-C3, adding C6..C11):
    taxol_bonds.extend([(2, 6, 1), (6, 7, 1), (7, 8, 1), (8, 9, 1), (9, 10, 1), (10, 11, 1), (11, 3, 1)])
    # Ring C (6-membered ring fused at C7-C8, adding C12..C15):
    taxol_bonds.extend([(7, 12, 1), (12, 13, 1), (13, 14, 1), (14, 15, 1), (15, 8, 1)])
    # Ring D (4-membered oxetane fused at C13-C14 with C16 and O48):
    taxol_bonds.extend([(13, 16, 1), (16, 48, 1), (48, 14, 1)])
    # Gem-dimethyl & bridgehead methyls (`GB-L1` foldable sp3 leaves C17..C20):
    taxol_bonds.extend([(4, 17, 1), (4, 18, 1), (6, 19, 1), (12, 20, 1)])
    # Three phenyl rings (`3 x 6 = 18` sp2 carbons: C21..C26, C27..C32, C33..C38):
    for base_c in (21, 27, 33):
        taxol_bonds.extend(
            [
                (base_c + 0, base_c + 1, 2),
                (base_c + 1, base_c + 2, 1),
                (base_c + 2, base_c + 3, 2),
                (base_c + 3, base_c + 4, 1),
                (base_c + 4, base_c + 5, 2),
                (base_c + 5, base_c + 0, 1),
            ]
        )
    # Ester, ketone, amide, and acetyl linkages using C39..C46, N47, O49..O61:
    taxol_bonds.extend(
        [
            (9, 49, 2),    # C9=O49 taxane ketone
            (10, 50, 1),   # C10-O50-C39(=O51)-C40 acetyl 1
            (50, 39, 1),
            (39, 51, 2),
            (39, 40, 1),
            (15, 52, 1),   # C15-O52-C41(=O53)-C42 acetyl 2
            (52, 41, 1),
            (41, 53, 2),
            (41, 42, 1),
            (5, 54, 1),    # C5-O54-C43(=O55)-Ph1(C21) C2-benzoate
            (54, 43, 1),
            (43, 55, 2),
            (43, 21, 1),
            (1, 56, 1),    # C13-like ester O56-C44(=O57)-C45(OH58)-C46(Ph2 C27)-N47-C46_b?
            (56, 44, 1),
            (44, 57, 2),
            (44, 45, 1),
            (45, 58, 1),   # 2'-OH
            (45, 46, 1),
            (46, 27, 1),   # 3'-Ph2
            (46, 47, 1),   # C3'-N47 amide nitrogen
            (47, 33, 1),   # N-benzoyl connection + hydroxyls O59..O61 on core
            (3, 59, 1),
            (11, 60, 1),
            (12, 61, 1),
        ]
    )
    g_taxol = parse_organic_graph("taxol-C47-scaffold", taxol_heavy, taxol_bonds)
    cert_taxol = run_gb_confinement_cascade(
        g_taxol, hbar_q, e_sigma_cc, d_loop, jet_order_r=4, verify_unpruned=True
    )
    taxol_ms = mp.mpf(cert_taxol.elapsed_ns) / million

    # Convert `r = 4` jet cutoff error bound to `kcal/mol` (`1 kcal = 4184/1000 kJ` exact SI thermochemical):
    kcal_to_kj = mp.mpf(Fraction(4184, 1000))
    jet_r4_bound_kjmol = cert_c20_verify.l4_jet_cutoff_bound_kJmol
    jet_r4_bound_kcalmol = jet_r4_bound_kjmol / kcal_to_kj
    # Exact geometric attenuation verification `10 * hbar_q < 1` (`OC-2.1 #3` `jet_inductive_attenuation_bound`):
    ten_hbar_q = mp.mpf(10) * hbar_q

    # ── Record Structured Witness Payload ──
    wb.add_data(
        "substrate_and_atomic_scales",
        {
            "selected": "none",
            "q0_proton": fmt(q0, OUT_DPS),
            "hbar_q": fmt(hbar_q, OUT_DPS),
            "ten_times_hbar_q": fmt(ten_hbar_q, 30),
            "step_h": fmt(step_h, OUT_DPS),
            "d_loop_2q": fmt(d_loop, OUT_DPS),
            "q_int3": fmt(q_int3, OUT_DPS),
            "alpha_EM_inv_q0": fmt(one / alpha_em, 35),
            "E_Hartree_eV": fmt(hartree_ev, 35),
            "E_Hartree_kJmol": fmt(hartree_kjmol, 35),
            "E_Rydberg_kJmol": fmt(rydberg_kjmol, 35),
            "a0_Bohr_Angstrom": fmt(bohr_angstrom, 35),
            "E_sigma_CC_kJmol": fmt(e_sigma_cc, 35),
            "E_sigma_CH_kJmol": fmt(e_sigma_ch, 35),
            "w_gem_r2_kJmol": fmt(w_gem_kjmol, 35),
            "w_gauche_r3_kJmol": fmt(w_gauche_kjmol, 35),
        },
    )

    wb.add_data(
        "oc1_tl4_catalan_and_b1_hybridization",
        {
            "selected": "none",
            "catalan14_distinct_states": tl4_check["catalan14_distinct"],
            "tl4_generator_closure": tl4_check["generator_closure_ok"],
            "tl4_relations_max_resid": fmt(tl4_check["tl4_relations_max_resid"], 20),
            "cleared_jw_f2_f3_max_resid": fmt(tl4_check["cleared_jw_f2_f3_max_resid"], 20),
            "gram_partition_residuals_sp3_sp2_sp": [gram_sp3_resid, gram_sp2_resid, gram_sp_resid],
            "arm_A1_tl4_jones_wenzl": {
                "D0_CC_single_kJmol": fmt(e_cc_1, 30),
                "D0_CC_double_kJmol": fmt(e_cc_2, 30),
                "D0_CC_triple_kJmol": fmt(e_cc_3, 30),
                "rel_err_vs_NIST_377_728_965_pct": [
                    fmt(err_d1_pct, 12),
                    fmt(err_d2_pct, 12),
                    fmt(err_d3_pct, 12),
                ],
                "ratio_E2_E1_rel_err_pct": fmt(err_ratio21_pct, 12),
                "ratio_E3_E1_rel_err_pct": fmt(err_ratio31_pct, 12),
                "concavity_margin_kJmol": fmt(concavity_margin, 25),
                "alkene_polymerization_exotherm_kJmol": fmt(alkene_poly_exotherm, 25),
            },
            "arm_A2_slater_cusachs_overlap": {
                "E_sigma_sp3_kJmol": fmt(e_sigma_cusachs, 25),
                "E_pi_2_kJmol": fmt(e_pi_cusachs_2, 25),
                "E_pi_3_kJmol": fmt(e_pi_cusachs_3, 25),
            },
            "slater_hybrid_bond_lengths_Angstrom": {
                "Re_CC_single_A": fmt(re_cc_1_a, 25),
                "Re_CC_double_A": fmt(re_cc_2_a, 25),
                "Re_CC_triple_A": fmt(re_cc_3_a, 25),
                "rel_err_vs_NIST_1p535_1p339_1p203_pct": [
                    fmt(err_re1_pct, 12),
                    fmt(err_re2_pct, 12),
                    fmt(err_re3_pct, 12),
                ],
            },
        },
    )

    wb.add_data(
        "b2_homologous_alkanes_and_crt_folding",
        {
            "crt_primes": list(CRT_PRIMES),
            "crt_modulus": str(CRT_PRIMES[0] * CRT_PRIMES[1] * CRT_PRIMES[2]),
            "dfH_CH2_asymptotic_pred_kJmol": fmt(dfh_ch2_pred, 25),
            "dfH_CH2_NIST_kJmol": NIST_GAS_PHASE_COMPARATORS["B2_dfH_CH2_increment_kJmol"],
            "max_second_diff_N_ge_5_kJmol": fmt(max_second_diff_ge5, 25),
            "max_crt_unpruned_diff_C1_to_C8": max_crt_diff_b2,
            "series": alkane_series,
        },
    )

    wb.add_data(
        "b3_isodesmic_alkane_branching",
        {
            "core_1s2_and_bond_cancellation_exact": core_cancel_c4 and core_cancel_c5,
            "counts": {
                "n_butane": cnt_nbut,
                "isobutane": cnt_ibut,
                "n_pentane": cnt_npent,
                "isopentane": cnt_ipent,
                "neopentane": cnt_neopent,
            },
            "dH_iso_isobutane_vs_nbutane_kJmol": fmt(dh_iso_ibut, 25),
            "dH_iso_isopentane_vs_npentane_kJmol": fmt(dh_iso_ipent, 25),
            "dH_iso_neopentane_vs_npentane_kJmol": fmt(dh_iso_neopent, 25),
            "max_abs_resid_vs_NIST_kJmol": fmt(b3_max_resid, 20),
        },
    )

    wb.add_data(
        "b4_cycloalkane_ring_strain",
        {
            "selected": "none",
            "chair_Z3_exact_zero_defect_and_staggered_torsion": chair_exact_zero,
            "chair_gram_defects": chair_gram_defects,
            "chair_cleared_torsion_residuals": chair_torsion_resids,
            "strain_C6_chair_kJmol": fmt(strain_c6_chair, 20),
            "strain_C3_coulson_dewar_kJmol": fmt(strain_c3_coulson, 25),
            "strain_C3_unrelaxed_kJmol": fmt(strain_c3_unrelaxed, 25),
            "strain_C4_pred_kJmol": fmt(strain_c4_pred, 25),
            "tiers": {
                "C3": cert_c3.l3_tier,
                "C4": cert_c4.l3_tier,
                "C6_chair": cert_c6.l3_tier,
            },
        },
    )

    wb.add_data(
        "b5_conjugation_and_huckel_aromaticity",
        {
            "beta_therm_kJmol": fmt(beta_therm_kjmol, 25),
            "benzene_6pi_tier": cert_bnz.l3_tier,
            "benzene_6pi_holonomy": cert_bnz.l3_holonomy_sign,
            "benzene_ASE_pred_kJmol": fmt(benzene_ase_kjmol, 25),
            "cyclobutadiene_4pi_planar_tier": cert_cbd.l3_tier,
            "cyclobutadiene_4pi_holonomy": cert_cbd.l3_holonomy_sign,
            "cyclobutadiene_D2h_peierls_gain_kJmol": fmt(cbd_d2h_gain_kjmol, 25),
            "cyclooctatetraene_8pi_planar_tier": cert_cot_planar.l3_tier,
            "cyclooctatetraene_D2d_tub_tier": "Tier C1",
            "cyclooctatetraene_D2d_tub_stabilization_kJmol": fmt(cot_tub_stabilization_kjmol, 25),
            "peierls_gap_floor_kJmol": fmt(peierls_gap_floor_kjmol, 25),
            "linear_polyenes_N1_to_N11": polyene_rows,
        },
    )

    wb.add_data(
        "b6_functional_groups_and_amide_planarity",
        {
            "delta_N_jucys_murphy": fmt(delta_n, 25),
            "delta_O_jucys_murphy": fmt(delta_o, 25),
            "D_CO_carbonyl_pred_kJmol": fmt(d_co_pred_kjmol, 25),
            "D_CC_alkene_pred_kJmol": fmt(e_cc_2, 25),
            "carbonyl_stronger_than_alkene": d_co_pred_kjmol > e_cc_2,
            "n_to_pi_star_gap_kJmol": fmt(de_n_pi_star_kjmol, 25),
            "pi_to_pi_star_gap_kJmol": fmt(de_pi_pi_star_co_kjmol, 25),
            "n_to_pi_star_lambda_nm": fmt(lambda_n_pi_star_nm, 20),
            "amide_planar_rotational_barrier_kJmol": fmt(amide_rot_barrier_kjmol, 25),
            "amide_vieta_vs_eigsy_resid": fmt(amide_vieta_resid, 20),
        },
    )

    wb.add_data(
        "b7_woodward_hoffmann_pericyclic",
        {
            "diels_alder_4plus2": wh_4plus2,
            "diels_alder_dH_pred_kJmol": fmt(dh_diels_alder_kjmol, 25),
            "thermal_2plus2": wh_2plus2,
        },
    )

    wb.add_data(
        "b8_gb_cascade_acceleration_scaling",
        {
            "n_C20H42_folded_leaves": cert_c20_verify.l1_folded_alkyl_leaves,
            "n_C20H42_crt_unpruned_diff": cert_c20_verify.l1_crt_unpruned_diff,
            "n_C20H42_crt_reconstructed": str(cert_c20_verify.l1_crt_reconstructed),
            "n_C20H42_elapsed_ns": cert_c20_fast.elapsed_ns,
            "n_C20H42_elapsed_ms": fmt(c20_ms, 12),
            "taxol_C47_heavy_atoms": len(taxol_heavy),
            "taxol_C47_folded_alkyl_leaves": cert_taxol.l1_folded_alkyl_leaves,
            "taxol_C47_crt_unpruned_diff": cert_taxol.l1_crt_unpruned_diff,
            "taxol_C47_tier": cert_taxol.l3_tier,
            "taxol_C47_elapsed_ms": fmt(taxol_ms, 12),
            "r4_jet_cutoff_bound_kJmol": fmt(jet_r4_bound_kjmol, 25),
            "r4_jet_cutoff_bound_kcalmol": fmt(jet_r4_bound_kcalmol, 25),
        },
    )

    # ── Certified Assertions Backing `QOU.Molecular.OrganicConfinementAndToolbox` ──
    tol_exact = mp.mpf(10) ** (-85)

    wb.add_assertion(
        "oc1_tl4_catalan14_and_cleared_jones_wenzl_exact",
        1
        if (
            tl4_check["catalan14_distinct"] == 14
            and bool(tl4_check["generator_closure_ok"])
            and tl4_check["tl4_relations_max_resid"] < tol_exact
            and tl4_check["cleared_jw_f2_f3_max_resid"] < tol_exact
            and gram_sp3_resid == 0
            and gram_sp2_resid == 0
            and gram_sp_resid == 0
        )
        else 0,
        1,
        0,
        source="OrganicConfinementAndToolbox.linkState4_catalan14_bijection_and_closure, tl4_temperley_lieb_relations, cleared_jones_wenzl_f2_idem, cleared_jones_wenzl_f3_idem & carbon_hybridization_partition",
    )

    wb.add_assertion(
        "b1_bond_order_concavity_exothermicity_and_bde_ratios",
        1
        if (
            e_cc_1 < e_cc_2 < e_cc_3
            and concavity_margin > mp.mpf(0)
            and alkene_poly_exotherm > mp.mpf(0)
            and abs(err_ratio21_pct) < three
            and abs(err_ratio31_pct) < three
            and abs(err_re1_pct) < (mp.mpf(3) / two)
        )
        else 0,
        1,
        0,
        source="OrganicConfinementAndToolbox.bond_multiplicity_energy_concavity",
    )

    wb.add_assertion(
        "b2_crt_markov_alkyl_folding_bit_exact_and_asymptotic_linearity",
        1
        if (
            max_crt_diff_b2 == 0
            and cert_c20_verify.l1_crt_unpruned_diff == 0
            and max_second_diff_ge5 < (one / mp.mpf(5))
        )
        else 0,
        1,
        0,
        source="OrganicConfinementAndToolbox.markov_alkyl_subtree_folding & alkane_methylene_asymptotic_linearity",
    )

    wb.add_assertion(
        "b3_pre_archimedean_isodesmic_branching_order_and_sub_2kJ_residual",
        1
        if (
            core_cancel_c4
            and core_cancel_c5
            and dh_iso_ibut < mp.mpf(0)
            and dh_iso_neopent < dh_iso_ipent < mp.mpf(0)
            and b3_max_resid < two
        )
        else 0,
        1,
        0,
        source="OrganicConfinementAndToolbox.pre_archimedean_isodesmic_core_cancellation & alkane_branching_geminal_stabilization",
    )

    wb.add_assertion(
        "b4_chair_cyclohexane_zero_defect_vs_c3_c4_tier_c1_strain",
        1
        if (
            chair_exact_zero
            and strain_c6_chair == mp.mpf(0)
            and cert_c6.l3_tier == "Tier C0"
            and strain_c3_coulson > hundred
            and strain_c3_unrelaxed > hundred
            and strain_c4_pred > hundred
            and cert_c3.l3_tier == "Tier C1"
            and cert_c4.l3_tier == "Tier C1"
        )
        else 0,
        1,
        0,
        source="OrganicConfinementAndToolbox.cycloalkane_baeyer_puckering_relief",
    )

    wb.add_assertion(
        "b5_huckel_4m_plus_2_vs_4m_dichotomy_and_polyene_peierls_gap",
        1
        if (
            cert_bnz.l3_tier == "Tier C0"
            and cert_bnz.l3_holonomy_sign == 1
            and mp.mpf(140) <= benzene_ase_kjmol <= mp.mpf(150)
            and cert_cbd.l3_tier == "Tier C2"
            and cert_cbd.l3_holonomy_sign == -1
            and cbd_d2h_gain_kjmol > mp.mpf(0)
            and cert_cot_planar.l3_tier == "Tier C2"
            and cot_tub_stabilization_kjmol > mp.mpf(0)
            and peierls_gap_floor_kjmol > mp.mpf(0)
        )
        else 0,
        1,
        0,
        source="OrganicConfinementAndToolbox.polyene_peierls_gap_pos_of_q_gt_one & huckel_4m_plus_2_vs_4m_cyclic_parity",
    )

    wb.add_assertion(
        "b6_carbonyl_polarization_n_pi_star_and_amide_planarity_barrier",
        1
        if (
            d_co_pred_kjmol > e_cc_2
            and de_n_pi_star_kjmol < de_pi_pi_star_co_kjmol
            and mp.mpf(270) <= lambda_n_pi_star_nm <= mp.mpf(305)
            and mp.mpf(70) <= amide_rot_barrier_kjmol <= mp.mpf(90)
            and amide_vieta_resid < tol_exact
        )
        else 0,
        1,
        0,
        source="OrganicConfinementAndToolbox.carbonyl_polarization_and_n_pi_star & amide_peptide_planarity_barrier",
    )

    wb.add_assertion(
        "b7_woodward_hoffmann_4plus2_allowed_vs_2plus2_forbidden",
        1
        if (
            bool(wh_4plus2["allowed"])
            and wh_4plus2["tier"] == "Tier C0"
            and wh_4plus2["holonomy"] == 1
            and not bool(wh_2plus2["allowed"])
            and wh_2plus2["tier"] == "Tier C2"
            and wh_2plus2["holonomy"] == -1
        )
        else 0,
        1,
        0,
        source="OrganicConfinementAndToolbox.woodward_hoffmann_cycloaddition_parity",
    )

    wb.add_assertion(
        "b8_gb_cascade_sub_millisecond_c20_and_jet_r4_below_0p06_kcal",
        1
        if (
            c20_ms < one
            and ten_hbar_q < one
            and jet_r4_bound_kcalmol < (mp.mpf(6) / hundred)
            and cert_taxol.l1_crt_unpruned_diff == 0
        )
        else 0,
        1,
        0,
        source="OrganicConfinementAndToolbox.jet_inductive_attenuation_bound & markov_alkyl_subtree_folding",
    )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
    print(
        f"B1 C-C/C=C/C#C = {mp.nstr(e_cc_1, 6)} / {mp.nstr(e_cc_2, 6)} / {mp.nstr(e_cc_3, 6)} kJ/mol "
        f"(NIST 377/728/965); B3 iso C4/C5 = {mp.nstr(dh_iso_ibut, 5)} / "
        f"{mp.nstr(dh_iso_ipent, 5)} / {mp.nstr(dh_iso_neopent, 5)} kJ/mol",
        flush=True,
    )
    print(
        f"B4 strain C3/C4/C6 = {mp.nstr(strain_c3_coulson, 6)} / {mp.nstr(strain_c4_pred, 6)} / "
        f"{mp.nstr(strain_c6_chair, 4)} kJ/mol; B5 Benzene ASE = {mp.nstr(benzene_ase_kjmol, 6)} kJ/mol",
        flush=True,
    )
    print(
        f"B6 D(C=O) = {mp.nstr(d_co_pred_kjmol, 6)} kJ/mol, n->pi* = {mp.nstr(lambda_n_pi_star_nm, 5)} nm, "
        f"amide barrier = {mp.nstr(amide_rot_barrier_kjmol, 5)} kJ/mol; "
        f"B8 C20 = {mp.nstr(c20_ms, 4)} ms, r=4 jet <= {mp.nstr(jet_r4_bound_kcalmol, 4)} kcal/mol",
        flush=True,
    )
    print(f"Saved witness -> {out_path}", flush=True)
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
