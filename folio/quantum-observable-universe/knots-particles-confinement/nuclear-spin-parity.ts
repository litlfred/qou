import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Proved sorry-free in `nuclear-spin-parity.lean` (`nuclear_spin_parity_clebsch_gordan_complete`): derives both the $V_{1/2}^{\\otimes (Z + N)}$ weight parity (`nuclear_spin_parity_weights`) and the inductive $U_q(\\mathfrak{sl}_2)$ Clebsch--Gordan summand spectrum (`su2ClebschGordanTwoJ`), proving stretched-state non-emptiness and exact equivalences $J \\in \\mathbb{Z} \\iff A \\in 2\\mathbb{Z}$ and $J \\in \\mathbb{Z} + \\tfrac{1}{2} \\iff A \\in 2\\mathbb{Z} + 1$.",
    },
  ],
  label: "prop:nuclear-spin-parity",
  uses: ["prop:fermion-boson-knot-link", "conj:fermion-boson-weight", "def:stable-nucleus"],
  title:
    "Nuclear spin is integral for even $A$ and half-integral for odd $A$",
  tags: [
    "nuclear-spin",
    "angular-momentum",
    "fermion",
    "boson",
    "braid-group",
    "su-q-2",
    "nitrogen-14",
    "statistics",
  ],
  lean: {
    ref: "qou:QOU.Archimedean.nuclear_spin_parity_clebsch_gordan_complete",
    validation: "leanok",
  },
});
