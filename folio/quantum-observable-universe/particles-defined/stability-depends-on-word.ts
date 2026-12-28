import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:stability-depends-on-word",
  lean: { ref: "qou:QOU.BraidKnot.stability_depends_on_word" },
  title: "Stability depends on the word, not only on its closed braid",
  uses: ["def:stable-atom", "prop:categorical-proton-exists"],
  cites: [],
  proofs: ["prf:stability-depends-on-word"],
  tags: ["stability", "conjugation", "closed-braid", "proton"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Owner tap 2026-12-28 22:26:50Z \"By the word, same test\" (bean qou-kvok, epic qou-x2v3, PR 21410): the example is exact arithmetic over the rationals. Lean, sorry-free: `QOU/Confinement/WordStability.lean` (`stableWord_proton`, `not_stableWord_protonConj`, `tr_protonConj`)." },
  ],
});
