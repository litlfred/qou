import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:post-landing-sm-class-discharges",
  title:
    "Pre-fibre Standard Model hypothesis reductions: rank-two Koide equipartition, reduced-Burau hook and Wigner SU(4) Casimir bridges, baryon-number modulo three proton stability, Type-B boundary counterterm signs, and generic-parameter exclusions",
  lean: {
    ref: "qou:QOU.StandardModel.PostLandingSmClassDischarges.post_landing_sm_class_discharges_package",
    validation: "leanok",
  },
  proofs: ["prf:post-landing-sm-class-discharges"],
  uses: [
    "def:quantum-observable-universe",
    "def:aether-parameter",
    "def:hecke-normal-form",
    "conj:borromean-diquark-quadrupole-split",
  ],
  cites: [
    "koide1983prd",
    "wigner1937",
    "kashiwara1990",
    "pusz-woronowicz1978",
    "bigelow2001",
    "deligne1990",
    "jones1987",
    "rozansky1995",
    "kashaev1997",
  ],
  tags: [
    "appendix",
    "standard-model",
    "koide-formula",
    "burau-representation",
    "wigner-su4",
    "proton-stability",
    "type-b-hecke",
    "mueger-centre",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "Proved at pre-transcription Stage T2 (`[CommRing R]`, `0` `sorry`, `0` custom axioms, `0` `classical`, `0` `field_simp`, `0` `[Field]` binders, `0` `Matrix`, `0` `ModuleCat`/`LinearMap`, `0` `ℝ`/`ℂ` imports) in `QOU/StandardModel/PostLandingSmClassDischarges.lean` (`post_landing_sm_class_discharges_package`), accompanied by targeted in-place constructors and refutations in `GaugeHeckeHookExteriorBurau.lean` (`hookIsExteriorBurau_canonical`), `S3CirculantKoideTraceIdentity.lean` (`koideCirculantEquipartition_of_koideIdentity`), `BringThreeGenerationsAndTauSatellite.lean` (`koideTopologicalProtection_of_bridge_and_vol41`), `ColourLeviA2.lean` (`not_leviColourGl3Braiding_of_symmetric_offBlock`), and `CompositeT29ThresholdInstability.lean` (`not_compositeT29DecayExclusion_of_subadditive`).",
    },
  ],
});
