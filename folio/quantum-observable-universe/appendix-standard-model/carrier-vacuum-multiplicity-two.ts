import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:carrier-vacuum-multiplicity-two",
  title: "Morphisms from the unit to the product of the Jones Wenzl objects of sizes one three five and seven are in bijection with pairs of scalars at generic q",
  lean: { ref: "qou:QOU.StandardModel.ElectroweakVacuumHom.carrier_vacuum_bijective" },
  uses: ["ident:electroweak-higgs-torus-link-triplet"],
  tags: ["temperley-lieb", "jones-wenzl", "vacuum", "planar-matching"],
  proofs: ["prf:carrier-vacuum-multiplicity-two"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster C part 1). Covers ElectroweakVacuumHom. Any commutative ring in which every quantum integer is a unit; also covers ElectroweakVacuumCount. Sorry-free, no measured value." },
  ],
});
