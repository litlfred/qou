import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tannaka-krein-reconstruction",
  title:
    "Tannaka--Krein reconstruction of the quantum gauge group",
  cites: ["woronowicz1988", "deligne1990", "kassel1995"],
  tags: ["tannaka-krein", "reconstruction", "hopf-algebra", "fibre-functor"],
  proofs: ["prf:tannaka-krein-reconstruction"],
  lean: { ref: "qou:QOU.tannaka_krein_reconstruction",
    validation: "not_checked",
  },
  uses: ["prop:braiding-eigenvalue-extraction", "def:quantum-su2", "def:quantum-observable-universe"],
});
