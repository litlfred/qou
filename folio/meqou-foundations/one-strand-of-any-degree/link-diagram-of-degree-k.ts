import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:link-diagram-of-degree-k",
  title: "The equations of a link diagram with strands of any degree",
  lean: { ref: "qou:MathlibExt.TileIntegral.Degree.degree_peak_iff", validation: "leanok" },
  proofs: ["prf:link-diagram-of-degree-k"],
  uses: ["thm:degree-k-crossing-is-a-product-of-passes", "thm:region-equations-of-a-link-diagram"],
  cites: ["garoufalidis-goerner-zickert2012"],
  tags: ["nahm-equation", "link-diagram", "gluing-equations"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean, sorry-free, standard axioms: `degree_peak_iff` in `MathlibExt/TileIntegral/DegreeDiagram.lean`. The exact equations for every shift are `degree_step`, and the inner equation of degree three is `three_inner`. `States k c A` are the charges with values in A; the points at q = 1 are the states with values in the unit group, written additively. `DegreePeak` has both sides as polynomials. The value of a tile is `val`, with the inverse for the sign -1, and the shifts of the sum are those with `KeepsColours`; the Lean statement holds for every m as a formula. By hand only: that k = 2 gives the region equations after a half turn (`two_jj` and `two_rr` give the charges), also tested modulo a prime at the known points of three links. No solution for k = 3 is proved. A numerical search on the diagram of 4_1 for k = 3 (values inverted at sign -1, colours fixed) found points whose tiles have the volume of 4_1; this is not used." },
  ],
});
