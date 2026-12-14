import { conjecture } from "../../schema/builders";

/**
 * Conditional hypothesis behind the Type-B Higgs/flavour boundary pole companion rows
 * (`m_mu_type_b` and `delta_m_np_strong_type_b`) of the accuracy scorecard.
 * Formalised as the hypothesis class `TypeBHiggsPoleSplitClass` with no global instance.
 */
export default conjecture({
  label: "conj:type-b-higgs-pole-split",
  title:
    "Type-B Hecke boundary pole coupling for strong $n\\text{--}p$ isospin splitting and the proton--muon pin counterterm",
  lean: {
    ref: "qou:QOU.Nuclear.TypeBHiggsPoleSplit.TypeBHiggsPoleSplitClass",
  },
  uses: [
    "prop:type-b-higgs-pole-split",
    "conj:muon-lepton-relation",
    "conj:proton-borromean-assembly",
  ],
  cites: ["borsanyi-et-al-2015", "codata2022"],
  computation: {
    engine: "mpmath",
    script: "computations/probes/type_b_higgs_pole_split_probe.py",
    witness:
      "computations/probes/type-b-higgs-pole-split-probe.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: ["type-b-hecke", "isospin", "muon-mass", "proton-mass"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "Tracked by beans qou-v3oz, qou-694w, and qou-sd9s: packages the Section-3b-cond hypothesis class `QOU.Nuclear.TypeBHiggsPoleSplit.TypeBHiggsPoleSplitClass` (`0` global instances, constructive rational consistency `typeBHiggsPoleSplitClass_consistent` at `q = 2`) in `QOU/Nuclear/TypeBHiggsPoleSplit.lean` and 85-dps witness `computations/probes/type-b-higgs-pole-split-probe.witness.json`.",
    },
  ],
});
