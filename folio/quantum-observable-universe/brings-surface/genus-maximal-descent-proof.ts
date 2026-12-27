import { proof } from "../../schema/builders";

export default proof({
  label: "prf:genus-maximal-descent",
  title: "Proof of Genus of the one-complex-dimensional descent",
  uses: ["prop:genus-maximal-descent"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration takes the relation $\\chi=2(1-g)$, the value $\\chi=-6$ and Hurwitz's inequality as hypotheses, and derives $g=4$ and the bound $252$ from them." },
  ],
  citedSteps: [{ cite: "hurwitz1892" }],
});
