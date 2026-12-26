import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-braid-three-faithful",
  title: "The three-strand braid group embeds in the units of the Hecke algebra at generic q, and does not at a root of unity",
  lean: { ref: "qou:QOU.StandardModel.GaugeHeckeBraidThree.heckeBraidThree_injective" },
  uses: ["conj:gauge-hecke-realization", "prop:burau-three-sign-specialisation-kernel"],
  tags: ["braid-group", "hecke-algebra", "faithfulness"],
  proofs: ["prf:hecke-braid-three-faithful"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 1). Covers GaugeHeckeBraidThreeFaithful (namespace QOU.StandardModel.GaugeHeckeBraidThree). Laurent polynomial ring over the integers for part 1; a commutative ring for part 2. Sorry-free, no measured value." },
  ],
});
