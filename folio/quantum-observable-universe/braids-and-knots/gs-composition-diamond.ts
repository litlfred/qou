import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gs-composition-diamond",
  title: "Five descriptions of a Gröbner--Shirshov basis",
  lean: {
    ref: "ugb:UGB.GrobnerShirshov.NFBasis.compositionDiamond_tfae",
    validation: "not_checked",
  },
  uses: ["prop:gs-diamond-lemma", "prop:gs-normal-form-basis"],
  cites: ["bokutchenli2011", "bergman1978"],
  proofs: ["prf:gs-composition-diamond"],
  tags: ["groebner-shirshov", "composition-diamond", "normal-form", "basis"],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "Issue #18672. Lean: UGB/GrobnerShirshov/CompositionDiamond.lean (compositionDiamond_tfae, with IdealLeadingWords for description 2 and NormalFormsAvoidIdeal for description 3; compositionDiamond proves the proposition that Quotient.lean names CompositionDiamond). The model criterion is isGrobnerShirshovBasis_of_model in QuotientModel.lean. Any commutative ring, unit leading coefficients. Axioms: propext, Classical.choice, Quot.sound." },
  ],
});
