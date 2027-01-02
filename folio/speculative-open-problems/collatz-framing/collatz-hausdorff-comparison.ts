import { remark } from "../../schema/builders";

export default remark({
  label: "rem:collatz-hausdorff-comparison",
  title: "Heuristic comparison between the Hausdorff recurrence and real-$q$ Collatz step ratios",
  interprets: "conj:q-collatz",
  uses: [
    "sec:collatz-intro",
    "conj:q-collatz",
    "rem:collatz-contact-boundary",
    "meqou-geometry-and-mass:rem:hausdorff-dimension-recurrence",
    "meqou-geometry-and-mass:def:operational-entropy",
  ],
  tags: ["collatz", "hausdorff-recurrence", "heuristic"],
});
