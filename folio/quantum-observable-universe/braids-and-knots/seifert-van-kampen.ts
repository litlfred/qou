import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:seifert-van-kampen",
  title: "The Seifert–van Kampen theorem for two open sets",
  lean: { ref: "qou:VanKampen.Cover.vanKampen",
    validation: "not_checked",
  },
  cites: ["hatcher2002"],
  proofs: ["prf:seifert-van-kampen"],
  tags: ["fundamental-group", "seifert-van-kampen", "amalgamated-product", "algebraic-topology"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Module: lean/MathlibExt/SeifertVanKampen.lean, no sorry and no axiom. VanKampen.Cover.vanKampen is the whole statement; the hypotheses on X, U, V and x0 are the fields of the structure VanKampen.Cover, the agreement on pi1(U cap V) is the structure VanKampen.Cover.Compatible. The Lean also assumes DecidablePred instances for membership in U and V (classical) and takes X and K in Type." },
  ],
});
