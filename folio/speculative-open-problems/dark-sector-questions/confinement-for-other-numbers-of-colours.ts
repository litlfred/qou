import { remark } from "../../schema/builders";

export default remark({
  label: "rem:confinement-for-other-numbers-of-colours",
  interprets: "meqou-standard-model:def:standard-model",
  title: "The strong force for other numbers of colours",
  tags: ["dark-sector", "asymptotic-freedom", "banks-zaks"],
  uses: ["meqou-standard-model:def:standard-model"],
  cites: ["caswell1974", "jones1974"],
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "From the third paragraph of rem:confinement-topological-interpretation (Standard Model volume, Nuclear Interactions and Binding). The signs of the coefficients and the range 143 to 150 were recomputed. Left out because not recomputed: the 16.35 to 16.94 decades of the strong scale and the remaining factor for Newton's constant. Old text in fsh-guts retired-blocks/2027-01-02-shell-closure-section. Lean of the coefficients: QOU.StandardModel.GenericQOUAsymptoticFreedomBanksZaksAndHierarchyBridge." },
  ],
});
