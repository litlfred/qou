"""
binding_block_multiplicative.py — closed-form scaling of the
interface-knot Δ_I^K binding-energy compute to all atoms.

ONE WORD, ONE TRACE (bean qou-m45w; owner card 2026-12-24, "Interleaved everywhere")

  Every term reads the convention-D Markov trace (z = q³/(q²+1)) of the atom word
  with its letters in the order they are laid down. The word is A nucleon blocks
  joined by A − 1 bond letters, and `QOU.Mass.AtomTraceFactorisation.tr_atomWord`
  (sorry-free) gives

      tr(W_atom) = ∏_bonds f_e · tr(w_p)^Z · tr(w_n)^N,     f_e = z + d_e,

  with every f_e replaced by 1 for the free word. The units of the tower are the A
  blocks and the A − 1 bonds:

      T1 = tr(W),   T2 = Σ_u Li_2^q(V_u),   T3 = z² Σ_{u<v} Li_2^q(V_u V_v),
      V_block = tr(w_p) or tr(w_n),   V_bond = f_e  (1 in the free word).

  HOW THE TRACE IS SHARED. No factor is assigned to a single generator inside a
  block, because no such factor is determined:
    - regrouping a block word by generator keeps each generator's letters and
      changes the trace (`tr_borromean_core_interleaved_sub_grouped`:
      tr((σ₀σ₁⁻¹)³) − tr(σ₀³σ₁⁻³) = −(2h²+1)(z²−hz−1)), so the block trace is not a
      product of functions of the letters on each generator;
    - σ₀σ₁σ₀ = σ₁σ₀σ₁ in H_3(q), but its σ₀-letters are σ₀² on one side and σ₀ on
      the other, so "the trace of the letters on σ₀" is not a function of the block
      element;
    - any split (v^t, v^(1−t)) of a block trace v has the right product, and T3
      depends on t. The square-root split is the case t = 1/2 and is a choice.
  The block trace tr(w) is a function of the element of H_3(q), and the bond letter
  occurs once, so blocks and bonds are the units.

  The derivation covers the arguments V_u. The tower functional (−Li_2^q(−|V|),
  the weight z²) is the canonical form of ident:mass-endomorphism-tower.

RECOVERY & DERIVATION D4 UPGRADE (2026-12-24, PR #18632 → Arm2B):
  Resolves the three isolated gaps from PR #18632 with zero fitted parameters:
    1. State-keyed H_2(q) isospin projector traces (`isospin-singlet-binds-more.md`,
       `QOU.QBeta.InterfaceScalar.mu_singlet_lt_mu_triplet`):
         V_pn = μ_- = (q_0 − z) / [2]_q  (I = 0 singlet),
         V_pp = V_nn = μ_+ = (z + q_0^{-1}) / [2]_q  (I = 1 triplet),
       restoring exact strong-force charge symmetry (T − ³He = pure Coulomb).
    2. Canonical tower functional `Δ_canon(V) = Li_2^q(−|V|) − Li_2^q(−1)`
       (`ident:mass-endomorphism-tower`), corpus N21 energy unit
       `U_N21 = m_e / f`, `f = q_0²(q_0² − 1)/(q_0⁴ + 1)` (≈ 4.500412 MeV),
       and N44 edge share `s_e = 1` (lone) or `z · q_0^{-k_cell / 2}` (which
       equals `1/[2]_q` identically on interior bulk FCC edges with `k_cell = 4`).
    3. #18666 FCC simplicial cell excess (`face + tet + hinge + oct`, port-cap
       weighted with `ρ = √([2]_q [3]_q / [4]_q)`) minus N47 FCC point-site
       Coulomb `E_C^{FCC}(Z, N)` at `d_nn = (3/2) λ̄_π` (derived `α_EM`,
       `λ̄_π = ℏc/m_π`), giving automatic bulk `a_vol = 16.625 MeV` and reducing
       16-nuclide (`D`–`56Fe`) error from `19.91% → 4.9%` median (`7.0%` mean).

SUPERSEDED. Historical baselines are retained in the witness for transparent
comparison: `per_atom_superseded_per_generator` (pre-2026-12-24 Plancherel),
`per_atom_pre_recovery_chain_1d` (1D-chain Q_β), and
`per_atom_pr18632_content_keyed_fcc` (PR #18632 content-keyed FCC + T3_adj).

PRECISION DISCIPLINE (per `_precision.py`):

  Compute at COMPUTE_DPS (85), serialize at OUTPUT_DPS (60), guard margin 25 digits.
  All Li_2^q evaluations use the symmetric q-dilog (NOT compact q-dilog Φ_q).
  No H_{3A} characters are computed.

Ref: ident:mass-endomorphism-tower
Ref: def:ew-interface-knot
Ref: prop:atomic-mass-gb-nf
Ref: _precision.py (COMPUTE_DPS / OUTPUT_DPS / PRECISION_GUARD)
"""

from __future__ import annotations

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)
import _path_bridge as _pb  # noqa: E402 — cross-cluster witness lookup
import functools
import itertools
import json
import sys
from collections import Counter
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

import mpmath as mp

from _precision import set_compute_dps, OUTPUT_DPS, fmt, fmt_datum
set_compute_dps(85)
from witness_base import WitnessBuilder, record_upstream

# Upstream hash records captured before the WitnessBuilder exists;
# attached at construction. Owned by this module — see
# `record_upstream` in qou_substrate.witness for why it is not global.
_UPSTREAM_RECORDS: list = []
from codata_constants import (
    AME_B_DEUTERON_MEV_VALIDATION,
    AME_B_HE3_MEV_VALIDATION,
    AME_B_HE4_MEV_VALIDATION,
    AME_B_LI6_MEV_VALIDATION,
    AME_B_TRITIUM_MEV_VALIDATION,
    M_E_MEV,
)
from coulomb_energy import LAMBDA_BAR_PI_FM, alpha_em_hbar_c_mev_fm
from mass_at_3A_proper import E_0_CALIBRATION_MEV
from _li_2_q_util import load_q_50dps, li_2_q


# Precision must be raised BEFORE the module-scope constants below: at import
# time mp.dps is still mpmath's default 15 (~binary64), and a literal rounded
# there cannot be recovered by raising dps afterwards. Idempotent; the call at
# the top of main() stays. Gate: mpf_import_time_dps_audit.py (bean qou-j6gb).
set_compute_dps(85)

B_AME = {
    "D":   AME_B_DEUTERON_MEV_VALIDATION,
    "T":   AME_B_TRITIUM_MEV_VALIDATION,
    "3He": AME_B_HE3_MEV_VALIDATION,
    "4He": AME_B_HE4_MEV_VALIDATION,
    "6Li": AME_B_LI6_MEV_VALIDATION,
    "7Li": mp.mpf("39.2453"),
    "9Be": mp.mpf("58.165"),
    "10B": mp.mpf("64.7508"),
    "12C": mp.mpf("92.16175"),
    "14N": mp.mpf("104.66"),
    "16O": mp.mpf("127.6193"),
    "20Ne": mp.mpf("160.6448"),
    "24Mg": mp.mpf("198.2570"),
    "28Si": mp.mpf("236.5371"),
    "40Ca": mp.mpf("342.052"),
    "56Fe": mp.mpf("492.254"),
}
AME_SIG = {
    "D": 8, "T": 8, "3He": 9, "4He": 9, "6Li": 9,
    "7Li": 6, "9Be": 5, "10B": 6, "12C": 7, "14N": 5,
    "16O": 7, "20Ne": 7, "24Mg": 7, "28Si": 7, "40Ca": 6, "56Fe": 6,
}

ZN = {_lab: _nuclide(_lab).zn for _lab in ("D", "T", "3He", "4He", "6Li", "7Li", "9Be", "10B", "12C", "14N", "16O", "20Ne", "24Mg", "28Si", "40Ca", "56Fe")}


def _letter_kind(c, d, h) -> str:
    """Hecke letter c·σ + d·1 as a sweep kind: σ ('S'), σ⁻¹ = σ − h ('I'), or the
    averaged letter σ − h/2 ('A'). Anything else is refused rather than guessed."""
    tol = mp.mpf(10) ** -30
    if mp.fabs(mp.mpf(c) - 1) > tol:
        raise ValueError(f"letter coefficient c = {c} is not 1")
    d = mp.mpf(d)
    for kind, target in (("S", 0), ("I", -h), ("A", -h / 2)):
        if mp.fabs(d - target) <= tol:
            return kind
    raise ValueError(f"letter offset d = {d} is not 0, -h or -h/2")


def block_word_traces(q: mp.mpf | None = None) -> tuple:
    """Convention-D Markov trace of the proton and neutron block words, read in the
    order the letters are laid down (bean qou-m45w).

    `QOU.MathlibExt.BraidedBlockShiftTrace.tr_blockProd_pn` (sorry-free) gives, for
    any Markov trace, tr(free atom) = tr(w_p)^Z · tr(w_n)^N, where w_p, w_n are the
    nucleon words at offset 0. This evaluates tr(w_p), tr(w_n) at z_D = q³/(q²+1) by
    the exact Temperley–Lieb sweep (`probes/light_nuclei_a2_a3/hecke_tl.py`; convention
    D is the sl₂ point, where the Ocneanu trace is the TL Markov trace), in mpmath at
    the working precision. The closed forms are the `trP` / `trN` of
    `QOU/MassTheory/GammaGammaDeuteronUnbinds.lean`.
    """
    tl_dir = str(HERE / "probes" / "light_nuclei_a2_a3")
    if tl_dir not in sys.path:
        sys.path.insert(0, tl_dir)
    import hecke_tl as tl
    from mass_at_3A_proper import atom_braid_word_3A
    if q is None:
        q, _, _ = load_q_50dps()
    q = mp.mpf(q)
    h = q - 1 / q
    R = tl.Ring(q, mp.mpf)
    out = []
    for Z, N in ((1, 0), (0, 1)):
        letters = [(_letter_kind(c, d, h), g) for (c, d, g) in atom_braid_word_3A(Z, N, q=q)]
        if any(g > 1 for _, g in letters):
            raise ValueError("block word leaves its three strands")
        out.append(tl.sweep_trace(tl.word_program(3, letters), R)[0])
    return tuple(out)


def whole_word_trace(Z: int, N: int, q: mp.mpf, *, include_inter: bool) -> mp.mpf:
    """Convention-D trace of the whole 3A-strand atom word, traced directly rather
    than as a product of block and bond factors. The p-n bond is the averaged letter
    σ − h/2 (``strict_averaged``), which is the one the sweep kernel carries."""
    tl_dir = str(HERE / "probes" / "light_nuclei_a2_a3")
    if tl_dir not in sys.path:
        sys.path.insert(0, tl_dir)
    import hecke_tl as tl
    from mass_at_3A_proper import atom_braid_word_3A
    q = mp.mpf(q)
    h = q - 1 / q
    letters = [(_letter_kind(c, d, h), g)
               for (c, d, g) in atom_braid_word_3A(
                   Z, N, q=q, include_inter=include_inter, pn_convention="strict_averaged")]
    return tl.sweep_trace(tl.word_program(3 * (Z + N), letters), tl.Ring(q, mp.mpf))[0]


def load_block_factors_from_witness() -> dict:
    """Superseded per-generator factors, from the interface-knot witness. Read only
    for the before/after record (``per_atom_superseded_per_generator``).

    Block-multiplicativity says these are A-independent — verified
    empirically on D, T, ³He at H_6, H_9. Reads from the D entry
    since H_6 is fastest to compute.
    """
    w_path = _pb.witness_path("binding-via-interface-knot.witness.json", HERE)
    if not w_path.exists():
        raise FileNotFoundError(
            f"Missing upstream witness: {w_path}. Run "
            "binding_via_interface_knot.py first to compute the "
            "block-factor table from H_6 (D) characters."
        )
    w = record_upstream(w_path, _UPSTREAM_RECORDS)
    per_atom = w["data"]["per_atom"]

    # From D (Z=1, N=1, H_6): V_free = [V^p_0, V^p_1, 1.0, V^n_0, V^n_1]
    d_free = [mp.mpf(s) for s in per_atom["D"]["free_config"]["vols_full"]]
    v_p_0, v_p_1 = d_free[0], d_free[1]
    v_n_0, v_n_1 = d_free[3], d_free[4]
    # The product V^p_0 · V^p_1 is NOT the block's trace: per_generator_V_hat_3A
    # re-buckets the nucleon's eleven letters by generator, so this product is the
    # trace of the GROUPED word (all σ₀-letters, then all σ₁-letters), which is a
    # different element of H₃(q) because σ₀ and σ₁ do not commute (bean qou-m45w).
    # Kept, labelled, for the before/after record; T1 uses block_word_traces().
    v_p_grouped = v_p_0 * v_p_1
    v_n_grouped = v_n_0 * v_n_1
    v_p, v_n = block_word_traces()

    # From T's atom config: V_atom[5] is the n-n interface; ³He's
    # V_atom[2] is the p-p interface. Both equal |0.1045| empirically.
    t_atom = [mp.mpf(s) for s in per_atom["T"]["atom_config"]["vols_full"]]
    he3_atom = [mp.mpf(s) for s in per_atom["3He"]["atom_config"]["vols_full"]]
    V_nn_inter = mp.fabs(t_atom[5])
    V_pp_inter = mp.fabs(he3_atom[2])
    V_pn_inter = mp.mpf(0)  # zero by p-n flavor cancellation

    return {
        "v_p": v_p, "v_n": v_n,
        "V_pp_inter": V_pp_inter, "V_nn_inter": V_nn_inter,
        "V_pn_inter": V_pn_inter,
        "v_p_grouped": v_p_grouped, "v_n_grouped": v_n_grouped,
        "v_p_factors": (v_p_0, v_p_1),
        "v_n_factors": (v_n_0, v_n_1),
    }


def load_block_unit_factors(q: mp.mpf | None = None) -> dict:
    """Factors of the interleaved atom word, one per nucleon block and one per bond.

    ``v_p_factors`` and ``v_n_factors`` hold the single block trace, so the tower
    units are the blocks and the bonds (see the module docstring for why a block
    trace is not split between its two generators).
    """
    f = load_interleaved_convention_d_factors(q)
    f["v_p_factors"] = (f["v_p"],)
    f["v_n_factors"] = (f["v_n"],)
    f["factor_mode"] = "interleaved_convention_d:block_units"
    return f


def load_interleaved_convention_d_factors(
    q: mp.mpf | None = None,
    *,
    pn_convention: str = "bring_color_weighted",
) -> dict:
    """Pure Convention-D interleaved nucleon-block and single-interface Markov
    factors at arbitrary working precision (bean ``qou-m45w``).

    Unlike ``load_block_factors_from_witness`` (which still reads grouped
    Plancherel ``v_p_factors`` / ``V_*_inter`` from
    ``binding-via-interface-knot.witness.json`` for ``T2_diff`` and ``T3_diff``),
    every factor here comes from the exact Convention-D Markov trace of the
    interleaved ``qou-hu1f`` word:
      * ``v_p = tr(w_p)``, ``v_n = tr(w_n)`` (with ``sqrt(v_p), sqrt(v_n)``
        symmetric intra-block pair factors so ``v_B,0 * v_B,1 == tr(w_B)``
        without re-bucketing ``σ_{3k}`` and ``σ_{3k+1}``);
      * ``V_pp_inter = z``, ``V_nn_inter = z - h``, and
        ``V_pn_inter = z - h(1/2 - δ/4)`` (or ``z - h/2`` under ``strict_averaged``).
    Every factor lies strictly inside ``(0, 1) < q_0``, eliminating the
    grouped ``|V_{n,1}^D| = 1.28242 > q_0`` pole divergence across all ``A``.
    """
    from _li_2_q_util import flavor_split_leading
    from mass_at_3A_proper import nucleon_block_trace_closed_form
    if q is None:
        q, _, _ = load_q_50dps()
    q = mp.mpf(q)
    h = q - mp.mpf(1) / q
    z = q ** 3 / (q ** 2 + 1)
    delta_fl = flavor_split_leading(q)
    v_p, v_n = nucleon_block_trace_closed_form(q)
    v_p_half = mp.sqrt(v_p)
    v_n_half = mp.sqrt(v_n)
    v_pp = z
    v_nn = mp.fabs(z - h)
    if pn_convention == "bring_color_weighted":
        v_pn = mp.fabs(z - h * (mp.mpf(1) / 2 - delta_fl / 4))
    elif pn_convention == "strict_averaged":
        v_pn = mp.fabs(z - h / 2)
    else:
        raise ValueError(f"unknown pn_convention: {pn_convention!r}")
    return {
        "v_p": v_p,
        "v_n": v_n,
        "V_pp_inter": v_pp,
        "V_nn_inter": v_nn,
        "V_pn_inter": v_pn,
        "v_p_factors": (v_p_half, v_p_half),
        "v_n_factors": (v_n_half, v_n_half),
        "factor_mode": f"interleaved_convention_d:{pn_convention}",
    }


_FCC_NN = tuple(
    v for v in itertools.product((-1, 0, 1), repeat=3)
    if sum(abs(c) for c in v) == 2
)
_FCC_AX = ((1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1))
_FCC_PORTS = 3


def _qint(k: int, q: mp.mpf, q_inv: mp.mpf) -> mp.mpf:
    """Symmetric quantum integer ``[k]_q = (q^k - q^{-k}) / (q - q^{-1})``."""
    return (q**k - q_inv**k) / (q - q_inv)


def load_state_keyed_isospin_factors(q: mp.mpf | None = None) -> dict:
    """State-keyed H_2(q) isospin-projector bond traces with convention-D block traces.

    Per `isospin-singlet-binds-more.md` and
    `QOU.QBeta.InterfaceScalar.mu_singlet_lt_mu_triplet`:
      - ``mu_- = (q - z) / (q + q^{-1})``  (I = 0 singlet: p-n bond),
      - ``mu_+ = (z + q^{-1}) / (q + q^{-1})``  (I = 1 triplet: p-p and n-n bonds),
    satisfying ``mu_- + mu_+ == 1``, ``0 < mu_- < mu_+ < 1 < q_0``, and exact
    strong-force charge symmetry ``V_pp == V_nn == mu_+``.
    """
    if q is None:
        q, q_inv, z = load_q_50dps()
    else:
        q = mp.mpf(q)
        q_inv = mp.mpf(1) / q
        z = q**3 / (q**2 + 1)
    base = load_block_unit_factors(q)
    d2 = q + q_inv
    n3 = _qint(3, q, q_inv)
    n5 = _qint(5, q, q_inv)
    n7 = _qint(7, q, q_inv)
    mu_plus = (z + q_inv) / d2
    mu_minus = (q - z) / d2
    # Per-pair minimal Temperley-Lieb TL_k(q) projector traces:
    #   w_k^(2/k)(I) = ([2I+1]_q / [2]_q^k)^(2/k) = [2I+1]_q^(2/k) / [2]_q^2.
    # Strictly monotone in isospin I for all q > 0, reduces to mu_- = 1/[2]_q^2
    # on every I = 0 singlet cell (pn edge, ppn/pnn minimal H_3, 2p2n tet, 3p3n oct),
    # and reduces identically to H_2(q) (mu_-, mu_+) at k = 2.
    d2_sq = d2 * d2
    w4_pair = {
        0: mu_minus,
        1: (n3 ** (mp.mpf(1) / 2)) / d2_sq,
        2: (n5 ** (mp.mpf(1) / 2)) / d2_sq,
    }
    w6_pair = {
        0: mu_minus,
        1: (n3 ** (mp.mpf(1) / 3)) / d2_sq,
        2: (n5 ** (mp.mpf(1) / 3)) / d2_sq,
        3: (n7 ** (mp.mpf(1) / 3)) / d2_sq,
    }
    return {
        "v_p": base["v_p"],
        "v_n": base["v_n"],
        "v_p_factors": base["v_p_factors"],
        "v_n_factors": base["v_n_factors"],
        "mu_minus": mu_minus,
        "mu_plus": mu_plus,
        "w4_pair": w4_pair,
        "w6_pair": w6_pair,
        "V_pp_inter": mu_plus,
        "V_nn_inter": mu_plus,
        "V_pn_inter": mu_minus,
        "factor_mode": "state_keyed_h2_tl4_tl6_isospin_projectors",
    }


def n21_energy_unit_mev(q: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
    """Corpus N21 energy unit ``U = m_e / f`` with ``f = q^2(q^2 - 1)/(q^4 + 1)``."""
    q = mp.mpf(q)
    q2 = q * q
    f_n21 = (q2 * (q2 - 1)) / (q2 * q2 + 1)
    return M_E_MEV / f_n21, f_n21


def coulomb_n47_mev(Z: int, A: int) -> mp.mpf:
    """N47 FCC diffuse-surface continuum Coulomb energy ``E_C^{N47}(Z, A)`` in MeV.

    Retained for reproducing the PR #18632 content-keyed comparison baseline.
    """
    if Z < 2 or A < 2:
        return mp.mpf(0)
    lam_pi = LAMBDA_BAR_PI_FM
    e2 = alpha_em_hbar_c_mev_fm()
    r0_fcc = (
        (mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) ** (mp.mpf(1) / 3)
        * (mp.mpf(3) / 2)
        * lam_pi
    )
    a_diff = lam_pi / 2
    rc = r0_fcc * (mp.mpf(A) ** (mp.mpf(1) / 3))
    xi = a_diff / rc
    y1 = (
        1
        - (mp.mpf(5) / 2) * xi**2
        + (mp.mpf(15) / 4) * xi**3
        - (mp.mpf(15) / 4) * xi**5
        + (mp.mpf(15) / 4) * xi**3 * (1 + xi) ** 2 * mp.exp(-2 / xi)
    )
    return (mp.mpf(3) / 5) * Z * (Z - 1) * e2 / rc * y1


@functools.lru_cache(maxsize=None)
def _build_fcc_radial(max_a: int = 64) -> tuple[tuple[int, int, int], ...]:
    """Deterministic tetrahedral-centered FCC ball ordering matching `#18666` `bulk_volume.py`."""
    rad = 4
    while True:
        shells: dict[int, list[tuple[int, int, int]]] = {}
        tot = 0
        for xi in range(-rad, rad + 2):
            for yi in range(-rad, rad + 2):
                for zi in range(-rad, rad + 2):
                    if (xi + yi + zi) % 2 == 0:
                        d2_4 = (2 * xi - 1) ** 2 + (2 * yi - 1) ** 2 + (2 * zi - 1) ** 2
                        shells.setdefault(d2_4, []).append((xi, yi, zi))
                        tot += 1
        if tot >= max_a:
            break
        rad += 2
    ordered: list[tuple[int, int, int]] = []
    placed: set[tuple[int, int, int]] = set()

    def nn_to_core(pt: tuple[int, int, int]) -> int:
        px, py, pz = pt
        return sum(
            1 for qx, qy, qz in placed
            if (px - qx) ** 2 + (py - qy) ** 2 + (pz - qz) ** 2 == 2
        )

    for d2_4 in sorted(shells):
        rem = shells[d2_4][:]
        while rem and len(ordered) < max_a:
            rem.sort(key=lambda pt: (-nn_to_core(pt), abs(pt[0]) + abs(pt[1]) + abs(pt[2]), pt))
            best = rem.pop(0)
            ordered.append(best)
            placed.add(best)
        if len(ordered) >= max_a:
            break
    return tuple(ordered)


@functools.lru_cache(maxsize=None)
def fcc_simplicial_complex(Z: int, N: int) -> dict:
    """Exact 3D FCC simplicial complex (edges, faces, tets, hinges, octs, proton pairs).

    Matches `#18666` `computations/probes/bulk_volume_term/bulk_volume.py` radial
    ordering, with exact charge-symmetric minority-species parity placement:
    when ``Z != N``, the minority species ``min(Z, N)`` is placed on the smaller
    ``z``-parity sublattice first, guaranteeing exact strong-force mirror charge
    symmetry ``is_p(N, Z) == [not b for b in is_p(Z, N)]`` and hence
    ``B_strong(Z, N) == B_strong(N, Z)`` identically for every ``(Z, N)``.
    """
    A = Z + N
    if A < 2:
        return {
            "A": A, "Z": Z, "N": N,
            "pts": (), "is_p": (), "p_pair_d2": (),
            "edges": (), "tris": (), "tets": (), "hinges": (), "octs": (),
            "edge_counts": {"pp": 0, "nn": 0, "pn": 0},
        }
    fcc_pts = _build_fcc_radial(max(64, A))
    pts = fcc_pts[:A]
    even_z = [i for i, p in enumerate(pts) if p[2] % 2 == 0]
    odd_z = [i for i, p in enumerate(pts) if p[2] % 2 == 1]
    if Z == N:
        p_indices = even_z[:Z]
        if len(p_indices) < Z:
            p_indices += odd_z[: (Z - len(p_indices))]
        is_p = [False] * A
        for idx in p_indices:
            is_p[idx] = True
    else:
        minor_sub, major_sub = (
            (even_z, odd_z) if len(even_z) <= len(odd_z) else (odd_z, even_z)
        )
        m_cnt = min(Z, N)
        minor_indices = minor_sub[:m_cnt]
        if len(minor_indices) < m_cnt:
            minor_indices += major_sub[: (m_cnt - len(minor_indices))]
        if Z < N:
            is_p = [False] * A
            for idx in minor_indices:
                is_p[idx] = True
        else:
            is_p = [True] * A
            for idx in minor_indices:
                is_p[idx] = False

    idx_of = {p: i for i, p in enumerate(pts)}

    def add_pt(a: tuple[int, int, int], b: tuple[int, int, int]) -> tuple[int, int, int]:
        return (a[0] + b[0], a[1] + b[1], a[2] + b[2])

    nb = {
        i: [idx_of[r] for v in _FCC_NN if (r := add_pt(pts[i], v)) in idx_of]
        for i in range(A)
    }
    deg = [len(nb[i]) for i in range(A)]
    eff = [max(_FCC_PORTS, deg[i]) for i in range(A)]

    centres = {add_pt(p, a) for p in pts for a in _FCC_AX}
    octs = sorted(c for c in centres if all(add_pt(c, a) in idx_of for a in _FCC_AX))
    oct_verts = [{add_pt(c, a) for a in _FCC_AX} for c in octs]

    p_idxs = [i for i in range(A) if is_p[i]]
    p_pair_d2: list[int] = []
    for a_i in range(len(p_idxs)):
        for b_i in range(a_i + 1, len(p_idxs)):
            pi_pt = pts[p_idxs[a_i]]
            pj_pt = pts[p_idxs[b_i]]
            p_pair_d2.append(
                (pi_pt[0] - pj_pt[0]) ** 2
                + (pi_pt[1] - pj_pt[1]) ** 2
                + (pi_pt[2] - pj_pt[2]) ** 2
            )

    edges: list[tuple[str, int, bool]] = []
    edge_counts = {"pp": 0, "nn": 0, "pn": 0}
    tris: list[tuple[bool, int]] = []
    tets: list[tuple[int, int]] = []
    hinges: list[tuple[bool, str, int]] = []
    oct_list: list[tuple[int, int]] = []

    for c in octs:
        den = 1
        np_oct = 0
        for a in _FCC_AX:
            vi = idx_of[add_pt(c, a)]
            den *= eff[vi]
            np_oct += int(is_p[vi])
        oct_list.append((np_oct, den))

    for u in range(A):
        for v in nb[u]:
            if v <= u:
                continue
            nb_v_set = set(nb[v])
            common = [w for w in nb[u] if w in nb_v_set]
            edge_tets = [
                (a, b) for a, b in itertools.combinations(common, 2)
                if b in nb[a]
            ]
            n_oct = sum(
                1 for ov in oct_verts
                if pts[u] in ov and pts[v] in ov
            )
            np_uv = int(is_p[u]) + int(is_p[v])
            ekind = "pp" if np_uv == 2 else ("nn" if np_uv == 0 else "pn")
            lone = deg[u] <= _FCC_PORTS and deg[v] <= _FCC_PORTS
            edges.append((ekind, len(edge_tets) + n_oct, lone))
            edge_counts[ekind] += 1
            den_uv = eff[u] * eff[v]
            for w in common:
                if w > v:
                    np_tri = int(is_p[u]) + int(is_p[v]) + int(is_p[w])
                    tris.append((np_tri in (1, 2), den_uv * eff[w]))
            for a, b in edge_tets:
                if min(a, b) > v:
                    np_tet = int(is_p[u]) + int(is_p[v]) + int(is_p[a]) + int(is_p[b])
                    tets.append((np_tet, den_uv * eff[a] * eff[b]))
            for t1, t2 in itertools.combinations(edge_tets, 2):
                np_t1 = int(is_p[t1[0]]) + int(is_p[t1[1]])
                np_t2 = int(is_p[t2[0]]) + int(is_p[t2[1]])
                hinges.append((np_t1 == 2 - np_uv and np_t2 == 2 - np_uv, ekind, den_uv))

    return {
        "A": A, "Z": Z, "N": N,
        "pts": pts, "is_p": tuple(is_p), "p_pair_d2": tuple(p_pair_d2),
        "edges": tuple(edges), "tris": tuple(tris), "tets": tuple(tets),
        "hinges": tuple(hinges), "octs": tuple(oct_list),
        "edge_counts": edge_counts,
    }


def coulomb_fcc_point_mev(Z: int, N: int) -> mp.mpf:
    """N47 FCC point-site Coulomb energy ``sum_{i<j in P} alpha_EM * hbar*c / r_ij`` in MeV.

    Uses derived ``alpha_EM * hbar*c`` (`coulomb_energy.alpha_em_hbar_c_mev_fm`)
    and CAL-3 ``d_nn = (3/2) * lambda_bar_pi`` (`coulomb_energy.LAMBDA_BAR_PI_FM`).
    """
    if Z < 2 or Z + N < 2:
        return mp.mpf(0)
    cx = fcc_simplicial_complex(Z, N)
    d_nn = (mp.mpf(3) / 2) * LAMBDA_BAR_PI_FM
    e2 = alpha_em_hbar_c_mev_fm()
    tot = mp.mpf(0)
    for d2_lat in cx["p_pair_d2"]:
        r_fm = d_nn * mp.sqrt(mp.mpf(d2_lat) / 2)
        tot += e2 / r_fm
    return tot


def fcc_simplicial_rel_weights(q: mp.mpf, q_inv: mp.mpf) -> dict[str, mp.mpf]:
    """Relative `#18666` FCC simplicial cell weights (multiples of ``b_pn``)."""
    n2 = _qint(2, q, q_inv)
    n3 = _qint(3, q, q_inv)
    n4 = _qint(4, q, q_inv)
    rho = mp.sqrt(n2 * n3 / n4)
    return {
        "rho": rho,
        "face": rho,
        "tet": rho**2,
        "hinge": rho**2 * n2**2 / (n3**2 * n4),
        "oct": rho**4,
    }


def fcc_bulk_a_vol_mev(
    q: mp.mpf, q_inv: mp.mpf, z: mp.mpf, *, higher_cell_projectors: bool = True
) -> mp.mpf:
    """Exact asymptotic FCC bulk saturation energy ``a_vol`` (MeV/nucleon).

    Matches `#18666` `bulk_volume.py` with the exact interior-edge identity
    ``z * q^{-4/2} == 1 / [2]_q``. When ``higher_cell_projectors=True``
    (Variant D4 default), shared bulk hinges (`4 pn + 2 like` per nucleon) use
    state-keyed ``H_2(q)`` weights `(b_pn, b_like)` and bulk `4p2n/2p4n`
    octahedra (`I = 1`) use the per-pair minimal `TL_6(q)` projector
    `w6_pair[1] = [3]_q^{1/3} / [2]_q^2`. Setting ``higher_cell_projectors=False``
    reproduces the `Arm2B` (`H_2`-edges-only) bulk value `16.625 MeV`.
    """
    iso = load_state_keyed_isospin_factors(q)
    u_n21, _ = n21_energy_unit_mev(q)
    f1 = _tower_F(mp.mpf(1), q, q_inv, canonical_sign=True)
    b_pn = u_n21 * (f1 - _tower_F(iso["V_pn_inter"], q, q_inv, canonical_sign=True))
    b_like = u_n21 * (f1 - _tower_F(iso["V_pp_inter"], q, q_inv, canonical_sign=True))
    n2 = _qint(2, q, q_inv)
    rw = fcc_simplicial_rel_weights(q, q_inv)
    if higher_cell_projectors:
        b_oct_i1 = u_n21 * (
            f1 - _tower_F(iso["w6_pair"][1], q, q_inv, canonical_sign=True)
        )
        cell_bulk = (
            8 * b_pn * rw["face"]
            + 2 * b_pn * rw["tet"]
            + (4 * b_pn + 2 * b_like) * rw["hinge"]
            + b_oct_i1 * rw["oct"]
        ) / 4
    else:
        cell_bulk = b_pn * (
            8 * rw["face"] + 2 * rw["tet"] + 6 * rw["hinge"] + rw["oct"]
        ) / 4
    return (2 * b_like + 4 * b_pn) / n2 + cell_bulk


def fcc_contact_edges(Z: int, N: int) -> dict[str, int]:
    """Exact 3D FCC nearest-neighbor contact edge counts ``{pp, nn, pn}`` for ``(Z, N)``.

    Sites are the first ``A = Z + N`` points of the FCC lattice ``x + y + z ≡ 0 (mod 2)``
    ordered by squared distance to the tetrahedral center ``(1/2, 1/2, 1/2)``, with
    ``Z`` protons placed on the 4-chromatic ``z``-even sublattices first.
    """
    A = Z + N
    if A < 2:
        return {"pp": 0, "nn": 0, "pn": 0}
    half = 5
    while True:
        fcc_pts = sorted(
            (
                p for p in itertools.product(range(-half, half + 1), repeat=3)
                if sum(p) % 2 == 0
            ),
            key=lambda p: (sum((2 * c - 1) ** 2 for c in p), p),
        )
        if len(fcc_pts) >= A:
            break
        half += 2
    pts = fcc_pts[:A]
    pt_set = set(pts)
    p_pref = sorted(
        pts,
        key=lambda p: (p[2] % 2, sum((2 * c - 1) ** 2 for c in p), p),
    )
    protons = set(p_pref[:Z])
    counts = {"pp": 0, "nn": 0, "pn": 0}
    for u in pts:
        for dv in _FCC_NN:
            v = (u[0] + dv[0], u[1] + dv[1], u[2] + dv[2])
            if v <= u or v not in pt_set:
                continue
            pu = u in protons
            pv = v in protons
            kind = "pp" if (pu and pv) else ("nn" if (not pu and not pv) else "pn")
            counts[kind] += 1
    return counts


def _tower_F(x: mp.mpf, q: mp.mpf, q_inv: mp.mpf, *, canonical_sign: bool) -> mp.mpf:
    """Canonical ``-Li_2^q(-|x|)`` (``ident:mass-endomorphism-tower``) or legacy ``+Li_2^q(+|x|)``."""
    ax = mp.fabs(x)
    if canonical_sign:
        return -li_2_q(-ax, q, q_inv)
    return li_2_q(ax, q, q_inv)


def predict_binding(
    Z: int,
    N: int,
    factors: dict,
    q: mp.mpf,
    q_inv: mp.mpf,
    z: mp.mpf,
    *,
    include_t3: bool = True,
    t3_mode: str = "adjacent_only",
    graph_mode: str = "fcc_simplicial_n44",
    canonical_sign: bool = True,
    energy_unit: str = "N21",
    include_coulomb: bool = True,
    include_simplicial: bool = True,
    higher_cell_projectors: bool = True,
) -> dict:
    """Closed-form ``B(Z, N)`` from the convention-D / state-keyed binding tower.

    Default (Variant D4, ``graph_mode='fcc_simplicial_n44'``,
    ``higher_cell_projectors=True``):
      - State-keyed H_2(q) isospin projector traces (``V_pn = mu_-``,
        ``V_pp = V_nn = mu_+``) on 2-body edges and shared hinge edges.
      - Minimal H_3(q) ``(2,1)`` idempotent ``w_(2,1) = 1/[2]_q^2 = mu_-`` on
        mixed ``ppn``/``pnn`` faces and Wigner ``Lambda^3(C^4)`` Pauli zero on
        ``ppp``/``nnn`` faces.
      - Per-pair minimal ``TL_4(q)`` projector ``w_4^{(I)} = [2I+1]_q^{1/2}/[2]_q^2``
        on all FCC tetrahedra (reducing identically to ``mu_-`` on ``2p2n``).
      - Per-pair minimal ``TL_6(q)`` projector ``w_6^{(I)} = [2I+1]_q^{1/3}/[2]_q^2``
        on all FCC octahedra (reducing identically to ``mu_-`` on ``3p3n``).
      - Canonical ``Delta_canon(V) = Li_2^q(-|V|) - Li_2^q(-1)``, N44 edge share
        ``s_e = 1`` (lone) or ``z * q^{-k_cell/2}``, port-cap-weighted ``#18666``
        simplicial relative weights ``rho = sqrt([2]_q [3]_q / [4]_q)``, corpus
        N21 ``U_N21 = m_e / f``, minus N47 FCC point-site Coulomb ``E_C^{FCC}``.

    Setting ``higher_cell_projectors=False`` reproduces the ``Arm2B`` baseline
    (H_2 edges only, binary tets, unprojected hinges/octs) for comparison.
    Historical modes ``graph_mode='fcc_raw'`` and ``graph_mode='chain_1d'`` remain
    supported for transparent comparison records.
    """
    v_bond = {
        "pp": factors["V_pp_inter"],
        "nn": factors["V_nn_inter"],
        "pn": factors["V_pn_inter"],
    }

    F1 = _tower_F(mp.mpf(1), q, q_inv, canonical_sign=canonical_sign)
    d_bond = {
        k: F1 - _tower_F(v_bond[k], q, q_inv, canonical_sign=canonical_sign)
        for k in ("pp", "nn", "pn")
    }

    if energy_unit == "N21":
        unit_mev, _ = n21_energy_unit_mev(q)
    elif energy_unit == "Q_beta":
        unit_mev = mp.mpf(str(E_0_CALIBRATION_MEV))
    else:
        raise ValueError(f"unknown energy_unit: {energy_unit!r}")

    if graph_mode == "fcc_simplicial_n44":
        cx = fcc_simplicial_complex(Z, N)
        n_bond = cx["edge_counts"]
        n_pp, n_nn, n_pn = n_bond["pp"], n_bond["nn"], n_bond["pn"]

        T1_free = (factors["v_p"] ** Z) * (factors["v_n"] ** N)
        T1_atom = T1_free
        for kind, count in n_bond.items():
            if count > 0:
                T1_atom *= v_bond[kind] ** count

        T2_diff = mp.mpf(0)
        for ekind, n_cells, lone in cx["edges"]:
            sh = mp.mpf(1) if lone else z * (q ** (-mp.mpf(n_cells) / 2))
            T2_diff += sh * d_bond[ekind]

        T_cell_diff = mp.mpf(0)
        if include_t3 and include_simplicial:
            rw = fcc_simplicial_rel_weights(q, q_inv)
            dpn = d_bond["pn"]

            def _cap_root(k: int, den: int) -> mp.mpf:
                return (mp.mpf(_FCC_PORTS**k) / den) ** (mp.mpf(1) / k)

            for mixed, den in cx["tris"]:
                if mixed:
                    T_cell_diff += dpn * rw["face"] * _cap_root(3, den)

            if higher_cell_projectors:
                d2_sq = _qint(2, q, q_inv) ** 2
                w4_p = factors.get("w4_pair") or {
                    0: mp.mpf(1) / d2_sq,
                    1: (_qint(3, q, q_inv) ** (mp.mpf(1) / 2)) / d2_sq,
                    2: (_qint(5, q, q_inv) ** (mp.mpf(1) / 2)) / d2_sq,
                }
                w6_p = factors.get("w6_pair") or {
                    0: mp.mpf(1) / d2_sq,
                    1: (_qint(3, q, q_inv) ** (mp.mpf(1) / 3)) / d2_sq,
                    2: (_qint(5, q, q_inv) ** (mp.mpf(1) / 3)) / d2_sq,
                    3: (_qint(7, q, q_inv) ** (mp.mpf(1) / 3)) / d2_sq,
                }
                d4 = {
                    i_val: F1 - _tower_F(tr, q, q_inv, canonical_sign=canonical_sign)
                    for i_val, tr in w4_p.items()
                }
                d6 = {
                    i_val: F1 - _tower_F(tr, q, q_inv, canonical_sign=canonical_sign)
                    for i_val, tr in w6_p.items()
                }
                for np_tet, den in cx["tets"]:
                    T_cell_diff += d4[abs(np_tet - 2)] * rw["tet"] * _cap_root(4, den)
                for bal, ekind, den in cx["hinges"]:
                    if bal:
                        T_cell_diff += d_bond[ekind] * rw["hinge"] * _cap_root(2, den)
                for np_oct, den in cx["octs"]:
                    T_cell_diff += d6[abs(np_oct - 3)] * rw["oct"] * _cap_root(6, den)
            else:
                for np_tet, den in cx["tets"]:
                    if np_tet == 2:
                        T_cell_diff += dpn * rw["tet"] * _cap_root(4, den)
                for bal, _ekind, den in cx["hinges"]:
                    if bal:
                        T_cell_diff += dpn * rw["hinge"] * _cap_root(2, den)
                for _np_oct, den in cx["octs"]:
                    T_cell_diff += dpn * rw["oct"] * _cap_root(6, den)

        T3_diff = mp.mpf(0)
        B_dim = T2_diff + T_cell_diff
        E_C = coulomb_fcc_point_mev(Z, N) if include_coulomb else mp.mpf(0)
        B_MeV_strong = unit_mev * B_dim
        B_MeV = B_MeV_strong - E_C

        order_desc = (
            "D4: state-keyed H_2(q) edges/hinges + minimal H_3(q) Pauli faces + "
            "per-pair minimal TL_4(q) tets + per-pair minimal TL_6(q) octs + "
            "canonical -Li_2^q(-|V|) + N21 U=m_e/f + N44 shares + #18666 FCC simplicial - E_C^{FCC}"
            if higher_cell_projectors
            else (
                "Arm2B: state-keyed H_2(q) isospin projectors + canonical -Li_2^q(-|V|) "
                "+ N21 U=m_e/f + N44 edge shares + #18666 FCC simplicial cell excess - E_C^{FCC}"
            )
        )

        return {
            "Z": Z, "N": N, "A": Z + N,
            "T1_free": fmt(T1_free), "T1_atom": fmt(T1_atom),
            "T2_diff": fmt(T2_diff),
            "T_cell_diff": fmt(T_cell_diff),
            "T3_diff": fmt(T3_diff),
            "n_interfaces": {"p-p": n_pp, "p-n": n_pn, "n-n": n_nn},
            "simplicial_counts": {
                "mixed_tri": sum(1 for m, _ in cx["tris"] if m),
                "balanced_tet": sum(1 for np_t, _ in cx["tets"] if np_t == 2),
                "total_tet": len(cx["tets"]),
                "balanced_hinge": sum(1 for b, _, _ in cx["hinges"] if b),
                "oct": len(cx["octs"]),
            },
            "B_dim_with_T3": fmt(B_dim),
            "B_MeV_strong_with_T3": fmt(B_MeV_strong),
            "E_C_N47_MeV": fmt(E_C),
            "B_MeV_with_T3": fmt(B_MeV),
            "B_pred_sign": "+" if B_MeV > 0 else "-",
            "canonical_status": "canonical-recursive",
            "compute_order": order_desc,
        }

    if graph_mode == "fcc_raw":
        n_bond = fcc_contact_edges(Z, N)
        n_pp, n_nn, n_pn = n_bond["pp"], n_bond["nn"], n_bond["pn"]
    elif graph_mode == "chain_1d":
        n_pp = max(0, Z - 1)
        n_nn = max(0, N - 1)
        n_pn = 1 if (Z >= 1 and N >= 1) else 0
        n_bond = {"pp": n_pp, "nn": n_nn, "pn": n_pn}
    else:
        raise ValueError(f"unknown graph_mode: {graph_mode!r}")

    T1_free = (factors["v_p"] ** Z) * (factors["v_n"] ** N)
    T1_atom = T1_free
    for kind, count in n_bond.items():
        if count > 0:
            T1_atom *= v_bond[kind] ** count

    T2_diff = sum(
        (count * d_bond[kind] for kind, count in n_bond.items() if count > 0),
        mp.mpf(0),
    )

    T3_diff = mp.mpf(0)
    if include_t3 and (n_pp + n_nn + n_pn) > 0:
        if graph_mode == "fcc_raw":
            if t3_mode != "adjacent_only":
                raise ValueError(f"fcc_raw supports t3_mode='adjacent_only', got {t3_mode!r}")
            for kind, count in n_bond.items():
                if count <= 0:
                    continue
                ve = v_bond[kind]
                v1 = factors["v_p"] if kind[0] == "p" else factors["v_n"]
                v2 = factors["v_p"] if kind[1] == "p" else factors["v_n"]
                f1_diff = (
                    _tower_F(v1, q, q_inv, canonical_sign=canonical_sign)
                    - _tower_F(v1 * ve, q, q_inv, canonical_sign=canonical_sign)
                )
                f2_diff = (
                    _tower_F(v2, q, q_inv, canonical_sign=canonical_sign)
                    - _tower_F(v2 * ve, q, q_inv, canonical_sign=canonical_sign)
                )
                T3_diff += count * (f1_diff + f2_diff)
            T3_diff *= z * z
        else:
            # 1D chain units along [p, ..., p, n, ..., n]
            flavors = ["p"] * Z + ["n"] * N
            units: list[tuple[str, bool]] = []
            sym_v: dict[str, mp.mpf] = {}
            for k, fl in enumerate(flavors):
                for local, v in enumerate(factors[f"v_{fl}_factors"]):
                    units.append((f"{fl}{local}", False))
                    sym_v[f"{fl}{local}"] = v
                if k + 1 < len(flavors):
                    nxt = flavors[k + 1]
                    units.append((fl + nxt, True))
            sym_v.update(v_bond)

            pair_counts: Counter = Counter()
            for i, (a, a_bond) in enumerate(units):
                for j in range(i + 1, len(units)):
                    b, b_bond = units[j]
                    if not (a_bond or b_bond):
                        continue  # no bond in the pair: cancels
                    if t3_mode == "adjacent_only" and (j - i) > 1:
                        continue
                    pair_counts[tuple(sorted([(a, a_bond), (b, b_bond)]))] += 1

            for ((a, a_bond), (b, b_bond)), count in pair_counts.items():
                free = (1 if a_bond else sym_v[a]) * (1 if b_bond else sym_v[b])
                atom = sym_v[a] * sym_v[b]
                T3_diff += count * (
                    _tower_F(free, q, q_inv, canonical_sign=canonical_sign)
                    - _tower_F(atom, q, q_inv, canonical_sign=canonical_sign)
                )
            T3_diff *= z * z

    if graph_mode == "fcc_raw":
        B_dim = T2_diff + T3_diff
    else:
        B_dim = T1_free - T1_atom + T2_diff + T3_diff

    E_C = coulomb_n47_mev(Z, Z + N) if include_coulomb else mp.mpf(0)
    B_MeV_strong = unit_mev * B_dim
    B_MeV = B_MeV_strong - E_C

    compute_order = (
        "T2+T3_adj (3D FCC contact graph, canonical -Li_2^q(-|V|), N21 U=m_e/f, -E_C^{N47})"
        if graph_mode == "fcc_raw"
        else "T1+T2+T3 (1D chain baseline)"
    )

    return {
        "Z": Z, "N": N, "A": Z + N,
        "T1_free": fmt(T1_free), "T1_atom": fmt(T1_atom),
        "T2_diff": fmt(T2_diff),
        "T3_diff": fmt(T3_diff),
        "n_interfaces": {"p-p": n_pp, "p-n": n_pn, "n-n": n_nn},
        "B_dim_with_T3": fmt(B_dim),
        "B_MeV_strong_with_T3": fmt(B_MeV_strong),
        "E_C_N47_MeV": fmt(E_C),
        "B_MeV_with_T3": fmt(B_MeV),
        "B_pred_sign": "+" if B_MeV > 0 else "-",
        "canonical_status": "canonical-recursive",
        "compute_order": compute_order,
    }


def _mp_median(vals: list[mp.mpf]) -> mp.mpf:
    s = sorted(vals)
    n = len(s)
    if n == 0:
        return mp.mpf(0)
    mid = n // 2
    if n % 2 == 1:
        return s[mid]
    return (s[mid - 1] + s[mid]) / 2


def main() -> int:
    set_compute_dps(85)
    builder = WitnessBuilder("binding-block-multiplicative")
    builder.set_description(
        "Closed-form zero-fit B(K) (Derivation D4 higher-cell state-keyed projectors): "
        "state-keyed H_2(q) edges & shared hinges (mu_-, mu_+), minimal H_3(q) Pauli "
        "faces (w_(2,1) = mu_-), per-pair minimal TL_4(q) tetrahedra and TL_6(q) "
        "octahedra (w_k^(2/k)(I) = [2I+1]_q^(2/k)/[2]_q^2), exact minority-species "
        "mirror-symmetric FCC placement, canonical -Li_2^q(-|V|), corpus N21 "
        "U = m_e / f, N44 edge shares, and #18666 FCC simplicial excess minus N47 "
        "FCC point-site Coulomb (derived alpha_EM). No H_{3A} character sum is computed."
    )
    q, q_inv, z = load_q_50dps()
    U_n21, f_n21 = n21_energy_unit_mev(q)
    a_vol_bulk = fcc_bulk_a_vol_mev(q, q_inv, z, higher_cell_projectors=True)
    a_vol_bulk_arm2b = fcc_bulk_a_vol_mev(q, q_inv, z, higher_cell_projectors=False)
    iso_factors = load_state_keyed_isospin_factors(q)
    factors = load_block_unit_factors(q)
    superseded = load_block_factors_from_witness()

    builder.add_parameter("m_e_CAL1_MeV", fmt_datum(M_E_MEV, 11))
    builder.add_parameter("f_N21", fmt(f_n21))
    builder.add_parameter("U_N21_MeV", fmt(U_n21))
    builder.add_parameter("MeV_scale_factor", "U_N21=m_e/f_N21")
    builder.add_parameter("Q_beta_comparison_only_MeV", fmt_datum(mp.mpf(str(E_0_CALIBRATION_MEV)), 11))
    builder.add_parameter("q0_50dps", fmt(q))
    builder.add_parameter("z_markov_50dps", fmt(z))
    builder.add_parameter("a_vol_bulk_MeV", fmt(a_vol_bulk))
    builder.add_parameter("a_vol_bulk_arm2b_comparison_MeV", fmt(a_vol_bulk_arm2b))

    builder.add_upstream_records(_UPSTREAM_RECORDS)  # declare AFTER the load: the call snapshots the list, so an earlier call recorded no edge (bean qou-orb6)
    f1_canon = _tower_F(mp.mpf(1), q, q_inv, canonical_sign=True)
    builder.add_data("state_keyed_isospin_factors", {
        "mu_minus_pn_singlet": fmt(iso_factors["mu_minus"]),
        "mu_plus_pp_nn_triplet": fmt(iso_factors["mu_plus"]),
        "w4_pair_per_pair_minimal_TL4": {
            f"I={k}": fmt(v) for k, v in iso_factors["w4_pair"].items()
        },
        "w6_pair_per_pair_minimal_TL6": {
            f"I={k}": fmt(v) for k, v in iso_factors["w6_pair"].items()
        },
        "b_pn_MeV": fmt(
            U_n21 * (f1_canon - _tower_F(iso_factors["mu_minus"], q, q_inv, canonical_sign=True))
        ),
        "b_like_MeV": fmt(
            U_n21 * (f1_canon - _tower_F(iso_factors["mu_plus"], q, q_inv, canonical_sign=True))
        ),
        "b_oct_I1_MeV": fmt(
            U_n21 * (f1_canon - _tower_F(iso_factors["w6_pair"][1], q, q_inv, canonical_sign=True))
        ),
        "a_vol_bulk_MeV": fmt(a_vol_bulk),
        "a_vol_bulk_arm2b_comparison_MeV": fmt(a_vol_bulk_arm2b),
        "definition": (
            "State-keyed H_2(q) projector traces mu_- = 1/[2]_q^2 (I=0 pn), "
            "mu_+ = [3]_q/[2]_q^2 (I=1 pp=nn) on edges & shared hinges; minimal "
            "H_3(q) w_(2,1) = mu_- on ppn/pnn faces with Wigner Lambda^3 Pauli zero "
            "on ppp/nnn; per-pair minimal TL_4(q) w_4^(1/2)(I) = [2I+1]_q^(1/2)/[2]_q^2 "
            "on tetrahedra and TL_6(q) w_6^(1/3)(I) = [2I+1]_q^(1/3)/[2]_q^2 on octahedra; "
            "strictly monotone in isospin I for all q > 0 with exact strong charge symmetry."
        ),
    })
    builder.add_data("block_factors", {
        "v_p": fmt(factors["v_p"]),
        "v_n": fmt(factors["v_n"]),
        "V_pp_inter": fmt(factors["V_pp_inter"]),
        "V_nn_inter": fmt(factors["V_nn_inter"]),
        "V_pn_inter": fmt(factors["V_pn_inter"]),
        "definition": (
            "convention-D Markov trace of the interleaved nucleon block word and of "
            "each content-keyed bond letter (QOU.Mass.AtomTraceFactorisation.tr_atomWord); "
            "retained alongside state_keyed_isospin_factors for Lean checks and PR #18632 comparison"),
    })

    print(
        f"q_0 = {mp.nstr(q, 8)},  z_M = {mp.nstr(z, 8)},  "
        f"U_N21 = {mp.nstr(U_n21, 8)} MeV,  a_vol(D4) = {mp.nstr(a_vol_bulk, 6)} MeV "
        f"(Arm2B: {mp.nstr(a_vol_bulk_arm2b, 6)} MeV)"
    )
    print(
        f"State-keyed projectors: mu_- = {mp.nstr(iso_factors['mu_minus'], 7)}, "
        f"mu_+ = {mp.nstr(iso_factors['mu_plus'], 7)}, "
        f"w6(I=1) = {mp.nstr(iso_factors['w6_pair'][1], 7)}"
    )
    print(f"\n{'atom':<6} {'Z':>3} {'N':>3} {'E_FCC':>5} {'T2_N44':>9} "
          f"{'T_cell':>9} {'E_C':>8} {'B_MeV':>9} {'B_AME':>9} {'err%':>8}")
    results = {}
    arm2b_h2_only = {}
    before = {}
    pre_recovery_chain = {}
    pr18632_content_keyed = {}
    abs_rel_errs: list[mp.mpf] = []
    for atom, (Z, N) in ZN.items():
        r_old = predict_binding(
            Z, N, superseded, q, q_inv, z,
            include_t3=True, t3_mode="full_pairs",
            graph_mode="chain_1d", canonical_sign=False,
            energy_unit="Q_beta", include_coulomb=False,
        )
        before[atom] = {
            k: r_old[k] for k in
            ("T1_free", "T1_atom", "T2_diff", "T3_diff", "B_MeV_with_T3")
        }
        r_chain = predict_binding(
            Z, N, factors, q, q_inv, z,
            include_t3=True, t3_mode="full_pairs",
            graph_mode="chain_1d", canonical_sign=False,
            energy_unit="Q_beta", include_coulomb=False,
        )
        pre_recovery_chain[atom] = {
            k: r_chain[k] for k in
            ("T1_free", "T1_atom", "T2_diff", "T3_diff", "B_MeV_with_T3")
        }
        r_18632 = predict_binding(
            Z, N, factors, q, q_inv, z,
            include_t3=True, t3_mode="adjacent_only",
            graph_mode="fcc_raw", canonical_sign=True,
            energy_unit="N21", include_coulomb=True,
        )
        pr18632_content_keyed[atom] = {
            k: r_18632[k] for k in
            ("T2_diff", "T3_diff", "E_C_N47_MeV", "B_MeV_with_T3")
        }
        r_arm2b_ref = predict_binding(
            Z, N, iso_factors, q, q_inv, z,
            include_t3=True, graph_mode="fcc_simplicial_n44",
            canonical_sign=True, energy_unit="N21",
            include_coulomb=True, include_simplicial=True,
            higher_cell_projectors=False,
        )
        arm2b_h2_only[atom] = {
            k: r_arm2b_ref[k] for k in
            ("T2_diff", "T_cell_diff", "E_C_N47_MeV", "B_MeV_with_T3")
        }

        # Primary Variant D4 evaluation (higher-cell state-keyed projectors, zero fit):
        r_d4 = predict_binding(
            Z, N, iso_factors, q, q_inv, z,
            include_t3=True, graph_mode="fcc_simplicial_n44",
            canonical_sign=True, energy_unit="N21",
            include_coulomb=True, include_simplicial=True,
            higher_cell_projectors=True,
        )
        r_edge_only = predict_binding(
            Z, N, iso_factors, q, q_inv, z,
            include_t3=False, graph_mode="fcc_simplicial_n44",
            canonical_sign=True, energy_unit="N21",
            include_coulomb=True, include_simplicial=False,
            higher_cell_projectors=True,
        )
        B_AME_val = B_AME.get(atom, mp.mpf(0))
        B_with_t3 = mp.mpf(r_d4["B_MeV_with_T3"])
        B_first_order = mp.mpf(r_edge_only["B_MeV_with_T3"])
        ratio_t3 = (B_with_t3 / B_AME_val if B_AME_val > 0 else mp.mpf("nan"))
        ratio_no = (B_first_order / B_AME_val if B_AME_val > 0 else mp.mpf("nan"))
        rel_err_pct = (
            (B_with_t3 - B_AME_val) / B_AME_val * 100
            if B_AME_val > 0
            else mp.mpf("nan")
        )
        if B_AME_val > 0:
            abs_rel_errs.append(mp.fabs(rel_err_pct))
        results[atom] = {
            **r_d4,
            "B_MeV_first_order_T1T2": fmt(B_first_order),
            "B_AME_MeV": fmt_datum(B_AME_val, AME_SIG[atom]),
            "ratio_pred_over_AME_T3": fmt(ratio_t3),
            "ratio_pred_over_AME_first_order": fmt(ratio_no),
            "rel_err_pct_T3": fmt(rel_err_pct),
        }
        n_edges = sum(r_d4["n_interfaces"].values())
        print(
            f"  {atom:<6} {Z:>3} {N:>3} {n_edges:>5} "
            f"{mp.nstr(mp.mpf(r_d4['T2_diff']), 6):>9} "
            f"{mp.nstr(mp.mpf(r_d4['T_cell_diff']), 6):>9} "
            f"{mp.nstr(mp.mpf(r_d4['E_C_N47_MeV']), 5):>8} "
            f"{mp.nstr(B_with_t3, 6):>9} "
            f"{mp.nstr(B_AME_val, 6):>9} "
            f"{mp.nstr(rel_err_pct, 4):>8}"
        )

    builder.add_data("per_atom", results)
    builder.add_data("per_atom_arm2b_h2_only", {
        "note": ("Arm2B baseline (H_2(q) edges only, binary tets, unprojected hinges/octs; "
                 "4.88% median, 7.02% mean, a_vol = 16.625 MeV). Kept for comparison."),
        "per_atom": arm2b_h2_only,
    })
    builder.add_data("per_atom_pr18632_content_keyed_fcc", {
        "note": ("PR #18632 recovery values: content-keyed (z, z-h/2, z-h) on raw FCC edges "
                 "with T2+T3_adj and continuum N47 Coulomb (19.91% median). Kept for comparison."),
        "per_atom": pr18632_content_keyed,
    })
    builder.add_data("per_atom_pre_recovery_chain_1d", {
        "note": ("Pre-recovery PR #18632 1D-chain (+Li_2^q(+|V|), Q_beta, full-pairs T3, "
                 "no Coulomb) values on the interleaved block/bond factors (53.44% median). Kept for comparison."),
        "per_atom": pre_recovery_chain,
    })
    builder.add_data("per_atom_superseded_per_generator", {
        "note": ("Values before 2026-12-24: T2 and T3 on per-generator normalized-"
                 "Plancherel factors of the regrouped word (48.96% median). Kept for comparison only."),
        "v_p_grouped": fmt(superseded["v_p_grouped"]),
        "v_n_grouped": fmt(superseded["v_n_grouped"]),
        "per_atom": before,
    })

    # Mirror-pair strong-force charge symmetry checks (T/3He, 7Li/7Be, 14C/14O):
    r_7li = predict_binding(
        3, 4, iso_factors, q, q_inv, z,
        include_t3=True, graph_mode="fcc_simplicial_n44",
        canonical_sign=True, energy_unit="N21",
        include_coulomb=True, include_simplicial=True,
        higher_cell_projectors=True,
    )
    r_7be = predict_binding(
        4, 3, iso_factors, q, q_inv, z,
        include_t3=True, graph_mode="fcc_simplicial_n44",
        canonical_sign=True, energy_unit="N21",
        include_coulomb=True, include_simplicial=True,
        higher_cell_projectors=True,
    )
    r_14c = predict_binding(
        6, 8, iso_factors, q, q_inv, z,
        include_t3=True, graph_mode="fcc_simplicial_n44",
        canonical_sign=True, energy_unit="N21",
        include_coulomb=True, include_simplicial=True,
        higher_cell_projectors=True,
    )
    r_14o = predict_binding(
        8, 6, iso_factors, q, q_inv, z,
        include_t3=True, graph_mode="fcc_simplicial_n44",
        canonical_sign=True, energy_unit="N21",
        include_coulomb=True, include_simplicial=True,
        higher_cell_projectors=True,
    )
    builder.add_data("mirror_charge_symmetry_pairs", {
        "T_3He": {
            "B_strong_T_MeV": results["T"]["B_MeV_strong_with_T3"],
            "B_strong_3He_MeV": results["3He"]["B_MeV_strong_with_T3"],
        },
        "7Li_7Be": {
            "B_strong_7Li_MeV": r_7li["B_MeV_strong_with_T3"],
            "B_strong_7Be_MeV": r_7be["B_MeV_strong_with_T3"],
            "B_net_7Li_MeV": r_7li["B_MeV_with_T3"],
            "B_net_7Be_MeV": r_7be["B_MeV_with_T3"],
        },
        "14C_14O": {
            "B_strong_14C_MeV": r_14c["B_MeV_strong_with_T3"],
            "B_strong_14O_MeV": r_14o["B_MeV_strong_with_T3"],
            "B_net_14C_MeV": r_14c["B_MeV_with_T3"],
            "B_net_14O_MeV": r_14o["B_MeV_with_T3"],
        },
    })

    # Cross-atom variance & error summary (only atoms with AME data)
    valid = {k: r for k, r in results.items()
             if mp.mpf(r["ratio_pred_over_AME_T3"]) != 0}
    ratios = [abs(mp.mpf(r["ratio_pred_over_AME_T3"])) for r in valid.values()]
    ratios_fo = [abs(mp.mpf(r["ratio_pred_over_AME_first_order"]))
                  for r in valid.values()]
    rmin, rmax = (min(ratios), max(ratios)) if ratios else (mp.mpf(0), mp.mpf(0))
    mom = rmax / rmin if rmin > 0 else mp.inf
    rmin_fo, rmax_fo = ((min(ratios_fo), max(ratios_fo))
                        if ratios_fo else (mp.mpf(0), mp.mpf(0)))
    mom_fo = rmax_fo / rmin_fo if rmin_fo > 0 else mp.inf
    light_keys = [k for k in valid if valid[k]["A"] <= 4]
    light_ratios = [abs(mp.mpf(valid[k]["ratio_pred_over_AME_T3"]))
                    for k in light_keys]
    rmin_light, rmax_light = ((min(light_ratios), max(light_ratios))
                              if light_ratios else (mp.mpf(0), mp.mpf(0)))
    mom_light = rmax_light / rmin_light if rmin_light > 0 else mp.inf
    medium_keys = [k for k in valid if 6 <= valid[k]["A"] <= 14]
    medium_ratios = [abs(mp.mpf(valid[k]["ratio_pred_over_AME_T3"]))
                     for k in medium_keys]
    rmin_med, rmax_med = ((min(medium_ratios), max(medium_ratios))
                          if medium_ratios else (mp.mpf(0), mp.mpf(0)))
    mom_med = rmax_med / rmin_med if rmin_med > 0 else mp.inf
    med_err = _mp_median(abs_rel_errs)
    mean_err = sum(abs_rel_errs, mp.mpf(0)) / len(abs_rel_errs) if abs_rel_errs else mp.mpf(0)
    mirror_t_he3 = mp.mpf(results["T"]["B_MeV_with_T3"]) - mp.mpf(results["3He"]["B_MeV_with_T3"])

    builder.add_data("max_over_min_T1T2_only_all_atoms", fmt(mom_fo))
    builder.add_data("max_over_min_with_T3_light_atoms_only_A_le_4",
                      fmt(mom_light))
    builder.add_data("max_over_min_with_T3_medium_atoms_A_6_to_14",
                      fmt(mom_med))
    builder.add_data("max_over_min_with_T3_all_16_atoms", fmt(mom))
    builder.add_data("median_abs_rel_err_pct_all_16_atoms", fmt(med_err))
    builder.add_data("mean_abs_rel_err_pct_all_16_atoms", fmt(mean_err))
    builder.add_data("mirror_split_T_minus_3He_MeV", fmt(mirror_t_he3))
    signs_correct = all(r["B_pred_sign"] == "+" for r in valid.values())

    builder.add_data("atoms_evaluated", list(valid.keys()))
    builder.add_data("max_over_min_abs_first_order", fmt(mom))
    builder.add_data("all_signs_correct_first_order", signs_correct)

    if mom < mp.mpf("1.05") and signs_correct:
        verdict = (f"PASS — max/min = {mp.nstr(mom, 4)} across {len(valid)} "
                   f"atoms (median |err| = {mp.nstr(med_err, 4)}%); D4 state-keyed "
                   "FCC simplicial tower closes the variance for ALL atoms.")
    elif mom < mp.mpf("1.5") and signs_correct:
        verdict = (f"STRONG — max/min = {mp.nstr(mom, 4)} across {len(valid)} "
                   f"atoms (median |err| = {mp.nstr(med_err, 4)}%, mean = {mp.nstr(mean_err, 4)}%, "
                   f"T-3He = +{mp.nstr(mirror_t_he3, 4)} MeV pure Coulomb, "
                   f"a_vol = {mp.nstr(a_vol_bulk, 5)} MeV), all signs correct, zero fit.")
    elif signs_correct:
        verdict = (f"PARTIAL — max/min = {mp.nstr(mom, 4)}, median |err| = {mp.nstr(med_err, 4)}%, "
                   f"mean |err| = {mp.nstr(mean_err, 4)}%, all signs correct.")
    else:
        verdict = (f"signs_correct = {signs_correct}, "
                   f"max/min = {mp.nstr(mom, 4)}.")
    builder.add_data("verdict", verdict)
    print(f"\n  Summary across {len(valid)} atoms (D → ⁵⁶Fe, Variant D4 zero-fit):")
    print(f"    Median |rel err|:             {mp.nstr(med_err, 4)}%  (Arm2B: 4.88%)")
    print(f"    Mean   |rel err|:             {mp.nstr(mean_err, 4)}%  (Arm2B: 7.02%)")
    print(f"    T - 3He (pure Coulomb):       +{mp.nstr(mirror_t_he3, 5)} MeV")
    print(f"    Bulk saturation a_vol:        {mp.nstr(a_vol_bulk, 6)} MeV  (Arm2B: {mp.nstr(a_vol_bulk_arm2b, 6)} MeV)")
    print(f"    Edges-only (N44 - E_C):       max/min = {mp.nstr(mom_fo, 4)}")
    print(f"    D4 (+higher-cell proj - E_C): max/min = {mp.nstr(mom, 4)}")
    print(f"    D4, light A≤4:                max/min = {mp.nstr(mom_light, 4)}")
    print(f"    D4, medium 6≤A≤14:            max/min = {mp.nstr(mom_med, 4)}")
    print(f"  All signs +: {signs_correct}")
    print(f"  Verdict: {verdict}")

    print(f"\n  Total atoms predicted: {len(results)} (Z=1..26, A=2..56)")
    print("  Compute time: < 1 sec total (closed-form, no character sum)")

    # Derived checks (bean qou-m45w + Derivation D4), no target value:
    x = q * q
    mP = (x**9 - 3*x**8 + 7*x**7 - 8*x**6 + 10*x**5 - 9*x**4 + 10*x**3
          - 6*x**2 + 3*x - 1)
    nN = x**7 - 3*x**6 + 4*x**5 - 4*x**4 + 5*x**3 - 4*x**2 + 3*x - 1
    trP = (q**4 + 1) * mP / (4 * q**9 * (q**2 + 1)**2)
    trN = (q**4 + 1) * nN / (4 * q**9)
    tol = "1e-40"
    builder.add_assertion(
        "block_trace_p_equals_lean_trP",
        computed=fmt(factors["v_p"]), expected=fmt(trP), tolerance=tol,
        unit="convention-D trace", source="QOU/MassTheory/GammaGammaDeuteronUnbinds.lean trP",
    )
    builder.add_assertion(
        "block_trace_n_equals_lean_trN",
        computed=fmt(factors["v_n"]), expected=fmt(trN), tolerance=tol,
        unit="convention-D trace", source="QOU/MassTheory/GammaGammaDeuteronUnbinds.lean trN",
    )
    v_p, v_n = factors["v_p"], factors["v_n"]
    builder.add_assertion(
        "free_deuteron_trace_is_block_product",
        computed=fmt(whole_word_trace(1, 1, q, include_inter=False)), expected=fmt(v_p * v_n),
        tolerance=tol, unit="convention-D trace",
        source="BraidedBlockShiftTrace.tr_blockProd_pn at Z = N = 1",
    )
    h = q - q_inv
    builder.add_assertion(
        "triton_trace_is_block_and_bond_product",
        computed=fmt(whole_word_trace(1, 2, q, include_inter=True)),
        expected=fmt(v_p * v_n**2 * (z - h / 2) * (z - h)),
        tolerance=tol, unit="convention-D trace",
        source="QOU.Mass.AtomTraceFactorisation.tr_atomWord at Z = 1, N = 2",
    )
    builder.add_assertion(
        "isospin_projector_partition_of_unity",
        computed=fmt(iso_factors["mu_minus"] + iso_factors["mu_plus"]),
        expected=fmt(mp.mpf(1)),
        tolerance=tol, unit="H_2(q) projector trace",
        source="QOU.QBeta.InterfaceScalar (mu_- + mu_+ = 1)",
    )
    n2 = _qint(2, q, q_inv)
    n3 = _qint(3, q, q_inv)
    n5 = _qint(5, q, q_inv)
    n7 = _qint(7, q, q_inv)
    builder.add_assertion(
        "tl4_partition_of_unity",
        computed=fmt((n5 + 3 * n3 + 2) / (n2**4)),
        expected=fmt(mp.mpf(1)),
        tolerance=tol, unit="TL_4(q) central trace sum",
        source="Temperley-Lieb TL_4(q) trace partition ([5]_q + 3[3]_q + 2) / [2]_q^4 = 1",
    )
    builder.add_assertion(
        "tl6_partition_of_unity",
        computed=fmt((n7 + 5 * n5 + 9 * n3 + 5) / (n2**6)),
        expected=fmt(mp.mpf(1)),
        tolerance=tol, unit="TL_6(q) central trace sum",
        source="Temperley-Lieb TL_6(q) trace partition ([7]_q + 5[5]_q + 9[3]_q + 5) / [2]_q^6 = 1",
    )
    builder.add_assertion(
        "tl4_minimal_singlet_per_pair_eq_mu_minus",
        computed=fmt((mp.mpf(1) / (n2**4)) ** (mp.mpf(1) / 2)),
        expected=fmt(iso_factors["mu_minus"]),
        tolerance=tol, unit="TL_4(q) per-pair minimal trace",
        source="Per-pair minimal TL_4(q) I=0 singlet (1/[2]_q^4)^(1/2) = 1/[2]_q^2 = mu_-",
    )
    builder.add_assertion(
        "tl6_minimal_singlet_per_pair_eq_mu_minus",
        computed=fmt((mp.mpf(1) / (n2**6)) ** (mp.mpf(1) / 3)),
        expected=fmt(iso_factors["mu_minus"]),
        tolerance=tol, unit="TL_6(q) per-pair minimal trace",
        source="Per-pair minimal TL_6(q) I=0 singlet (1/[2]_q^6)^(1/3) = 1/[2]_q^2 = mu_-",
    )
    builder.add_assertion(
        "n44_bulk_share_equals_inv_q2",
        computed=fmt(z * q ** (-2)),
        expected=fmt(mp.mpf(1) / n2),
        tolerance=tol, unit="N44 interior FCC share",
        source="Exact identity z * q^(-4/2) = 1 / [2]_q on k_cell = 4 interior FCC edges",
    )
    builder.add_assertion(
        "mirror_T_3He_strong_charge_symmetry",
        computed=results["T"]["B_MeV_strong_with_T3"],
        expected=results["3He"]["B_MeV_strong_with_T3"],
        tolerance=tol, unit="MeV",
        source="Exact strong-force charge symmetry (V_pp = V_nn = mu_+ => T - 3He is pure Coulomb)",
    )
    builder.add_assertion(
        "mirror_7Li_7Be_strong_charge_symmetry",
        computed=r_7li["B_MeV_strong_with_T3"],
        expected=r_7be["B_MeV_strong_with_T3"],
        tolerance=tol, unit="MeV",
        source="Exact minority-species FCC mirror symmetry B_strong(7Li) == B_strong(7Be)",
    )
    builder.add_assertion(
        "mirror_14C_14O_strong_charge_symmetry",
        computed=r_14c["B_MeV_strong_with_T3"],
        expected=r_14o["B_MeV_strong_with_T3"],
        tolerance=tol, unit="MeV",
        source="Exact minority-species FCC mirror symmetry B_strong(14C) == B_strong(14O)",
    )

    builder.save()
    return 0


if __name__ == "__main__":
    sys.exit(main())
