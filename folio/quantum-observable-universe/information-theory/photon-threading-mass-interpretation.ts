import { remark } from "../../schema/builders";

export default remark({
  interprets: "conj:photon-threading-mass",
  label: "rem:photon-threading-mass-interpretation",
  title:
    "The three computations agree, the physical threading picture, and gauge invariance",
  uses: [
    "conj:photon-threading-mass",
    "def:mass-identity-C",
    "cor:braid-rest-energy",
    "thm:groebner-shirshov-energy",
    "ex:photon-wavefront",
  ],
  cites: ["yekutieli2015", "reshetikhin1991"],
});
