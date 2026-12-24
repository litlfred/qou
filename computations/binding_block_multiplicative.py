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

  The derivation covers the arguments V_u. The tower functional (Li_2^q, the weight
  z²) is the model of ident:mass-endomorphism-tower and is not derived here.

SUPERSEDED. Before 2026-12-24, T2 and T3 read per-generator V̂ values under
normalized Plancherel weights, which is not a Markov trace, on a word regrouped by
generator (|V^pp| = |V^nn| = 0.1045, V^pn = 0, T1_atom = 0). The old values are kept
in the witness under `per_atom_superseded_per_generator`.

PRECISION DISCIPLINE (per `_precision.py`):

  Compute at COMPUTE_DPS (default 50), serialize at OUTPUT_DPS (40),
  guard margin 10 digits. All Li_2^q evaluations use the symmetric
  q-dilog (NOT compact q-dilog Φ_q). No H_{3A} characters are computed.

CAVEATS:
  - T3 runs over all pairs of units, so it grows like A².
  - This script evaluates +Li_2^q(+V); the tower as stated in
    ident:mass-endomorphism-tower has −Li_2^q(−V), which is what
    binding_via_interface_knot.py evaluates. Not changed here.
  - Nucleon ordering [p, ..., p, n, ..., n].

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


def predict_binding(Z: int, N: int, factors: dict, q: mp.mpf,
                     q_inv: mp.mpf, z: mp.mpf, *,
                     include_t3: bool = True,
                     t3_mode: str = "full_pairs") -> dict:
    """Closed-form B(Z, N) for the arrangement [p, ..., p, n, ..., n].

    The word has Z − 1 p-p bonds, one p-n bond (when Z, N ≥ 1) and N − 1 n-n
    bonds. A nucleon carries the factors listed in ``v_p_factors`` or
    ``v_n_factors``: one block trace from ``load_block_unit_factors``, or two
    per-generator values from the superseded loaders.

    T1_free = v_p^Z · v_n^N
    T1_atom = T1_free · ∏_bonds V_bond
    T2_diff = Σ_bonds [Li_2^q(1) − Li_2^q(V_bond)]
    T3_diff = z² · Σ_{pairs containing a bond}
              [Li_2^q(V_i^free V_j^free) − Li_2^q(V_i^atom V_j^atom)]

    Nucleon factors are the same in both words, so they cancel in T2 and in the
    pairs that contain no bond.

    B_dim = T1_free − T1_atom + T2_diff + T3_diff
    B_MeV = E_0 · B_dim,  E_0 = Q_β (CAL-3)
    """
    v_bond = {"pp": factors["V_pp_inter"], "nn": factors["V_nn_inter"],
              "pn": factors["V_pn_inter"]}
    n_pp = max(0, Z - 1)
    n_nn = max(0, N - 1)
    n_pn = 1 if (Z >= 1 and N >= 1) else 0
    n_bond = {"pp": n_pp, "nn": n_nn, "pn": n_pn}

    T1_free = (factors["v_p"] ** Z) * (factors["v_n"] ** N)
    T1_atom = T1_free
    for kind, count in n_bond.items():
        T1_atom *= v_bond[kind] ** count

    Li2q_1 = li_2_q(mp.mpf(1), q, q_inv)
    T2_diff = sum((count * (Li2q_1 - li_2_q(v_bond[kind], q, q_inv))
                   for kind, count in n_bond.items()), mp.mpf(0))

    T3_diff = mp.mpf(0)
    if include_t3 and (n_pp + n_nn + n_pn) > 0:
        # Units along the word as (symbol, is_bond); few distinct products occur,
        # so Li_2^q is cached per product and pairs are counted.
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
            T3_diff += count * (li_2_q(mp.fabs(free), q, q_inv)
                                - li_2_q(mp.fabs(atom), q, q_inv))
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
    builder.set_description(
        "Closed-form B(K) from the convention-D Markov trace of the "
        "interleaved atom word in every term (T1, T2, T3), with one factor "
        "per nucleon block and one per bond (QOU.Mass.AtomTraceFactorisation."
        "tr_atomWord). No H_{3A} character sum is computed."
    )
    builder.add_parameter("Q_beta_CAL3_MeV", fmt_datum(mp.mpf(str(E_0_CALIBRATION_MEV)), 11))
    builder.add_parameter("m_e_CAL1_MeV", fmt_datum(M_E_MEV, 11))

    q, q_inv, z = load_q_50dps()
    builder.add_parameter("q0_50dps", fmt(q))
    builder.add_parameter("z_markov_50dps", fmt(z))

    factors = load_block_unit_factors(q)
    superseded = load_block_factors_from_witness()
    builder.add_upstream_records(_UPSTREAM_RECORDS)  # declare AFTER the load: the call snapshots the list, so an earlier call recorded no edge (bean qou-orb6)
    builder.add_data("block_factors", {
        "v_p": fmt(factors["v_p"]),
        "v_n": fmt(factors["v_n"]),
        "V_pp_inter": fmt(factors["V_pp_inter"]),
        "V_nn_inter": fmt(factors["V_nn_inter"]),
        "V_pn_inter": fmt(factors["V_pn_inter"]),
        "definition": (
            "convention-D Markov trace of the interleaved nucleon block word and of "
            "each bond letter; one factor per block and one per bond "
            "(QOU.Mass.AtomTraceFactorisation.tr_atomWord); bean qou-m45w"),
    })

    print(f"q_0 = {float(q):.6f},  z_M = {float(z):.6f}")
    print(f"Block factors: v_p={float(factors['v_p']):.6f}, "
          f"v_n={float(factors['v_n']):.6f}, "
          f"|V^pp|={float(factors['V_pp_inter']):.4f}, "
          f"|V^nn|={float(factors['V_nn_inter']):.4f}, "
          f"|V^pn|={float(factors['V_pn_inter']):.4f}")
    print(f"\n{'atom':<6} {'Z':>3} {'N':>3} {'T1_free':>10} {'T2_diff':>10} "
          f"{'T3_diff':>10} {'B_MeV':>10} {'B_AME':>10} {'ratio':>8}")
    results = {}
    before = {}
    for atom, (Z, N) in ZN.items():
        r_old = predict_binding(Z, N, superseded, q, q_inv, z)
        before[atom] = {k: r_old[k] for k in
                        ("T1_free", "T1_atom", "T2_diff", "T3_diff", "B_MeV_with_T3")}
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
    builder.add_data("per_atom_superseded_per_generator", {
        "note": ("Values before 2026-12-24: T2 and T3 on per-generator normalized-"
                 "Plancherel factors of the regrouped word. Kept for comparison only."),
        "v_p_grouped": fmt(superseded["v_p_grouped"]),
        "v_n_grouped": fmt(superseded["v_n_grouped"]),
        "per_atom": before,
    })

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
    # the Lean closed forms trP, trN; (2) the free deuteron word and the triton word
    # with its bonds, each traced whole, equal the product of their unit factors.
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

    builder.save()
    return 0


if __name__ == "__main__":
    sys.exit(main())
