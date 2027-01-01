import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:nilsson-deformed-shell-and-oddodd-pairing",
  lean: {
    ref: "qou:QOU.Nuclear.NilssonDeformedShellAndOddOddPairing.nilsson_oddodd_and_translead_cliff_package",
    validation: "trivial",
  },
  title:
    "Nilsson quadrupole subshell trace-zero open-shell gain, Gallagher--Moszkowski odd-odd residual pairing $\\alpha$-invariance, and trans-magic closed-shell cliff asymmetry",
  uses: [
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:categorical-lagrangian",
    "meqou-foundations:def:aether-parameter",
    "prop:framing-spin-orbit-belt-scale",
    "prop:demand-stability",
  ],
  cites: [
    "nilsson1955",
    "gallagher-moszkowski1958",
    "bohr-mottelson-pines1958",
    "strutinsky1967",
    "mayer1949",
    "haxel-jensen-suess1949",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/nuclear/nilsson_oddodd_qbeta_and_translead_qalpha_probe.py",
    witness:
      "computations/nuclear/nilsson-oddodd-qbeta-and-translead-qalpha.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  proofs: ["prf:nilsson-deformed-shell-and-oddodd-pairing"],
  tags: [
    "nilsson-model",
    "quadrupole-deformation",
    "gallagher-moszkowski",
    "odd-odd-pairing",
    "magic-numbers",
    "beta-decay",
    "alpha-decay",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "Several conjuncts of the Lean `nilsson_oddodd_and_translead_cliff_package` restate its hypotheses (`0 < 2Δ − δ` and `2Δ − δ < 2Δ` restate `hnp_pos` and `hnp_lt`; the asymmetry conjunct restates `hasym`); the rest is a finite trace-zero sum, a parity-case evaluation, and `linarith` on the smeared-envelope relation `w a = s`. Marked trivial under the owner ruling of 2026-12-22 (RT-3 rank 3, owner card 2026-12-29); bean qou-da6d." },
    {
      kind: "status",
      date: "2026-12-09",
      body: "Proved at Stage T2 over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `ModuleCat`, `0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ`/`ℂ`) in `QOU/Nuclear/NilssonDeformedShellAndOddOddPairing.lean` (`nilssonQuadPartialSum_eq`, `nilssonQuadTrace_closed_subshell_zero`, `nilssonQuad_strict_step_and_open_subshell_gain`, `pairFourParity_alpha_step_zero`, `pairFourParity_isobaric_beta_dichotomy`, `gallagher_moszkowski_staggering_bounds`, `magicPiecewiseCusp_cliff_jump_and_210po_shift`, `strutinskySkewCleared_endpoints_midpoint_and_antisym`, `smeared_envelope_underpredicts_magic_cliff`, and `nilsson_oddodd_and_translead_cliff_package`). Certified at 85 dps (`0` float64, `0` fitted parameters, `selected = none`) across `2,542` AME2020 bindings, `1,009` composite `Q_{beta^-}` transitions, and `1,051` `Q_alpha` emitters in `computations/nuclear/nilsson-oddodd-qbeta-and-translead-qalpha.witness.json` for bean `qou-w7a2`.",
    },
  ],
});
