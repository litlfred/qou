import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-weight-multiplicities",
  title: "Highest-weight modules of $\\mathcal{U}_q(\\mathfrak{g})$ have the weight multiplicities of $\\mathfrak{g}$",
  cites: ["rosso1988", "chari1994guide"],
  tags: ["drinfeld-jimbo", "highest-weight", "weight-multiplicity", "classical", "quantum-group"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-01", body: "Lean pending: needs highest-weight module types for $\\mathcal{U}_q(\\mathfrak{g})$ (Verma modules and their integrable quotients); no front yet. Tracked in bean 07pq." },
  ],
});
