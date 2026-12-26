import { proof } from "../../schema/builders";

export default proof({
  label: "prf:koide-from-fibre-dimension",
  of: "prop:koide-from-fibre-dimension",
  title: "Proof of koide's quotient from the dimension assigned to the spin-one-half fibre: two thirds exactly when the dimension squared is four",
  lean: { ref: "qou:QOU.StandardModel.KoideFibreDimension.koide_two_thirds_iff" },
  uses: ["prop:koide-from-fibre-dimension"],
});
