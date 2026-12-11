import { definition } from "../../schema/builders";

export default definition({
  label: "def:recursive-atom-knot-atlas",
  defines: ["recursive-atom-knot-atlas"],
  renamedFrom: ["prop:recursive-atom-knot-atlas"],
  title:
    "Recursive atom-knot atlas at $q_0$ — particles to atoms via Markov-NF braids and hyperbolic-knot closures",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.atomKnotAtlas",
    validation: "not_checked",
  },
  uses: [
    "def:confined-particle",
    "prop:fermion-boson-knot-link",
    "prop:confinement-sdp",
    // SDP-uniqueness wiring (2026-05-31): the atlas's per-atom T_w
    // canonical-knot identifications are certified at the abstract-
    // framework level by the parameterised SDP-uniqueness theorems
    // (PRs #1537/#1542/#1546). Each atlas entry's T_w uniqueness is
    // `qou:QOU.BraidKnot.nucleus_uniqueness_closed (3*A)`; named
    // wrappers exist at per-isotope (10), per-element (118), and
    // per-stable-isotope (252) granularities.
  ],
  cites: ["wenzl1988", "ame2020"],
  computation: {
    engine: "mpmath",
    script: "computations/q_pinning_50_digit.py",
    witness: "computations/q-pinning-50-digit.witness.json",
    status: "verified",
  },
  tags: [
    "atlas",
    "recursive",
    "atom-knot",
    "particle-registry",
    "q0",
    "braid-word",
    "markov-closure",
    "hyperbolic-knot",
    "appendix",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Seed closures relabelled (owner ruling 2026-12-11, verbatim option \"Relabel as Hopf link (Recommended)\"). The proton and neutron seed words `σ_1 σ_2 σ_1` and `σ_1 σ_2⁻¹ σ_1` in B_3 are odd words, so their strand permutation is the transposition (1 3) and their closures have two components (`odd_word_two_components`); by the Markov moves `σ_1 σ_2^{±1} σ_1 ∼ σ_1² σ_2^{±1} ∼ σ_1²` both close to the Hopf link L_H (linking number +1), not the trefoil / mirror trefoil (one component). The braid words are unchanged; `closure_knot` and `binding_link` now read L_H. The Lean record now carries the structured ledger word and a `ClosureType`, and `atlas_labels_checked` proves for every entry that the printed word renders the structured word and that `numComponents` of the word equals the component count of the closure type, so a trefoil label on these words no longer compiles; `nucleon_seed_hopf_linking` checks the linking number. Still open, not changed here: the registry gives the proton and neutron as the Borromean `(σ_1 σ_2^{-1})^3`, and the proton seed word coincides letter for letter with the electron word `σ_0 σ_1 σ_0` (`proton_seed_word_eq_electron_word`).",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Measured values removed from the definition (owner ruling 2026-12-11, verbatim option \"Symbolic + remark (Recommended)\"). The Lean record `AtlasEntry` no longer carries `m_pred_MeV`, `m_AME_MeV`, `err_pct` or `err_ppb`; the comparison with AME 2020 / CODATA stays in rem:recursive-atom-knot-atlas-registry, which already held it. The §7c note below is superseded: the only `ℝ` field left is `vol_hyp`, a geometric invariant. Open, not changed here: the Lean seed entries give the proton word `σ_1 σ_2 σ_1` with trefoil closure, while the registry gives the Borromean `(σ_1 σ_2^{-1})^3`; the strings are not yet Hecke elements (statement-integrity finding).",
    },
    {
      kind: "note",
      date: "2026-05-31",
      body: "SDP-uniqueness wiring: `NucleusEmptySDPUniqueness` landed via PR #1537; the per-stable-isotope `StableIsotopeUniqueness.lean` was pending PR #1542.",
    },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note.** Every `ℝ` in the Lean sibling's atlas-entry " +
        "record is a measured or geometric magnitude: `vol_hyp` (the " +
        "**hyperbolic volume** of the knot closure — a transcendental period), " +
        "`m_pred_MeV` and `m_AME_MeV` (masses in MeV, the latter straight from " +
        "**AME2020**), and `err_pct` / `err_ppb` (residuals against that " +
        "measurement). §7c lists hyperbolic volume and experimental values as " +
        "`ℝ` rows explicitly. The categorical side of each entry — the " +
        "canonical Hecke element `T_w` in σ-generators, and its Markov " +
        "closure — carries no `ℝ`; the atlas is precisely the table where the " +
        "archimedean functor has already been applied, so the specialisation " +
        "is the point of the block.",
    },
  ],
});
