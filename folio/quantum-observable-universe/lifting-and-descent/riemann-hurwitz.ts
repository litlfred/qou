import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:riemann-hurwitz",
  title: "Riemann--Hurwitz formula for a holomorphic map of compact Riemann surfaces",
  uses: [],
  provedIn: { cite: "forster1981", locator: "Thm. 17.14" },
  tracking: ["qou-vfmg"],
  cites: ["forster1981"],
  tags: ["riemann-hurwitz", "ramification", "branched-covering", "classical"],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Case (c), owner card 2026-12-11 (\"Split: prove, cite, remark\" for thm:qu-to-qou): item 4 of thm:qu-to-qou cites this lemma. Forster Thm. 17.14 states 2g − 2 = b + n(2g' − 2) for a non-constant holomorphic n-sheeted map of compact Riemann surfaces of genera g, g' with total branching order b; with χ = 2 − 2g this is the form stated here. Lean formalisation: bean qou-vfmg." },
  ],
});
