import { remark } from "../../schema/builders";

export default remark({
  label: "rem:computational-horizon-remark",
  title: "The computational horizon as a jet horizon on the resolution tree",
  interprets: "meqou-geometry-and-mass:def:computational-horizon",
  tags: ["definition-commentary"],
  uses: [
    "meqou-geometry-and-mass:def:computational-horizon",
  ],
});
