import { definition } from "../../schema/builders";

export default definition({
  label: "def:aether-connection-three-strands",
  title: "The aether connection on three strands",
  uses: ["prop:hecke-monodromy-step-two", "prop:kz-flat-every-n"],
  tags: ["kz-connection", "monodromy", "hecke-quadratic", "step-2"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "New: the choice that was part of conj:hecke-monodromy-step-two. The corpus had no definition of the aether connection, so naming it is a definition and not a claim. For three strands this meets the hypothesis class QOU.Mass.KZPullbackGenerators on paper; no Lean instance is claimed (owner card tap 2027-01-02 10:11:57Z, \"Yes, apply all the verdicts\", card cmsg_01CLiYvjTLE97k3bqmy2GDQM4mGEnYANhS3N9qbzbSZH32; verdicts in docs/audits/2027-01-02-archimedean-mass-conjectures.md). No number changed. Old text in fsh-guts/retired-blocks/one-rule-2027-01-02-mass-archimedean/." },
  ],
});
