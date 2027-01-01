import { introduction } from "../../schema/builders";

export default introduction({
  label: "sec:sm-truncation",
  uses: [
    "meqou-foundations:prop:levi-grading-fermat-cubic",
    "meqou-foundations:prop:exclusion-channel-exterior-square",
    "meqou-foundations:prop:odd-rank-exterior-chirality",
  ],
  meta: { position: "opening" },
});
