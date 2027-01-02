import { definition } from "../../schema/builders";

export default definition({
  label: "def:kaon",
  title: "Kaon",
  tags: ["kaon", "meson", "hopf-link", "strange"],
  defines: ["kaon"],
  lean: { ref: "qou:QOU.StandardModel.Particles.kaonPlus", validation: "not_checked" },
  uses: ["def:categorical-meson", "def:pion", "def:strange-quark", "def:antiparticle"],
});
