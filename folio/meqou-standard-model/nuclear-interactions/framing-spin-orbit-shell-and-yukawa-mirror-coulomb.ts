import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:framing-spin-orbit-shell-and-yukawa-mirror-coulomb",
  lean: {
    ref: "qou:QOU.Nuclear.FramingSpinOrbitShellAndYukawaMirrorCoulomb.framing_spin_orbit_shell_and_yukawa_mirror_coulomb_package",
    validation: "leanok",
  },
  title:
    "Pre-fibre strand-framing Thomas--Dirac spin--orbit magic-shell closure potential, charge-symmetric mirror placement, and single-Yukawa surface-diffuseness site-pair Coulomb",
  uses: [
    "meqou-foundations:def:aether-parameter",
    "prop:framing-spin-orbit-belt-scale",
    "conj:strong-charge-symmetric",
    "conj:site-packed-charge",
  ],
  cites: [
    "mayer1949",
    "haxel-jensen-suess1949",
    "strutinsky1967",
    "nolen-schiffer1969",
    "wenzl1988",
    "reshetikhin-turaev1990",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/probes/spin_orbit_magic_shell_and_yukawa_mirror_coulomb_probe.py",
    witness:
      "computations/probes/spin-orbit-magic-shell-and-yukawa-mirror-coulomb-probe.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  proofs: ["prf:framing-spin-orbit-shell-and-yukawa-mirror-coulomb"],
  tags: [
    "spin-orbit",
    "magic-numbers",
    "shell-structure",
    "mirror-nuclei",
    "coulomb",
    "yukawa-potential",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): two links to later-chapter conjectures, whose content the statement assumes explicitly as hypotheses: \"the [packed-site spacing](#conj:site-packed-charge) $2d = 3\\bar\\lambda_\\pi$\" (line 1) and \"defining [charge-symmetric mirror-placed](#conj:strong-charge-symmetric) total binding\" (item 3). Reversed: each conjecture now links back here." },
    {
      kind: "status",
      date: "2026-12-08",
      body: "Proved at Stage T2 over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `ModuleCat`, `0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ`/`ℂ`) in `QOU/Nuclear/FramingSpinOrbitShellAndYukawaMirrorCoulomb.lean` (`qTwoUnit_sq_sub_hSkeinUnit_sq`, `clearedCasimirDiff4_eq_two_mul_clearedLande4`, `clearedLande4_doublet_split_and_multiplet_trace_zero`, `framingThomasDirac_scale_and_partner_cancellation`, `oscillatorShell_totalLande4_eq_zero`, `cumSpinOrbitCleared4_zero_drift_and_magic_peaks`, `all_seven_magic_closures_strict_cusp_and_linear_decay`, `mirrorPlacedBinding_cancels_strong_and_isolates_siteCoulomb`, `yukawaScreening_from_oneDensity_and_fccSpacing`, `yukawa_nearest_neighbor_arg_eq_three`, `yukawaSingle_strictly_brackets_double_and_bare_and_regularizes`, and `framing_spin_orbit_shell_and_yukawa_mirror_coulomb_package`). Certified at 85 dps (`0` float64) across all 36 A>=5 mirror pairs + 3H/3He and 2,542 nuclides in `computations/probes/spin-orbit-magic-shell-and-yukawa-mirror-coulomb-probe.witness.json` for bean `qou-ac6s`.",
    },
  ],
});
