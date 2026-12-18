import { proof } from "../../schema/builders";

export default proof({
  label: "prf:graded-hecke-energy-truncation-bound-sketch",
  sketch: true,
  of: "conj:graded-hecke-energy-truncation-bound",
  renamedFrom: ["prf:graded-hecke-energy-truncation-bound", "rem:graded-hecke-energy-truncation-bound-sketch"],
  title: "Graded Hecke energy truncation bound: $P_K(q)$ has at most $\\ell(K, q_0) + 1$ nonzero grades",
  uses: ["conj:graded-hecke-energy-truncation-bound"],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Was a proof block; the block it argued for is now `conj:graded-hecke-energy-truncation-bound` (owner: propagation runs both ways), so the argument is recorded as an interpretive sketch, not a proof." },
  ],
});
