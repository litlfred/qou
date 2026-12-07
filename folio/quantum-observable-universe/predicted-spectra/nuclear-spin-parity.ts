import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration nuclear_spin_parity returns a field of its context asserting $2J \\equiv Z + N \\pmod 2$; the derivation from the tensor product of $A$ spin-$\\tfrac12$ representations is not formalised." },
  ],
  label: "prop:nuclear-spin-parity",
  uses: ["prop:fermion-boson-knot-link", "conj:fermion-boson-weight"],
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
  lean: { ref: "qou:QOU.Archimedean.nuclear_spin_parity_of_clebsch_gordan",
    validation: "not_checked",
  },
});
