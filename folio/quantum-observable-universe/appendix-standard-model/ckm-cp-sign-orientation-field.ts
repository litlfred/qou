import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ckm-cp-sign-orientation-field",
  title: "Reversing the orientation of the CKM coupling keeps every field of the Hodge-dual premise except the orientation field, and negates the Jarlskog plaquette",
  lean: { ref: "qou:QOU.StandardModel.CkmPhaseSignOrientationField.reversed_coupling_data" },
  uses: ["conj:ckm-hodge-dual-coupling", "conj:common-scale-skew-cayley-ckm-texture"],
  tags: ["ckm", "cp-phase", "orientation", "jarlskog"],
  proofs: ["prf:ckm-cp-sign-orientation-field"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster E part 2). Covers CkmPhaseSignOrientationField. Ordered commutative ring, the ring the premise class carries. VacuumMirrorCouplingPremise has no instance; the statement is conditional on it. Sorry-free, no measured value." },
  ],
});
