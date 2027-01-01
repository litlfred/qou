import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:mass-is-closed-trace",
  title: "The mass on an inner endomorphism algebra is the closed trace",
  tags: ["mass", "frobenius", "monoidal-category", "pivotal", "ring-level", "pre-transcription"],
  cites: ["mueger2003"],
  lean: {
    ref: "qou:MathlibExt.InternalEndFrobenius.mass_is_closed_trace",
    validation: "not_checked",
  },
  uses: ["def:mass-identity"],
  proofs: ["prf:mass-is-closed-trace"],
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "Bean qou-mlun (and qou-xapv). Lean: `MathlibExt/InternalEndFrobenius.lean` and `MathlibExt/StrandTowerTrace.lean`, in any monoidal category; item 4 in any category linear over a commutative ring. Lean writes composition in diagram order." },
  ],
});
