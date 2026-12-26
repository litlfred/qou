import { remark } from "../../schema/builders";

export default remark({
  label: "rem:ew-vev-free-law-structure",
  title: "Which objects can carry the vev resolvent law",
  lean: { ref: "qou:QOU.StandardModel.VevFreeLawStructure.scaling_obstruction" },
  uses: ["prop:ew-vev-fixed-point-contraction", "ident:electroweak-vev-fixed-point"],
  tags: ["electroweak", "higgs-vev", "free-probability", "resolvent"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster C). Covers VevFreeLawStructure. Commutative ring / domain identities. The transcendence of pi is cited in the module docstring, not used in any statement. Sorry-free." },
  ],
});
