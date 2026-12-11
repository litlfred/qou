import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:chirality-from-frobenius-self-pairing",
  renamedFrom: ["conj:chirality-from-frobenius-self-pairing"],
  tracking: ["qou-s8r4", "qou-2uhe"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Reclassified from a proposition to a conjecture (owner card 2026-12-11, \"Whole prop → conjecture; bean to fix def via mirror (Recommended)\"). With $\\beta^*$ the antipode image of a braid word, $\\beta\\beta^* = 1$ and $a_K \\equiv 1$, so the stated amphichiral form cannot follow from the definition as written. Bean qou-s8r4: redefine $\\beta^*$ as the mirror (letters inverted, order kept) and test whether $a_{4_1} = 1 - h^2$ follows." },
  ],
  title:
    "Chirality factor from Frobenius self-pairing: $a_K = \\langle \\beta, \\beta^{\\ast} \\rangle_\\tau$",
  // The ref now names a DECLARATION, not the module. The bare
  // `QOU.BraidKnot.chirality_frobenius_self_pairing` matched the file
  // `QOU/BraidKnot/chirality_frobenius_self_pairing.lean` but no declaration
  // inside it.
  //
  // Target: `chirality_amphichiral_via_qInt3`, the derivation (field-generic,
  // `field_simp; ring`) of the amphichiral chirality factor `1 − h² = 4 − [3]_q`
  // — item 2 of this block. The Fricke identity feeding it is
  // `chirality_figure_eight_character` in the same module.
  //
  // Items 1 (chiral) and 3 (Borromean) moved to conj:chirality-chiral-and-borromean
  // (owner card 2026-12-11, Q1).
  lean: {
    ref: "qou:QOU.BraidKnot.ChiralityFrobenius.chirality_amphichiral_via_qInt3",
    validation: "not_checked",
  },
  uses: [
    "def:frobenius-self-pairing-chirality",
  ],
  tags: [
    "chirality",
    "frobenius",
    "self-pairing",
    "amphichiral",
    "categorical",
  ],
});
