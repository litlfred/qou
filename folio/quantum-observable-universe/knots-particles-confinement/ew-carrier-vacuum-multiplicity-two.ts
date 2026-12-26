import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ew-carrier-vacuum-multiplicity-two",
  title: "The carrier object V1 ⊗ V3 ⊗ V5 ⊗ V7 has a two-dimensional space of vacuum morphisms",
  lean: { ref: "qou:QOU.StandardModel.ElectroweakVacuumHom.carrier_vacuum_bijective" },
  uses: ["ident:electroweak-higgs-torus-link-triplet"],
  tags: ["electroweak", "temperley-lieb", "jones-wenzl", "vacuum-channel"],
  proofs: ["prf:ew-carrier-vacuum-multiplicity-two"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster C). Covers ElectroweakVacuumHom and ElectroweakVacuumCount (owner card 2026-12-14, plan docs/audits/2026-12-14-vacuum-hom-plan.md). Commutative ring, genericity as IsUnit [k]. Sorry-free." },
  ],
});
