import { remark } from "../../schema/builders";

export default remark({
  label: "rem:volume-form-stationary-scope",
  title: "What the stationary principle says in each degree",
  interprets: "thm:volume-form-stationary",
  uses: ["thm:volume-form-stationary", "def:fundamental-object"],
  cites: ["dubois-violette2007-multilinear"],
  tags: ["fundamental-strand", "volume-form", "action", "scope"],
});
