import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:haar-link-integral-premise",
  title: "The link integral for coloured surfaces, as a named premise: Haar invariance forces channels along a chain, and the balanced trace is consistent where the raw one is not",
  lean: { ref: "qou:QOU.StandardModel.ColourHaarLinkGluing.chain_constant" },
  uses: ["prop:twist-weight-full-twist-content"],
  tags: ["confinement", "wilson-loop", "area-law", "haar-state", "named-premise"],
  proofs: ["prf:haar-link-integral-premise"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D, confinement S6 group). Covers ColourHaarLinkGluing (audit docs/audits/2026-12-25-confinement-remaining-gaps.md; epic qou-f2xg). QuantumHaarGluing is a structure with no instance; the library has a Haar state only for O_q(SU(2)). Sorry-free, no measured value." },
  ],
});
