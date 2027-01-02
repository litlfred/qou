import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:proton-borromean-assembly-pre-archimedean",
  title: "The proton identity before the archimedean step",
  lean: { ref: "qou:QOU.MassTheory.ProtonRelation.proton_bloch_every_item" },
  uses: [
    "def:proton-borromean-assembly",
    "prop:muon-lepton-relation-pre-archimedean",
    "meqou-foundations:prop:pre-archimedean-figure-eight-bloch-class",
    "meqou-foundations:def:f-bor-borromean-observable",
    "rem:calibration-inputs",
  ],
  cites: ["gueritaud2006", "neumann-zagier1985", "thurston1978", "zagier-dilogarithm"],
  tags: ["proton-mass", "muon-mass", "bloch-group", "pre-archimedean", "ring-first"],
  proofs: ["prf:proton-borromean-assembly-pre-archimedean"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.MassTheory.ProtonRelation.proton_bloch_every_item (QOU/MassTheory/ProtonBlochEveryItem.lean); before, it named toProtonIdentity only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21321." },
    {
      kind: "status",
      date: "2026-12-15",
      body: "Owner \"go\" 2026-12-15 on the card option \"Restate small, then attack\" (thread \"Plan the attack on the proton mass law\"; plan https://claude.ai/artifact/W5YcsxqbHULaYF8rSXmrGd). Lean `QOU/MassTheory/ProtonBlochRelation.lean`, stacked on PR 14627. The restated identity has no instance; def:proton-borromean-assembly stays a conjecture, 12 stays a fitted input, F_Bor stays a parameter. Bean qou-w9n2.",
    },
  ],
});
