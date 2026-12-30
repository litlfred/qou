import { definition } from "../../schema/builders";

export default definition({
  label: "def:mass-identity-C",
  lean: { ref: "qou:QOU.Torsion.MassIdentityC", validation: "not_checked" },
  title: "Archimedean realisation: nonabelian multiplicative integration",
  tags: ["archimedean", "mass", "multiplicative-integral", "yekutieli"],
  uses: [
    "meqou-foundations:ex:c-quantum-observable-universe",
    "def:mass-identity",
    "meqou-foundations:def:quantum-flatness",
  ],
  cites: [
    "yekutieli2015",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "The realisation of the categorical mass as a multiplicative integral is posited by this definition, not derived from def:mass-identity; the Stokes reduction is stated conditionally on the Kapranov–Yekutieli hypotheses.",
    },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration MassIdentityC is a structure recording archimedean mass data, a CR-compatible cycle and a non-negative integrand as fields; the identification of the categorical mass with Yekutieli's nonabelian multiplicative integral is not formalised.",
    },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Stating the Stokes identity in Lean needs the norms derived from a connection and a multiplicative integral. `ArchimedeanMassData` carries the categorical, multiplicative-integral and holonomy norms as independent real fields, so it cannot express the equalities; the relevant Lean declarations are refutations of the naive equalities.",
      see: "docs/audits/2026-09-06-q-analysis-uniqueness-axioms-are-false.md",
    },
  ],
});
