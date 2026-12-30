import { proof } from "../../schema/builders";

export default proof({
  label: "prf:meson-em-sinh-closed-form",
  title: "Proof of the closed form of the sinh-channel factor $1 + \\hbar_q - \\hbar_q^2/2 = (3q^2 - 1)/(2q^2)$",
  lean: { ref: "qou:QOU.BraidKnot.meson_EM_every_item" },
  uses: ["prop:meson-em-sinh-closed-form"],
});
