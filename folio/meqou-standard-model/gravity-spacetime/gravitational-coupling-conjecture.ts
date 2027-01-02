import { conjecture } from "../../schema/builders";

/**
 * The open problem behind Newton's constant in QOU, stated as a conjecture:
 * a curvature functional E[θ] whose coupling κ(q) to the categorical action
 * makes the θ-variation the Einstein equation of the Fefferman metric.
 * Owner choice B on issue #10362 (2026-11-29).
 */
export default conjecture({
  label: "conj:gravitational-coupling-fefferman",
  title: "A gravitational coupling from the Fefferman metric",
  uses: [
    "meqou-foundations:def:categorical-action",
    "meqou-foundations:def:q-yang-mills-levi",
    "meqou-foundations:prop:einstein-equation-frame-variation",
    "meqou-geometry-and-mass:def:gravitational-constant",
    "meqou-geometry-and-mass:prose:cr-structure-lorentzian-lift",
    "rem:gravitational-coupling-routes",
    "prop:fibre-source-unconstrained",
    "meqou-geometry-and-mass:prop:gravitational-coupling-scale",
    "meqou-geometry-and-mass:prop:scalar-curvature-coupling-no-source",
  ],
  cites: ["fefferman1976", "lee1986", "graham1987", "cap-gover2006"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card 2027-01-02 10:12Z, option \"Correct all ten, open the PR\". The fibre source must now be the stress tensor of fields, because an unconstrained source solves every equation (prop:fibre-source-unconstrained)." },
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): The statement of 2026-11-29 asked for" },
    {
      kind: "note",
      date: "2026-11-29",
      body: "Added for owner choice B on issue #10362. No Lean sibling: the statement needs the Fefferman metric and its Ricci tensor, which are not in Mathlib.",
    },
    {
      kind: "note",
      date: "2026-12-07",
      body: "Restated on the owner's card (13:58Z, thread 'Derive the Standard Model scope', bean qou-5fdx). The 2026-11-29 form (source T^(q) alone) has no solution for any kappa or Lambda: on the null fibre generator K, Ric(K,K) > 0 while every stress pulled back from M vanishes. Lean: QOU.GravitySpacetime.FeffermanFibreSourceObstruction.no_einstein_pulledBack (constant Webster curvature models). Audit: docs/audits/2026-12-07-gravity-route-b-fibre-obstruction.md. The conjecture now carries a fibre-coupled source T^fib.",
    },
  ],
  tags: ["gravity", "newton-constant", "fefferman-metric", "conjecture", "scope"],
});
