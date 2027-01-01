import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:proton-twelve-koszul-augmentation-and-cusp-neutrality",
  title:
    "Cusp-neutral Koszul augmentation kernel, cross-syzygy rank uniqueness, and heavy-hadron diquark sum rules",
  lean: {
    ref: "qou:QOU.MassTheory.CuspNeutralityAndCrossSectorKoszulBridge.proton_twelve_koszul_augmentation_and_cusp_neutrality_package",
    validation: "leanok",
  },
  computation: {
    engine: "python",
    status: "verified",
    script:
      "computations/standard_model/cusp_neutrality_and_cross_sector_koszul_bridge_probe.py",
    witness: [
      "computations/standard_model/proton-twelve-koszul-augmentation-bridge.witness.json",
      "computations/standard_model/cusp-neutrality-and-cross-sector-koszul-bridge.witness.json",
    ],
  },
  uses: [
    "prop:proton-identity-second-mass-functional",
    "rem:proton-twelve-weight-zero-search",
    "prop:proton-muon-stokes-ahat-and-factor-two",
    "rem:proton-muon-subtraction-offset-twelve-instance",
    "meqou-foundations:def:f-bor-borromean-observable",
  ],
  cites: [
    "weibel1994",
    "polishchuk-positselski2005",
    "futer-kalfagianni-purcell2010",
    "gueritaud2006",
    "kuperberg1996",
    "derujula-georgi-glashow1975",
  ],
  proofs: ["prf:proton-twelve-koszul-augmentation-and-cusp-neutrality"],
  tags: [
    "koszul-duality",
    "proton-mass",
    "muon-mass",
    "cusp-neutrality",
    "exact-sequence",
    "heavy-baryons",
    "diquarks",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Machine-checked over arbitrary additive commutative groups, commutative rings, and strict linearly ordered commutative rings in `QOU/MassTheory/CuspNeutralityAndCrossSectorKoszulBridge.lean` and `QOU/MassTheory/ProtonTwelveKoszulAugmentationBridge.lean` (`proton_twelve_koszul_augmentation_and_cusp_neutrality_package`; `0` `sorry`, `0` custom axioms, `0` `[Field]` binders, `0` `ℝ`/`ℂ`/`ℚ`, `0` global premise instances, `fake_retirements = 0`). Isolates the remaining unit-weight boundary premise `ProtonKoszulAugmentationPremise` / `TetrahedronVacuum` honestly without retiring `rem:proton-muon-subtraction-offset-twelve-instance`. Certified to 85 decimal places (`q0Anchor = 'proton'`, `selected = 'none'`, `0` float64) in `computations/standard_model/proton-twelve-koszul-augmentation-bridge.witness.json` and `computations/standard_model/cusp-neutrality-and-cross-sector-koszul-bridge.witness.json`.",
    },
  ],
});
