import { example } from "../../schema/builders";

export default example({
  interprets: "prop:positive-definite-dagger",
  label: "ex:positive-dagger-su2",
  lean: { ref: "qou:QOU.BraidKnot.PositiveDaggerSU2.positive_dagger_every_item" },
  title: "Positive-definite dagger in $\\mathrm{SU}(2)$",
  tags: ["su2", "dagger", "positive-definite"],
  uses: ["ex:quantum-universe-su2"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxg. Second reading: the existence of invariant inner products is proved for every compact group (QOU/Transcendental/MathlibExt/UnitarianTrick.lean) and is an item of the theorem, which now lives in QOU/Transcendental/BraidKnotOctonion/PositiveDaggerEveryItem.lean." },
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxg. Lean: BraidKnotOctonion/PositiveDaggerSU2.lean; the dagger over every commutative ring with involution, positivity and the C*-identity over the complex numbers. Corrected: an endomorphism of C^2 is a scalar only when it commutes with SU(2)." },
  ],
});
