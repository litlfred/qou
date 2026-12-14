import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:podles-spinor-curvature-trace",
  title:
    "On the Podleś sphere the spinor curvature keeps its classical trace but is not scalar for $q \\neq 1$",
  lean: {
    ref: "qou:QOU.PodlesSpinorCurvature.podles_spinor_curvature_trace",
    validation: "not_checked",
  },
  uses: [],
  cites: ["podles1987", "majid2005", "mesland-rennie2024"],
  tags: ["lichnerowicz", "weitzenbock", "podles-sphere", "spinor-curvature", "q-deformation"],
});
