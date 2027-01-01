import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:oriented-closed-braid-winding-form",
  renamedFrom: ["prop:winding-form"],
  title: "Torus weight and non-vanishing of the oriented closed-braid winding form in $\\mathcal{O}_q(\\mathrm{SL}_2)$",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.WindingForm.winding_form",
    validation: "leanok",
  },
  uses: ["meqou-foundations:def:reeb-time-loop", "meqou-foundations:def:reeb-thermal-circle"],
  proofs: ["prf:oriented-closed-braid-winding-form"],
  tags: ["winding-form", "quantum-group", "oriented-braid"],
});
