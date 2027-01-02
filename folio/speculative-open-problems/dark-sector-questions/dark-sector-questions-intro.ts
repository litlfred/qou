import { introduction } from "../../schema/builders";

export default introduction({
  label: "sec:dark-sector-questions-intro",
  uses: ["meqou-standard-model:def:standard-model", "meqou-standard-model:thm:koszul-uv-cutoff-and-all-six-unwanted-terms", "thm:generic-qou-supertrace-diophantine-and-veltman"],
  cites: ["leitner2026"],
  tags: ["dark-sector", "supertrace"],
});
