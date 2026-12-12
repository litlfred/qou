import { remark } from "../../schema/builders";

export default remark({
  label: "rem:twist-casimir-origin",
  title: "Where the twist exponent and the spin–spin jet come from",
  interprets: "prop:dirac-square-varying-parameter",
  cites: ["kassel1995", "egno2015", "chari1994guide"],
  uses: ["def:quantum-universe", "prop:dirac-square-varying-parameter"],
  tags: ["twist", "casimir", "sl2", "cartan", "pre-transcription", "heuristic"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-12",
      body:
        "Owner request 2026-12-12 (relayed): Lean-prove the twist/Casimir/Cartan assertions and restate 'Cartan subalgebra' in braided monoidal terms. Statuses and Lean names: docs/audits/2026-12-12-twist-casimir-cartan-braided-terms.md. Not machine-validated by the pipeline (platform clone not set up in the authoring container); registered after dirac-operator-origin-remark.",
    },
  ],
});
