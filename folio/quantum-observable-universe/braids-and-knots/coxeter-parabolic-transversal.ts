import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:coxeter-parabolic-transversal",
  proofs: ["prf:coxeter-parabolic-transversal"],
  lean: {
    ref: "qou:QOU.Machinery.CoxeterParabolicPair.coxeter_parabolic_every_item",
    validation: "not_checked",
  },
  title:
    "Parabolic transversals and the Hecke presentation laws at every rank",
  tags: [
    "coxeter",
    "hecke-algebra",
    "parabolic-subgroup",
    "braid-relation",
    "coset-decomposition",
  ],
  uses: ["prop:coxeter-strong-exchange", "def:hecke-normal-form"],
  cites: ["kassel1995", "jones1987"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Machinery.CoxeterParabolicPair.coxeter_parabolic_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21264." },
  ],
});
