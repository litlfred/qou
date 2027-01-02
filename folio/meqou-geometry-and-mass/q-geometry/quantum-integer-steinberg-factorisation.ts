import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-integer-steinberg-factorisation",
  title: "Steinberg factorisation of quantum integers",
  lean: { ref: "qou:QCalculus.SteinbergFactorisation.steinberg_factorisation_every_item",
    validation: "not_checked",
  },
  uses: ["meqou-foundations:def:q-casimir"],
  tags: ["quantum-group", "root-of-unity", "steinberg", "weyl-character", "quantum-integer"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QCalculus.SteinbergFactorisation.steinberg_factorisation_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21223." },
  ],
});
