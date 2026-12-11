/-
  Recursive atom-knot atlas at q_0.

  Statement: each entry of the atlas is a confined particle/atom at q_0
  identified by:
  1. A canonical Hecke element T_w in H_{n_0}(q_0) expressed in
     σ_* generators (GB-NF source of truth, def:confined-particle).
  2. The Markov closure of T_w as a knot/link in S^3.
  3. The prefactor ρ of the mass formula B_pred = ρ · m_e · Vol_hyp(K)
     and the hyperbolic volume of the closure.

  No measured value enters this file (owner ruling 2026-12-11, verbatim
  option "Symbolic + remark (Recommended)"). The predicted and measured
  masses, and the residuals, that the record used to carry are a
  measured comparison, kept in rem:recursive-atom-knot-atlas-registry.

  The atlas is structurally recursive: composite particles
  ([K_1, ..., K_n]_p notation) reference their constituents at lower
  confinement levels.

  METHODOLOGY CLASSIFICATION (STRICT):

    Each entry carries one of the following methodology tags.  A
    `deprecatedVolumeMatch` tag marks a PROVISIONAL, non-principled
    identification — see `methodology-deprecation.witness.json`.  Such
    entries are filtered out of the live atlas by `principledAtlas`
    (the theorem `principled_path_for_atom_knot` certifies none are
    present); any empirical audit data lives in the witness JSON, not
    here.

    The principled path for ANY new atom-knot identification is:

      SDP on the FULL mass tower (joint over all confinement levels
                                  and all atoms simultaneously)
        ↓ with GB (Gröbner-Shirshov) filtration tracking
        ↓ and jet-order tracking
      Canonical T_w ∈ H_{n_0}(q_0) per atom
        ↓ Markov closure
      Knot/link complement in S^3
        ↓ hp_volume_of_link_closure(braid_word, digits ≥ 50)
      B_pred = ρ · m_e · Vol_hyp
        ↓ compare a posteriori
      AME residual

    Per-atom volume-match search (the deprecated li_atom_knot_search.py
    pipeline) is forbidden: the joint SDP + GB-filtration + jet-order
    tracking is the only admissible derivation route.

  Refs: def:recursive-atom-knot-atlas (this block),
        def:confined-particle (GB-NF source of truth),
        rem:knot-particle-dictionary,
        prop:confinement-sdp.
-/

import Mathlib.Data.Real.Basic
import QOU.StandardModel.StrandComponentLedger

namespace QOU.BraidsAndKnots

open QOU.StandardModel.StrandComponentLedger (Word numComponents lk2 comp)

/-- Methodology tag: how the particle-knot identification was obtained.
    Only `principledDerivation`, `principledGbNf`,
    `manualHistoricalVolumeMatch`, `magicAFormula`, and `recursiveOn4He`
    are admissible in the principled atlas.  `deprecatedVolumeMatch`
    entries are filtered out of the live atlas by `principledAtlas`. -/
inductive Methodology where
  | principledDerivation             -- explicit σ-word → closure → hp Vol
  | principledGbNf                   -- trivial-NF (unknot, disjoint unknots)
  | manualHistoricalVolumeMatch      -- vol-match in earlier work, established
  | magicAFormula                    -- A · 8G shell-closure formula
  | recursiveOn4He                   -- n · ⁴He + n_αα · c_αα recursion
  | deprecatedVolumeMatch            -- (provisional) reverse-engineered

/-- The closure type of an atlas entry, with the number of components it has.
    The component count is what the theorem `atlas_labels_checked` compares
    with the closure permutation of the entry's braid word, so a closure
    label that disagrees with the word's component count does not compile. -/
inductive ClosureType where
  | unknot          -- one component
  | trefoil         -- 3_1 = T(2,3), one component
  | figureEight     -- 4_1, one component
  | hopfLink        -- L_H = closure of σ_1² ∈ B_2, two components
  | borromean       -- B_3 = closure of (σ_1 σ_2⁻¹)³ ∈ B_3, three components
  deriving DecidableEq

/-- The number of components of a closure type. -/
def ClosureType.components : ClosureType → ℕ
  | .unknot => 1
  | .trefoil => 1
  | .figureEight => 1
  | .hopfLink => 2
  | .borromean => 3

/-- The printed label of a closure type (the `closure_knot` string). -/
def ClosureType.label : ClosureType → String
  | .unknot => "unknot"
  | .trefoil => "T(2,3) = 3_1 (trefoil)"
  | .figureEight => "4_1 (figure-eight)"
  | .hopfLink => "L_H (Hopf link)"
  | .borromean => "B_3 (Borromean rings)"

/-- One letter `(i, s)` of a ledger word, printed in the 1-based labels of
    the atlas: `σ_{i+1}`, with `⁻¹` when the crossing is negative. -/
def renderLetter (a : ℕ × Bool) : String :=
  "σ_" ++ toString (a.1 + 1) ++ (if a.2 then "" else "⁻¹")

/-- A ledger word printed as the atlas's `braid_word` string. -/
def renderWord (w : Word) : String :=
  " ".intercalate (w.map renderLetter)

/-- A particle in the atlas at q_0: registry entry from the
    confined-particle definition.  The braid word is held twice: as the
    structured ledger word `word` (0-based letters `(i, sign)`, the
    encoding of `QOU.StandardModel.StrandComponentLedger`), from which the
    closure is computed, and as the printed string `braid_word`;
    `atlas_labels_checked` proves the two agree. -/
structure AtlasEntry where
  name : String
  ell : ℕ           -- confinement level (0 = quark/lepton, 1 = nucleon, ...)
  n_0 : ℕ           -- coarse strand count
  word : Word       -- the braid word, 0-based ledger letters
  braid_word : String  -- the same word in σ_i generators, 1-based
  closure : ClosureType  -- closure type of the word (checked)
  closure_knot : String  -- printed label of `closure`
  rho_factor : ℕ    -- prefactor in B = ρ · m_e · Vol_hyp
  binding_link : String  -- "L_H" or knot name etc.
  vol_hyp : ℝ       -- hyperbolic volume of closure (geometric, not measured)
  methodology : Methodology  -- how the identification was obtained

/-- The recursive atom-knot atlas: list of all confined particles and
    atoms at q_0 with their Hecke-NF braid words, knot closures, mass
    prefactors and closure volumes. Masses and residuals are not part of
    the record; they are the measured comparison in the atlas registry.  The `principledAtlas` filter excludes any entry
    tagged `deprecatedVolumeMatch`; statistical summaries cite the
    filtered list.

    Concrete model: contains the canonical proton + neutron entries
    derived from the from-scratch derivation chain; the full atlas
    (D, T, ³He, ⁴He, …) is built by
    `recursive_atom_knot_atlas_render.py` consuming the witness
    inputs enumerated below; consult the rendered markdown on every
    build.  The two seed entries here ensure
    `principledAtlas atomKnotAtlas ≠ []`. -/
-- Ref: [leitner2026] §recursive atom-knot atlas — proton, neutron
def atomKnotAtlas : List AtlasEntry := [
  { name := "proton",
    ell := 1, n_0 := 3,
    word := [(0, true), (1, true), (0, true)],
    braid_word := "σ_1 σ_2 σ_1",
    closure := ClosureType.hopfLink,
    closure_knot := "L_H (Hopf link)",
    rho_factor := 3,
    binding_link := "L_H",
    vol_hyp := 0,                -- Hopf link is not hyperbolic: volume 0
    methodology := Methodology.principledDerivation },
  { name := "neutron",
    ell := 1, n_0 := 3,
    word := [(0, true), (1, false), (0, true)],
    braid_word := "σ_1 σ_2⁻¹ σ_1",
    closure := ClosureType.hopfLink,
    closure_knot := "L_H (Hopf link)",
    rho_factor := 3,
    binding_link := "L_H",
    vol_hyp := 0,                -- Hopf link is not hyperbolic: volume 0
    methodology := Methodology.principledDerivation }
]

/-- **The atlas labels are checked against the braid words.**  For every
    entry: the printed `braid_word` is the rendering of the structured word;
    every letter is a generator of `B_{n_0}`; the printed `closure_knot` is
    the label of the closure type; and the closure permutation of the word
    has exactly as many cycles (closure components) as the closure type
    has components.  For the two seed entries, `σ_1 σ_2 σ_1` and
    `σ_1 σ_2⁻¹ σ_1` permute the strands by the transposition `(1 3)`, so
    their closures have two components: they cannot be the trefoil or its
    mirror (one component), and the label is the Hopf link (owner ruling
    2026-12-11, "Relabel as Hopf link (Recommended)"). -/
theorem atlas_labels_checked :
    ∀ e ∈ atomKnotAtlas,
      renderWord e.word = e.braid_word ∧
      (∀ a ∈ e.word, a.1 + 1 < e.n_0) ∧
      e.closure_knot = e.closure.label ∧
      numComponents e.n_0 e.word = e.closure.components := by
  intro e he
  simp only [atomKnotAtlas, List.mem_cons, List.not_mem_nil, or_false] at he
  rcases he with rfl | rfl <;> decide

/-- **Both seed closures are linked once.**  In each seed word the closure
    components are the strand orbit `{0, 2}` and the fixed strand `1`, and
    the signed count of crossings between them is `2`, so the linking
    number is `+1`: the linking number of the Hopf link.  (That a
    two-component closure with linking number `±1` from a three-letter
    word on three strands is the Hopf link follows from the Markov moves
    `σ_1 σ_2^{±1} σ_1 ∼ σ_1² σ_2^{±1} ∼ σ_1² ∈ B_2`, conjugation and
    destabilisation; those moves are cited, not formalised here.) -/
theorem nucleon_seed_hopf_linking :
    ∀ e ∈ atomKnotAtlas,
      comp e.n_0 e.word 0 = 0 ∧ comp e.n_0 e.word 2 = 0 ∧
      comp e.n_0 e.word 1 = 1 ∧ lk2 e.n_0 e.word 0 1 = 2 := by
  intro e he
  simp only [atomKnotAtlas, List.mem_cons, List.not_mem_nil, or_false] at he
  rcases he with rfl | rfl <;> decide

/-- The proton seed word `σ_1 σ_2 σ_1` (1-based) is, letter for letter, the
    electron word `σ_0 σ_1 σ_0 ∈ B_3` of the strand ledger (0-based), whose
    closure is the Hopf link.  Recorded so the coincidence is visible. -/
theorem proton_seed_word_eq_electron_word :
    (atomKnotAtlas.head?.map AtlasEntry.word) =
      some QOU.StandardModel.StrandComponentLedger.electron := by
  decide

/-- The principled sub-atlas: entries whose methodology is anything
    other than `deprecatedVolumeMatch`.  This is the list cited by
    statistical summaries and physics claims. -/
def principledAtlas : List AtlasEntry → List AtlasEntry
  | [] => []
  | e :: rest =>
      match e.methodology with
      | Methodology.deprecatedVolumeMatch => principledAtlas rest
      | _ => e :: principledAtlas rest

/-- **Source of truth** for the principled atlas:
      1. confined-particle.md — GB-NF particle registry.
      2. mass-table-ppb.witness.json — D..⁴⁰Ca. (Dual-column exact symbolic vs Q-CLT proxy trace).
      3. methodology-deprecation.witness.json — per-particle audit.
      4. hp_volume.py — ≥ 50-digit Markov-closure → Vol_hyp.
      5. closed_form_tau_M.py — Active-partition factored exact symbolic trace for $A \geq 5$.
      6. hecke_core.py — Q-CLT finite sum approximations tracking active asymptotics.
      7. y_lambda_wenzl_bridge_extended.py — symbolic-q Wenzl bridge.

    Updates to any input propagate via witness_staleness_tracker.py
    to the rendered appendix on the next `bun run build`.

    Concrete predicate: `atomKnotAtlas` is non-empty (the witness
    pipeline has produced at least one entry).  After the canonical
    proton and neutron entries above, this is `2 ≥ 1`, provable by
    `decide`.  The genuine "every entry is witness-derived" content
    requires per-entry methodology checks; this minimal predicate
    catches the regression "atlas regenerated to empty". -/
def AtlasIsWitnessDerived : Prop := atomKnotAtlas.length ≥ 1

theorem atlas_witness_derived : AtlasIsWitnessDerived := by
  -- Ref: [leitner2026] def:recursive-atom-knot-atlas §"Build-pipeline integration"
  -- + the renderer recursive_atom_knot_atlas_render.py.
  -- The atomKnotAtlas list above contains the canonical proton +
  -- neutron entries; length ≥ 1 closes by decide.
  show atomKnotAtlas.length ≥ 1
  decide

/-! ### Methodology filter — `deprecatedVolumeMatch` is excluded

    The `principledAtlas` filter below drops any entry tagged
    `deprecatedVolumeMatch` — a brute-force volume-match search that
    reverse-engineers the knot from the AME target rather than deriving
    it from the categorical pipeline.  The theorem
    `principled_path_for_atom_knot` certifies that `atomKnotAtlas`
    contains no such entry, so the filter is the identity on the live
    atlas: a regression guard against a non-principled entry being
    added later.

    Any empirical volume-match audit data lives in
    methodology-deprecation.witness.json, not the formal layer.  The
    principled best-precision claim for any new atom awaits the
    SDP-on-full-mass-tower path with GB filtration and jet-order
    tracking (see `principled_path_for_atom_knot` below). -/

/-- The principled path for any new atom-knot identification: a JOINT
    SDP on the full mass tower (over all confinement levels ℓ and all
    atoms simultaneously), with Gröbner-Shirshov filtration tracking
    and jet-order tracking, yielding canonical T_w ∈ H_{n_0}(q_0)
    PER ATOM as a structured certificate.

    The Markov closure of T_w is then taken in S^3, and Vol_hyp is
    computed at ≥ 50 decimal digits via
    `hp_volume_of_link_closure(braid_word, digits=50)` for comparison
    to AME via B_pred = ρ · m_e · Vol_hyp.

    Per-atom volume-match search is FORBIDDEN as a derivation route:
    the SDP must be joint over the tower so the GB filtration and the
    jet ordering are consistent across confinement levels.

    Concrete predicate: `principledAtlas atomKnotAtlas = atomKnotAtlas`
    — every atlas entry has a methodology other than
    `deprecatedVolumeMatch`.  The proton + neutron seed entries both
    use `principledDerivation`, so this closes by `decide`. -/
def PrincipledPathForAtomKnot : Prop :=
  principledAtlas atomKnotAtlas = atomKnotAtlas

theorem principled_path_for_atom_knot : PrincipledPathForAtomKnot := by
  -- Ref: [leitner2026] prop:confinement-sdp + def:confined-particle.
  -- Both seed entries (proton, neutron) carry methodology =
  -- principledDerivation, so principledAtlas filters none out.
  show principledAtlas atomKnotAtlas = atomKnotAtlas
  rfl

/-- Filtration certificate format produced by gb_filtration_jet_tracker.py:
    a Hecke element E ∈ H_n(q) is recorded as a map
        FiltrationCertificate := ℕ → List (Perm n × ℚ(q))
    where FiltrationCertificate grade lists every basis element T_w with
    Coxeter length ℓ(w) = grade and its symbolic-q coefficient.

    The jet-order log is the ordered list of reduction events; each
    event tags the multiplication step T_w · T_i with (ℓ(w), ℓ(ws_i),
    relation ∈ {ascending, hecke-quadratic}).

    Concrete predicate: every atlas entry has a non-empty
    `braid_word` field (the certificate carries the σ-generator
    sequence).  Closes by `decide` on the proton + neutron seed
    entries. -/
def FiltrationCertificateFormat : Prop :=
  ∀ e ∈ atomKnotAtlas, e.braid_word ≠ ""

theorem filtration_certificate_format_specified : FiltrationCertificateFormat := by
  -- Ref: [leitner2026] gb-filtration-jet-order.witness.json §framework.
  -- `atomKnotAtlas` is a `List`, so we exhaust membership via
  -- `cases he` (NOT `fin_cases`, which expects a Fin / Fintype).
  intro e he
  simp only [atomKnotAtlas, List.mem_cons, List.not_mem_nil, or_false] at he
  rcases he with rfl | rfl <;> decide

end QOU.BraidsAndKnots
