import { definition } from "../../schema/builders";

export default definition({
  label: "def:su2-basis",
  defines: ["su2-basis"],
  lean: { ref: "qou:QOU.StandardModel.PathIntegrals.SU2Basis", validation: "not_checked" },
  title: "$\\mathfrak{su}(2)$ basis",
  tags: ["lie-algebra", "su2"],
  uses: [],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/su2-basis-0.svg", blockIndex: 0, hash: "d74c2c41b2de" },
    { mime: "image/svg+xml", url: "rendered/su2-basis-1.svg", blockIndex: 1, hash: "3fa357112497" },
  ],

});
