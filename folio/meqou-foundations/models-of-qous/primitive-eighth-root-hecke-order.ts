import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:primitive-eighth-root-hecke-order",
  title: "Algebraic identities and Hecke generator order at a primitive eighth root of unity",
  lean: {
    ref: "qou:QOU.BraidKnot.Zeta8Witness.zeta8_witness",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:primitive-eighth-root-hecke-order"],
  cites: ["wenzl1988", "jones1987", "witten1989"],
  tags: ["habiro-ring", "hecke-algebra", "cyclotomic", "roots-of-unity"],
});
