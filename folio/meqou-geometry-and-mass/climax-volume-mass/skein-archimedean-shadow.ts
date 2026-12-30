import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:rem:r-matrix-braiding",
  label: "rem:skein-archimedean-shadow",
  title: "Skein relations as an archimedean shadow",
  tags: ["skein-relations", "jones-polynomial", "r-matrix"],
  uses: [
    "meqou-foundations:rem:r-matrix-braiding",
    "meqou-foundations:prop:braid-action-tensor",
  ],
});
