import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:descended-integrand-density",
  title: "When the descended integrand is the integrand of the descended cycle",
  lean: { ref: "qou:QOU.MassTheory.DescendedIntegrand.descent_iff_density" },
  proofs: ["prf:descended-integrand-density"],
  uses: ["lem:topological-mass-cat-descended", "def:mass-identity"],
  tags: ["descent", "mass", "frobenius-form"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "New (bean qou-y6b1): it replaces the bare hypothesis (D) of lem:topological-mass-cat-descended by a condition on the Frobenius forms. Audit: docs/audits/2026-12-27-descended-mass-integrand.md." },
  ],
});
