import { definition } from "../../schema/builders";

export default definition({
  label: "def:frobenius-self-pairing-chirality",
  defines: ["frobenius-self-pairing-chirality"],
  title:
    "Chirality factor $a_K(\\beta) = \\mathrm{tr}_M(\\beta\\Delta_n^{2w(\\beta)})/\\mathrm{tr}_M(\\beta)$: the ribbon-framed writhe factor (blackboard framing)",
  lean: {
    ref: "qou:QOU.BraidKnot.ChiralityWritheRibbon.chiralityFactor",
    validation: "leanok",
  },
  uses: [
    "meqou-foundations:thm:jones-markov-trace",
    "meqou-foundations:def:braid-closure",
  ],
  cites: ["jones1987", "kassel1995"],
  tags: [
    "chirality",
    "writhe",
    "ribbon",
    "kauffman-framing",
    "blackboard-framing",
    "framed-invariant",
    "term-5",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Redefined (owner card tap 2027-01-01 17:48Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQM7cFfwrkMxCi6eSjW7UDVtt, option verbatim \"Redefine as the ribbon factor\"; consequence text verbatim: \"a_K becomes the ribbon-framed writhe factor already derived on main (1 + w h to first order); the self-pairing moves to a remark.\"). The label defined $a_K(\\beta) = \\tau(\\beta\\beta^*)/\\tau(1)$ with the antipode, which is the group inverse on braid words, so $a_K \\equiv 1$ (`QOU.BraidKnot.ChiralitySelfPairing.selfPairing_inverse`). That text is now rem:antipode-self-pairing-is-one, which carries the old generic Lean sibling; the pre-edit copies are in fsh-guts `retired-text/chirality-factor-ribbon-definition-2027-01-01`.",
    },
    {
      kind: "note",
      date: "2027-01-01",
      body: "Lean: `ChiralityWritheRibbon.chiralityFactor` is the ratio $\\sum_\\lambda w_\\lambda\\chi^\\lambda(\\beta)q^{2w\\kappa_\\lambda} / \\sum_\\lambda w_\\lambda\\chi^\\lambda(\\beta)$ over $\\mathbb{R}$ (with $q > 0$ in the `RibbonTwistEigenvalue` class). The page states it over a commutative ring with $q$ and $\\mathrm{tr}_M(\\beta)$ units; the numerator identity is ring-first (`QOU.BraidKnot.RibbonTwistExact.framing_change_exact`, `QOU.SchurWeyl.JucysMurphySpectrum.ribbon_framed_trace_remainder`).",
    },
    {
      kind: "note",
      date: "2027-01-01",
      body: "Not the same quantity: the mass-tower witness `computations/a-K-via-lp-dual-full.witness.json` uses a different \"a_K\": the convention-C closed form $C = (1+h, 1-h^2, (1-h^2)^2)$ for $A = 2, 3, 4$ (the per-pn-crossing product), compared there with an LP-dual sum. It is unrelated to this definition.",
    },
  ],
});
