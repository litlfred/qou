import { definition } from "../../schema/builders";

export default definition({
  label: "def:strange-quark",
  title: "Strange quark",
  tags: ["quark", "strange", "generation"],
  defines: ["strange-quark"],
  lean: { ref: "qou:QOU.StandardModel.Particles.strangeQuark", validation: "not_checked" },
  uses: ["def:quark", "def:nuclear-isospin"],
});
