import { proof } from "../../schema/builders";

export default proof({
  label: "prf:skein-crossing-asymmetry",
  title: "Proof of crossing asymmetry and the per-crossing Coulomb correction",
  uses: ["prop:skein-crossing-asymmetry", "prop:coulomb-strong-ratio-q-rational"],
  lean: { ref: "qou:QOU.BraidsAndKnots.skein_crossing_asymmetry",
    validation: "not_checked",
  },
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Lean `skein_crossing_asymmetry` (sibling `skein-crossing-asymmetry-prop.lean` and library copy) is sorry-free and proves q^-1 < q, the correction identity and its positivity from q > 1; the ratio and the two limits are elementary and not formalised there. The statement's status authorNote (placeholder `: True`, deferred via sorry) is out of date." },
  ],
});
