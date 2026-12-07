import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mobius-energy",
  lean: { ref: "qou:QOU.BraidsAndKnots.mobius_energy",
    validation: "not_checked",
  },
  title: "Categorical recovery of Möbius energy",
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Lean `QOU.BraidsAndKnots.mobius_energy` / `CategoricalMobiusEnergy` carries the classical limit as a structure field (`classicalLimit`) rather than taking (R) and (N) as hypotheses; the formaliser should split it into those two hypotheses." },
    { kind: "caveat", date: "2026-08-23", body: "The lean.ref target `mobius_energy` (`QOU/BraidsAndKnots/mobius_energy.lean`) is a context-class projection (`:= ctx.claim_mobius_energy`): the claim `q = 1 → E_cat = c_topo * E_class` is stated and assumed, not derived." },
    { kind: "note", date: "2026-09-15", body: "The additive constant in the classical limit is unconstrained. `CategoricalMobiusEnergy` (`QOU/MassTheory/MobiusEnergy.lean`) carries `classicalLimit : energy = (1/4) * classicalEnergy.value + classicalLimitConst` with `classicalLimitConst : ℝ` a free field; `classicalLimitConst_surjective` realises every real value at fixed `classicalEnergy`, and `no_universal_classicalLimitConst` rules out any `k` holding for all instances (sorry-free, axioms `[propext, Classical.choice, Quot.sound]`). The block establishes the shape of the limit (affine in the classical energy, slope 1/4), not a topological normalisation; fixing the constant to a knot-type invariant needs structure pinning the additive zero of `E_cat`, which is a research target." },
  ],
  tags: ["mobius-energy", "categorical-mass", "knot-energy", "q-deformation"],
  uses: [
    "def:categorical-action",
    "def:mass-identity",
    "rem:frobenius-simplification",
    "lem:mobius-energy-frobenius-kernel",
  ],
  proofs: ["prf:mobius-energy"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/mobius-energy-0.svg", blockIndex: 0, hash: "1582a4fa10bb" },
  ],
});
