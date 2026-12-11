import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "The Lean `figure_eight_branching_rule` states the formula for $(\\sigma_0\\sigma_1^{-1})^2$ with correction $+f^{\\lambda/[2,1]}(2h^2+h^4)$ over any field with $q \\neq 0$, $q^2+1 \\neq 0$ (real $q > 1$ is an instance). It proves the three base characters on $H_3(q)$: $1$ on the trivial and sign blocks, and $-1+2h^2+h^4$ on $\\rho_{[2,1]}$ from explicit seminormal matrices that are checked to satisfy the Hecke and braid relations (`semT1_hecke`, `semT2_hecke`, `sem_braid`, `fig8CharStd_eq`). The branching rule $\\rho_\\lambda\\downarrow H_3 = \\bigoplus_{\\mu \\vdash 3} f^{\\lambda/\\mu}\\rho_\\mu$ enters as the hypothesis `hbranch`; $f^{\\lambda/\\mu}$ is the library skew-tableau count." },
  ],
  label: "prop:figure-eight-branching-rule",
  title:
    "Figure-eight character from Young's lattice branching multiplicities",
  uses: ["prop:hoefsmit-seminormal-form"],
  lean: {
    ref: "qou:QOU.BraidKnot.figure_eight_branching_rule",
    validation: "not_checked",
  },
  cites: ["hoefsmit1974"],
  tags: [
    "figure-eight",
    "branching-rule",
    "youngs-lattice",
    "skew-tableaux",
    "frobenius-character",
    "combinatorial",
  ],
});
