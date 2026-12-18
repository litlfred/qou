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
  cites: [
    "lawvere1963",
    "toen-vaquie2009",
    "vandaele1998",
    "lyubashenko1995",
    "bartlett-rudolph-spekkens2007",
    "giacomini-castro-ruiz-brukner2019",
    "vanrietvelde-hohn-giroud-castro-ruiz2020",
    "pareigis1971",
  ],
  examples: ["ex:quantum-universe-su2"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body: "Owner card tap 2026-12-18 (\"Split into two blocks\", card cmsg_01CLiYvjTLE97k3bqmy2GDQMULMyZNk2DDPHSBh6ASWr66): the models `(C, A, τ)` over a commutative ring, with the transcription functor, the observable quotient and the counting-ring remarks, moved verbatim to `def:quantum-universe-model`. This block is the ring-free pair `(C, A)` only, so results that use no τ can cite it without inheriting τ.",
    },
    {
      kind: "status",
      date: "2026-12-01",
      body: "Owner Rulings A–D (2026-12-01): separated the ring-free quantum universe `(C, A)` carrying pre-archimedean `HopfHaarData` (`haarIntegral` without global `coevaluation` or `Δ = Δ_Frob`, avoiding Pareigis finite-projectivity collapse `pareigis1971` on infinite coordinate Hopf algebras `vandaele1998`, with Frobenius coevaluation restricted to finite Peter–Weyl truncations `A_{≤ J}` `lyubashenko1995`) and natural frame coaction `δ_X : X → A ⊗ X` (`bartlett-rudolph-spekkens2007`, `giacomini-castro-ruiz-brukner2019`, `vanrietvelde-hohn-giroud-castro-ruiz2020`) from clean, light `R`-linear models `(C, A, τ)` (`QUModel R` in `QOU/Core/FunctorialQOUModelsAndNaturality.lean`, `lawvere1963`, `lack2004`, `toen-vaquie2009`) factoring through the faithful observable quotient `C_τ` (`cooper-long1997`, `bigelow1999`).",
    },
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/quantum-universe-0.svg", blockIndex: 0, hash: "314a93fa1bf4" },
  ],

});
