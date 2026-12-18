import { remark } from "../../schema/builders";

export default remark({
  interprets: "conj:q-ns-wellposedness",
  label: "rem:q-ns-research-programme",
  title: "Open problems in the $q$-deformed Navier--Stokes programme",
  uses: [
    "def:qns-unit-layers",
    "conj:ns-obstruction-tower",
    "conj:ns-obstruction-computation",
    "prop:q-bkm-criterion",
    "rem:berry-vortex-moduli",
    "rem:vortex-reconnection",
    "rem:acoustic-horizon-conditions",
    "conj:regularity-breakdown",
    "conj:levi-degeneracy",
  ],
  tags: [
    "research-programme",
    "navier-stokes",
    "regularity",
    "open-problems",
  ],
});
