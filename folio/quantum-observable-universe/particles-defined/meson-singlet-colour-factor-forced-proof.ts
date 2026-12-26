import { proof } from "../../schema/builders";

export default proof({
  label: "prf:meson-singlet-colour-factor-forced",
  of: "prop:meson-singlet-colour-factor-forced",
  title: "Proof of the ribbon axioms applied to the colour object force the Hopf meson's singlet colour factor: m cubed times q to the sixteenth is one",
  lean: { ref: "qou:QOU.StandardModel.MesonSingletTwistForced.dim_eq_q3" },
  uses: ["prop:meson-singlet-colour-factor-forced"],
});
