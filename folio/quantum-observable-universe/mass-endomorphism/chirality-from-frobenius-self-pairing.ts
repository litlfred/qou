import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:chirality-from-frobenius-self-pairing",
  renamedFrom: ["prop:chirality-from-frobenius-self-pairing"],
  tracking: ["qou-s8r4", "qou-2uhe", "qou-kmnk"],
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
    validation: "stub",
  },
  uses: [
    "def:frobenius-self-pairing-chirality",
    "prop:mirror-self-pairing",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Reclassified from a proposition to a conjecture (owner card 2026-12-11, \"Whole prop → conjecture; bean to fix def via mirror (Recommended)\"). With $\\beta^*$ the antipode image of a braid word, $\\beta\\beta^* = 1$ and $a_K \\equiv 1$, so the stated amphichiral form cannot follow from the definition as written. Bean qou-s8r4: redefine $\\beta^*$ as the mirror (letters inverted, order kept) and test whether $a_{4_1} = 1 - h^2$ follows." },
    {"kind": "status", "date": "2026-12-15", "body": "Owner card tap 17:45:34Z 2026-12-15, verbatim option \"Mark 1 − h² refuted (Ocneanu)\" on \"How should the 4₁ self-pairing claim read, given your mirror ruling?\" (thread \"Prove the T1 braid reductions\", issue #14955). With the mirror reading of bean qou-s8r4, a(σ₁σ₂⁻¹) = z(z − h) under every Markov trace (prop:mirror-self-pairing, Lean QOU.BraidKnot.MirrorSelfPairing.selfPairing_mirror), so the figure-eight value 1 − h² is refuted for the Ocneanu trace; the [2,1] character −1 − h² is QOU.StandardModel.GaugeHeckeBraidThree.chi21_beta_mirror."},
    {"kind": "note", "date": "2026-12-15", "body": "Superseded statement sentence and evidence paragraph, verbatim: «*For the figure-eight knot, $c_{4_1} = 1$, so that $a_{4_1} = 1 - h^2$.*\n\n**Evidence.** In the standard $(2,1)$ representation of $H_3(R, q)$ the figure-eight character is expected, from the Fricke trace relation, to be $2 - [3]_q$. With $h = q - q^{-1}$ and $[3]_q = q^2 + 1 + q^{-2}$ one has $h^2 = q^2 - 2 + q^{-2}$, so $2 - [3]_q = -1 - h^2$ and $1 - h^2 = 4 - [3]_q$. These two identities hold over any commutative ring in which $q$ is a unit, because each is a multiple of the relation $q q^{-1} = 1$. They are what makes the value $1 - h^2$ of item 2 the natural candidate for the figure-eight. They do not show that the self-pairing $\\tau(\\beta\\beta^{*})/\\tau(1)$ takes that value. That evaluation, and items 1 and 3, are open.»"},
    { kind: "status", date: "2026-12-11", body: "Restated as a conjecture by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rule 1), tracked by qou-kmnk. The block had no proof. The Lean behind it proves two Laurent-polynomial identities, $2 - [3]_q = -1 - h^2$ and $1 - h^2 = 4 - [3]_q$ over any commutative ring with $q$ a unit; neither evaluates the self-pairing $a_K(\\beta)$ of def:frobenius-self-pairing-chirality on any braid, and items 1 and 3 have no derivation at all." },
  ],
  tags: [
    "chirality",
    "frobenius",
    "self-pairing",
    "amphichiral",
    "categorical",
  ],
});
