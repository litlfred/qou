import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:shaped-tetrahedra-qsc-and-nonabelian-stokes",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.ShapedTetrahedraScAndNonAbelianStokes.shaped_tetrahedra_every_item",
    validation: "leanok",
  },
  title:
    "Simplicial non-abelian $2$-Stokes on $\\Delta^3$, unipotent $U_3/U_4$ Steinberg--Stokes wall-crossing, division-free Thurston shape smoothness, and Jackson $q$-Schwarz--Christoffel cusp transport",
  uses: ["meqou-foundations:def:aether-parameter", "meqou-foundations:def:braid-group"],
  cites: [
    "thurston1978",
    "jackson1905",
    "faddeev_kashaev1994",
    "lichtenbaum-schlessinger1967",
    "schlessinger1968",
    "baez-schreiber2007",
    "gaiotto-moore-neitzke2013",
    "yekutieli2015",
    "kashaev-luo-vartanov2016",
  ],
  proofs: ["prf:shaped-tetrahedra-qsc-and-nonabelian-stokes"],
  tags: [
    "shaped-tetrahedra",
    "nonabelian-stokes",
    "wall-crossing",
    "thurston-shapes",
    "q-schwarz-christoffel",
    "newton-hensel",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.BraidsAndKnots.ShapedTetrahedraScAndNonAbelianStokes.shaped_tetrahedra_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21176." },
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Machine-checked at Stage `T1`/`T2` over arbitrary `[Group G]` and `[CommRing R]` (`0` `sorry`, `0` custom axioms, `0` `[Field]`, `0` `Matrix`, `0` `ℝ`/`ℂ`, `0` `classical`) in `QOU/BraidsAndKnots/ShapedTetrahedraScAndNonAbelianStokes.lean`: `tetrahedron_nonabelian_bianchi_stokes`, `flat_three_holonomy_iff_two_to_two_facet_exchange`, `unipotent_stokes_two_to_three_pentagon`, `shaped_pachner_stokes_defect_eq_central_regge`, `klv_shaped_bipyramid_stokes_flat`, `u4_iterated_commutator_right`, `u4_class4_trivial`, `ThurstonShapeTriple.thurston_shape_triple_prod_and_cycle`, `newton_hensel_sqZero_inv`, `ThurstonShapeTriple.lift_across_sqZero`, `qsc_step_iff_third_cusp_form`, `qsc_cusp_specializations_and_facet_holonomy`, and `shaped_tetrahedra_qsc_and_nonabelian_stokes`.",
    },
  ],
});
