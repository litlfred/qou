import { conjecture } from "../../schema/builders";

/**
 * Threading link T(2,6) emerges from LP dual as optimal π configuration.
 */
export default conjecture({
  label: "conj:benzene-threading-emergence",
  renamedFrom: ["prop:benzene-threading-emergence"],
  lean: { ref: "qou:QOU.Observations.benzene_threading_emergence", validation: "not_checked" },
  title: "Threading link $T(2,6)$ emerges as the LP-optimal $\\pi$ configuration",
  uses: [
    "conj:q-integer-mass-formula",
    "def:benzene-molecular-braid",
    "conj:co2-lp-dual-binding",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body:
        "**Demoted from prop: to conj: (owner card 2026-12-07, \"Draft all fixes as PRs\").** " +
        "The selection of T(2,6) is the field `threading_minimises` of the Lean hypothesis class `BenzeneThreadingSelection`, which has no instance; the only computation is a table of experimental reference values. Positivity of the Alexander weight [3]_q is unconditional and is stated after the conjecture.",
    },
  ],
  tags: [
    "benzene",
    "threading-link",
    "delocalization",
    "LP-dual",
    "aromatic",
    "emergence",
  ],
  computation: {
    engine: "python",
    script: "computations/molecular_experimental_refs.py",
    witness: [
      "computations/molecular-experimental-refs.witness.json"
    ],
    status: "experimental",
  },
});
