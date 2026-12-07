import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-schur-weyl-duality",
  title: "Quantum Schur--Weyl duality between $\\mathcal{U}_q(\\mathfrak{gl}_N)$ and $H_n(q)$",
  cites: ["jimbo1986"],
  tags: ["schur-weyl", "jimbo", "hecke-algebra", "quantum-group", "classical"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-01", body: "Lean pending: needs the R-TL front (F20): the $N$-dimensional Jimbo action of $H_n(q)$ and the $\\mathcal{U}_q(\\mathfrak{gl}_N)$ commutant. Tracked in bean 6x1q." },
  ],
});
