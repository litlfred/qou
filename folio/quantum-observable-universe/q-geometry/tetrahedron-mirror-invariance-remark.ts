import { remark } from "../../schema/builders";

export default remark({
  label: "rem:tetrahedron-mirror-invariance",
  interprets: "prop:tetrahedron-mirror-invariance",
  title: "Handed energy on the tetrahedron",
  uses: ["prop:tetrahedron-mirror-invariance", "prop:chiral-holonomy-charge-symmetry"],
  tags: ["tetrahedron", "chirality", "framing", "isospin-tower"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): probe computations/probes/chiral_holonomy/" },
  ],
});
