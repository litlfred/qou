#!/usr/bin/env python3
"""Every live consumer must handle every ctype the classifier can emit.

Why this exists
---------------
`canonical_braid_crossings.classify_crossing` gained a fourth label,
`averaged_weighted`, for the colour-weighted p-n interface. Four live
consumers carried their own `{sigma, sigma_inv, averaged}` tables and had no
idea, so `canonical_tr_m_via_rust.canonical_word_for` raised `KeyError` for
**every** `Z >= 1, N >= 1` nuclide -- deuteron, He-4, all of them -- while
the proton and neutron paths kept working, because a single-species word
carries no p-n interface. That asymmetry is why it reached `main`: the
proton path is the one most probes exercise (bean `qou-8zjd`).

It was the sixth instance of one pattern in this arc: *a private copy cannot
learn what the canonical one learns*. Three inline `d`-maps, two
`WITNESS_REF` regexes, two structural detectors -- each found by hand, after
the fact. Hand-finding does not scale to a seventh, so this test asks the
question mechanically:

  Part A -- for each known consumer, does it accept all of `CTYPES`?
  Part B -- does any file carry a *private* ctype vocabulary at all?

Part B is the one that generalises. Part A only knows the consumers it was
told about, which is the very failure mode being tested for.

Run: `python3 computations/test_ctype_consumer_coverage.py`
"""
from __future__ import annotations

import ast
import re
from collections import Counter
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / "markov"))

from canonical_braid_crossings import CTYPES, d_for_ctype, sign_for_ctype  # noqa: E402

CANONICAL_MODULE = "canonical_braid_crossings"

# ── Part B baseline ────────────────────────────────────────────────────────
# Files that mention the ctype vocabulary without importing it. Each entry
# needs a reason. Per AGENTS.md the ratchet drains and never grows: do NOT
# add a file here to make this test pass -- import from the canonical module
# instead. An entry is removable the moment its file is repointed.
# Triaged 2026-08-14. Each of these NAMES the vocabulary in prose or counts
# label occurrences; none maps a label to a `d`, a sign, or a matrix, so none
# can substitute a wrong value the way the four repaired consumers did. The
# three that DID map values -- atom_level_wedderburn_tower (private `d_for`
# dict), audits/term5_aK_audit (private classifier), and
# theta_mn_linearchain_vs_allpairs (a regex whose closing quote made
# 'averaged' fail to match 'averaged_weighted', dropping the one interface
# crossing it exists to count) -- were repaired rather than baselined.
PRIVATE_VOCAB_BASELINE: dict[str, str] = {
    "audits/braid_encoding_audit.py": "prose table; counts '½' glyphs, not labels",
    "bk_crossing_coordination.py": "comment only",
    "delta_lambda_exponent_from_crossings.py": "prose derivation of the exponent slope",
    "free-neutron-decay.py": "prose table of quark-channel Hecke elements",
    "probes/charge_symmetry_bond_probe.py": "docstring naming the interface crossing",
    "probes/interface_factor_categorical_derivation_probe.py":
        "audits the module's own interface_factor('averaged') against z-h/2; "
        "the literal is the thing under test",
    "probes/qbeta_half_fill_probe.py": "prose; counts n_avg from a supplied tally",
    "qbeta/qlommel_b_ladder_slope_derivation.py": "emits a 'non_averaged' output key",
    # Triaged 2026-12-07 (bean qou-odkf). Of the 18 files this part flagged,
    # eleven were repaired rather than listed: five re-listed the nucleon word
    # and now derive it from `atom_canonical_crossings`; four kept a private
    # `d` table or classifier and now use `d_for_ctype` / `classify_crossing`
    # (one, tower_vhat_chain_length_pole_margin_probe, silently named any
    # unmatched letter the colour-weighted interface); one counted into a
    # three-key dict and now keys on CTYPES; one pins its labels to CTYPES.
    # The seven below name the labels without mapping one to a value.
    "audits/braid_vs_hecke_word_audit.py":
        "docstring table of the four d values; no label is mapped in code",
    "derived_chi_catalogue_matrix_m.py":
        "prose (ISOSPIN_DEGENERACY_NOTE) and a `sigma_inv_cache` variable; "
        "reads only the sign of c",
    "probes/body_number_expansion_classical_floor_probe.py":
        "recorded z+d series keyed by display strings, copied from "
        "bond_factors_are_z_plus_d_probe; no dispatch on a label",
    "probes/bond_pn_kind_order_four_discriminator_probe.py":
        "passes the literal labels to c2_diagonal_insertion_expansion_probe."
        "letter_d_series, which handles all four ctypes; maps none itself",
    "probes/bonded_pair_linking_inconsistency_probe.py": "a print string",
    "probes/qc_is_the_convexity_boundary_probe.py":
        "witness key names and a caveat naming the strict_averaged scheme",
    "probes/trm_proton_five_values_census.py":
        "docstring and a witness source string quoting the canonical counts",
}

failures: list[str] = []
notes: list[str] = []


# ── Part A: registered consumers accept every ctype ────────────────────────
def _check(name, fn):
    """Call `fn(ctype)` for every ctype; record which ones it rejects."""
    bad = []
    for ct in CTYPES:
        try:
            fn(ct)
        except Exception as exc:  # noqa: BLE001 -- any rejection is a failure
            bad.append(f"{ct} ({type(exc).__name__})")
    if bad:
        failures.append(f"{name} rejects: {', '.join(bad)}")
    else:
        notes.append(f"  ok   {name}")


def part_a() -> None:
    print(f"Part A -- consumers vs CTYPES = {CTYPES}")

    _check("canonical_braid_crossings.d_for_ctype", lambda ct: d_for_ctype(ct, 0.2))
    _check("canonical_braid_crossings.sign_for_ctype", sign_for_ctype)

    import canonical_tr_m_via_rust as ctr
    _check("canonical_tr_m_via_rust.CTYPE_TO_SIGN", lambda ct: ctr.CTYPE_TO_SIGN[ct])

    import importlib
    wlr = importlib.import_module("markov.markov_trace_via_wenzl_lr")
    _check("markov_trace_via_wenzl_lr.CTYPE_TO_SIGN", lambda ct: wlr.CTYPE_TO_SIGN[ct])

    from markov import markov_peel
    _check("markov_peel.crossing_element", lambda ct: markov_peel.crossing_element(0, ct))

    import sympy as sp
    import tau_M_proton_closed_form_phase5l1 as t5
    _check("tau_M_proton_closed_form_phase5l1._cross_to_cd",
           lambda ct: t5._cross_to_cd(ct, sp.Symbol("q")))

    import chi_sym_alt_closed_form as csa
    _check("chi_sym_alt_closed_form.count_factor_types_from_crossings",
           lambda ct: csa.count_factor_types_from_crossings([(0, ct)]))

    import atom_level_wedderburn_tower as alwt  # noqa: F401 -- import-time check
    notes.append("  ok   atom_level_wedderburn_tower imports (private d_for removed)")

    # The schema enum must be able to REPRESENT every ctype. It carried only
    # the first three, so `averaged_weighted` was unrepresentable in the
    # isotope record — a type-level gap, not a call-site bug. Checked rather
    # than promised in a docstring, since "keep the two in step" is exactly
    # the kind of instruction that decays (qou-8zjd).
    from isotope_record_schema import CrossingType
    _enum = {c.value for c in CrossingType}
    if _enum != set(CTYPES):
        failures.append(
            f"isotope_record_schema.CrossingType is out of step with CTYPES: "
            f"missing {sorted(set(CTYPES) - _enum)}, "
            f"extra {sorted(_enum - set(CTYPES))}"
        )
    else:
        notes.append("  ok   isotope_record_schema.CrossingType covers CTYPES")

    # The marshallers are exercised through real words rather than raw
    # labels, since they take (c, d, gen) triples.
    from canonical_braid_marshalling import (
        marshal_to_chi_lambda_braid, marshal_to_symbolic_braid,
    )
    from hecke_core import h as h_val
    from mass_at_3A_proper import atom_braid_word_3A
    for Z, N, label in [(1, 0, "p"), (0, 1, "n"), (1, 1, "D"), (2, 2, "4He")]:
        word = atom_braid_word_3A(Z, N, include_inter=True)
        for fname, fn in [("marshal_to_symbolic_braid", marshal_to_symbolic_braid),
                          ("marshal_to_chi_lambda_braid", marshal_to_chi_lambda_braid)]:
            try:
                fn(word, h_val)
                notes.append(f"  ok   {fname}({label})")
            except Exception as exc:  # noqa: BLE001
                failures.append(f"{fname}({label}): {type(exc).__name__}: {exc}")


# ── Part A2: the classifier and the marshaller must not disagree ───────────
def part_a2() -> None:
    """A second classifier is only safe if it agrees with the first.

    This is the check that pins the silent half of the defect: the private
    classifier did not crash, it returned a *different label*, and the label
    resolved to a `d` that was wrong by 6.88e-4.
    """
    print("\nPart A2 -- marshalled classification == canonical classification")
    from canonical_braid_crossings import classify_crossing
    from canonical_braid_marshalling import marshal_to_symbolic_braid
    from hecke_core import h as h_val
    from mass_at_3A_proper import atom_braid_word_3A

    for Z, N, label in [(1, 0, "p"), (0, 1, "n"), (1, 1, "D"),
                        (1, 2, "T"), (2, 1, "3He"), (2, 2, "4He")]:
        word = atom_braid_word_3A(Z, N, include_inter=True)
        canon = [classify_crossing(float(c), float(d), h_val) for (c, d, _g) in word]
        marsh = [t for (_g, t) in marshal_to_symbolic_braid(word, h_val)]
        dis = [(i, a, b) for i, (a, b) in enumerate(zip(canon, marsh)) if a != b]
        if dis:
            i, a, b = dis[0]
            failures.append(
                f"{label}: {len(dis)}/{len(word)} classification disagreements; "
                f"first at crossing {i}: canonical {a!r} vs marshalled {b!r}"
            )
        else:
            notes.append(f"  ok   {label}: {len(word)} crossings agree")


# ── Part B: no new private vocabularies ────────────────────────────────────
def part_b() -> None:
    """Flag any file that names the ctype vocabulary without importing it.

    Heuristic, deliberately: it looks for a file that mentions BOTH
    `sigma_inv` and `averaged` (i.e. is doing something vocabulary-shaped)
    while not importing `canonical_braid_crossings`. High recall, and the
    baseline above carries the triaged exceptions.
    """
    print("\nPart B -- private ctype vocabularies")
    found: list[str] = []
    for path in sorted(HERE.rglob("*.py")):
        rel = path.relative_to(HERE).as_posix()
        if "_deprecated/" in rel or rel == "canonical_braid_crossings.py":
            continue
        if rel == Path(__file__).name:
            continue
        try:
            src = path.read_text(encoding="utf-8", errors="replace")
        except OSError:
            continue
        if "sigma_inv" not in src or "averaged" not in src:
            continue
        if re.search(rf"\b{CANONICAL_MODULE}\b", src):
            continue
        found.append(rel)

    new = [f for f in found if f not in PRIVATE_VOCAB_BASELINE]
    stale = [f for f in PRIVATE_VOCAB_BASELINE if f not in found]

    for f in new:
        failures.append(
            f"NEW private ctype vocabulary in {f} -- import from "
            f"{CANONICAL_MODULE} instead of re-listing the labels"
        )
    for f in stale:
        notes.append(f"  note baseline entry no longer needed, drop it: {f}")
    if not new:
        notes.append(f"  ok   no new private vocabularies ({len(found)} baselined)")


# ── Part C: the blind spot Part B leaves open ──────────────────────────────
# Part B exits early on `if re.search(CANONICAL_MODULE, src): continue` --
# importing the canonical module buys a file a total exemption. That is
# backwards. A file that has never heard of the module is mostly harmless:
# nothing feeds it canonical crossings. The dangerous file is the one that
# calls `atom_canonical_crossings(...)` and THEN maps the labels with a table
# of its own, because it receives the new ctype and answers for it privately.
#
# Every defect the qou-uzk0 sweep found was in that exempted population --
# 14 files, all importing the module, all keeping a private table:
# four silent (spectral_coordinates_all_atoms substituted the IDENTITY for the
# interface, 199% on the affected generator; per_irrep_pole_atom miscounted;
# build_atomic_braid_recipe_d_chain asserted a false DERIVED breakdown;
# hoefsmit_symbolic's self-test reapplied the previous crossing) and ten
# raising, one of which (per_nucleon_shift_derivation) died at import.
# habiro_coefficients_interpolate managed both at once: it applied the
# COLOUR-WEIGHTED value under the colour-BLIND key.
#
# So Part B was blind to precisely the population it exists to protect. This
# part closes that: it looks for value-mapping shapes in importers.
_VALUE_MAP_PATTERNS = (
    # dict literal keyed by a ctype label: {"sigma": ..., "averaged": ...}
    re.compile(r"""\{\s*["']sigma["']\s*:"""),
    # if/elif dispatch: ctype == "averaged"
    re.compile(r"""==\s*["'](?:sigma|sigma_inv|averaged)["']"""),
    # membership set: {"sigma", "sigma_inv", "averaged"}
    re.compile(r"""\{\s*["']sigma["']\s*,"""),
)
#: Importers allowed to keep a value-shaped literal. Same ratchet discipline
#: as Part B: drains, never grows. Fix the file rather than adding a row.
#: Triaged 2026-08-14 (qou-uzk0). Two of the nine hits were real and were
#: repaired rather than listed: d_u_closed_form_proof (n_avg_inter counted
#: only `averaged`, so it was identically 0 for every Z>=1,N>=1 atom) and
#: probes/homflypt_operator_valued_probe (an informative "not representable"
#: refusal degraded into "unknown crossing type"). The seven below all treat
#: the two averaged kinds identically ALREADY, via an `else` or by excluding
#: both, so none can substitute a wrong value.
IMPORTER_VALUE_MAP_BASELINE: dict[str, str] = {
    "audits/term5_aK_audit.py":
        "`else` catches both averaged kinds and treats them as self-inverse",
    # The d-chain is no longer listed: it now names `averaged_weighted` and
    # passes on its own. These two stay listed because their literals contain
    # no `averaged_weighted` (a single nucleon has no p-n bond, so the label
    # would be wrong) — but they are no longer UNVERIFIED, which is what this
    # row used to say. Part D checks every recipe literal against a live
    # `atom_canonical_crossings` call, so being right by accident is no longer
    # indistinguishable from being right (bean qou-nmva, closed).
    "build_atomic_braid_recipe_n_chain.py":
        "recipe DATA literal, not dispatch; verified by Part D",
    "build_atomic_braid_recipe_p_chain.py":
        "recipe DATA literal, not dispatch; verified by Part D",
    "deltalambda/c_knot_nonuniversal_pinned_weight_probe.py":
        "counts writhe (sigma vs sigma_inv) only; excludes both averaged "
        "kinds by construction",
    "deltalambda/he4_binding_k_presentation_correction_probe.py":
        "dict of human-readable descriptions keyed by ctype, not values",
    "deltalambda/vol_t_he3_snappy_probe.py":
        "`else` catches both averaged kinds — neither is a topological "
        "crossing, which is the only distinction this probe makes",
}


def part_c() -> None:
    print("\nPart C -- importers that still map ctype labels privately")
    found: list[str] = []
    for path in sorted(HERE.rglob("*.py")):
        rel = path.relative_to(HERE).as_posix()
        if "_deprecated/" in rel or rel == "canonical_braid_crossings.py":
            continue
        try:
            src = path.read_text(encoding="utf-8", errors="replace")
        except OSError:
            continue
        # only importers -- the exact population Part B waves through
        if not re.search(rf"\b{CANONICAL_MODULE}\b", src):
            continue
        # Two ways to be fine, and the second matters: resolving through the
        # canonical helpers, OR naming `averaged_weighted` explicitly. The
        # second is not a loophole — comparing against ctype labels is often
        # correct (converting to a signed word, counting writhe), and what
        # made every defect in this class silent was that the label was never
        # mentioned at all. Requiring the mention is what drains: an author
        # who writes it has had to decide what the interface does.
        if re.search(r"\b(d_for_ctype|sign_for_ctype|CTYPES)\b", src):
            continue
        if "averaged_weighted" in src:
            continue
        if any(p.search(src) for p in _VALUE_MAP_PATTERNS):
            found.append(rel)

    new = [f for f in found if f not in IMPORTER_VALUE_MAP_BASELINE]
    stale = [f for f in IMPORTER_VALUE_MAP_BASELINE if f not in found]
    for f in new:
        failures.append(
            f"{f} calls into {CANONICAL_MODULE} and still maps ctype labels "
            f"with a private table -- use d_for_ctype / sign_for_ctype / "
            f"CTYPES so a new ctype cannot be answered for privately"
        )
    for f in stale:
        notes.append(f"  note Part C baseline entry no longer needed: {f}")
    if not new:
        notes.append(
            f"  ok   no importer maps ctypes privately "
            f"({len(found)} baselined)"
        )


# ── Part E: equality tests against 'averaged' that cannot see the family ──
# The class Parts A-D structurally miss, and the one with the worst record.
#
# A dispatch that RAISES on an unknown ctype announces itself. An equality
# COUNT does not: `sum(1 for _, t in crosses if t == 'averaged')` returns a
# smaller number and keeps going. Three separate silent losses came from
# exactly this shape, each in code whose purpose was to count the thing it
# was dropping:
#
#   per_nucleon_shift_derivation  avg undercounted by one per word; the
#                                 committed witness's (5, 7, ...) predate the
#                                 split, a fresh run gives (4, 6, ...)
#   theta_mn_linearchain_vs_...   a regex variant: the closing quote made
#                                 'averaged' fail to match the longer label,
#                                 dropping gen 2 (D) / gen 5 (4He), both
#                                 INTERFACE generators
#   d_u_closed_form_proof         n_avg_inter went to ZERO for every mixed
#                                 nuclide — total loss, not an undercount
#
# Demonstrated blind spot: restoring main's `per_nucleon_shift_derivation`
# (line 342, `t == 'averaged'`) and running Parts A-D gives exit 0. The
# defect is invisible to every other part of this file.
#
# RULE: a file that compares a ctype to the literal 'averaged' and never
# mentions 'averaged_weighted' anywhere cannot be handling the family. Files
# with a total dispatch mention the weighted label; prose files do not
# compare. That keeps the rule high-recall and low-noise without parsing.
EQUALITY_TEST_BASELINE: dict[str, str] = {
    # `closed_form_tau_M` has its OWN vocabulary (InterfaceKind:
    # positive/negative/averaged), not the ctype vocabulary, and documents
    # the separation: "For LABEL purposes returned here, the p-n kind is
    # `averaged`; the delta-aware factor is applied at the value-computation
    # layer, not in the labels." Its equality test is correct by design, and
    # "fixing" it would break a deliberate convention in the file AGENTS.md
    # names as the p/n asymmetry mechanism.
    "closed_form_tau_M.py::interface_factor": "own InterfaceKind vocabulary; label/value split is documented",
    # Same file, SECOND site — a tally over the InterfaceKind values returned
    # by `canonical_interface_kinds`, not over ctypes. It stayed invisible
    # until the per-file `break` was removed, which is precisely why that
    # break was wrong: one baselined site was silently standing in for two.
    "closed_form_tau_M.py::interface_census": "InterfaceKind tally, not ctype",
}

_EQ_AVERAGED = re.compile(r"""[!=]=\s*['"]averaged['"]""")


def _enclosing_function(src: str, lineno: int) -> str:
    """Innermost `def` containing 1-indexed `lineno`, or `<module>`.

    The baseline is keyed on `file.py::function` rather than `file.py:line`
    BECAUSE LINE NUMBERS MOVE AND THE REASONS DO NOT. All three Part E entries
    went stale at once when unrelated edits shifted `closed_form_tau_M.py`
    (181 -> 238, 445 -> 502) and `_habiro_coefficient_extract.py` (166 -> 171):
    the test then reported three NEW family-blind sites and three baseline
    entries "no longer needed", when nothing had changed but the line numbers.
    A reviewer seeing three fresh failures has to re-derive three adjudications
    that were already made and written down — and the cheapest way through that
    is to re-baseline, which is how a considered exemption decays into a
    silencing list. Bean `qou-odkf`.

    Falls back to `<module>` for a top-level site, which is stable for the same
    reason.
    """
    try:
        tree = ast.parse(src)
    except SyntaxError:
        return "<unparsed>"
    best = None
    for node in ast.walk(tree):
        if isinstance(node, (ast.FunctionDef, ast.AsyncFunctionDef)):
            end = getattr(node, "end_lineno", None) or node.lineno
            if node.lineno <= lineno <= end:
                if best is None or node.lineno > best.lineno:
                    best = node
    return best.name if best is not None else "<module>"


def part_e() -> None:
    print("\nPart E -- equality tests that cannot see the averaged family")
    found: list[str] = []
    for path in sorted(HERE.rglob("*.py")):
        rel = path.relative_to(HERE).as_posix()
        if "_deprecated/" in rel or rel == Path(__file__).name:
            continue
        if rel == "canonical_braid_crossings.py":
            continue  # the classifier itself dispatches on every label
        try:
            src = path.read_text(encoding="utf-8", errors="replace")
        except OSError:
            continue
        # Strip comments so this file's own prose does not self-report.
        lines = [("" if l.lstrip().startswith("#") else l)
                 for l in src.splitlines()]
        # Exempt per SITE, not per FILE.
        #
        # A file-level "mentions averaged_weighted anywhere ⇒ exempt" rule
        # fails on a PARTIALLY fixed file, and that is not hypothetical: it
        # is exactly how main's `per_nucleon_shift_derivation` slips through.
        # Its import-level counter was repaired (introducing the label) while
        # line 342's `t == 'averaged'` stayed blind, so a whole-file exemption
        # clears the file and leaves the defect. That is the same shape as the
        # module-name exemption this test shipped with in #5018 — a coarse
        # exemption clearing a site it never looked at. Window the check to
        # the enclosing dispatch instead.
        WINDOW = 8
        for i, line in enumerate(lines):
            if not _EQ_AVERAGED.search(line):
                continue
            near = "\n".join(lines[max(0, i - WINDOW):i + WINDOW + 1])
            if "averaged_weighted" in near or ".startswith(" in near:
                continue  # this SITE handles the family
            found.append(f"{rel}::{_enclosing_function(src, i + 1)}")
            # NO `break`. An earlier cut stopped at the first match per file,
            # which silently re-introduced file-level granularity into a check
            # whose whole point is per-site precision: later `== 'averaged'`
            # sites in the same file were never examined, and their baseline
            # entries would read as stale. Caught by Copilot on #5028 — the
            # third time in this arc that a coarse scope quietly cleared
            # something it never looked at.

    new = [f for f in found if f not in EQUALITY_TEST_BASELINE]
    stale = [f for f in EQUALITY_TEST_BASELINE if f not in found]
    for f in new:
        failures.append(
            f"{f} compares a ctype to 'averaged' and never mentions "
            f"'averaged_weighted' -- an equality test cannot see the family, "
            f"and it fails by returning a smaller number rather than raising"
        )
    for f in stale:
        notes.append(f"  note Part E baseline entry no longer needed: {f}")
    if not new:
        notes.append(
            f"  ok   no family-blind equality tests ({len(found)} baselined)"
        )


# ── Part D: recipe-chain breakdown literals are a CLAIM, so check it ───────
# The three `build_atomic_braid_recipe_*_chain` modules record a crossing
# `type_breakdown` as a hand-written literal, stamp it `trust_basis=DERIVED`,
# and state in their own `operation` string that it matches a specific
# `atom_canonical_crossings(...)` call. Nothing checked that. The d-chain's
# literal said `averaged: 5` and was wrong from the moment `classify_crossing`
# learned to separate the two averaged interfaces (qou-gdtb) — wrong under a
# DERIVED label, next to a sentence naming the exact call that refutes it.
#
# The p- and n-chains were correct, but only because a single nucleon has no
# p-n bond. They were equally unchecked, and a literal that is right by
# accident is not evidence of anything.
#
# This part makes the claim mean what it says. Bean qou-nmva.
#
# `scope` selects which crossings of the named word the step is claiming:
#   "all"   -- the whole word
#   "inter" -- only the inter-nucleon generators (3k+2, k = 0..A-2), the
#              convention `d_u_closed_form_proof` also uses
RECIPE_BREAKDOWN_CLAIMS = (
    # (module, output_name, Z, N, include_inter, scope)
    ("build_atomic_braid_recipe_p_chain", "beta_p_canonical", 1, 0, False, "all"),
    ("build_atomic_braid_recipe_n_chain", "beta_n_canonical", 0, 1, False, "all"),
    ("build_atomic_braid_recipe_d_chain", "proton_intra", 1, 0, False, "all"),
    ("build_atomic_braid_recipe_d_chain", "neutron_intra", 0, 1, False, "all"),
    ("build_atomic_braid_recipe_d_chain", "inter_pn", 1, 1, True, "inter"),
    ("build_atomic_braid_recipe_d_chain", "beta_D_canonical", 1, 1, True, "all"),
)


def _truth_counter(Z: int, N: int, include_inter: bool, scope: str):
    from canonical_braid_crossings import atom_canonical_crossings
    word = atom_canonical_crossings(Z, N, include_inter=include_inter)
    if scope == "inter":
        inter_idx = {3 * k + 2 for k in range((Z + N) - 1)}
        word = [(g, c) for (g, c) in word if g in inter_idx]
    return Counter(c for _g, c in word)


def part_d() -> None:
    print("\nPart D -- recipe-chain type_breakdown vs the canonical word")
    import importlib
    for mod_name, out_name, Z, N, inter, scope in RECIPE_BREAKDOWN_CLAIMS:
        label = f"{mod_name.replace('build_atomic_braid_recipe_', '')}:{out_name}"
        try:
            chain = importlib.import_module(mod_name).build()
        except Exception as exc:                       # pragma: no cover
            failures.append(f"{label}: build() raised {type(exc).__name__}: {exc}")
            continue
        step = next((s for s in chain.steps if s.output_name == out_name), None)
        if step is None:
            failures.append(
                f"{label}: no step with that output_name -- the claim table "
                f"in this test has drifted from the chain"
            )
            continue

        truth = _truth_counter(Z, N, inter, scope)
        ov = step.output_value
        # Two shapes in use: a full `type_breakdown` map, or a single `type`
        # + `count` (the inter_pn step). Both are claims about the same word.
        if "type_breakdown" in ov:
            claimed = Counter(ov["type_breakdown"])
        elif "type" in ov:
            claimed = Counter({ov["type"]: ov.get("count", 1)})
        else:
            notes.append(f"  skip {label}: no breakdown recorded")
            continue

        if claimed != truth:
            failures.append(
                f"{label}: recorded breakdown {dict(sorted(claimed.items()))} "
                f"!= canonical {dict(sorted(truth.items()))} for "
                f"atom_canonical_crossings(Z={Z}, N={N}, "
                f"include_inter={inter})"
                + (f" [{scope} crossings only]" if scope != "all" else "")
                + " -- the literal carries trust_basis=DERIVED, so fix the "
                  "literal, never this test"
            )
            continue

        # The count field is a second, separately-wrong-able claim.
        recorded_total = ov.get("total", ov.get("count"))
        if recorded_total is not None and recorded_total != sum(truth.values()):
            failures.append(
                f"{label}: recorded total {recorded_total} != "
                f"{sum(truth.values())} actual crossings"
            )
            continue
        notes.append(f"  ok   {label}: {dict(sorted(truth.items()))}")


# ── Part F: call sites requesting a non-canonical pn_convention ────────────
# The class PART E STRUCTURALLY CANNOT SEE, and the larger of the two.
#
# Part E greps for `== 'averaged'`, so it catches a colour-blind collapse that
# KEEPS the word `averaged`. It is blind to one that RENAMES the p-n bond —
# and under `chi_lambda_braid` the bond is labelled `positive`, so no literal
# match will ever fire. Measured at the proton-pinned q_0, per p-n bond:
#
#     chi_lambda_braid -> canonical :  -17.0492 %
#     strict_averaged  -> canonical :   +0.0141 %
#
# 1210x apart. Part E was tuned to catch the 0.014% family and blind to the 17%
# one, which is exactly backwards. Owner ruling R3 (2026-08-15) makes
# `bring_color_weighted` canonical; this asks the AST which convention a call
# site actually REQUESTED, which is a question about the kwarg, not the string.
#
# Ratchet, per AGENTS.md: entries drain, never grow. A reason is required, and
# "not yet adjudicated" is an honest reason for a site nobody has read — it is
# recorded as provisional rather than dressed as approved. Do NOT add a site
# here to make this pass; route it to `bring_color_weighted` or label it a
# deliberate comparison.
PN_CONVENTION_BASELINE: dict[str, str] = {
    # Deliberate comparisons — a labelled measurement against a non-canonical
    # convention is legitimate under R3.
    # This probe exists to MEASURE the strict_averaged -> bring_color_weighted
    # flip, so it must evaluate both. It calls closed_form_ratio twice, once
    # per convention, and asserts the ratio between them; requesting only the
    # canonical one would leave nothing to compare it against. It also
    # asserts that Z=0 and N=0 systems are bit-identical across the flip,
    # which likewise needs both sides.
    "probes/pn_convention_flip_effect_probe.py::main":
        "measures the flip itself; evaluates BOTH conventions by construction (qou-cblw)",
    "binding_bring_enhancement_compare.py::build_witness":
        "named comparison; measures the bring-enhancement delta against strict_averaged",
    # Phase 5q validates the closed form against the empirical slow path TO
    # 1e-49 *under* chi_lambda_braid. That is a self-consistency check within
    # the legacy frame — it is not evidence FOR the frame, and it will need
    # re-running rather than re-reading once S4 lands.
    "closed_form_tau_M_verification_phase5q.py::main":
        "self-consistency check within the legacy frame; re-run, do not re-read (qou-cds4)",
    # Triaged 2026-12-07 (bean qou-odkf): three deliberate comparisons.
    "meson/delta_freedom_buys_no_magnitude_probe.py::main":
        "measures tr_M(D) under bring_color_weighted AGAINST strict_averaged; "
        "the strict word is the comparison arm",
    "probes/frobenius_admissibility_diagnostic.py::main":
        "evaluates chi^(1^3) under BOTH p-n arms to show it is nonzero in each; "
        "the canonical arm is the one asserted against",
    "probes/hecke_dense_and_seminormal_mpfr_speedup_probe.py::main":
        "engine benchmark on the SIGN wire, which cannot carry the colour "
        "weighting (sign_for_ctype is lossy, qou-fv0s); the canonical "
        "colour-weighted words are evaluated separately in the same main",
    # 🛑 The 2026-08-21 adjudication that used to sit here was WRONG, and it is
    # deleted rather than amended because it kept being cited. It described a
    # `chi_monotone_transfer.py` entry that no longer exists (the file is
    # canonical as of `qou-9ag4`), and it asserted, as fact, that the four
    # oracle witnesses chi-{deuteron-h6,tritium-h9,helium-3-h9,helium-4-h12}
    # -at-q0-50dps "used the strict_averaged pn convention" and were "the
    # colour-blind chi family" — concluding that flipping the file before
    # regenerating them would make its self-test compare across frames and
    # still pass.
    #
    # Measured, by recomputing each oracle under both conventions, max rel:
    #
    #                 strict_averaged   bring_color_weighted
    #     D              2.625e-04            5.743e-50
    #     T              5.482e-04            8.257e-50
    #     3He            5.281e-04            7.487e-50
    #     4He            1.883e-03            4.079e-49
    #
    # The oracles were ALWAYS canonical: they reproduce exactly at the 50-dps
    # working precision under colour-weighting and miss by 2.6e-4 .. 1.9e-3
    # under strict_averaged. So the self-test was not "about to" break — it was
    # ALREADY FAILING on main, quietly, because the comparison word was stale.
    # The residual grows with A because the p-n `d` differs by 7.19e-05 and
    # compounds per interface: a colour-weighting scale, not a precision one.
    #
    # Why this note exists at all. The witnesses record no convention field and
    # no `scriptFile`, so the original claim could not be checked against them —
    # it had to be TESTED BY RECOMPUTATION, and nobody did until `qou-9ag4`. In
    # the meantime it was quoted as established fact into a PR body, a bean, and
    # three check-in notes by an agent (me) who read it here and did not measure
    # it. That is the corpus-grep discipline in AGENTS.md failing in the
    # direction it warns about: a specific, confident, dated comment reads as a
    # primary source and is not one.
    #
    # If you are tempted to record a convention claim about a witness here:
    # measure it first, and say which script you ran.
}

CANONICAL_PN = "bring_color_weighted"


def part_f() -> None:
    print("\nPart F -- call sites requesting a non-canonical pn_convention")
    found: dict[str, str] = {}
    for path in sorted(HERE.rglob("*.py")):
        rel = path.relative_to(HERE).as_posix()
        if "_deprecated/" in rel or rel == Path(__file__).name:
            continue
        try:
            src = path.read_text(encoding="utf-8", errors="replace")
            tree = ast.parse(src)
        except (OSError, SyntaxError):
            continue
        for node in ast.walk(tree):
            vals: list[tuple[int, str]] = []
            if isinstance(node, ast.Call):
                for kw in node.keywords:
                    if (kw.arg == "pn_convention"
                            and isinstance(kw.value, ast.Constant)
                            and isinstance(kw.value.value, str)):
                        vals.append((node.lineno, kw.value.value))
            elif isinstance(node, ast.Assign):
                for t in node.targets:
                    if (isinstance(t, ast.Name) and t.id.upper() == "PN_CONVENTION"
                            and isinstance(node.value, ast.Constant)
                            and isinstance(node.value.value, str)):
                        vals.append((node.lineno, node.value.value))
            for lineno, val in vals:
                if val == CANONICAL_PN:
                    continue
                found[f"{rel}::{_enclosing_function(src, lineno)}"] = val

    new = [k for k in found if k not in PN_CONVENTION_BASELINE]
    stale = [k for k in PN_CONVENTION_BASELINE if k not in found]
    for k in sorted(new):
        failures.append(
            f"{k} requests pn_convention={found[k]!r}, not the canonical "
            f"{CANONICAL_PN!r} (owner ruling R3, 2026-08-15). Route it to "
            f"canonical, or baseline it WITH A REASON if it is a deliberate "
            f"comparison"
        )
    for k in sorted(stale):
        notes.append(f"  note Part F baseline entry no longer needed: {k}")
    if not new:
        unadj = sum(1 for v in PN_CONVENTION_BASELINE.values()
                    if v.startswith("UNADJUDICATED"))
        notes.append(
            f"  ok   no new off-canon pn_convention sites "
            f"({len(found)} baselined, {unadj} unadjudicated)"
        )


def main() -> int:
    part_a()
    part_a2()
    part_b()
    part_c()
    part_d()
    part_e()
    part_f()
    print("\n".join(notes))
    if failures:
        print(f"\nFAIL ({len(failures)}):")
        for f in failures:
            print(f"  ✗ {f}")
        return 1
    print("\nPASS -- every consumer covers every ctype")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
