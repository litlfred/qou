import { proposition } from "../../schema/builders";

/** Tilting modules of the divided-power algebra of U_q(sl_2) over a commutative ring. */
export default proposition({
  label: "prop:tilting-modules-tensor-powers",
  title: "The tilting modules of $U_q(\\mathfrak{sl}_2)$ are the direct summands of tensor powers",
  proofs: ["prf:tilting-modules-tensor-powers"],
  lean: {
    ref: "qou:QOU.HeckeTemperleyLieb.TiltingTL.tilting_modules_tensor_powers",
    validation: "leanok",
  },
  uses: ["def:observable-mtc", "prop:truncated-category-every-root"],
  cites: ["andersen1992", "bakalovkirillov2001"],
  tags: ["fusion-category", "root-of-unity", "temperley-lieb", "tilting-modules", "weyl-module"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-frbn. lean.ref now names one theorem that states every item, in lean/HeckeTemperleyLieb/TiltingStatement.lean; no sorry, standard axioms only." },
    {
      kind: "status",
      date: "2026-12-23",
      body: "Issue #18520, bean qou-tilt. Lean, MathlibExt/TiltingSl2: item 1 is `HasDelta.noExt` (one step: `noExt_delta_nabla`), item 2 is `isTilting_tpow` and `IsTilting.exists_summand`, item 3 is the converse in `isTilting_iff` (rings: `projFree_of_isLocalRing`, `projFree_of_pid`). Item 4 is `hom_tpow_basis` in HeckeTemperleyLieb/TiltingTemperleyLieb.lean. The algebra of divided powers is `U q` in DividedPowers.lean, the tensor product with the two-dimensional module is `Tw`. Axioms propext, Classical.choice, Quot.sound only.",
    },
  ],
});
