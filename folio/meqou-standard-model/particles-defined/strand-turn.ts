import { definition } from "../../schema/builders";

export default definition({
  label: "def:strand-turn",
  title: "Turn of two strands and full twist of three",
  tags: ["braid-group", "full-twist", "turn"],
  defines: ["strand-turn", "three-strand-full-twist"],
  lean: { ref: "qou:QOU.StandardModel.Particles.SectorTwists.turn", validation: "not_checked" },
  uses: ["def:particle-conjugacy-class"],
});
