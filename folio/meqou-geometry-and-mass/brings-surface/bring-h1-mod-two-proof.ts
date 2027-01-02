import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-h1-mod-two",
  title: "Proof of the first cohomology of the Bring map over a ring with 2 = 0",
  uses: ["prop:bring-h1-mod-two"],
  lean: { ref: "qou:QOU.BringsSurface.BringH1ModTwo.bring_h1_mod_two_every_item" },
});
