import { remark } from "../../schema/builders";

export default remark({
  label: "rem:glossary-categorical-transport",
  title: "Categorical transport equation",
  tags: ["glossary", "transport", "jet-bundle", "q-deformation"],
  uses: [
    "meqou-foundations:def:categorical-instanton",
    "meqou-foundations:def:categorical-q-ext-deriv",
    "meqou-foundations:def:categorical-jet",
  ],
  defines: ["categorical-transport"],
  lean: { ref: "qou:QOU.CategoricalTransport",
    validation: "leanok",
  },
  rendered: [
    { mime: "image/svg+xml", url: "rendered/glossary-categorical-transport-0.svg", blockIndex: 0, hash: "ac5214d41dae" },
    { mime: "image/svg+xml", url: "rendered/glossary-categorical-transport-1.svg", blockIndex: 1, hash: "64f2738a4159" },
  ],
});
