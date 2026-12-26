import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mueger-centre-spin-label-model",
  of: "prop:mueger-centre-spin-label-model",
  title: "Proof of in the spin-label model the Müger centre is trivial at generic q, everything at q equal to one, and at level k the simple current is Tannakian exactly when four divides k",
  lean: { ref: "qou:QOU.StandardModel.FreezeOut.level_twist_trivial_iff" },
  uses: ["prop:mueger-centre-spin-label-model"],
});
