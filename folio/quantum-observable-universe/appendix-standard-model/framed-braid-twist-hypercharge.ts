import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:framed-braid-twist-hypercharge",
  title: "Framed-braid self-linking, the Z/6 hypercharge group, and the twist-normalised anomaly solution",
  lean: { ref: "qou:QOU.StandardModel.FramedBraidRibbonTwistHypercharge.chiral_twist_excludes_vectorlike_and_derives_gmn" },
  uses: ["prop:twist-charge-anomaly-unique", "prop:anomaly-free-neutral-forces-hypercharge", "prop:hypercharge-glue-witt-class"],
  cites: ["geng-marshak1989", "bilson-thompson2005"],
  tags: ["appendix", "standard-model", "hypercharge", "framing", "twist", "anomaly"],
  proofs: ["prf:framed-braid-twist-hypercharge"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster A). Covers FramedBraidRibbonTwistHypercharge. Commutative ring; anomaly classification over a characteristic-zero domain. The survivor twist multisets and the electron twist normalisation are inputs; deriving the representation content and anomaly cancellation from the axioms stays open. Sorry-free." },
  ],
});
