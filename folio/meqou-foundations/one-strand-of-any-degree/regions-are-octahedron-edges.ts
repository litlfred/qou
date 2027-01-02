import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:regions-are-octahedron-edges",
  title: "The region equations are the edge equations of octahedra",
  lean: { ref: "qou:MathlibExt.TileIntegral.Octahedron.regions_iff_edges", validation: "leanok" },
  proofs: ["prf:regions-are-octahedron-edges"],
  uses: ["thm:region-equations-of-a-link-diagram"],
  cites: ["cho2013-optimistic", "yoon2018-potential", "kim-kim-yoon2018"],
  tags: ["link-diagram", "gluing-equations", "octahedron"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean, sorry-free, standard axioms: `regions_iff_edges` in `MathlibExt/TileIntegral/Octahedron.lean`, from `corners` (the fourteen edge products), `tet_faces` (orientation of the six glued faces) and `rest_single`. The telescoping along a strand is `run_eq_one`; that the eight edges at the poles are joined in this order when the octahedra are glued is part of the cited topology. The correspondence itself is known over the complex numbers." },
  ],
});
