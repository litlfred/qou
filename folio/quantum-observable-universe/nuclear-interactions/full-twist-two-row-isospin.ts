import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:full-twist-two-row-isospin",
  title: "Among two-row blocks with the same number of boxes the full twist varies as $q^{2T(T+1)}$ with the isospin $T$",
  lean: { ref: "qou:QOU.Nuclear.IsospinCasimirTwist.seminormalRep_murphyProd_twoRow" },
  proofs: ["prf:full-twist-two-row-isospin"],
  uses: ["prop:uqsu4-casimir-from-full-twist", "prop:hoefsmit-seminormal-form"],
  cites: ["ram1997"],
  tags: ["full-twist", "isospin", "jucys-murphy", "two-row"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, spin-isospin cluster). Lean, sorry-free: `IsospinCasimirTwist.seminormalRep_murphyProd_scalar` and `seminormalRep_murphyProd_twoRow` (scalar and its square), `four_contentSum_twoRow`, `seminormalRep_barSymTwist` and `twoRow_barSymTwist_strictMono` (last part). Lean states the quotient for the squares (`twoRow_murphyScalar_ratio`); the form here follows from `four_contentSum_twoRow`. In characteristic zero the scalar on every Wedderburn block is `heckeWedderburn_murphyProd`. That the product of the Jucys-Murphy elements is the full twist is used in the text only." },
  ],
});
