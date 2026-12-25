import { example } from "../../schema/builders";

export default example({
  interprets: "def:descent-involution",
  label: "ex:descent-involution-su2",
  title: "Descent projection for $\\mathrm{SU}(2)$",
  tags: ["su2", "descent", "involution", "equivariant"],
  uses: ["def:descent-involution", "ex:jet-prolongation-su2", "lem:descent"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Corrected (issue #18647, owner cards 2026-12-24): End(A_1) is infinite-dimensional, not 6-dimensional; 6 = 3 + 3 is the Lie algebra of the tangent group. The projection is the compression e_1 phi e_1, not a U(1) average." },
  ],
});
