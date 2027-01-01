import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mobius-energy",
  lean: { ref: "qou:QOU.BraidsAndKnots.mobius_energy",
    validation: "not_checked",
  },
  title: "Categorical recovery of Möbius energy",
  authorNotes: [
    { kind: "note", date: "2026-12-26", body: "The closing paragraph on the additive constant moved to rem:mobius-energy-additive-constant (owner standing rule 2026-12-11, case 3; agreement review restale-review-r4, 2026-12-26), without its unproved clause on the Möbius invariance of E_cat. The statement now ends with the limit relation and the definition of E." },
    { kind: "note", date: "2026-12-07", body: "Lean `QOU.BraidsAndKnots.mobius_energy` (in `lean/QOU/Transcendental/BraidsAndKnots/MobiusEnergyClassicalLimit.lean`, behind the transcendental boundary since it is a limit over ℝ) derives the classical limit from the statement's hypotheses: the Frobenius--Hopf kernel reductions (`hFH`), (R) (`hR`, with the remainder integrating to one constant $c$ for every curve, `hRconst`) and (N) (`hN`), together with the passage of the limit $q \\to 1$ under the integral (`hlim`). The double integral is modelled as a linear functional `TwoPointIntegral`; the conclusion is $E_{\\mathrm{cat}}(\\varrho) \\to \\tfrac14 E(\\varrho) + c$ with $c$ independent of $\\varrho$. The older context projection `QOU.Braiding.mobius_energy` in `lean/QOU/BraidsAndKnots/mobius_energy.lean` is not the linked declaration." },
    { kind: "note", date: "2026-09-15", body: "The additive constant in the classical limit is unconstrained. `CategoricalMobiusEnergy` (`QOU/MassTheory/MobiusEnergy.lean`) carries `classicalLimit : energy = (1/4) * classicalEnergy.value + classicalLimitConst` with `classicalLimitConst : ℝ` a free field; `classicalLimitConst_surjective` realises every real value at fixed `classicalEnergy`, and `no_universal_classicalLimitConst` rules out any `k` holding for all instances (sorry-free, axioms `[propext, Classical.choice, Quot.sound]`). The block establishes the shape of the limit (affine in the classical energy, slope 1/4), not a topological normalisation; fixing the constant to a knot-type invariant needs structure pinning the additive zero of `E_cat`, which is a research target." },
  ],
  tags: ["mobius-energy", "categorical-mass", "knot-energy", "q-deformation"],
  uses: [
    "meqou-foundations:def:categorical-action",
    "def:mass-identity",
    "meqou-foundations:rem:frobenius-simplification",
    "lem:mobius-energy-frobenius-kernel",
  ],
  proofs: ["prf:mobius-energy"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/mobius-energy-0.svg", blockIndex: 0, hash: "1582a4fa10bb" },
  ],
});
