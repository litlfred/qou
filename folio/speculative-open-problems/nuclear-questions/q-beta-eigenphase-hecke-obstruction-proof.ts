import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-beta-eigenphase-hecke-obstruction",
  renamedFrom: ["meqou-standard-model:prf:q-beta-eigenphase-hecke-obstruction"],
  of: "prop:q-beta-eigenphase-hecke-obstruction",
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "The lower bound of alpha in item 1 now carries the factor 1/2 that follows from the two bounds given; it read q - 2. Lean (exists_alpha_eq) proves the stronger q - 2 by a finer estimate. Only unboundedness is used." },
  ],
  title: "Proof that no Hecke element with rational coefficients has the cosine-resummation eigenphases",
  uses: ["prop:q-beta-eigenphase-hecke-obstruction"],
  lean: {
    ref: "qou:QOU.Transcendental.CosResummationNoGo.no_two_cos_alpha_every_item",
  },
});
