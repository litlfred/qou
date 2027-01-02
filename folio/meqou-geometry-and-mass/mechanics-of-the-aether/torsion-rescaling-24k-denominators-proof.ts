import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torsion-rescaling-24k-denominators",
  renamedFrom: ["prf:garoufalidis-zagier-torsion-denominators"],
  title: "Proof of the $4_1$ Reidemeister-torsion $24^k$ denominator law and cumulant bridge",
  of: "thm:torsion-rescaling-24k-denominators",
  uses: ["thm:torsion-rescaling-24k-denominators"],
});
