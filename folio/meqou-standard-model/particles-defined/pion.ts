import { definition } from "../../schema/builders";

export default definition({
  label: "def:pion",
  cites: ["lattes-muirhead-occhialini-powell1947"],
  title: "Pion",
  tags: ["pion", "meson", "hopf-link"],
  defines: ["pion"],
  lean: { ref: "qou:QOU.StandardModel.Particles.pionPlus", validation: "not_checked" },
  uses: ["def:categorical-meson", "def:quark", "def:antiparticle", "def:labelled-mass-trace"],
});
