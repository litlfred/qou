import { remark } from "../../schema/builders";

export default remark({
  label: "rem:spectral-duality-clark-limit-diagram",
  interprets: "thm:spectral-duality-and-cleared-clark-saddles",
  title:
    "Pre-Archimedean to Archimedean spectral-duality diagram: cyclic Toeplitz compression, Cauchy--Clark resolvent jets, and exact saddle interlacing",
  uses: [
    "thm:spectral-duality-and-cleared-clark-saddles",
    "def:q-resolvent",
    "prop:q-laplacian-spectral-tower",
    "prop:spectral-chart-correspondence",
  ],
  cites: [
    "cima-matheson-ross2006",
    "cima-ross-wogen2008",
    "cima-garcia-ross-wogen2010",
    "wenzl1988",
  ],
  tags: [
    "resolvent",
    "spectral-duality",
    "cauchy-transform",
    "clark-measures",
    "truncated-toeplitz",
    "commutative-diagram",
    "q-laplacian",
  ],
});
