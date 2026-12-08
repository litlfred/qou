import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-spectral-sobolev-sketch",
  renamedFrom: ["prf:q-spectral-sobolev"],
  interprets: "conj:q-spectral-sobolev",
  title: "Argument sketch for the spectral theory and Sobolev embedding of the $q$-Laplacian on $\\Omega^1(A)$",
  uses: ["conj:q-spectral-sobolev"],
});
