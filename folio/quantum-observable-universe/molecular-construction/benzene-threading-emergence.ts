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
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): hypothesis class BenzeneThreadingSelection (no instance)" },
    {
      kind: "status",
      date: "2026-12-07",
      body:
        "**Open conjecture, tracked by bean `qou-vg0g`.** The selection claim is not proved; "+
        "the bean records what remains open.",
    },
  ],
});
