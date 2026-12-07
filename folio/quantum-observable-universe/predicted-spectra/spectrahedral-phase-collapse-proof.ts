import { proof } from "../../schema/builders";

export default proof({
  label: "prf:spectrahedral-phase-collapse",
  title: "Proof of spectrahedral collapse at the auxiliary Gram pencil",
  uses: ["prop:spectrahedral-phase-collapse"],
  lean: {
    ref: "qou:QOU.Archimedean.spectrahedral_phase_collapse",
    validation: "not_checked",
  },
});
