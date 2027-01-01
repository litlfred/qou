import { remark } from "../../schema/builders";

export default remark({
  label: "rem:proton-twelve-weight-zero-search",
  title: "Why the 12 is not produced by the pole term or by the loop invariants",
  interprets: "prop:proton-identity-second-mass-functional",
  uses: [
    "prop:proton-identity-second-mass-functional",
    "prop:proton-borromean-assembly-pre-archimedean",
    "thm:proton-twelve-koszul-augmentation-and-cusp-neutrality",
    "conj:proton-borromean-assembly",
    "rem:calibration-inputs",
  ],
  cites: ["dimofte-garoufalidis-2013", "habiro2004cyclotomic"],
  tags: ["proton-mass", "bloch-group", "definition-commentary"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-20",
      body: "Owner card tap 2026-12-20 10:48:38Z, \"Open PR as drafted\" (thread \"Plan the attack on the proton mass law\"). The second-functional statement itself landed first as prop:proton-identity-second-mass-functional (2026-12-18); this remark adds only the weight argument, the computed invariants and the two-pin relation. Probes and audits: PR 14842 (charts, cone, 4_1 Habiro, S_2, S_3) and PR 14723 (1-loop). Beans qou-kpja, qou-694w.",
    },
  ],
});
