import { proof } from "../../schema/builders";

export default proof({
  label: "prf:volume-from-rigidity",
  title: "Proof of Volume form from rigidity and symplectic self-duality",
  uses: ["lem:volume-from-rigidity", "conj:fibre-rank-naturality", "conj:fibre-polynomial-growth"],
});
