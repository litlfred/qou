import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-peter-weyl-sketch",
  of: "prop:quantum-peter-weyl",
  renamedFrom: ["prf:quantum-peter-weyl", "rem:quantum-peter-weyl-sketch"],
  title: "Quantum Peter--Weyl theorem for $\\mathrm{SU}_q(2)$",
  uses: ["prop:quantum-peter-weyl", "conj:quantum-peter-weyl-casimir"],
  cites: ["woronowicz1987", "klimyk-schmudgen1997"],
});
