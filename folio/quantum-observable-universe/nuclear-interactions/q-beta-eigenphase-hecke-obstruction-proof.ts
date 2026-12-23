import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-beta-eigenphase-hecke-obstruction",
  of: "prop:q-beta-eigenphase-hecke-obstruction",
  title: "Proof that no Hecke element with rational coefficients has the cosine-resummation eigenphases",
  uses: ["prop:q-beta-eigenphase-hecke-obstruction"],
  lean: {
    ref: "qou:QOU.Transcendental.CosResummationNoGo.no_hecke_element_trace_eq",
  },
});
