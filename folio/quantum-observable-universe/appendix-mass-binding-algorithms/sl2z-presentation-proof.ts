import { proof } from "../../schema/builders";

export default proof({
  label: "prf:sl2z-presentation",
  title: "Proof: The presentation $\\mathrm{SL}(2, \\mathbb{Z}) = \\langle S, T \\mid S^4 = 1,\\ TSTST = S \\rangle$",
  uses: ["prop:sl2z-presentation"],
});
