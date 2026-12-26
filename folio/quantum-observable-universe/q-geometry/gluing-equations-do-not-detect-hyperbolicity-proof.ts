import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gluing-equations-do-not-detect-hyperbolicity",
  title: "Proof that the trefoil's flat shapes satisfy the gluing equations",
  uses: ["thm:gluing-equations-do-not-detect-hyperbolicity", "thm:flat-tetrahedron-zero-volume", "prop:torus-links-not-hyperbolic"],
  cites: ["neumann-zagier1985"],
});
