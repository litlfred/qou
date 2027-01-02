import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:meson-pair-state",
  title: "The charged pion and the charged kaon have the same state",
  lean: { ref: "qou:QOU.StandardModel.Particles.MesonPairState.meson_pair_state", validation: "not_checked" },
  uses: ["def:categorical-meson", "def:quark", "def:strange-quark"],
  tags: ["meson", "pion", "kaon", "singlet", "triplet", "generation"],
});
