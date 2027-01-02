import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:birman-murakami-wenzl-relations-on-a-self-dual-strand",
  title: "The Birman–Murakami–Wenzl relations on a self-dual strand",
  lean: { ref: "qou:QOU.HeckeTemperleyLieb.BraidedTensorPowerAction.isBMWRep_strand" },
  proofs: ["prf:birman-murakami-wenzl-relations-on-a-self-dual-strand"],
  uses: ["prop:tl-relations-from-self-dual-strand", "def:hecke-curvature-2-cocycle", "def:snake-identity"],
  cites: ["birmanwenzl1989", "murakami1987", "turaev1988", "wenzl1990"],
  tags: ["birman-murakami-wenzl", "temperley-lieb", "braiding", "self-dual-object"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-xlfx, group 6). Lean: HeckeTemperleyLieb/StrandBMW.lean, isBMWRep_strand, on n + 1 strands. braiding_cap (the cap is an eigenvector) and strand_ete are in StrandSkein.lean; capCup_capCup, cross_cross_capCup and capCup_cross_cross are in StrandTangle.lean. The relation r - 1/r = z(1 - delta) and the two examples are on this page only. In Lean composition is written from left to right." },
  ],
});
