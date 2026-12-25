import { example } from "../../schema/builders";

export default example({
  interprets: "prop:descent-eigenspaces",
  label: "ex:descent-eigenspaces-su2",
  title: "Descent eigenspaces for $\\mathrm{SU}(2)$",
  tags: ["su2", "descent", "eigenspaces", "involution"],
  uses: ["prop:descent-eigenspaces", "ex:descent-involution-su2"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Corrected (issue #18647, owner cards 2026-12-24): both eigenspaces are infinite-dimensional block spaces; the 3 + 3 count lives on Lie(T SU(2)). The U(1)-weight claim (desc weight 0, trans weights +-1) was false and is removed." },
  ],
});
