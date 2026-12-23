import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:flavor-dressed-mass-from-aether-split",
  renamedFrom: ["prop:flavor-dressed-mass-from-substrate-split"],
  lean: { ref: "qou:QOU.MassTheory.Backing.FlavorDressedMassFromSubstrateSplit.flavor_dressed_mass_from_substrate_split",
    validation: "not_checked",
  },
  title: "Aether-pure derivation of the dressed-quark mass splitting",
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-08-23",
      body:
        "**The sibling this block resolved to carried an axiom from which " +
        "`False` is derivable, and it had been fixed everywhere else** " +
        "(bean `qou-lo1t`). `QOU/FlavorDressing/DressedMassFromSubstrateSplit.lean` " +
        "records that `axiom dressed_mass_split_substrate_closed_form` made the " +
        "library inconsistent and demoted it to a class on 2026-08-08. The " +
        "content sibling `flavor-dressed-mass-from-substrate-split.lean` still " +
        "held the axiom verbatim — and per §0a the sibling resolves *first*, so " +
        "this block pointed at the unsound copy, not the repaired one.\n\n" +
        "Re-verified rather than taken on trust: appending a `False` derivation " +
        "to the sibling unchanged compiles, exit 0. `F`, `M_N` and `q` are " +
        "mutually unconstrained, so the constant dressing `μ ≡ 1` forces " +
        "`aether_split_factor 2 = 0` while that expression is concretely " +
        "positive.\n\n" +
        "Sibling deleted; all three of its declarations exist in the library, " +
        "which carries the honest §3b-cond form — a `DressedMassSubstrateSplit` " +
        "class with no instance, so the open state lives in the type.",
    },
    {
      kind: "note",
      date: "2026-08-23",
      body:
        "Worth keeping for the provenance, which the library docstring already " +
        "records: a review (Gemini #696) flagged the downstream theorem as a " +
        "**tautology**, and the repair was to introduce the axiom. The old " +
        "docstring then argued the result was \"no longer a tautology … a " +
        "substantive equality backed by the axiomatised closed form\". Both the " +
        "objection and the response were about emptiness; neither checked " +
        "soundness, and the statement stopped being empty by starting to be " +
        "false. Per AGENTS.md §\"Axiomatization is NOT a Proof\", an axiom " +
        "whose statement *is* the theorem's statement does not discharge it.",
    },
    {
      kind: "status",
      date: "2026-11-21",
      body:
        "§3b-cond form completed (issue #8948). The `DressedMassSubstrateSplit` class " +
        "carried this proposition's own conclusion as its `split` field, so the Lean " +
        "theorem projected its hypothesis (§3b-cond item 5). It is replaced by " +
        "`FlavorSplitSubstrateMass m_p m_n q`, the Lean class of " +
        "`ident:flavor-split-aether-mass` (no instance), which carries only the " +
        "nucleon split. The theorem now derives `μ_d − μ_u = M_N · s(q)` from that " +
        "class and the nucleon form of the pair Skein formula, an explicit hypothesis.",
    },
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "Migrated to convention D (owner ruling 2026-11-27). The Skein factor " +
        "$(q^{1/2}+q^{-1/2})/(q+q^{-1})$ is replaced by the derived " +
        "$q(q^2+1)/(q^4+1) = 1/\\kappa$, and the nucleon form of the pair Skein " +
        "formula is now a theorem of the pair masses " +
        "(`pairSkeinNucleonSplit_of_nucleonMassD`). The probe gives " +
        "$\\mu_d - \\mu_u \\approx 1.2709$ MeV at the proton-pinned $q_0$; the " +
        "retired convention-C value was $1.286$ MeV.",
    },
  ],
  tags: [
    "flavor",
    "dressing",
    "quark-mass",
    "substrate-derived",
    "no-fit",
  ],
  uses: [
    "def:flavor-dressing-functor",
    "ident:flavor-split-aether-mass",
    "lem:pair-skein-mass-formula",
    "prop:terminal-resolution",
  ],
  proofs: ["prf:flavor-dressed-mass-from-aether-split"],
  computation: {
    engine: "mpmath",
    script: "computations/probe_flavor_dressed_mass_from_substrate_split.py",
    witness: "computations/flavor-dressed-mass-from-substrate-split.witness.json",
    status: "verified",
  },
});
