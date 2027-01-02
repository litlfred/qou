import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:glued-octahedra-have-the-link-group",
  title: "The glued octahedra of a diagram have the link group as fundamental group",
  lean: { ref: "qou:MathlibExt.TileIntegral.Gluing.link_group", validation: "leanok" },
  proofs: ["prf:glued-octahedra-have-the-link-group"],
  uses: ["prop:regions-are-octahedron-edges"],
  cites: ["kim-kim-yoon2018", "mcphail-snyder2022", "mcphail-snyder2025"],
  tags: ["link-diagram", "gluing-equations", "link-group", "fundamental-group"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean, sorry-free, standard axioms: `Gluing.link_group` in `MathlibExt/TileIntegral/Gluing.lean`, for any diagram and any group; `eight_group` is the figure-eight knot without hypotheses on the diagram. A diagram is `Gluing`: the signs and the permutation of the passages. `System`, `Regions` and `Runs` are the generators and the two kinds of relations, `Wirtinger` the relations of the link group, `BothLevels`, `Connected` and `Spherical` the three hypotheses. By hand only: that generators for faces and relations for edges present the fundamental groupoid of a space glued from tetrahedra without its vertices, that the edges are the ones listed, and that a connected diagram on a sphere has two more regions than crossings; `Connected` and `Spherical` follow from this count in `link_group_of_count`." },
  ],
});
