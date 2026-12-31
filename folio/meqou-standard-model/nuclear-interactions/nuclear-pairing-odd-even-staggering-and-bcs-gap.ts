import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:nuclear-pairing-odd-even-staggering-and-bcs-gap",
  title:
    "Nuclear BCS pairing gap, three- and four-point odd--even mass staggering, Kramers $A^{-1/2}$ law, and even--even binding hierarchy",
  lean: {
    ref: "qou:QOU.Nuclear.NuclearPairingOddEvenStaggeringAndBCSGapBridge.nuclear_pairing_odd_even_staggering_and_bcs_gap_package",
    validation: "leanok",
  },
  uses: [
    "prop:isovector-pairing-isospin-energy",
    "prop:quasi-spin-pairing-gap",
  ],
  cites: [
    "bardeen-cooper-schrieffer1957",
    "bohr-mottelson-pines1958",
    "bohr-mottelson1969",
  ],
  proofs: ["prf:nuclear-pairing-odd-even-staggering-and-bcs-gap"],
  tags: [
    "nuclear-pairing",
    "bcs-gap",
    "odd-even-staggering",
    "kramers-law",
    "isobaric-parabola",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Machine-checked over any strictly ordered commutative ring `R` (`0 sorry`, `0` `[Field]` or `Matrix` binders, zero global premise instances, standard axioms `[propext, Classical.choice, Quot.sound]`) in `QOU/Nuclear/NuclearPairingOddEvenStaggeringAndBCSGapBridge.lean` (`nuclear_pairing_odd_even_staggering_and_bcs_gap_package`). The 105/95/85-dps AME2020 isotopic-chain comparison (Ca, Ni, Sn, Pb) and 7/7 magic-shell pairing collapse audit live in `rem:nuclear-pairing-odd-even-staggering-and-bcs-gap-comparison`.",
    },
  ],
});
