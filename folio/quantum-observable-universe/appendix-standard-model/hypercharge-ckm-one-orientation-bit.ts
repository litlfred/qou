import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hypercharge-ckm-one-orientation-bit",
  title: "One orientation bit carries both the hypercharge sign and the CKM CP sign",
  lean: { ref: "qou:QOU.StandardModel.HyperchargeCkmOneOrientationBit.signJ_eq_kappa_mul_signY" },
  uses: ["conj:ckm-hodge-dual-coupling", "def:neutrino-knot", "prop:twist-charge-anomaly-unique"],
  cites: ["jarlskog1985"],
  tags: ["appendix", "standard-model", "hypercharge", "ckm", "cp-violation", "sign-bit"],
  proofs: ["prf:hypercharge-ckm-one-orientation-bit"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster A). Covers HyperchargeCkmOneOrientationBit. Integer, rational and commutative-ring algebra. The CKM part is conditional on conj:ckm-hodge-dual-coupling. No sign is adopted; no Check A instance is built. Sorry-free." },
  ],
});
