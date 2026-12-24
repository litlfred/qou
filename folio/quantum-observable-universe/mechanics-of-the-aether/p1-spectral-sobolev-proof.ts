import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-spectral-sobolev-sketch",
  sketch: true,
  of: "conj:q-spectral-sobolev",
  renamedFrom: ["prf:q-spectral-sobolev", "rem:q-spectral-sobolev-sketch"],
  title: "Spectral theory and Sobolev embedding of the $q$-Laplacian on $\\Omega^1(A)$",
  uses: ["conj:q-spectral-sobolev", "prop:q-integer-square-bounds"],
});
