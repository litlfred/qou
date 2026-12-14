import { definition } from "../../schema/builders";

export default definition({
  label: "def:involutive-structure",
  defines: ["involutive-structure"],
  title: "Involutive structure ($\\ast$-structure)",
  lean: { ref: "qou:QOU.InvolutiveStructure",
    validation: "not_checked",
  },
  uses: ["def:rigid-monoidal-category"],
  examples: ["ex:involutive-structure-example", "ex:dagger-su2"],
  tags: ["category-theory", "involutive"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/involutive-structure-0.svg", blockIndex: 0, hash: "da85a3329a1e" },
    { mime: "image/svg+xml", url: "rendered/involutive-structure-1.svg", blockIndex: 1, hash: "da7c73b14216" },
    { mime: "image/svg+xml", url: "rendered/involutive-structure-2.svg", blockIndex: 2, hash: "a28d10b3f9e3" },
  ],

});
