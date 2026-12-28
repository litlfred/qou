import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:vev-fixed-point-is-a-contraction-with-free-cumulants",
  title: "The electroweak fixed point map is a contraction on an interval with a unique fixed point, and its fixed point equation is an R transform with free cumulants H and minus c H",
  lean: { ref: "qou:QOU.StandardModel.VevResolventContraction.fixedPoint_unique" },
  uses: ["ident:electroweak-higgs-torus-link-triplet"],
  tags: ["vev", "fixed-point", "free-probability", "contraction"],
  proofs: ["prf:vev-fixed-point-is-a-contraction-with-free-cumulants"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster C part 2). Covers VevResolventContraction. Strictly ordered commutative rings for the contraction; any commutative ring for the algebra; also covers VevFreeLawStructure. Sorry-free, no measured value." },
  ],
});
