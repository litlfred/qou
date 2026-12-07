import { proof } from "../../schema/builders";

export default proof({
  label: "prf:garoufalidis-zagier-torsion-denominators",
  of: "thm:garoufalidis-zagier-torsion-denominators",
  title: "Proof of the torsion rescaling and the 4^k$ denominator law for _1$",
  uses: ["thm:garoufalidis-zagier-torsion-denominators", "thm:all-orders-saddle-and-knot-cut-separation"],
});
