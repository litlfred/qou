import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:homogeneous-lawvere-eudoxus-surreal-cuts",
  title:
    "Division-free Lawvere cuts, Eudoxus almost-linear slopes, and Conway-graded surreal separation",
  tags: [
    "surreals",
    "lawvere-cuts",
    "eudoxus-reals",
    "stern-brocot",
    "commutative-ring",
    "conway-normal-form",
  ],
  lean: {
    ref: "qou:QOU.Core.HomogeneousLawvereEudoxusSurreal.homogeneous_lawvere_eudoxus_surreal_cuts",
    validation: "leanok",
  },
  uses: ["meqou-geometry-and-mass:thm:homogeneous-eudoxus-lawvere-cuts", 
    "thm:staged-surreal-lawvere-cuts",
    "prop:stern-brocot-lawvere-cuts",
  ],
  proofs: ["prf:homogeneous-lawvere-eudoxus-surreal-cuts"],
  cites: ["lawvere1973", "conway1976", "gonshor1986", "alling1987"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-02",
      body: "Formalised in QOU.Core.HomogeneousLawvereEudoxusSurreal (0 sorry, 0 [Field] binders, 0 Coev, outside transcendental boundary): HomogeneousCut (ofRingRatio_mul_left, ofRatio_mul_left, ofRatio_eq_iff, farey_mediant_strict_between, sternBrocotLimitHomogeneousCut_intToCutRat), EudoxusSlope (fekete_cross_sub_le, eudoxusToHomogeneousCut, eudoxusToHomogeneousCut_withinScale, add/neg/smul/comp, divSlope_add_containsRatio, eudoxus_resolves_sternBrocot_one_third_sum, beattySlope_superadditive_dichotomy, beattySlope_rat_located), and ConwayLaurent (LinearOrder, IsStrictOrderedRing, ordw_mul_and_leadCoeff_mul, surrealJet3_lt_iff, surreal_cut_separates_while_o1_quotient_collapses).",
    },
  ],
});
