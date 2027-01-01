import { definition } from "../../schema/builders";

export default definition({
  label: "def:rigid-monoidal-category",
  defines: ["rigid-monoidal-category"],
  title: "Rigid monoidal category",
  tags: ["category-theory", "monoidal"],
  lean: { ref: "qou:QOU.RigidMonoidalCategory",
    validation: "not_checked",
  },
  uses: ["def:snake-identity", "meqou-annexes:rem:glossary-no-quasi-zeros"],
  examples: ["ex:rigid-monoidal-vect"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/rigid-monoidal-category-0.svg", blockIndex: 0, hash: "fa6419e46ffb" },
  ],

});
