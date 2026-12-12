import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:toffoli-hadamard-universality",
  title: "Toffoli and Hadamard are universal for quantum computation",
  tracking: ["qou-12h1"],
  provedIn: { cite: "shi2002", locator: "Thm. 1.2 (see also aharonov2003, Thm. 1)" },
  cites: ["shi2002", "aharonov2003"],
  tags: ["toffoli", "hadamard", "quantum-universality", "quantum-circuit", "classical"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-01", body: "Lean pending: needs quantum-circuit types (no front yet). Tracked in bean xa8x." },
  ],
});
