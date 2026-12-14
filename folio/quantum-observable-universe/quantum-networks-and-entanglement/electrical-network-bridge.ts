import { remark } from "../../schema/builders";

export default remark({
  label: "rem:electrical-network-bridge",
  interprets: "prop:kron-reduction",
  title: "Ladders, the colour tower and Bring's graph as Kron reductions",
  uses: ["prop:kron-reduction", "prop:kron-tower-resistance", "rem:colour-tower-ladder", "prop:bring-discrete-sunset"],
  cites: ["baez-fong2018", "lam-pylyavskyy2015"],
  tags: ["electrical-network", "kron-reduction", "continued-fraction", "brings-surface"],
  lean: { ref: "qou:MathlibExt.Electrical.Ladder.ladder_step_starMesh" },
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-30",
      body:
        "Front F7 (epic qou-mfx2). Lean, sorry-free: `MathlibExt/Electrical/LadderContinuedFraction.lean` (`ladder_step_starMesh`, `ratio_step`), `QOU/BringsSurface/BringRefinementTower.lean` (`QOU.Brings.Electrical.bring_tower_edge`). The block `rem:colour-tower-ladder` stays in the braids chapter; it is cross-referenced here and not edited.",
    },
  ],
});
