import { remark } from "../../schema/builders";

export default remark({
  label: "rem:standard-part-classical-limit",
  title: "Standard-part as the exact classical-limit substitute",
  tags: [
    "archimedean-bridge",
    "surreal-numbers",
    "standard-part",
    "classical-limit",
    "jackson-derivative",
    "archimedean",
  ],
  interprets: "meqou-foundations:def:surreal-standard-part-functor",
  uses: ["meqou-foundations:def:surreal-birthday-grading"],
});
