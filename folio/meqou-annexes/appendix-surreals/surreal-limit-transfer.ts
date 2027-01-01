import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:surreal-limit-transfer",
  renamedFrom: ["conj:surreal-limit-transfer"],
  title:
    "Surreal limit transfer: limits as standard-part equalities via an $\\omega$-evaluation",
  lean: {
    ref: "qou:QOU.AppendixSurreals.SurrealLimitTransfer",
    validation: "not_checked",
  },
  provedIn: {
    cite: "ehrlich2001",
    locator: "p. 1253: every real-closed ordered field is isomorphic to an initial subfield of No. The embedding over R uses that No is an eta_On real-closed field (Conway 1976; Alling 1987), model completeness of RCF, and universality of saturated models over small parameter sets (Chang-Keisler 1990, §5.1; lemma number unverified)",
  },
  tags: [
    "archimedean-bridge",
    "surreal-numbers",
    "standard-part",
    "nonstandard-analysis",
    "limits",
    "inequality-to-equality",
    "archimedean",
    "cited-theorem",
  ],
  uses: [
    "meqou-foundations:def:surreal-standard-part-functor",
    "rem:st-is-median-resummation",
  ],
  cites: [
    "berarducci-mantova2019", "robinson1966", "berarducci-mantova2018", "conway1976", "ehrlich2012", "ehrlich2001", "alling1987", "chang-keisler1990", "goldblatt1998"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Original wording: \"derived, fully proved, from the class fields in the Lean sibling\"; \"The conjecture is carried as a content-bearing Lean `class` with **no instance** — the honest open state.\"; \"the axiomatised `SurrealField` interface alone\"." },
    { kind: "note", date: "2027-01-01", body: "Relabelled from `conj:surreal-limit-transfer` to a cited proposition under the owner's one rule of 2027-01-01 (card tap \"Apply all, one PR per group\", decision cmsg_01CLiYvjTLE97k3bqmy2GDQMTYxy6EDPi1j9JpaMqRgHPy). The Lean ref is a hypothesis class on the abstract `SurrealBase` interface, kept as the interface hypothesis. Its instance at the ultrapower is built (`QOU.AppendixSurreals.HyperrealTransfer.surrealLimitTransferHyperreal`, Mathlib `Hyperreal`); the instance at $\\mathbf{No}$ is cited, not built, because $\\mathbf{No}$ has no field structure in Mathlib. The class field `evalOmega_const` requires constants to map exactly to `ofReal r`, so the cited $\\mathbf{No}$ instance is the one given by the embedding over $\\mathbb{R}$ in the proof, not an arbitrary initial-subfield embedding. The two consequences are proved in Lean without the class (`tendstoReal_le_of_eventuallyLE`, via `QOU.Core.CutLimit`) and from it (`standardPart_evalOmega_of_tendstoReal`). Pre-edit text in fsh-guts `retired-text/claude/surreals-relabels-2027-01-01`." },
  ],
});
