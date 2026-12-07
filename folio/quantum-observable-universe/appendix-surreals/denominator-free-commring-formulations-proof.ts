import { proof } from "../../schema/builders";

export default proof({
  label: "prf:denominator-free-commring-formulations",
  of: "thm:denominator-free-commring-formulations",
  title: "Proof of the denominator-free commutative-ring formulations",
  uses: ["thm:denominator-free-commring-formulations", "thm:garoufalidis-zagier-torsion-denominators", "thm:huygens-abel-catalan-period-bridge", "thm:all-orders-saddle-and-knot-cut-separation"],
});
