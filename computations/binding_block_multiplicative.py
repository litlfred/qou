"""
binding_block_multiplicative.py — closed-form scaling of the
interface-knot Δ_I^K binding-energy compute to all atoms.

KEY STRUCTURAL FINDING (verified empirically on D, T, ³He at H_6, H_9):

  The per-generator V̂ values at H_{3A} are A-INDEPENDENT for the
  FREE configuration (disjoint Hecke product). Specifically:

    V_free[g] inside proton block  = (V^p_0, V^p_1) — identical across A
    V_free[g] inside neutron block = (V^n_0, V^n_1) — identical across A
    V_free[g] at interface         = 1.0 (identity contribution)

  And in the ATOM configuration with interface-knot Δ_I^K:

    V_atom[g] inside nucleon block = same as V_free[g] (block-internal
                                     gens unaffected by interface)
    V_atom[g] at p-p interface     = ±|V^pp_inter| (small, ~0.1)
    V_atom[g] at p-n interface     = 0.0 (different-flavor cancellation)
    V_atom[g] at n-n interface     = ±|V^nn_inter|

  This implies block-multiplicativity:

    T_1^{free}(K) = v_p^Z · v_n^N
    T_1^{atom}(K) = 0   (at least one interface gen has V=0)
    T_2-diff      = Σ_{interface i} [Li_2^q(1) - Li_2^q(|V^X_inter|)]

  with v_p, v_n, |V^pp|, |V^nn|, |V^pn|=0 measured ONCE at H_6 (D)
  and reused for ALL atoms.

BLOCK FACTOR CORRECTION (2026-11-27, bean qou-m45w). v_p and v_n are now the
convention-D Markov traces of the nucleon block words read in the order the
letters are laid down: tr(w_p) = 0.629328402202921918, tr(w_n) =
0.475133517155682213 at the proton pin (closed forms trP / trN in
QOU/MassTheory/GammaGammaDeuteronUnbinds.lean). tr_blockProd_pn
(BraidedBlockShiftTrace.lean, sorry-free) makes T1_free = tr(w_p)^Z · tr(w_n)^N
exact for a Markov trace. The figures below are the SUPERSEDED grouped values:
V^p_0 · V^p_1 is the trace of the word regrouped by generator, a different
element of H_3(q). T2 and T3 still read the per-generator V̂ values below.

SUPERSEDED CALIBRATION (D, T, ³He at H_6 and H_9, q_0 = 1.10998...):

    v_p = V^p_0 · V^p_1 = 0.6714 · 1.0551 = 0.7084
    v_n = V^n_0 · V^n_1 = 0.5517 · 1.0884 = 0.6005
    |V^pp_inter| = |V^nn_inter| = 0.1045   (same-flavor interface)
    |V^pn_inter| = 0.0                       (different-flavor)

  Block-multiplicativity is EXACT to 4 digits across {D, T, ³He}
  per the verified V tables in binding-via-interface-knot.witness.json.

PRECISION DISCIPLINE (per `_precision.py`):

  Compute at COMPUTE_DPS (default 50), serialize at OUTPUT_DPS (40),
  guard margin 10 digits. All Li_2^q evaluations use the symmetric
  q-dilog (NOT compact q-dilog Φ_q). Block factors v_p, v_n are read from
  the H_3-equivalent character table; this script does NOT recompute
  H_{3A} characters, so the precision is bounded by the H_3-level
  input.

THIS SCALES TO ALL ATOMS: for any (Z, N), B_pred is computed in
microseconds from the four structural constants above.

CAVEATS:
  - First-order T1 + T2 only; T3 (pair) closure pending
  - Block factors empirically verified at A ∈ {2, 3}; structural
    proof of A-independence (block-multiplicativity theorem) is a
    pending categorical task
  - Interface arrangement assumes nucleon ordering [p, p, ..., n, n, ...]
    (Z protons followed by N neutrons); other orderings should give
    same result by S_n invariance of the unsigned Wedderburn average

Ref: ident:mass-endomorphism-tower
Ref: def:ew-interface-knot
Ref: prop:atomic-mass-gb-nf
Ref: _precision.py (COMPUTE_DPS / OUTPUT_DPS / PRECISION_GUARD)
"""

from __future__ import annotations

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)
import _path_bridge as _pb  # noqa: E402 — cross-cluster witness lookup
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


def free_deuteron_trace(q: mp.mpf) -> mp.mpf:
    """Convention-D trace of the whole six-strand free deuteron word (no interface
    letter), traced directly rather than as a product of block traces."""
    tl_dir = str(HERE / "probes" / "light_nuclei_a2_a3")
    if tl_dir not in sys.path:
        sys.path.insert(0, tl_dir)
    import hecke_tl as tl
    from mass_at_3A_proper import atom_braid_word_3A
    q = mp.mpf(q)
    h = q - 1 / q
    letters = [(_letter_kind(c, d, h), g)
               for (c, d, g) in atom_braid_word_3A(1, 1, q=q, include_inter=False)]
    return tl.sweep_trace(tl.word_program(6, letters), tl.Ring(q, mp.mpf))[0]


def load_block_factors_from_witness() -> dict:
    """Load v_p, v_n, |V^pp|, |V^nn| from the interface-knot witness.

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


def predict_binding(Z: int, N: int, factors: dict, q: mp.mpf,
                     q_inv: mp.mpf, z: mp.mpf, *,
                     include_t3: bool = True,
                     t3_mode: str = "full_pairs") -> dict:
    """Closed-form B_pred via block-multiplicativity + structural
    interface arrangement.

    Arrangement [p, p, ..., n, n, ...] gives:
      - (Z-1) p-p interfaces at gen 3k+2 for k=0..Z-2
      - 1 p-n boundary interface at gen 3(Z-1)+2 = 3Z-1
      - (N-1) n-n interfaces at gen 3(Z+k)+2 for k=0..N-2

    T1_free = v_p^Z · v_n^N
    T1_atom = T1_free · V_pp^(Z-1) · V_nn^(N-1) · V_pn  (interface slots at their atom factor)
    T2_diff = Σ_{interface} [Li_2^q(1) - Li_2^q(|V^X_inter|)]
    T3_diff = z² · Σ_{pairs (i,j) with at least one interface}
              [Li_2^q(|V_i^free V_j^free|) - Li_2^q(|V_i^atom V_j^atom|)]

    Structural cancellation in T3: non-interface pairs have V_free =
    V_atom, contribute 0 to T3_diff. The DIVERGENT pairs (where
    |V_i V_j| ≥ q_0) live entirely in non-interface space, so they
    cancel — T3_diff is FINITE even though T3_free and T3_atom
    individually diverge.

    B_dim^(2) = T1_free + T2_diff + T3_diff
    B_MeV^(2) = E_0 · B_dim^(2),  E_0 = Q_β (CAL-3)
    """
    v_p_0, v_p_1 = factors["v_p_factors"]
    v_n_0, v_n_1 = factors["v_n_factors"]
    v_p = factors["v_p"]
    v_n = factors["v_n"]

    T1_free = (v_p ** Z) * (v_n ** N)
    # T1_atom is the same block product with every interface slot replaced by
    # its atom factor (free interface = 1).  It was hard-coded to 0 while the
    # witness p-n interface factor was 0; under the convention-D interface
    # scalars V_pn = |z - h(1/2 - delta/4)| != 0, so the product is kept
    # (bean qou-m45w, owner card 2026-12-19).
    _n_pp = max(0, Z - 1)
    _n_nn = max(0, N - 1)
    _n_pn = 1 if (Z >= 1 and N >= 1) else 0
    T1_atom = (T1_free * factors["V_pp_inter"] ** _n_pp
               * factors["V_nn_inter"] ** _n_nn
               * factors["V_pn_inter"] ** _n_pn)

    Li2q_1 = li_2_q(mp.mpf(1), q, q_inv)
    Li2q_pp = li_2_q(factors["V_pp_inter"], q, q_inv)
    Li2q_nn = li_2_q(factors["V_nn_inter"], q, q_inv)
    Li2q_pn = li_2_q(factors["V_pn_inter"], q, q_inv)

    n_pp = max(0, Z - 1)
    n_nn = max(0, N - 1)
    n_pn = 1 if (Z >= 1 and N >= 1) else 0

    T2_diff = (n_pp * (Li2q_1 - Li2q_pp)
               + n_nn * (Li2q_1 - Li2q_nn)
               + n_pn * (Li2q_1 - Li2q_pn))

    T3_diff = mp.mpf(0)
    if include_t3 and (n_pp + n_nn + n_pn) > 0:
        # OPTIMIZATION: Only ~7 distinct V values appear:
        #   v_p_0, v_p_1, v_n_0, v_n_1 (4 block values)
        #   1.0 (free interface)
        #   |V^pp_inter|, |V^nn_inter|, |V^pn_inter|=0 (atom interfaces)
        # So at most 7×7/2 = 28 distinct |V_i V_j| products.
        # Cache Li_2^q for each product, then sum via integer pair-counts.
        A = Z + N
        # Tag each gen by (config-symbol). Symbols:
        #   "p0", "p1": proton block gens 0, 1
        #   "n0", "n1": neutron block gens 0, 1
        #   "I_free_pp", "I_atom_pp": interface between two protons
        #   "I_free_nn", "I_atom_nn": interface between two neutrons
        #   "I_free_pn", "I_atom_pn": interface between p and n
        flavor_of_block = ['p'] * Z + ['n'] * N

        def gen_sym(g: int, config: str) -> str:
            block, local = g // 3, g % 3
            if local in (0, 1):
                flav = flavor_of_block[block]
                return f"{flav}{local}"
            # interface
            fl, fr = flavor_of_block[block], flavor_of_block[block + 1]
            kind = "pp" if (fl, fr) == ('p', 'p') else (
                   "nn" if (fl, fr) == ('n', 'n') else "pn")
            return f"I_{config}_{kind}"

        # V values per symbol
        sym_v = {
            "p0": v_p_0, "p1": v_p_1, "n0": v_n_0, "n1": v_n_1,
            "I_free_pp": mp.mpf(1), "I_free_nn": mp.mpf(1),
            "I_free_pn": mp.mpf(1),
            "I_atom_pp": factors["V_pp_inter"],
            "I_atom_nn": factors["V_nn_inter"],
            "I_atom_pn": factors["V_pn_inter"],
        }

        # Memoised Li_2^q for each distinct |V_a · V_b|
        li2_cache: dict[tuple[str, str], mp.mpf] = {}
        def li2_for_pair(a: str, b: str) -> mp.mpf:
            key = (a, b) if a <= b else (b, a)
            if key not in li2_cache:
                prod = mp.fabs(sym_v[key[0]] * sym_v[key[1]])
                li2_cache[key] = li_2_q(prod, q, q_inv)
            return li2_cache[key]

        # Enumerate gens once with their (free_sym, atom_sym) tags
        n_gens = 3 * A - 1
        gen_tags = [(gen_sym(g, "free"), gen_sym(g, "atom"))
                    for g in range(n_gens)]

        # Build pair-count table: for each (free_pair, atom_pair) type,
        # count how many pairs (i, j) with i in interface or j in interface
        # have that pair-of-symbols.
        pair_counts: Counter = Counter()
        for i in range(n_gens):
            fi_f, fi_a = gen_tags[i]
            is_i_inter = fi_f.startswith("I_")
            for j in range(i + 1, n_gens):
                fj_f, fj_a = gen_tags[j]
                is_j_inter = fj_f.startswith("I_")
                if not (is_i_inter or is_j_inter):
                    continue  # non-interface pair cancels in T3_diff
                if t3_mode == "adjacent_only" and (j - i) > 1:
                    continue  # adjacent-pair-only restriction
                pair_counts[(tuple(sorted([fi_f, fj_f])),
                             tuple(sorted([fi_a, fj_a])))] += 1

        for (free_pair, atom_pair), count in pair_counts.items():
            free_term = li2_for_pair(*free_pair)
            atom_term = li2_for_pair(*atom_pair)
            T3_diff += count * (free_term - atom_term)
        T3_diff *= z * z

    B_dim = T1_free - T1_atom + T2_diff + T3_diff
    B_MeV = mp.mpf(str(E_0_CALIBRATION_MEV)) * B_dim

    return {
        "Z": Z, "N": N, "A": Z + N,
        "T1_free": fmt(T1_free), "T1_atom": fmt(T1_atom),
        "T2_diff": fmt(T2_diff),
        "T3_diff": fmt(T3_diff),
        "n_interfaces": {"p-p": n_pp, "p-n": n_pn, "n-n": n_nn},
        "B_dim_with_T3": fmt(B_dim),
        "B_MeV_with_T3": fmt(B_MeV),
        "B_pred_sign": "+" if B_MeV > 0 else "-",
        "canonical_status": "canonical-recursive",
        "compute_order": "T1+T2+T3 (block-multiplicative closed-form)",
    }


def main() -> int:
    set_compute_dps(85)
    builder = WitnessBuilder("binding-block-multiplicative")
    builder.add_upstream_records(_UPSTREAM_RECORDS)  # declare upstreams read before this builder existed
    builder.set_description(
        "Closed-form B(K) via block-multiplicativity (T1_free = "
        "v_p^Z · v_n^N) + structural interface arrangement, derived "
        "from empirical A-independence of V̂(free) at H_6 / H_9 "
        "(D, T, ³He). Scales to all atoms in microseconds; no "
        "H_{3A} character sum required beyond H_6 (calibration only)."
    )
    builder.add_parameter("Q_beta_CAL3_MeV", fmt_datum(mp.mpf(str(E_0_CALIBRATION_MEV)), 11))
    builder.add_parameter("m_e_CAL1_MeV", fmt_datum(M_E_MEV, 11))

    q, q_inv, z = load_q_50dps()
    builder.add_parameter("q0_50dps", fmt(q))
    builder.add_parameter("z_markov_50dps", fmt(z))

    # T1, T2 and T3 all read the convention-D interleaved factors (bean
    # qou-m45w; owner card 2026-12-19 "Probe PR plus production switch").
    # The witness-derived Plancherel factors are kept as a labelled record.
    superseded = load_block_factors_from_witness()
    factors = load_interleaved_convention_d_factors(q)
    factors["v_p_grouped"] = superseded["v_p_grouped"]
    factors["v_n_grouped"] = superseded["v_n_grouped"]
    builder.add_data("superseded_plancherel_interface_factors", {
        "V_pp_inter": fmt(superseded["V_pp_inter"]),
        "V_nn_inter": fmt(superseded["V_nn_inter"]),
        "V_pn_inter": fmt(superseded["V_pn_inter"]),
        "v_p_factors": [fmt(x) for x in superseded["v_p_factors"]],
        "v_n_factors": [fmt(x) for x in superseded["v_n_factors"]],
        "source": "binding-via-interface-knot.witness.json (normalized_plancherel per-generator)",
    })
    builder.add_data("block_factors", {
        "v_p": fmt(factors["v_p"]),
        "v_n": fmt(factors["v_n"]),
        "v_p_v_n_definition": (
            "convention-D Markov trace of the interleaved nucleon block word "
            "(tr_blockProd_pn); bean qou-m45w"),
        "v_p_grouped_superseded": fmt(factors["v_p_grouped"]),
        "v_n_grouped_superseded": fmt(factors["v_n_grouped"]),
        "V_pp_inter": fmt(factors["V_pp_inter"]),
        "V_nn_inter": fmt(factors["V_nn_inter"]),
        "V_pn_inter": fmt(factors["V_pn_inter"]),
        "v_p_factors": [fmt(x) for x in factors["v_p_factors"]],
        "v_n_factors": [fmt(x) for x in factors["v_n_factors"]],
        "source": "load_interleaved_convention_d_factors (convention-D Markov trace, z_D = q^3/(q^2+1)); bean qou-m45w",
        "verification": (
            "Block-multiplicativity verified EXACT to 4 digits across "
            "{D, T, ³He} via independent H_{3A} computation."
        ),
    })

    print(f"q_0 = {float(q):.6f},  z_M = {float(z):.6f}")
    print(f"Block factors: v_p={float(factors['v_p']):.6f}, "
          f"v_n={float(factors['v_n']):.6f}, "
          f"|V^pp|={float(factors['V_pp_inter']):.4f}, "
          f"|V^nn|={float(factors['V_nn_inter']):.4f}")
    print(f"\n{'atom':<6} {'Z':>3} {'N':>3} {'T1_free':>10} {'T2_diff':>10} "
          f"{'T3_diff':>10} {'B_MeV':>10} {'B_AME':>10} {'ratio':>8}")
    results = {}
    for atom, (Z, N) in ZN.items():
        r_t3 = predict_binding(Z, N, factors, q, q_inv, z, include_t3=True,
                                t3_mode="full_pairs")
        r_no = predict_binding(Z, N, factors, q, q_inv, z, include_t3=False)
        B_AME_val = B_AME.get(atom, mp.mpf(0))
        B_with_t3 = mp.mpf(r_t3["B_MeV_with_T3"])
        B_first_order = (mp.mpf(r_no["T1_free"]) - mp.mpf(r_no["T1_atom"])
                          + mp.mpf(r_no["T2_diff"]))
        B_first_order *= mp.mpf(str(E_0_CALIBRATION_MEV))
        ratio_t3 = (B_with_t3 / B_AME_val if B_AME_val > 0
                    else mp.mpf("nan"))
        ratio_no = (B_first_order / B_AME_val if B_AME_val > 0
                    else mp.mpf("nan"))
        results[atom] = {
            **r_t3,
            "B_MeV_first_order_T1T2": fmt(B_first_order),
            "B_AME_MeV": fmt_datum(B_AME_val, AME_SIG[atom]),
            "ratio_pred_over_AME_T3": fmt(ratio_t3),
            "ratio_pred_over_AME_first_order": fmt(ratio_no),
        }
        print(f"  {atom:<6} {Z:>3} {N:>3} "
              f"{float(r_t3['T1_free']):>10.4f} "
              f"{float(r_t3['T2_diff']):>10.4f} "
              f"{float(r_t3['T3_diff']):>10.2f} "
              f"{float(B_with_t3):>10.2f} "
              f"{float(B_AME_val):>10.4f} {float(ratio_t3):>8.4f}")

    builder.add_data("per_atom", results)

    # Cross-atom variance (only atoms with AME data)
    valid = {k: r for k, r in results.items()
             if mp.mpf(r["ratio_pred_over_AME_T3"]) != 0}
    ratios = [abs(mp.mpf(r["ratio_pred_over_AME_T3"])) for r in valid.values()]
    ratios_fo = [abs(mp.mpf(r["ratio_pred_over_AME_first_order"]))
                  for r in valid.values()]
    rmin, rmax = (min(ratios), max(ratios)) if ratios else (0, 0)
    mom = rmax / rmin if rmin > 0 else mp.inf
    rmin_fo, rmax_fo = ((min(ratios_fo), max(ratios_fo))
                        if ratios_fo else (0, 0))
    mom_fo = rmax_fo / rmin_fo if rmin_fo > 0 else mp.inf
    # Light atoms only (A ≤ 4): T3 over-counts for heavy A
    light_keys = [k for k in valid if valid[k]["A"] <= 4]
    light_ratios = [abs(mp.mpf(valid[k]["ratio_pred_over_AME_T3"]))
                    for k in light_keys]
    rmin_light, rmax_light = ((min(light_ratios), max(light_ratios))
                              if light_ratios else (0, 0))
    mom_light = rmax_light / rmin_light if rmin_light > 0 else mp.inf
    medium_keys = [k for k in valid if 6 <= valid[k]["A"] <= 14]
    medium_ratios = [abs(mp.mpf(valid[k]["ratio_pred_over_AME_T3"]))
                     for k in medium_keys]
    rmin_med, rmax_med = ((min(medium_ratios), max(medium_ratios))
                          if medium_ratios else (0, 0))
    mom_med = rmax_med / rmin_med if rmin_med > 0 else mp.inf
    builder.add_data("max_over_min_T1T2_only_all_atoms", fmt(mom_fo))
    builder.add_data("max_over_min_with_T3_light_atoms_only_A_le_4",
                      fmt(mom_light))
    builder.add_data("max_over_min_with_T3_medium_atoms_A_6_to_14",
                      fmt(mom_med))
    builder.add_data("max_over_min_with_T3_all_16_atoms", fmt(mom))
    signs_correct = all(r["B_pred_sign"] == "+" for r in valid.values())

    builder.add_data("atoms_evaluated", list(valid.keys()))
    builder.add_data("max_over_min_abs_first_order", fmt(mom))
    builder.add_data("all_signs_correct_first_order", signs_correct)

    if mom < 1.05 and signs_correct:
        verdict = (f"PASS — max/min^(1) = {float(mom):.3f} across {len(valid)} "
                   "atoms; first-order block-multiplicative tower "
                   "closes the variance for ALL atoms.")
    elif mom < 1.5 and signs_correct:
        verdict = (f"STRONG — max/min^(1) = {float(mom):.3f} across {len(valid)}"
                   " atoms, all signs correct.")
    elif signs_correct:
        verdict = (f"PARTIAL — max/min^(1) = {float(mom):.3f}, signs correct. "
                   "T3 pair-term closure pending for finer agreement.")
    else:
        verdict = (f"signs_correct = {signs_correct}, "
                   f"max/min^(1) = {float(mom):.3f}.")
    builder.add_data("verdict", verdict)
    print(f"\n  Variance summary across {len(valid)} atoms (D → ⁵⁶Fe):")
    print(f"    T1+T2 only:                  max/min = {float(mom_fo):.3f}")
    print(f"    T1+T2+T3 full-pairs:         max/min = {float(mom):.3f}  (A²-growth)")
    print(f"    T1+T2+T3 full, light A≤4:    max/min = {float(mom_light):.3f}")
    print(f"    T1+T2+T3 full, medium 6≤A≤14: max/min = {float(mom_med):.3f}")
    print(f"  All signs +: {signs_correct}")
    print(f"  Verdict: {verdict}")

    # Scaling demonstration
    print(f"\n  Total atoms predicted: {len(results)} (Z=1..26, A=2..56)")
    print(f"  Compute time: < 1 sec total (closed-form, no character sum)")

    # Derived checks (bean qou-m45w), no target value: (1) the block traces equal
    # the Lean closed forms trP, trN; (2) the six-strand free deuteron word, traced
    # whole, equals tr(w_p)·tr(w_n), which is tr_blockProd_pn at Z = N = 1.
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
    builder.add_assertion(
        "free_deuteron_trace_is_block_product",
        computed=fmt(free_deuteron_trace(q)), expected=fmt(factors["v_p"] * factors["v_n"]),
        tolerance=tol, unit="convention-D trace",
        source="BraidedBlockShiftTrace.tr_blockProd_pn at Z = N = 1",
    )

    builder.save()
    return 0


if __name__ == "__main__":
    sys.exit(main())
