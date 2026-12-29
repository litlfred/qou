import { example } from "../../schema/builders";

export default example({
  interprets: "lem:volume-from-rigidity",
  label: "ex:su2-volume-from-rigidity",
  lean: { ref: "qou:MathlibExt.DeterminantVolume.plane_every_item" },
  title: "$\\mathrm{SU}(2)$ volume form from the lemma",
  uses: ["lem:volume-from-rigidity", "ex:qou-su2"],
  tags: ["su2", "volume"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elxw. Lean: MathlibExt/DeterminantVolume.lean, over every commutative ring and in every rank." },
  ],
});
