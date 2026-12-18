import { remark } from "../../schema/builders";

export default remark({
  label: "rem:lichnerowicz-q-correction",
  interprets: "rem:categorical-lichnerowicz-reduction",
  title:
    "The curvature term $c(R^q_\\nabla)$ of the categorical Lichnerowicz conjecture",
  tags: ["lichnerowicz", "q-laplacian", "q-anomaly", "scalar-curvature"],
  uses: [
    "rem:categorical-lichnerowicz-reduction",
    "conj:categorical-lichnerowicz",
    "rem:q-laplacian-expansion",
    "ex:categorical-reeb-brings",
    "prop:podles-spinor-curvature-trace",
  ],
});
