import { remark } from "../../schema/builders";

/**
 * How the data of prop:brings-is-qou feed thm:qu-to-qou to make Bring's surface
 * a quantum observable universe. Conditional; not formalised.
 */
export default remark({
  label: "rem:brings-is-qou-passage",
  title: "Bring's surface as a quantum observable universe",
  interprets: "prop:brings-is-qou",
  uses: [
    "prop:brings-is-qou",
    "def:quantum-observable-universe",
    "prop:objects-with-duals",
    "thm:qu-to-qou",
    "prop:yekutieli-lifting",
    "prop:tangent-torsor-lifting",
    "prop:jet-prolongation",
  ],
  cites: ["woronowicz1987-twisted-su2", "majid1995"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "The Hopf–Haar object is the braided form of O_q(SU(2)) and the category is that of all comodules, rigid only on finitely generated projective fibres (owner card 2026-12-28 01:07Z, \"Limit rigidity to finite objects\"; bean qou-z3rb). The remark took A = O_q(SU(2)) with its ordinary product in a rigid Rep(SU_q(2)); no such model exists (prop:objects-with-duals)." },
    { kind: "status", date: "2026-12-23", body: "Owner, 2026-12-23, card \"Restate the lifting proposition so that every part is proved?\": \"Split it into two theorems\". The gerbe hypothesis is stated for given central extensions, not for the brane tower. The brane tower supplies no central extension: the kernel of $TG \\to G$ is $\\mathrm{Lie}(G)$ with the adjoint action, and the extension splits (`prop:tangent-torsor-lifting`; bean qou-plof)." },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Moved out of `prop:brings-is-qou` by the result-completeness drain (owner standing rule 2026-12-11, rules 3 and 4): the construction of the quantum observable universe, the rank-3 Woronowicz calculus (cited) and the Haar-form and gerbe hypotheses. The Lean of the proposition (`brings_qou_data`) proves the data, not this passage; `thm:qu-to-qou` itself formalises only part of its statement.",
    },
    { kind: "note", date: "2026-12-14", body: "This construction is not formalised in Lean (moved from prose)." },
  ],
  tags: ["brings-surface", "qou", "conditional"],
});
