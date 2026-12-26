import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:vev-doublet-loop-closures",
  title: "The doublet loop has two closures, and moving the sign into the pivotal structure flips every odd-strand trace",
  lean: { ref: "qou:QOU.StandardModel.VevDoubletLoopClosure.eps_closure_hypercharge" },
  uses: ["ident:electroweak-vev-fixed-point"],
  cites: ["bartlett2015"],
  tags: ["electroweak", "higgs-vev", "loop-sign", "pivotal-structure"],
  proofs: ["prf:vev-doublet-loop-closures"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster C). Covers VevDoubletLoopClosure and VevPivotalTwist (vev-sign attack of 2026-12-19). Commutative ring, inverses as explicit witnesses. These record the two options before the custodial route of prop:ew-vev-custodial-closure was adopted (owner ruling 2026-12-24). That pivotal structures form a torsor under the centre is cited (Bartlett, citing Muger), not formalised. Sorry-free." },
  ],
});
