import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:unitarity-leaves-frobenius-sign-open",
  title: "Categorical unitarity does not fix the sign or definiteness of a Frobenius pairing",
  lean: { ref: "qou:QOU.IndefinitePairing.unitarity_does_not_fix_positivity_every_item" },
  uses: [
    "meqou-foundations:def:frobenius-hopf-aether",
    "prop:haar-state-thermal-reflection-positivity",
    "prop:haploid-aether-q-system-uqrep",
  ],
  cites: ["wenzl1988", "neshveyev-tuset2014-cqg", "woronowicz1988"],
  tags: ["wenzl-positivity", "frobenius-pairing", "counterexample", "categorical"],
});
