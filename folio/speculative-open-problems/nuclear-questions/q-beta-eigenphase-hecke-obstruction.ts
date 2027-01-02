import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-beta-eigenphase-hecke-obstruction",
  renamedFrom: ["meqou-standard-model:prop:q-beta-eigenphase-hecke-obstruction"],
  lean: {
    ref: "qou:QOU.Transcendental.CosResummationNoGo.no_hecke_element_trace_eq",
  },
  title:
    "No element of $H_3(q)$ with coefficients rational in $q$ has eigenvalues $e^{\\pm i(z-1)h/2}$ on $V_{(2,1)}$",
  uses: ["meqou-foundations:def:hecke-normal-form"],
  proofs: ["prf:q-beta-eigenphase-hecke-obstruction"],
  tags: ["q-beta", "eigenphase", "obstruction", "hecke-algebra", "transcendence"],
});
