import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:bring-zeta5-ring-and-skew-plaquette-invariant",
  title: "Three-strand hook-representation commutator determinants and Bring $R[\\zeta_5]$ skew-plaquette non-vanishing",
  lean: {
    ref: "qou:QOU.EightfoldWay.bring_zeta5_ring_and_357_plaquette_nonzero_jarlskog",
    validation: "leanok",
  },
  uses: ["meqou-foundations:def:aether-parameter"],
  proofs: ["prf:bring-zeta5-ring-and-skew-plaquette-invariant"],
  cites: ["garside1969", "cabibbo1963", "kobayashi-maskawa1973", "jarlskog1985", "edge1978", "braden-disney-hogg-2022"],
  tags: ["brings-surface", "cyclotomic-ring", "jarlskog-invariant", "braid-b3"],
});
