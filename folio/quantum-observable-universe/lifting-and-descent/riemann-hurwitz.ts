import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:riemann-hurwitz",
  title: "Riemann--Hurwitz formula for a holomorphic map of compact Riemann surfaces",
  lean: { ref: "qou:BranchedCover.Cover.riemann_hurwitz_of_connected", validation: "leanok" },
  uses: [],
  provedIn: { cite: "forster1981", locator: "Thm. 17.14" },
  tracking: ["qou-vfmg"],
  cites: ["forster1981"],
  tags: ["riemann-hurwitz", "ramification", "branched-covering", "classical"],
  authorNotes: [
    { kind: "note", date: "2026-12-22", body: "Lean (bean qou-vfmg): the formula is proved for every branched covering of closed combinatorial surfaces with connected base (or constant number of sheets), with multiplicity at each vertex and face and no group action assumed; the sphere case is Cover.riemann_hurwitz_sphere. The step not in Lean is that a non-constant holomorphic map of compact Riemann surfaces becomes such a covering after triangulating the target with the branch points among the vertices. For the holomorphic statement the citation of Forster therefore stays as the proof." },
    { kind: "note", date: "2026-12-11", body: "Case (c), owner card 2026-12-11 (\"Split: prove, cite, remark\" for thm:qu-to-qou): item 4 of thm:qu-to-qou cites this lemma. Forster Thm. 17.14 states 2g − 2 = b + n(2g' − 2) for a non-constant holomorphic n-sheeted map of compact Riemann surfaces of genera g, g' with total branching order b; with χ = 2 − 2g this is the form stated here. Lean formalisation: bean qou-vfmg." },
  ],
});
