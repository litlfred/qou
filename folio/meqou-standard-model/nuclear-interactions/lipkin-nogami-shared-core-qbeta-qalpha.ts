import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:lipkin-nogami-shared-core-qbeta-qalpha",
  lean: {
    ref: "qou:QOU.Nuclear.LipkinNogamiIsobaricAndAlphaDifference.lipkin_nogami_isobaric_and_alpha_package",
    validation: "leanok",
  },
  title:
    "BCS particle-number variance positivity, single-shell Racah--Lipkin--Nogami seniority-zero exactness, sub-critical pairing stabilization, species-resolved four-parity steps, shared-$A$-core quadratic shape relaxation, and Pauli pair-core $Q_\\alpha$ blocking",
  uses: [
    "prop:framing-spin-orbit-belt-scale",
    "thm:nilsson-deformed-shell-and-oddodd-pairing",
    "thm:composite-beta-shape-and-benchmark-upgrade",
    "prop:cottingham-np-split",
  ],
  cites: [
    "bardeen-cooper-schrieffer1957",
    "bohr-mottelson-pines1958",
    "gallagher-moszkowski1958",
    "nilsson1955",
    "strutinsky1967",
    "bohr-wheeler1939",
    "mayer1955",
    "racah1943",
    "lipkin1960", "nogami1964", "pradhan-nogami-law1973"
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py",
    witness:
      "computations/nuclear/lipkin-nogami-shared-core-qbeta-qalpha.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  proofs: ["prf:lipkin-nogami-shared-core-qbeta-qalpha"],
  tags: [
    "pairing",
    "lipkin-nogami",
    "beta-decay",
    "alpha-decay",
    "nilsson-model",
    "pauli-blocking",
    "q-value",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Proved at Stage T2 over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `ModuleCat`, `0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ`/`ℂ`, `0` `Float`, `0` division `/`) in `QOU/Nuclear/LipkinNogamiIsobaricAndAlphaDifference.lean` (`kramersPairVarianceUnit_complement_and_bounds`, `bcsNumberVariance_pos`, `lipkin_nogami_single_shell_racah_exact`, `lipkin_nogami_subcritical_stabilization`, `twiceSpeciesPairing_identities`, `shared_core_and_quadratic_shape_relaxation`, `pauli_core_blocking_and_two_pair_peel`, `LipkinNogamiIsobaricAndAlphaClass`, `trivialModelLipkinNogamiIsobaricAndAlpha`, and `lipkin_nogami_isobaric_and_alpha_package`). Certified at 85 dps (`WORK_DPS = 95`, `0` float64, `0` fitted parameters, `selected = none`) across `2,548` AME2020 bindings, `1,013` / `1,009` composite `Q_{beta^-}` transitions, `1,051` `Q_alpha` emitters, and `6` trans-lead/actinide Fröman+BCS WKB half-lives in `computations/nuclear/lipkin-nogami-shared-core-qbeta-qalpha.witness.json` for assignment `w9a1`.",
    },
  ],
});
