import { identification } from "../../schema/builders";

/**
 * Conditional hypothesis behind the Type-B Higgs/flavour boundary pole companion rows
 * (`m_mu_type_b` and `delta_m_np_strong_type_b`) of the accuracy scorecard.
 * Formalised as the hypothesis class `TypeBHiggsPoleSplitClass` with no global instance.
 */
export default identification({
  label: "ident:type-b-higgs-pole-split",
  title:
    "Type-B Hecke boundary pole coupling for strong $n\\text{--}p$ isospin splitting and the proton--muon pin counterterm",
  lean: {
    ref: "qou:QOU.Nuclear.TypeBHiggsPoleSplit.TypeBHiggsPoleSplitClass",
  },
  uses: [
    "meqou-standard-model:prop:type-b-higgs-pole-split",
    "conj:muon-lepton-relation",
    "meqou-standard-model:conj:proton-borromean-assembly",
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
    {
      kind: "status",
      date: "2026-12-14",
      body:
        "Audit docs/audits/2026-12-14-type-b-pole-split-muon-clause.md: the Markov trace of P_1 factorises, tr_M(P_1) = (tr_M V^3 - 1)(tr_M D_1 - 1) (Lean `trM4_poleSplitP₁_factorizes`), so clause 2 carries no pole–core coupling; the counterterm was chosen on 2026-12-08 after the target delta_k = 4.4776e-4 was published, and 13 of 432 equally plain readings land within 1 sigma. Clause 2 corrects the fitted 12 and stays Conditional.",
    },
  ],
});
