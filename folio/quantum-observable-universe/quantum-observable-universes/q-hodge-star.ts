import { definition } from "../../schema/builders";

export default definition({
  label: "def:q-hodge-star",
  defines: ["q-hodge-star"],
  title: "$q$-Hodge star",
  tags: ["hodge-star", "deformation"],
  lean: { ref: "qou:QOU.QHodgeStar",
    validation: "not_checked",
  },
  uses: ["def:categorical-hodge-star", "def:aether-parameter"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/q-hodge-star-0.svg", blockIndex: 0, hash: "2547ef7bd736" },
  ],

});
