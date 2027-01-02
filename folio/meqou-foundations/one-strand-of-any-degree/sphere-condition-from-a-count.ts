import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:sphere-condition-from-a-count",
  title: "For the glued octahedra the number of regions is enough",
  lean: { ref: "qou:MathlibExt.TileIntegral.Gluing.link_group_of_count", validation: "leanok" },
  proofs: ["prf:sphere-condition-from-a-count"],
  uses: ["thm:glued-octahedra-have-the-link-group"],
  cites: ["aschenbrenner-friedl-wilton2015", "waldhausen1968", "perelman2002", "perelman2003", "perelman2003-surgery", "kim-kim-yoon2018"],
  tags: ["link-diagram", "gluing-equations", "link-group", "fundamental-group", "euler-characteristic"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean, sorry-free, standard axioms: `Gluing.link_group_of_count` in `MathlibExt/TileIntegral/GluingSphere.lean`, with the hypothesis `Drawn` (connected, one label along each side of each arc, two more labels than crossings) in place of `Connected` and `Spherical`. `Drawn.spherical` and `Drawn.connected` derive these two for every group, from `SphereGraph.trivial_of_ends` in `SphereCount.lean`. The meridian is `meridian_down` and `meridian_up`, the longitude `path_left`. By hand only: the surfaces at the vertices, that these paths are the loops on the tori, Euler's formula, and the step to the identification of the spaces, which uses cited theorems on three-manifolds." },
  ],
});
