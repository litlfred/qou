import { proof } from "../../schema/builders";

export default proof({
  label: "prf:primitive-braid-rep-conductor-seven",
  title: "Proof: a primitive non-self-dual three-dimensional braid representation has conductor seven",
  uses: ["prop:primitive-braid-rep-conductor-seven"],
  cites: ["blichfeldt1917", "schur1911", "atlas1985"],
  citedSteps: [{ cite: "schur1911" }, { cite: "atlas1985" }],
});
