import { definition } from "../../schema/builders";

export default definition({
  label: "def:quark",
  title: "Quark",
  tags: ["quark", "borromean", "strand-weight", "generation"],
  defines: ["quark", "antiquark", "charm-quark", "bottom-quark", "top-quark"],
  lean: { ref: "qou:QOU.StandardModel.Particles.Quark", validation: "not_checked" },
  uses: ["def:nuclear-isospin", "def:up-quark", "def:down-quark", "def:strange-quark", "def:antiparticle"],
});
