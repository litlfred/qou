import { definition } from "../../schema/builders";

export default definition({
  label: "def:quantum-universe",
  defines: ["quantum-universe"],
  title: "Quantum Universe",
  tags: ["category-theory", "quantum"],
  lean: { ref: "qou:QOU.QuantumUniverse",
    validation: "not_checked",
  },
  // `def:frobenius-hopf-aether` now precedes `def:quantum-universe` in
  // `sec:quantum-universe` (qou-ig2d, Owner Ruling 2026-11-19), breaking the
  // former cross-chapter 3-cycle:
  //   def:snake-identity → def:frobenius-hopf-aether → def:quantum-universe → def:frobenius-pairing.
  uses: ["def:rigid-monoidal-category", "def:frobenius-hopf-aether"],
  examples: ["ex:quantum-universe-su2"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/quantum-universe-0.svg", blockIndex: 0, hash: "7d5b5776ad75" },
  ],

});
