import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nilsson-deformed-shell-and-oddodd-pairing",
  of: "thm:nilsson-deformed-shell-and-oddodd-pairing",
  title:
    "Proof of the Nilsson quadrupole subshell trace-zero open-shell gain, Gallagher--Moszkowski odd-odd residual pairing $\\alpha$-invariance, and trans-magic closed-shell cliff asymmetry",
  uses: [
    "thm:nilsson-deformed-shell-and-oddodd-pairing",
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:categorical-lagrangian",
    "meqou-foundations:def:aether-parameter",
    "prop:framing-spin-orbit-belt-scale",
    "prop:demand-stability",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.NilssonDeformedShellAndOddOddPairing.nilsson_oddodd_and_translead_cliff_package",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Explanatory human-readable narrative proof matching Items 1-3 of `thm:nilsson-deformed-shell-and-oddodd-pairing` 1-to-1 against `QOU.Nuclear.NilssonDeformedShellAndOddOddPairing.nilsson_oddodd_and_translead_cliff_package` at Stage T2 (`0` `sorry`, `0` custom axioms, `0` `[Field]`, `0` `Matrix`, `0` `ℝ`).",
    },
  ],
});
