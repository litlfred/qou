import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torus-knot-generators",
  title: "Proof of the embedding criterion and the list of torus knots",
  of: "prop:torus-knot-generators",
  cites: ["hatcher2002", "martelli2016", "murasugi1996"],
  tags: ["torus-knot", "generator", "genus", "finiteness"],
  uses: ["prop:torus-knot-generators", "meqou-foundations:prop:positive-braid-genus", "meqou-foundations:prop:one-variable-alexander-torus"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd), step numbers updated 2027-01-01: The bounds in Step 4 are checked in Lean as `torus_knot_bounds_of_seifertGenus_le`, finiteness for every $g$ as `torus_knot_generators_finite`, the enumeration in Step 5 as `brings_torus_knot_generators_eq`, and the bundled statement as `torus_knot_generators`." },
  ],
});
