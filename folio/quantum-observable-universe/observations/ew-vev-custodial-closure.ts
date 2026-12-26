import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ew-vev-custodial-closure",
  title: "The custodial bidoublet closure gives the vev loop sign minus one and a unique fixed point",
  lean: { ref: "qou:QOU.StandardModel.ElectroweakVevCustodialClosure.custodial_em_dichotomy" },
  uses: ["ident:electroweak-vev-fixed-point", "prop:vev-doublet-loop-closures"],
  cites: ["sikivie-susskind-voloshin-zakharov1980", "pati-salam1974", "furey-hughes2022"],
  tags: ["electroweak", "higgs-vev", "custodial-symmetry", "loop-sign"],
  proofs: ["prf:ew-vev-custodial-closure"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster C). Covers ElectroweakVevCustodialClosure (the basis of the owner ruling of 2026-12-24 promoting sigma = -1). Commutative ring; uniqueness over a strictly ordered commutative ring. VevLoopOverCustodialRDoublet is a premise class; the closure choices are its fields. Sorry-free." },
  ],
});
