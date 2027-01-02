import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:bring-equivariant-braid-labellings",
  lean: {
    ref: "qou:QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.BringEquivariantBraidLabellingsClass",
    validation: "leanok",
  },
  tracking: ["qou-7h4w", "qou-60sp"],
  title: "Symmetric braid labellings of Bring's surface",
  uses: ["meqou-foundations:def:brings-surface", "meqou-foundations:def:braid-group", "prop:bring-braid-labellings-tubes"],
  cites: [
    "garside1969",
    "dehornoy2015",
    "ivanov1992",
    "birman-lubotzky-mccarthy1983",
    "paris-rolfsen2000",
    "gonzalez-meneses-wiest2004",
    "birman-gebhardt-gonzalez-meneses2007",
  ],
  tags: ["bring-surface", "braid-group", "equivariance", "conjectural-framing"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Part (b) answered by hand in the negative: 30 is the least number of strands for a non-commutative image (bean qou-7h4w). Full argument in docs/audits/2027-01-02-foundations-and-bring-conjectures.md; group theory in MathlibExt/TorusOrbifoldCommute.lean (cone_eq_one, sphere_image, dihedral_cone_eq_one, dihedral_commuting, tube_count). Not in Lean: canonical reduction systems, centralisers and periodic braids." },
    {
      kind: "status",
      date: "2026-12-31",
      body: "Order-5 group obstruction and strand-threshold arithmetic proved unconditionally in `QOU.MassTheory.Vol1ExactAlgebraicConjecturesBridge.delta255_coprime_five_trivial_and_strand_thresholds`: any triple `(a, b, c)` with `b^5 = c^5 = abc = 1` in a group of exponent coprime to `5` (including `S_1..S_4`, `|S_4| = 24`) is trivial (`a = b = c = 1`), alongside `∀ n ≤ 9, n / 2 ≤ 4`, `5 * 2 = 10`, and `C(5,2) * 3 = 30`. Canonical reduction systems in `B_n/Z` and Part (b) remain open.",
    },
    { kind: "status", date: "2026-12-31", body: "Lean v4.35.0 Stage-T2 formalization (`QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.BringEquivariantBraidLabellingsClass`, `0` global instances, `fake_retirements = 0`) with proved consequence `equivariant_braid_pow`." },
    {
      kind: "status",
      date: "2026-12-14",
      body: "Entered as a conjecture on owner instruction 2026-12-14 (\"That seems that we should put the block in conjecturally.\"). Part (a) has a written argument (docs/audits/2026-12-14-e4-reducible-centralisers.md §2, with the abelian case in docs/audits/2026-12-14-bring-theta-abelian-images.md) whose group-theoretic steps are proved in Lean (`MathlibExt/EquivariantReducibleImages.lean`, `MathlibExt/A5OrbitBound.lean`, sorry-free), but whose braid-group inputs (canonical reduction systems, centralisers, finite subgroups of B_n/Z) are cited, not formalised. The existence statements from 10 and from 30 strands on are prop:bring-braid-labellings-tubes. Part (b) is open. Tracking bean: qou-60sp.",
    },
  ],
});
