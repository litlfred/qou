import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fl-bruhat-quatrisson-flag",
  title: "Proposition 5.1, corrected (The Bruhat quatrisson structure on $F_n$)",
  proofs: ["prf:fl-bruhat-quatrisson-flag"],
  lean: { ref: "fothleitner2003:FothLeitner2003.FlagManifold.prop_5_1", validation: "leanok" },
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "The source states that aleph is a quatrisson structure for every n; that is false for n >= 3 (erratum E5.4, settled by the author 2026-12-22). `FlagManifold.prop_5_1` proves the corrected statement on the Lie group Sp(n) and the manifold Sigma\\Sp(n), for every n and with no hypotheses; `QuatrissonAction.related_br` is the naturality of the Schouten bracket. `#print axioms` shows only propext, Classical.choice, Quot.sound." },
  ],
  uses: ["fl-flag-lambda", "def:fl-quatrisson", "fl-spheroid-and-flag"],
  cites: ["fothleitner2003"],
});
