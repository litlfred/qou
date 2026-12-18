import { definition } from "../../schema/builders";

export default definition({
  label: "def:contact-affine-chart",
  defines: ["contact-affine-chart"],
  title: "Contact affine chart on $\\mathbb{P}(V)$",
  tags: ["projective", "affine-chart", "reeb", "contact"],
  lean: { ref: "qou:QOU.ContactAffineChart",
    validation: "not_checked",
  },
  uses: [
    "def:projective-line-object",
    "def:categorical-reeb",
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/contact-affine-chart-0.svg", blockIndex: 0, hash: "3081f2a1b61e" },
  ],

});
