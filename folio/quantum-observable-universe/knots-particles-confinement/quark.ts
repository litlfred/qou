import { definition } from "../../schema/builders";

export default definition({
  label: "def:quark",
  title: "Quark",
  tags: ["quark", "borromean", "strand-weight", "generation"],
  defines: ["quark", "antiquark"],
  lean: { ref: "qou:QOU.StandardModel.Particles.Quark", validation: "not_checked" },
  uses: ["def:up-quark", "def:down-quark", "def:antiparticle"],
});
