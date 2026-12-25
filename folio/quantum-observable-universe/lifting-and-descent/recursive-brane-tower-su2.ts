import { example } from "../../schema/builders";

export default example({
  interprets: "def:recursive-brane-tower",
  label: "ex:recursive-brane-tower-su2",
  title: "Brane tower for $\\mathrm{SU}(2)$",
  tags: ["su2", "brane-tower", "jet-bundle"],
  uses: ["def:recursive-brane-tower", "ex:jet-prolongation-su2"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Corrected (issue #18647, owner cards 2026-12-24): the tower uses iterated tangent groups T^n SU(2) (dimension 3 * 2^n), not first-order jets, and it does not stabilise." },
  ],
});
