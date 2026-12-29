import { remark } from "../../schema/builders";

export default remark({
  label: "rem:tetrahedron-mirror-invariance",
  lean: { ref: "qou:QOU.SchurWeyl.CycleHolonomy.cycle_holonomy_every_item" },
  interprets: "prop:tetrahedron-mirror-invariance",
  title: "Handed energy on the tetrahedron",
  uses: ["prop:tetrahedron-mirror-invariance", "prop:chiral-holonomy-charge-symmetry"],
  tags: ["tetrahedron", "chirality", "framing", "isospin-tower"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elxl. Lean: HeckeTemperleyLieb/CycleHolonomy.lean, for every shape and every number of strands, over every commutative ring in which the elements 1 - q^m, m nonzero, are units; the statements on eigenvalues are over a domain. The equality of the planar networks is item 2 of the proposition. The framing twist is that of the Jones-Wenzl object, with q = A^2, up to a power of a square root of -1." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): probe computations/probes/chiral_holonomy/" },
  ],
});
