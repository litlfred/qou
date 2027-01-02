import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:bstarstar-exact-difference-laws",
  lean: {
    ref: "qou:QOU.Nuclear.UnifiedHamiltonianDifferenceLaws.unified_bstarstar_difference_laws_package",
  },
  title:
    "Exact mirror Coulomb isolation, isobaric $\\beta^-$ bulk cancellation, $\\alpha$-decay Kramers parity invariance, and zero-mean shell-band orthogonality of the five-channel nuclear functional",
  uses: [
    "prop:framing-spin-orbit-belt-scale",
    "prop:seniority-alpha-preformation-and-qalpha-split",
    "thm:radial-star-self-consistent-qalpha-and-prolate-wkb",
    "meqou-geometry-and-mass:prop:tetrahedron-mirror-invariance",
    "prop:level-3a-two-row-isobaric-parabola",
  ],
  cites: [
    "wigner1937",
    "mayer1949",
    "haxel-jensen-suess1949",
    "strutinsky1967",
    "nolen-schiffer1969",
    "danielewicz-lee2009",
  ],
  proofs: ["prf:bstarstar-exact-difference-laws"],
  tags: [
    "nuclear-binding",
    "mirror-nuclei",
    "coulomb-energy",
    "beta-decay",
    "alpha-decay",
    "kramers-pairing",
    "spin-orbit",
    "strutinsky",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Proved at Stage T2 (`pre-transcription-audit.py --check` stage `T2`, `0` violations, `0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports, `0` `[Field]` binders, `0` `field_simp`, `0` `Matrix`, `0` `ModuleCat`, `0` `classical`) in `QOU/Nuclear/UnifiedHamiltonianDifferenceLaws.lean` (Wave-4 Strategy 1, bean `qou-w4n1`, scrubbed per `RT-01` and `REQ-S1-01`): `OrthogonalNuclearFunctional`, `evalBinding`, `evalQAlpha`, `mirror_pair_isolates_yukawa_coulomb`, `mirror_doublet_cleared_site_coulomb`, `isobaric_beta_cancels_bulk`, `isobaric_beta_oddA_cancels_pairing`, `isobaric_beta_evenA_staggering`, `alpha_step_parity_invariance_and_oddA_cancellation`, `alpha_evenA_pairing_envelope_bound`, `alpha_magic_shell_cliff_jump`, `OrthogonalNuclearFunctional.addMassNumberChannel`, `massNumberChannel_preserves_mirror_and_beta`, `zeroMeanBandSum_cleared`, and `unified_bstarstar_difference_laws_package`. Companion 85-dps `< 250 ms` witness: `computations/nuclear/unified-bstarstar-joint.witness.json`.",
    },
  ],
});
