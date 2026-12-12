import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Hoefsmit's seminormal matrix representation of $H_n(R,q)$ on standard Young tableaux is cited (`provedIn`) to Hoefsmit Ch. 2, Thm. 2.2.14 (and Wenzl §2); the Lean declaration `hoefsmit_seminormal_form` verifies the matrix-entry case split under `HoefsmitSeminormalContext`.",
    },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration hoefsmit_seminormal_form proves the case description of the matrix entries for the matrices supplied by the context class HoefsmitSeminormalContext; that the Hoefsmit formulas for $a_\\rho$ and $b$ define a representation of $H_n(R,q)$ on standard tableaux is not formalised." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:hoefsmit-seminormal-form",
  title:
    "Hoefsmit seminormal matrices as $R$-matrix evaluations in $H_n(q)$",
  lean: { ref: "qou:QOU.BraidsAndKnots.hoefsmit_seminormal_form",
    validation: "not_checked",
  },
  uses: [
  ],
  cites: ["hoefsmit1974", "wenzl1988",
    "rutherford1948",
    "young1901",
  ],
  tracking: ["qou-jyax"],
  provedIn: {
    cite: "hoefsmit1974",
    locator:
      "Ch. 2, Thm. 2.2.14 (seminormal matrix representation of Iwahori–Hecke algebras of type A on standard Young tableaux; see also wenzl1988, §2)",
  },
  tags: [
    "hoefsmit",
    "seminormal",
    "r-matrix",
    "wedderburn-artin",
    "young-tableaux",
    "representation-theory",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/probes/hoefsmit_seminormal_form_probe.py",
    witness: "computations/probes/hoefsmit-seminormal-form-probe.witness.json",
    status: "verified",
  },
});
