import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-braid-three-faithful",
  title: "The Hecke representation of B₃ over ℤ[q, q⁻¹] is faithful",
  proofs: ["prf:hecke-braid-three-faithful"],
  lean: {
    ref: "qou:QOU.HeckeTemperleyLieb.GaugeHeckeBraidThree.heckeBraidThree_injective",
  },
  uses: ["conj:groupoid-hecke-realization", "rem:hecke-algebra-from-braiding"],
  cites: ["kassel2008", "birman1974"],
  tags: ["hecke-algebra", "braid-group", "burau", "faithfulness"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body:
        "Pulled up to Volume 0 under bean qou-axp1 (Tranche A2) from Annex C prop:gauge-hecke-braid-three-faithful. Sorry-free in HeckeTemperleyLieb/GaugeHeckeBraidThreeFaithful.lean over ℤ[q, q⁻¹] via basis-free endomorphisms (BurauTwoBlockEnd.lean, BurauTwoBlockKernelEnd.lean).",
    },
  ],
});
