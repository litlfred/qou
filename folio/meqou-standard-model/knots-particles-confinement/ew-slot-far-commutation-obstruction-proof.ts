import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ew-slot-far-commutation-obstruction",
  title: "The far-commuting slots cannot carry the non-abelian bracket",
  uses: ["prop:ew-slot-far-commutation-obstruction"],
  lean: { ref: "qou:QOU.ParticleInteractions.su2L_nonabelianness_not_in_slot_subalgebra" },
});
