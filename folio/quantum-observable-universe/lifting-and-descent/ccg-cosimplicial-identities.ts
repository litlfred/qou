import { definition } from "../../schema/builders";

export default definition({
  label: "def:ccg-cosimplicial-identities",
  defines: ["ccg-cosimplicial-identities"],
  lean: { ref: "qou:CosimplicialIdentities", validation: "not_checked" },
  title: "Cosimplicial identities",
  tags: ["cosimplicial", "face", "degeneracy"],
  uses: [],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Restated for arbitrary maps, with the mixed identities written out (owner card 2026-12-22, \"Restate with the working maps\"; bean qou-0xu7). The previous text said that the composites of jet prolongation and descent with \u010cech face and degeneracy maps satisfy the identities, which is false when $\\Omega^1_{A/R} \\ne 0$. The previous Lean reference `QOU.LiftingDescent.ccg_cosimplicial_identities` compares only the levels of the maps and stays in the library. The Lean structure `CosimplicialIdentities` (module `MathlibExt.CosimplicialIdentities`) states the six cases with indices shifted so that no subtraction occurs." },
  ],
});
