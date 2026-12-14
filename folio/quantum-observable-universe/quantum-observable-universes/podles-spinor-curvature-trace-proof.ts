import { proof } from "../../schema/builders";

export default proof({
  label: "prf:podles-spinor-curvature-trace",
  title: "Proof that the Podleś spinor curvature keeps its classical trace but is not scalar",
  of: "prop:podles-spinor-curvature-trace",
  uses: ["prop:podles-spinor-curvature-trace"],
  cites: ["mesland-rennie2024"],
  lean: { ref: "qou:QOU.PodlesSpinorCurvature.podles_spinor_curvature_trace" },
});
