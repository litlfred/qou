import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:torsion-rescaling-24k-denominators",
  renamedFrom: ["thm:garoufalidis-zagier-torsion-denominators"],
  title: "Reidemeister-torsion rescaling, the $24^k$ von Staudt--Clausen denominator law, and exponential--cumulant bridge for $4_1$",
  lean: { ref: "qou:QOU.Core.GaroufalidisZagierTorsionDenominators.garoufalidis_zagier_torsion_denominators", validation: "leanok" },
  proofs: ["prf:torsion-rescaling-24k-denominators"],
  uses: ["thm:all-orders-saddle-knot-cuts"],
  cites: ["garoufalidis2018", "garoufalidis-zagier2023", "dimofte-garoufalidis-2013", "zagier2010", "bettin-drappeau2019"],
  tags: ["kashaev-invariant", "figure-eight-knot", "reidemeister-torsion", "bernoulli-numbers", "cumulants"],
});
