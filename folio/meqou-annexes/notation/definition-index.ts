import { introduction } from "../../schema/builders";

export default introduction({
  label: "prose:definition-index",
  // No label here: the enclosing section already uses `sec:definition-index`.
  meta: { position: "opening", indexType: "definitions" },
});
