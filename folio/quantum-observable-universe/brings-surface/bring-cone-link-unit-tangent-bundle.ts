import { remark } from "../../schema/builders";

/**
 * The link of the Bring cone's vertex is the unit tangent bundle UT(Sigma_4),
 * Euler number -6, with split sl_2(R) Reeb triad; why the compact su(2) bracket
 * of lem:bring-cone-reeb-quaternionic-twist is a statement about the smooth
 * quaternionic model and not about the link.
 */
export default remark({
  label: "rem:bring-cone-link-unit-tangent-bundle",
  title: "The link of the Bring cone is $UT(\\Sigma_4)$, not a $3$-Sasakian space form",
  interprets: "lem:bring-cone-reeb-quaternionic-twist",
  lean: {
    ref: "qou:QOU.Brings.bring_link_euler",
    sorryFree: true,
    validation: "not_checked",
  },
  uses: [
    "lem:bring-cone-reeb-quaternionic-twist",
    "def:bring-cone-tetraplectic-structure",
  ],
  cites: ["orlik-wagreich1971", "milnor1968"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Moved out of the statement of `lem:bring-cone-reeb-quaternionic-twist` by the result-completeness drain (owner standing rule 2026-12-11, rule 3: an unproved trailing claim becomes a remark). Only the Euler-number arithmetic is in Lean (`QOU.Brings.bring_link_euler`, `bring_over_hopf`); the link identification is Orlik–Wagreich, and (ii)–(iii) are standard facts quoted, not formalised. Audit: `docs/audits/2026-09-03-bring-cone-link-is-the-unit-tangent-bundle.md` (beans `qou-m3sh`, `qou-rydq`).",
    },
  ],
  tags: ["tetraplectic", "bring-cone", "reeb-triad", "seifert", "link"],
});
