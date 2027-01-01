import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:haploid-aether-q-system-uqrep",
  renamedFrom: ["prop:haploid-aether-q-system", "conj:wenzl-positivity-implies-aether-positivity", "conj:wenzl-positivity-implies-substrate-positivity"],
  title: "Equivalence of haploid Frobenius--Hopf aethers in $\\mathrm{Rep}\\,\\mathrm{SU}_q(2)$ with standard Q-systems",
  uses: [
    "meqou-foundations:def:frobenius-hopf-aether",
    "prop:haar-state-thermal-reflection-positivity",
  ],
  cites: [
    "carpi-gaudio-giorgetti-hillier2023",
    "giorgetti-yuan-zhao2024",
    "woronowicz1988",
    "wenzl1988",
  ],
  lean: { ref: "qou:QOU.OperatorAlgebra.haploid_exists_isStandardQSystem_uqRep", validation: "leanok" },
  tags: ["c-star-frobenius", "q-system", "wenzl-positivity", "operator-algebra"],
});
