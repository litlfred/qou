import { proof } from "../../schema/builders";

export default proof({
  label: "prf:yekutieli-leading-coefficient",
  title: "Proof that obstruction equals the leading Chebyshev coefficient",
  uses: [
    "lem:yekutieli-leading-coefficient",
    "prop:categorical-dq-squared",
    "def:quantum-characteristic-classes",
    "lem:chebyshev-degree-genus",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Owner, 2026-12-23, card \"Restate the lifting proposition so that every part is proved?\": \"Split it into two theorems\". The central extensions are no longer attributed to the brane tower." },
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration has exactly this structure: it proves the non-vanishing of $\\kappa_{\\mathrm{raw}}$ for $q\\neq1$, the monicity of the Chebyshev family, and the extraction of the leading coefficient, and it takes the Stokes expansion and the normalisation $\\kappa_{\\mathrm{raw}}=1$ as the two fields of a class. Those two fields are the hypothesis and the normalisation of the statement." },
  ],
});
