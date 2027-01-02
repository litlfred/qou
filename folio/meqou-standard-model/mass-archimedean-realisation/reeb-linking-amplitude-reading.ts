import { remark } from "../../schema/builders";

export default remark({
  label: "rem:reeb-linking-amplitude-reading",
  title: "Reading the normalised amplitude as the linking amplitude of the pn bond",
  interprets: "prop:reeb-linking-cwf-normalization",
  uses: ["prop:reeb-linking-cwf-normalization", "prop:reeb-pn-magnitude-criticality"],
  computation: {
    engine: "python",
    script: "computations/probes/reeb_5g_unit_anchor_scan.py",
    witness: "computations/probes/reeb-5g-unit-anchor-scan.witness.json",
    status: "experimental",
  },
  tags: ["exchange-sector", "pn-bond", "cwf", "reeb-flow", "gap-a4"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Split off from conj:reeb-linking-cwf-normalization: the physical identification, which is a reading and not a claim that could be proved (owner card tap 2027-01-02 10:11:57Z, \"Yes, apply all the verdicts\", card cmsg_01CLiYvjTLE97k3bqmy2GDQM4mGEnYANhS3N9qbzbSZH32; verdicts in docs/audits/2027-01-02-archimedean-mass-conjectures.md). No number changed. Old text in fsh-guts/retired-blocks/one-rule-2027-01-02-mass-archimedean/." },
  ],
});
