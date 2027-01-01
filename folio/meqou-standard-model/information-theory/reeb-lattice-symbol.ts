import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:reeb-lattice-symbol",
  title: "The symbol of the dilation lattice and the q-shell capacity",
  lean: { ref: "qou:QOU.FluidDynamics.ValenceShellCapacity.reeb_lattice_symbol" },
  proofs: ["prf:reeb-lattice-symbol"],
  uses: ["meqou-geometry-and-mass:prop:discrete-quantum-pressure"],
  tags: ["reeb-pressure", "generating-function", "shell-capacity"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.FluidDynamics.ValenceShellCapacity.reeb_lattice_symbol. Axioms propext, Classical.choice, Quot.sound at most. Issue #21147." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `ReebSpectralTransform` (`symbol_eq`, `symbol_one`, `symbol_dual`, `double_pole_response`, `one_sided_response`), `ValenceShellCapacity` (`qint_three`, `shellCap_two`, `qint_one_point`, `shellCap_classical`). The bond-length readings are classes with no instance: `QSpiralLengthRule` (`QSpiralBondLength`), `BackscatterLengthIsUnitLength`, `ForwardHitResponse`, `QFrameUnitReading`, `StepRatioRule`, `TwoCausalLaws`; what is proved from them says nothing about whether they hold." },
  ],
});
