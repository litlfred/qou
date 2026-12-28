import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torus-knot-generators",
  title: "Proof of the finiteness of the torus-knot generator set",
  lean: { ref: "qou:QOU.Torsion.torus_knot_generators_every_item" },
  of: "prop:torus-knot-generators",
  tags: ["torus-knot", "generator", "genus", "finiteness"],
  uses: ["prop:torus-knot-generators", "def:knot-particle-generation", "prop:positive-braid-genus"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The bounds in Steps 1 and 2 are checked in Lean as `torus_knot_bounds_of_seifertGenus_le`, finiteness for every $g$ as `torus_knot_generators_finite`, the enumeration in Step 3 as `brings_torus_knot_generators_eq`, and the bundled statement as `torus_knot_generators`." },
  ],
});
