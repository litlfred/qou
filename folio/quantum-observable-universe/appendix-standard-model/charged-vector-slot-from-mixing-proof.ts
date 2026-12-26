import { proof } from "../../schema/builders";

export default proof({
  label: "prf:charged-vector-slot-from-mixing",
  of: "prop:charged-vector-slot-from-mixing",
  title: "Proof of if the charged vector boson is lighter than the neutral one and the mass map increases with twist, the charged boson sits on the four-crossing slot, at either root of the loop equation",
  lean: { ref: "qou:QOU.StandardModel.WZMassFromLoop.charged_slot_forced_either_root" },
  uses: ["prop:charged-vector-slot-from-mixing"],
});
