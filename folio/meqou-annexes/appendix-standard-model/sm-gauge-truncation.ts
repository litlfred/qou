import { remark } from "../../schema/builders";

export default remark({
  label: "rem:sm-gauge-truncation",
  renamedFrom: ["conj:sm-gauge-truncation"],
  title:
    "Reading: $\\mathrm{SU}(3) \\times \\mathrm{SU}(2) \\times \\mathrm{U}(1)$ in the archimedean gauge image",
  lean: {
    ref: "qou:QOU.StandardModel.StandardModelTruncation",
    validation: "not_checked",
  },
  uses: [
    "meqou-standard-model:def:standard-model",
    "meqou-foundations:prop:quantum-weyl-colour-swap-is-lusztig",
    "meqou-foundations:def:gauge-action-groupoid",
    "meqou-foundations:thm:su2-emergence",
    "meqou-foundations:def:writhe-character",
    "meqou-standard-model:conj:g-action-on-aether",
    "meqou-standard-model:ident:electroweak-higgs-torus-link-triplet",
  ],
  tags: [
    "appendix",
    "standard-model",
    "gauge-theory",
    "electroweak",
    "color",
    "open-problem",
  ],
  cites: ["tong2017", "bilson-thompson2005", "baez-huerta2010"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card tap of 2027-01-01 19:55:52Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQM7i4tTQWFrcaxQJYDjdHaW8, option \"Yes, all twelve\"). Kind conjecture -> remark marked as a reading: the restriction of the fibre functor to observable scales has no definition, so the former statement could be neither proved nor refuted. The Lean class is kept and has no instance. The factors now name axiom S0 (owner, 2027-01-01 18:05Z: \"selected from SM axioms should indicated SM axioms, not selected.\"). The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-sm-annex-eightfold/`." },
    { kind: "status", date: "2026-12-26", body: "Owner card tap 2026-12-26 10:11:41Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMBJkDwNkWhdA2yowudjXoyA), verbatim option \"Hypercharge is a fibre derivation\". Added to the structural-constraint paragraph: the U(1) factor is a fibre derivation, not a monoidal gauge automorphism, preserving only the joint Λ⁵ form; cites baez-huerta2010. No wording removed (salvaged from PR #19753)." },
    { kind: "status", date: "2026-12-25", body: "Hypercharge convention (owner card 2026-12-25, \"Q = T₃ + Y everywhere\"; docs/audits/2026-12-25-hypercharge-pdg-convention.md). Old wording 'the proton and neutron share Y = +1'; the nucleon value is the Gell-Mann–Nishijima (strong) hypercharge, now written Y_s = B + S = +1." },
    { kind: "status", date: "2026-12-15", body: "Restated (issue #14953, PR #14954). Owner card tap 17:42:41Z 2026-12-15, verbatim option \"Pin G_arch to the image\" on \"Fix SM gauge truncation, which is vacuous (any G_arch works)?\". G_arch is now the Tannaka group Aut⊗(τ|obs) of the truncation, not an arbitrary receiving group; the SU(3) paragraph now records that the colour input V = K³ (Jimbo gl₃, Lusztig identification) must be supplied, as thm:su2-emergence forbids deriving it from SU_q(2) data. The Lean carrier QOU.StandardModel.StandardModelTruncation is still stated over a free group and needs the same pinning (follow-up). Old wording in fsh-guts at retired-blocks/appendix-standard-model/sm-gauge-truncation.md." },
    { kind: "status", date: "2026-12-07", body: "Tracked by bean qou-ny41 (open work on this conjecture)." },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: UNDERDEFINED. Class is over a free group G; satisfied by G = SU3×SU2×U1. G_arch is not defined anywhere, so no statement about the framework is made.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    {
      kind: "status",
      date: "2026-07-31",
      body:
        "**Primary conjecture, no instance; per-factor status is " +
        "uneven.** $\\mathrm{SU}(2)$: the fibre gauge group is proved " +
        "(`thm:su2-emergence`) — which is also the structural " +
        "obstruction: the embedding cannot land in a single fibre. " +
        "$\\mathrm{U}(1)$: $Q = w/2$ and $w \\mapsto I_3$ are derived; " +
        "hypercharge $Y$ is open (falsified as a writhe map; missing " +
        "second crossing invariant — see the 2026-06-02 hypercharge " +
        "audit). $\\mathrm{SU}(3)$: open; only octonion/" +
        "colour-complex-structure Lean fragments exist. The " +
        "freeze-out/truncation mechanism has no derivation.",
    },
  ],
});
