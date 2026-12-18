import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:canonical-nuclear-word-components",
  title: "Every branch closure of the canonical nuclear word has $A+1$ components",
  uses: ["def:canonical-braid-interface-composition"],
  lean: {
    ref: "qou:QOU.MassTheory.CanonicalNuclearWordComponents.orbit_count",
    sorryFree: true,
    validation: "not_checked",
  },
  proofs: ["prf:canonical-nuclear-word-components"],
  tags: ["mass-theory", "knot-theory", "braid-closure", "components", "lean-formalised"],
  authorNotes: [
    { kind: "status", date: "2026-12-14", body: "New, from qou-72du item (i) and issue #14291 (owner card 2026-12-14, verbatim \"Live Borromean word (Rec.)\"). The Lean defines the word letter by letter from the block and interface data and computes its permutation; nothing assumes the component count. Its `signedWord (flavours Z N)` was compared letter for letter with `atom_canonical_crossings(Z, N)` for ten isotopes with $A \\le 12$: all equal. Compiled single-threaded against the v4.24.0 cache; axioms propext, Classical.choice, Quot.sound; no sorry. Companion theorems: `sameOrbit_iff`, `signedWord_sameOrbit_iff`. Independent agreement review 2026-12-14: its two findings (branch-count wording; orbit count only in prose) are fixed by the wording change and by `orbit_count`." },
  ],
});
