import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:heavy-quark-pendleton-ross-georgi-jarlskog",
  lean: {
    ref: "qou:QOU.StandardModel.HeavyQuarkGeorgiJarlskogClebsch.heavy_quark_georgi_jarlskog_clebsch_package",
    validation: "leanok",
  },
  title:
    "Pre-fibre Pendleton--Ross gauge--Yukawa infrared focusing, Georgi--Jarlskog $B - L$ Clebsch reciprocity, and quadratic $\\Lambda^2 K^5$ charm-step identities",
  uses: [
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "prop:even-strand-generation",
    "prop:quark-word-mass-determinant",
    "prop:quark-top-row-from-weight-symmetry",
  ],
  cites: [
    "baez-huerta2010",
    "pendleton-ross1981",
    "hill1981",
    "georgi-jarlskog1979",
    "antusch-spinrath2009",
    "zimmermann1985",
    "kubo-mondragon-zoupanos1994-gyu",
    "chanowitz-ellis-gaillard1977",
    "buras-ellis-gaillard-nanopoulos1978",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/standard_model/heavy_quark_unification_rg_probe.py",
    witness:
      "computations/standard_model/heavy-quark-unification-rg.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  proofs: ["prf:heavy-quark-pendleton-ross-georgi-jarlskog"],
  tags: [
    "appendix",
    "standard-model",
    "quarks",
    "yukawa-couplings",
    "renormalization-group",
    "georgi-jarlskog",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Proved at Stage T2 over arbitrary `[CommRing R]` and `[IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `[Field]`, `0` `field_simp`, `0` `ℝ`/`ℂ`, `0` `Matrix`, `0` `ModuleCat`, `0` `classical`) in `QOU/StandardModel/HeavyQuarkGeorgiJarlskogClebsch.lean` (`even_exterior_k5_dimension_16`, `sm_yukawa_hypercharge_cleared_sums`, `pendleton_ross_pure_qcd_fixed_point_cleared`, `pendleton_ross_electroweak_fixed_point_cleared`, `pendleton_ross_uv_contraction_and_focusing`, `georgi_jarlskog_BL_trace_zero`, `fritzsch_georgi_jarlskog_det_reciprocity`, `georgi_jarlskog_mass_ratios_and_rg_invariant_product`, `up_down_quadratic_ten_and_geometric_charm_locks`, `HeavyQuarkGeorgiJarlskogBridgeClass`, `heavyQuarkGeorgiJarlskogBridge_consistent`, and bundled package `heavy_quark_georgi_jarlskog_clebsch_package`). Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64, `0` non-exact compute hits, `selected = 'none'`) in `computations/standard_model/heavy-quark-unification-rg.witness.json` for Wave-6B bean `qou-w6s4`.",
    },
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Owner card 2026-12-18 (\"Fixes, citations and restatements\"): item 2's cleared electroweak balance corrected to the sixfold-cleared frozen-electroweak one-loop form 6(9Y_t) = 6(2G_3) + 3(9G_2) + 17G_Y <=> 54Y_t = 12G_3 + 27G_2 + 17G_Y (the former 108Y_t form halved the electroweak weights), in the .md, the proof, the block .lean and `pendleton_ross_electroweak_fixed_point_cleared`; item 3 marked as the q = 1 case of the q-Clebsch premise. Lean not rebuilt in the authoring container (no toolchain); the change is a ring rearrangement closed by `ring` / `linear_combination`.",
    },
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Owner card cmsg_01CLiYvjTLE97k3bqmy2GDQMYC4wdzs8kvnK8yzyuSXFK2 (15:43Z 2026-12-18), verbatim \"Adopt as named hypothesis\": closing sentence notes that c10 = [3]_q^2 in item 4 is derived from premise B (prop:charm-lock-coefficient-from-bar-even-mass), not chosen. Item 4 itself keeps a general c10; no Lean change.",
    },
  ],
});
