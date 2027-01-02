import { proof } from "../../schema/builders";

export default proof({
  label: "prf:alexander-theorem",
  of: "prop:alexander-theorem",
  title: "Proof that every oriented link is a closed braid",
  uses: ["prop:alexander-theorem", "def:polygonal-link-type"],
  cites: ["alexander1923", "birman1974"],
  lean: { ref: "qou:QOU.MathlibExt.PL.GeomBraid.alexanderTheorem_linkTypes", validation: "leanok" },
});
