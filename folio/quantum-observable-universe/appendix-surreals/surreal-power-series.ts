import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:surreal-power-series",
  title: "Every real power series has a value at an infinitesimal",
  lean: { ref: "qou:QOU.AppendixSurreals.surreal_power_series" },
  uses: ["rem:conway-normal-form"],
  tags: ["surreal-numbers", "asymptotic-expansion", "conway-normal-form", "infinitesimal"],
  cites: ["conway1976", "gonshor1986", "ehrlich2012"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Lean: QOU.AppendixSurreals.surreal_power_series, axioms propext, Classical.choice, Quot.sound. It proves the class HahnSubstrate for the surreal numbers (hahnSubstrate_surreal). Known: the case of integer exponents of Conway's normal form (Conway 1976 Ch. 3, Gonshor 1986 Ch. 5). Bean qou-juij.",
    },
  ],
});
