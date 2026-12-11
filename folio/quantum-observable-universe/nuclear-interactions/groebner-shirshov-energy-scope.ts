import { remark } from "../../schema/builders";

export default remark({
  label: "rem:groebner-shirshov-energy-scope",
  interprets: "thm:groebner-shirshov-energy",
  title: "Scope of the word-length functional",
  uses: ["thm:groebner-shirshov-energy", "def:archimedean-realization-functor"],
  tags: ["groebner-shirshov", "archimedean", "beta-decay", "word-length"],
});
