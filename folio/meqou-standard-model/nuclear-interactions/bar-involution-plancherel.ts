import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bar-involution-plancherel",
  proofs: ["prf:bar-involution-plancherel"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Split from `conj:bar-involution-invariance` (bean qou-skf0): items (1) and (2) are proved unconditionally, with ring-first Lean over any commutative ring. Item (3), on normal forms, is settled by `prop:bar-fixed-normal-forms`." },
  ],
  title: "Bar and transpose invariance of the Plancherel weights",
  lean: {
    ref: "qou:QOU.SchurWeyl.PlancherelWeightBar.bar_involution_plancherel",
    validation: "not_checked",
  },
  cites: ["kashiwara1991"],
  computation: {
    engine: "mpmath",
    script: "computations/audits/brundan_kleshchev_audit.py",
    witness: "computations/audits/brundan-kleshchev-audit.witness.json",
    status: "verified",
  },
  tags: ["bar-involution", "plancherel-weight", "invariance", "transpose"],
});
