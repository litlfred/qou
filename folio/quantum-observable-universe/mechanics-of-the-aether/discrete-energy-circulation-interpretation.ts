import { remark } from "../../schema/builders";

export default remark({
  label: "rem:discrete-energy-circulation-interpretation",
  title: "The finite complex as a model of the $q$-Navier--Stokes system",
  uses: ["prop:discrete-energy-circulation", "def:q-navier-stokes", "def:categorical-q-ext-deriv", "prop:categorical-dq-squared"],
  cites: ["mohamed-hirani-samtaney2016"],
  tags: ["navier-stokes", "discrete-exterior-calculus", "kelvin-circulation"],
});
