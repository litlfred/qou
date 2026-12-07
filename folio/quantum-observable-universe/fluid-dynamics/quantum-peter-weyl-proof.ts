import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-peter-weyl",
  title: "Proof of Quantum Peter--Weyl theorem: completeness of the $\\mathrm{SU}_q(2)$ eigenbasis",
  uses: ["thm:quantum-peter-weyl"],
  cites: ["woronowicz1987", "klimyk-schmudgen1997"],
});
