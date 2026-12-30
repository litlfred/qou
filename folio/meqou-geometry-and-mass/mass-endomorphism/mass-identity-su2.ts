import { example } from "../../schema/builders";

export default example({
  interprets: "def:mass-identity",
  label: "ex:mass-identity-su2",
  lean: { ref: "qou:QOU.SU2.mass_every_item" },
  title: "Mass identity for $\\mathrm{SU}(2)$",
  tags: ["su2", "mass", "frobenius", "trace"],
  uses: ["def:mass-identity", "meqou-foundations:ex:recursive-brane-tower-su2"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elxw. Lean: QOU/Transcendental/Representations/SU2Mass.lean; the mean of a character is the dimension of the invariants for every compact group, in QOU/Transcendental/MathlibExt/CompactGroupCharacter.lean and MathlibExt/MeanCharacter.lean." },
  ],
});
