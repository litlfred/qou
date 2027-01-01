import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tannaka-krein-equivalence",
  title: "Tannaka--Krein reconstruction over a commutative ring",
  lean: {
    ref: "qou:MathlibExt.FibreCoend.tannaka_krein_equivalence",
    validation: "leanok",
  },
  proofs: ["prf:tannaka-krein-equivalence"],
  uses: ["prop:tannaka-krein-reconstruction"],
  cites: ["deligne1990", "woronowicz1988", "kassel1995"],
  tags: ["tannaka-krein", "reconstruction", "hopf-algebra", "fibre-functor", "coend"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Lean: `tannaka_krein_equivalence` is items 1 to 4, for a functor `T : C ⥤ ModuleCat R` over any commutative ring. Item 1 is `compare_isEquivalence` with `compareCore`; item 2 is `existsUnique_bialgHom`; item 3 is `antipode_coeff`; item 4 is `br_tmul`, `rForm_conv_rInv`, `rForm_mul_left`, `rForm_mul_right` and `rForm_comm`. The criterion for the vanishing of a coefficient is `coeff_eq_zero_iff`, flatness of the coend is `flat`.",
    },
  ],
});
