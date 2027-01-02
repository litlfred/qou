import { definition } from "../../schema/builders";

export default definition({
  label: "def:categorical-bra-ket",
  title: "Categorical bra--ket notation",
  defines: ["categorical-bra-ket"],
  lean: {
    ref: "qou:QOU.Core.CategoricalBraKet.categorical_bra_ket_master",
    validation: "leanok",
  },
  uses: [
    "meqou-standard-model:prose:intro-physics-notation-translation",
    "rem:glossary-monoidal-category",
    "rem:glossary-braided-monoidal-category",
    "rem:glossary-exact-pairing",
    "rem:glossary-pivotal-category",
    "rem:glossary-r-linear-category",
  ],
  cites: [
    "dirac1939",
    "lawvere1964",
    "penrose1971",
    "kelly-laplaza1980",
    "joyal-street1991",
    "turaev1994",
    "abramsky-coecke2004",
    "baez2006",
    "selinger2007",
    "coecke2017",
  ],
  tags: [
    "glossary",
    "category-theory",
    "monoidal",
    "bra-ket",
    "dagger-category",
    "notation",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Constructively formalized at Stage T0/T1 over arbitrary `[Category C] [MonoidalCategory C]` and `[BraidedCategory C]` in `QOU/Core/CategoricalBraKet.lean` (`Ket`, `Bra`, `ketAct`, `braAct`, `ketTensor`, `braTensor`, `braKet`, `matrixElem`, `ketBra`, `DaggerCategory`, curried slot operators `slotLeft`, `slotRightOnBras`, `slotRightViaDagger`, `rankOneSlot`, `expectSlot`, `partialBraLeft`, `frobeniusPairing_eq_matrixElem`, `BraidedDualPair.braidedTrace_ketBra_eq_braKet`, and `categorical_bra_ket_master`; `0 sorry`, `0` custom axioms, `0 [Field]`, `0 Matrix`, `0 ModuleCat`, `0 ℝ/ℂ`, `0 classical`).",
    },
  ],
});
