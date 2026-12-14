import { remark } from "../../schema/builders";

export default remark({
  label: "rem:quantum-peter-weyl-sketch",
  renamedFrom: ["prf:quantum-peter-weyl"],
  interprets: "conj:quantum-peter-weyl",
  title: "Argument sketch for the quantum Peter--Weyl theorem for $\\mathrm{SU}_q(2)$",
  uses: ["conj:quantum-peter-weyl"],
  cites: ["woronowicz1987", "klimyk-schmudgen1997"],
});
