import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:coend-ribbon-functional",
  title: "The ribbon twist as a cocentral functional on the coend",
  tags: ["coend", "co-ribbon", "reconstruction", "twist", "framing", "post-transcription"],
  uses: ["def:quantum-universe", "prop:full-twist-twists", "prop:self-dual-loop-sign"],
  cites: ["majid1995", "lyubashenko1995", "kassel1995"],
  tracking: ["qou-44y8"],
  provedIn: { cite: "majid1995", locator: "Ch. 9 (Representation theory, pp. 436-526: reconstruction of a dual-quasitriangular Hopf algebra from a braided fibre functor); Ch. 10 (braided groups, the coend in the category itself). Section numbers unverified." },
  authorNotes: [
    { kind: "note", date: "2026-12-10", body: "Owner card 2026-12-10, verbatim option: \"Cited proposition + update frame/framing remark (Recommended)\". Citation result, no Lean (Mathlib has no coend reconstruction). The right coaction is used; a left coaction written as (iota_X x id)(coev_X x id) does not typecheck. The balancing formula was checked by hand in the convention stated in the block. Item (iv) convention: theta acts by the central ribbon element v, and u v^-1 is the pivotal element (Kassel Ch. XIV); the opposite convention replaces v by v^-1." },
  ],
});
