import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photons-cannot-hear-tl-kernel",
  title: "Under the two-row Markov trace the photons cannot hear the Temperley–Lieb kernel",
  lean: { ref: "qou:QOU.PhotonInaudibleTL.photons_hear_exactly_TL" },
  uses: ["def:photon", "prop:photon-response-determines-q", "meqou-foundations:prop:q-integers-over-vacuum-ring"],
  cites: ["jones1985", "jones1987", "goodman-delaharpe-jones1989"],
  tags: ["photon", "markov-trace", "two-row-markov-trace", "temperley-lieb", "isospectral", "vacuum-ring", "ring-first"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-23",
      body: "The two facts that were cited are proved, in BraidKnotOctonion/PhotonTLKernel.lean over any commutative ring: `toTL_eq_zero_iff` (for every n the kernel of H_n(q) → TL_n is the ideal of the antisymmetrisers), `isTwoRow_twoRow`, `IsTwoRow.eq`, `IsTwoRow.cyclic` (existence, uniqueness and cyclicity of the two-row functional on H_3), `radical_iff` (the radical is (e) if and only if [3] and [4] are not zero divisors). The earlier wording asked for [2], [3], [4] to be units. `photons_hear_exactly_TL` conjoins these with items 1 to 3. This closes the two pending notes of 2026-12-14. Axioms: propext, Classical.choice, Quot.sound.",
    },
    {
      kind: "note",
      date: "2026-12-14",
      body: "Step 2 of the drum restatement (owner card 2026-12-14, \"All four, in order\"). Lean `QOU.PhotonInaudibleTL` over any commutative ring, abstract Hecke relations, no coordinates: `a_mul_antisym`, `b_mul_antisym`, `adjoin_mul_antisym`, `trace_antisym_eq_zero`, `photons_cannot_hear_antisym`, `trace_factors_through_TL`. Replaces the coordinate statement `QOU.PhotonAudibility.sign_inaudible_D` (Fin 6, field) as the carrier of rem:bring-isospectrality-question item 3. The closing converse (non-degeneracy on TL_3 at generic q) is cited, not proved here.",
    },
    { kind: "note", date: "2026-12-14", body: "Lean statement pending for the cited identification H_3(q)/(e) = TL_3 (moved from prose)." },
    { kind: "note", date: "2026-12-14", body: "Lean statement pending for the cited converse (non-degeneracy of the Jones trace form on TL_3) (moved from prose)." },
  ],
});
