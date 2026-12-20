import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:drinfeld-kohno-theorem",
  title: "The Drinfeld--Kohno theorem: the monodromy of the Knizhnik--Zamolodchikov connection is the $R$-matrix representation",
  tracking: ["qou-86jb"],
  provedIn: { cite: "kassel1995", locator: "Thm. XIX.4.2 (after Kohno 1987 and Drinfeld 1990)" },
  cites: ["kohno1987", "drinfeld1990", "kassel1995"],
  tags: ["drinfeld-kohno", "kz-connection", "monodromy", "r-matrix", "classical"],
  authorNotes: [
    { kind: "status", date: "2026-12-20", body: "Flatness is formalised, the monodromy comparison is not. `KZHolonomy.kzOp_commute` (`lean/MathlibExt/KZHolonomy/GaudinCommute.lean`) proves $[\\omega(u), \\omega(v)] = 0$ at every configuration of distinct points, over any field of characteristic $0$, for residues $\\Omega_{\\alpha\\beta} = \\rho(\\alpha\\,\\beta) - c$ coming from any representation $\\rho$ of the symmetric group. With the trace-form normalisation, the Casimir of $\\mathfrak{sl}_2$ on $\\mathbb{C}^2 \\otimes \\mathbb{C}^2$ is $P - \\tfrac12$, so this covers the defining module $V = \\mathbb{C}^2$. The symmetric-group invariance is `kzOp_equivariant`, and the infinitesimal braid relations are in `AlgebraicCurvatureAndBraidPerm.lean`. Two things stay cited (Kohno 1987; Drinfeld 1990): flatness for a general module $V$, and the theorem itself, i.e. that the monodromy is equivalent to the $R$-matrix representation. The latter needs solutions of the KZ equation on configuration space and their analytic continuation." },
    { kind: "caveat", date: "2026-12-01", body: "Lean pending: needs KZ connection and monodromy types (no front yet). Tracked in bean rzug." },
  ],
});
