import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-hecke-eigenvalue-sketch",
  sketch: true,
  of: "conj:q-hecke-eigenvalue",
  renamedFrom: ["prf:q-hecke-eigenvalue", "rem:q-hecke-eigenvalue-sketch"],
  title: "$q$-Hecke eigenvalue determination",
  uses: ["conj:q-hecke-eigenvalue"],
  tags: ["geometric-langlands", "proof-sketch"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Sketch, not a proof (bean qou-skf0 triage, 2026-12-18). It relies on the q-Geometric Langlands conjecture or on the hypothesis (H-HKR); neither is proved." },
  ],
});
