import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:ccg-cosimplicial-identities",
  label: "rem:ccg-cosimplicial-identities-remark",
  title: "Prolongation and descent are not a coface and a codegeneracy",
  uses: ["def:ccg-cosimplicial-identities", "lem:descent", "prop:tangent-cosimplicial-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Replaces the claim that every case of the identities, the mixed ones included, reduces to disjoint-support commutation or to $\\mathfrak{d}_{n+1} \\circ \\ell_n = \\mathrm{id}$. That claim is false when $\\Omega^1_{A/R} \\ne 0$ (owner card 2026-12-22, \"Restate with the working maps\")." },
  ],
});
