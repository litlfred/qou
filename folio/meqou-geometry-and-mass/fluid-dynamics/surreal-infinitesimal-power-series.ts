import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:surreal-infinitesimal-power-series",
  title: "Existence, squeezing characterization, and non-uniqueness of surreal values for formal real power series",
  lean: { ref: "qou:QOU.AppendixSurreals.surreal_power_series" },
  uses: [],
  cites: ["conway1976", "gonshor1986", "ehrlich2012"],
  tags: ["surreal-numbers", "asymptotic-expansion", "conway-normal-form", "infinitesimal"],
});
