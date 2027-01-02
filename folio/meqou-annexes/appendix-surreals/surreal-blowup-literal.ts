import { remark } from "../../schema/builders";

export default remark({
  label: "rem:surreal-blowup-literal",
  title: "Every step of the surreal blow-up is a literal surreal object",
  interprets: "meqou-foundations:def:surreal-named-blowup-calculus",
  tags: [
    "surreal-numbers",
    "renormalisation",
    "blow-up",
    "standard-part",
  ],
  uses: [
    "meqou-foundations:def:surreal-named-blowup-calculus",
  ],
});
