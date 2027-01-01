import { proof } from "../../schema/builders";

export default proof({
  label: "prf:figure-eight-branching-rule",
  title: "Proof of Figure-eight character from Young's lattice branching multiplicities",
  uses: ["prop:figure-eight-branching-rule"],
  authorNotes: [
    { kind: "note", body: "The figure-eight braid is $(\\sigma_0\\sigma_1^{-1})^2$, with $\\chi(\\cdot,[2,1]) = h^4+2h^2-1$; the word $\\sigma_0\\sigma_1^{-1}\\sigma_0^{-1}\\sigma_1$ is conjugate to $\\sigma_0^{-1}\\sigma_1$ and closes to the unknot. The formula is checked numerically against the seminormal matrices for all 191 partitions with $3 \\le k \\le 11$ (max deviation $3.4\\times10^{-13}$ at $q = 1.37$)." },
  ],
});
