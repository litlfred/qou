import { example } from "../../schema/builders";

export default example({
  interprets: "lem:descent",
  label: "ex:descent-lemma-su2",
  title: "Descent lemma for $\\mathrm{SU}(2)$",
  tags: ["su2", "descent", "surjectivity"],
  uses: ["lem:descent", "ex:recursive-brane-tower-su2", "ex:jet-prolongation-su2", "ex:descent-involution-su2"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Corrected (issue #18647, owner cards 2026-12-24): the endomorphism spaces are infinite-dimensional; 6 = 3 + 3 is Lie(T SU(2)). The unproved SU_q(2) sentence is removed." },
  ],
});
