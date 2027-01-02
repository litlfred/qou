import { remark } from "../../schema/builders";

export default remark({
  label: "rem:geometry-of-incompleteness-horizon-reading",
  interprets: "meqou-geometry-and-mass:thm:geometry-of-incompleteness",
  title: "The horizon reading of incompleteness",
  uses: ["meqou-geometry-and-mass:thm:geometry-of-incompleteness", "meqou-geometry-and-mass:def:jet-horizon"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Split from thm:geometry-of-incompleteness by the result-completeness drain (standing rule 2026-12-11, item 3): the identification of inaccessible degree-0 data with a nonempty jet horizon V(h), Gamma(H, A_0) = 0, and with a black-hole event horizon was stated in the theorem but not proved (the Lean file calls it the framework's degree-0 reading). It is kept here as interpretation." },
  ],
  tags: ["incompleteness", "jet-horizon", "interpretation", "information-theory"],
});
