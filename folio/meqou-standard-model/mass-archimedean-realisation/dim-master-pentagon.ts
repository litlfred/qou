import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:dim-master-pentagon",
  renamedFrom: ["conj:dim-master-pentagon"],
  title: "The master pentagon in the Ding–Iohara–Miki algebra",
  provedIn: { cite: "hu2025-skein-pentagon", locator: "Theorem 2.12 and Remark 2.13" },
  tracking: ["qou-hu24"],
  lean: { ref: "qou:QOU.BraidsAndKnots.EllipticHallPentagon.pentagon", validation: "not_checked" },
  uses: [
    "meqou-foundations:def:q-dilogarithm",
    ],
  cites: ["hu2025-skein-pentagon", "zenkevich2023", "garsia-mellit2016", "ding-iohara1997", "miki2007", "feigin-hashizume2009", "schiffmann-vasserot2013", "faddeev-kashaev1994"],
  tags: [
    "tier:S",
    "dim-algebra",
    "master-pentagon",
    "duality-d17",
    "macdonald",
    "q-dilogarithm",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "The Lean reference is now a proof of the identity from the relations of the algebra (QOU/BraidsAndKnots/EllipticHallPentagon.lean). Its one hypothesis, that in positive vertical degree only 0 commutes with e_(1,0), follows for generic parameters from the embedding in the shuffle algebra (Schiffmann-Vasserot 2013; Theorem 3.3 in Negut, arXiv 1209.3349), which is cited. So the page keeps provedIn (bean qou-hu24). In the quantum plane both hypotheses are proved (plane_pentagon)." },
    { kind: "status", date: "2027-01-02", body: "Conjecture to cited proposition. The old sentence spoke of each operational pentagon flavour, which was not defined. The page now states the identity of Zenkevich (2023, Conjecture 1), proved by Hu (arXiv 2401.10817v2, Theorem 2.12 and Remark 2.13), who also credits an independent proof by Nakamura. The Lean reference is the formal step that a map respecting products carries a pentagon to a pentagon (owner card tap 2027-01-02 10:11:57Z, \"Yes, apply all the verdicts\", card cmsg_01CLiYvjTLE97k3bqmy2GDQM4mGEnYANhS3N9qbzbSZH32; verdicts in docs/audits/2027-01-02-archimedean-mass-conjectures.md). No number changed. Old text in fsh-guts/retired-blocks/one-rule-2027-01-02-mass-archimedean/." },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`): `2026-08-23-free-prop-field-triviality-probe.lean` records that bare `Prop`-valued fields on `DimMasterPentagon` were trivially inhabited by `⟨True⟩`.",
      see: "docs/audits/2026-08-23-free-prop-field-triviality-probe.lean",
    },
  ],
});
