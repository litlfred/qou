import { prose } from "../../schema/builders";

/**
 * Introductory prose for the Eightfold Way chapter.
 *
 * Establishes the chapter's purpose: derive SU(3) flavor structure
 * from QOU's three-strand braiding, classify particles into Eightfold
 * Way multiplets, and connect q-deformation to the hyperbolic weight
 * lattice.
 *
 * ANTI-FITTING NOTE: This chapter derives flavor SU(3) from QOU
 * axioms (the Hecke algebra H_3(q) and the Bring surface). External
 * physics literature serves only as cross-check, never as axiom.
 */
export default prose({
  label: "prose:eightfold-intro",
  title: "Introduction",
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Hypercharge convention (owner card 2026-12-25, \"Q = T₃ + Y everywhere\"; docs/audits/2026-12-25-hypercharge-pdg-convention.md). Flavour hypercharge Y renamed Y_s." },
  ],
});
