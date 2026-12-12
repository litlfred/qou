import { remark } from "../../schema/builders";

export default remark({
  label: "rem:lichnerowicz-q-correction",
  interprets: "rem:categorical-lichnerowicz-reduction",
  title:
    "The $\\tfrac14\\mathrm{Sc}_q$ correction term and its conjectured vanishing on the Bring background",
  tags: ["lichnerowicz", "q-laplacian", "q-anomaly", "scalar-curvature"],
  uses: [
    "rem:categorical-lichnerowicz-reduction",
    "conj:categorical-lichnerowicz",
    "rem:q-laplacian-expansion",
    "ex:categorical-reeb-brings",
  ],
});
