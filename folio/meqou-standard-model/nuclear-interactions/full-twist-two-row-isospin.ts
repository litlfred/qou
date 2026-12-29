import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:full-twist-two-row-isospin",
  title: "Among two-row blocks with the same number of boxes the full twist varies as $q^{2T(T+1)}$ with the isospin $T$",
  lean: { ref: "qou:QOU.SchurWeyl.SeminormalFullTwistRing.rep_fullTwist" },
  proofs: ["prf:full-twist-two-row-isospin"],
  uses: ["meqou-foundations:prop:quantum-schur-weyl-duality", "prop:uqsu4-casimir-from-full-twist", "meqou-foundations:prop:hoefsmit-seminormal-form"],
  cites: ["ram1997"],
  tags: ["full-twist", "isospin", "jucys-murphy", "two-row"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, spin-isospin cluster). Restated over a commutative ring (bean qou-aq30). Lean, sorry-free, in `SeminormalFullTwistRing`: `rep_fullTwist` (the scalar), `isUnit_fullTwist` and `rep_of_mul_eq_one` (the inverse); in `IsospinFullTwist`: `scal_twoRow_sq` and `scal_twoRow_ratio` (square and quotient), `scal_add_inv_strictMono` (last part, over an ordered commutative ring). The content sum is `IsospinCasimirTwist.four_contentSum_twoRow`. That the product of the Jucys-Murphy elements is the full twist is `FullTwist.fullTwist_eq_murphyProd`. In characteristic zero the scalar on every Wedderburn block is `heckeWedderburn_murphyProd`." },
  ],
});
