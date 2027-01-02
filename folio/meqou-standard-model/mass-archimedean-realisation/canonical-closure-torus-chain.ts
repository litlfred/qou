import { proposition } from "../../schema/builders";

/**
 * The canonical nuclear word with all its averaged letters resolved to one
 * crossing sign closes to a chain of A nucleon links. The chain has bridge
 * number 2A+1, and Milnor's infimum of total curvature is 2pi(2A+1).
 */
export default proposition({
  label: "prop:canonical-closure-torus-chain",
  renamedFrom: ["conj:canonical-closure-torus-chain"],
  title: "The canonical closure has bridge number $2A+1$ and total curvature $2\\pi(2A+1)$",
  proofs: ["prf:canonical-closure-torus-chain"],
  provedIn: { cite: "blair-kjuchukova-velazquez-villanueva2020", locator: "Thm. 1.3 and the classical inequality in §1; the two counts are proved in Lean" },
  tracking: ["qou-gk72"],
  uses: [
    "def:atomic-braid",
    "def:canonical-braid-interface-composition",
    "prop:canonical-closure-nucleon-chain",
    "prop:canonical-closure-bridge-upper-bound",
    "meqou-geometry-and-mass:prop:milnor-total-curvature-bridge-number",
  ],
  cites: ["milnor1950", "blair-kjuchukova-velazquez-villanueva2020"],
  tags: [
    "mass-theory",
    "knot-theory",
    "bridge-number",
    "hyperbolic-links",
    "total-curvature",
    "fary-milnor",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "The proof now counts meridians and colours the diagram; both counts are in Lean (QOU.MassTheory.NuclearWordMeridians.meridians, QOU.MassTheory.NuclearWordWirtinger.colourable), and one published theorem joins them to the bridge number. The statement did not change." },
    { kind: "status", date: "2027-01-02", body: "Conjecture to proposition. The lower bound comes from the double cover branched over the link: the closure is a connected sum, its cover has the free product of the groups of the nucleon covers, and each of those is not abelian (Lean: prop:nucleon-link-cover-nonabelian), so Grushko's theorem gives 2A generators. This covers both branches and every flavour sequence, and needs neither additivity of the bridge number for links nor the identification of the nucleon links in a knot table. Not in Lean: the topology of the cover, Grushko's theorem and Wada's theorem; no single source states the result, so provedIn names the group-theoretic input and the rest is argued in the proof (owner card tap 2027-01-02 10:11:57Z, \"Yes, apply all the verdicts\", card cmsg_01CLiYvjTLE97k3bqmy2GDQM4mGEnYANhS3N9qbzbSZH32; verdicts in docs/audits/2027-01-02-archimedean-mass-conjectures.md). No number changed. Old text in fsh-guts/retired-blocks/one-rule-2027-01-02-mass-archimedean/." },
    { kind: "status", date: "2027-01-01", body: "Split under the one-rule relabelling (owner card tap 2027-01-01 19:56:04Z, \"Apply the sort\", card cmsg_01CLiYvjTLE97k3bqmy2GDQMRBYdvXgKc4DVv3vNXYFeHu): the upper bound $b(L) \\le 2A+1$ is now prop:canonical-closure-bridge-upper-bound. What stays conjectural is the lower bound $b(L) \\ge 2A+1$, and with it the equality and the curvature. Schubert 1954 and Schultens (arXiv math/0111032) prove additivity of the bridge number for knots only; Doll (Math. Ann. 294, 1992) is the candidate source for links, not yet checked. No number changed. Old text in fsh-guts under retired-blocks/one-rule-2027-01-01-mass-organic/." },
    { kind: "status", date: "2026-12-27", body: "The chain form is no longer conjectured (`qou-72du`): it is part 1 of prop:canonical-closure-nucleon-chain, for every $A$, both branches and every flavour sequence. The component count $\\mu = A+1$ is prop:canonical-nuclear-word-components and left the statement. Of the open points in the notes below, the shared-strand decomposition and Milnor's theorem for links are proved in Lean. Open: bridge number at least the number of meridians for smooth links; $b(L_1 \\# L_2) \\le b(L_1) + b(L_2) - 1$; smoothing the polygonal closure; protons on the $\\sigma^{-1}$ branch; the SnapPy identifications." },
    { kind: "status", date: "2026-12-14", body: "Restated on the live canonical word (owner card 2026-12-14, verbatim \"Live Borromean word (Rec.)\", issue #14291). The earlier statement, a chain form with (2,odd)-torus-knot components, holds only for the grouped intra ordering superseded by the 2026-09-05 Borromean ruling (bean qou-hu1f); on the live word generator 3k recurs after 3k+1 in every block, checked for 12 isotopes with A <= 12 on both branches by the preregistered `torus_chain_live_word_probe.py`. The conclusions mu = A+1, b = 2A+1 and 2pi(2A+1) survive by a different route. mu = A+1 is now proved (prop:canonical-nuclear-word-components). Open: the locator of the shared-strand decomposition in birman1974; a checked source for bridge additivity of links (Schubert 1954 is for knots; Doll, Math. Ann. 294, 1992, is the candidate); Milnor's theorem for links; the nucleon-link identifications are SnapPy computations. The Seifert-form block prop:torus-knot-seifert-alexander is no longer used here, since no component is a (2,odd) torus knot." },
    { kind: "status", date: "2026-12-14", body: "Kept as a conjecture (case (b), tracked by qou-72du). The manifest no longer carries `lean: { ref: \"qou:QOU.Mass.TorusKnotPages.curvature_floor\", sorryFree: true, validation: \"not_checked\" }` or the tag `lean-formalised`: `curvature_floor` (in `BraidKnotOctonion/TorusKnotPages.lean`, unchanged) takes $\\mu = A+1$, $A$ knotted components and $\\mu + \\#\\text{knotted} \\le b$ as hypotheses and concludes $2A+1 \\le b$ by `omega`, so it formalises none of the chain form, the component count, the connected-sum decomposition, the bridge number or the curvature infimum. A Lean reference returns when the chain form and the component count are proved on a formal canonical word (qou-72du, item i)." },
    { kind: "status", date: "2026-12-11", body: "Restated as a conjecture by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rules 1 and 4), tracked by qou-72du. The Lean-proved part, the unimodular Seifert form and the continuant of $T(2, 2g+1)$, is kept as prop:torus-knot-seifert-alexander. What remains open here: the chain form and exponent table (argued block by block, checked for $A \\le 12$, not formalised), and the topological steps, which rest on prop:closed-braid-connected-sum and prop:milnor-total-curvature-bridge, whose locators in birman1974 and milnor1950 could not be checked against the sources in two drain rounds. `curvature_floor` is the arithmetic step from $\\mu = A+1$ and $A$ knotted components to $b \\ge 2A+1$ only." },
    {
      kind: "note",
      date: "2026-11-24",
      body: "Formalisation regression guard (`qou-x60n`): `2026-08-23-free-prop-real-module-probe.lean` guards `QOU.Mathlib.HeckeAlgebra.IwahoriHeckeAlgebra` in the upstream import closure of `QOU.Mass.TorusKnotPages`.",
      see: "docs/audits/2026-08-23-free-prop-real-module-probe.lean",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): ## What is formalised, what is checked, what is cited\n\n`QOU.Mass.TorusKnotPages` carries the algebra: the Seifert form\nof $T(2,n)$ is unimodular for every odd $n$; the continuant of $V - X V^{\\mathsf T}$\nsatisfies $(X+1) D_{2g} = X^{2g+1} + 1$, so the Alexander polynomial is\n$(X^n+1)/(X+1)$ and divides $X^{2n}-1$; the floor $2A+1 \\le b \\le 3A$ is\nbookkeeping from $\\mu = A+1$ and $A$ knotted components.\nThe chain form and its exponents are verified exactly for $A \\le 12$, and the\nsymbolic predictions -- components, knot types, linking, and that $W'_A$ closes\nto the same link (Jones polynomial and per-component Jones) -- for $A \\le 4$,\nby `the_canonical_closure_is_a_chain_of_torus_links_probe.py`; the\ncomputational instance at $A \\le 6$ via Reidemeister simplification and\nVogel's algorithm is `the_curvature_floor_is_sharp_probe.py`. Not formalised:\nthe two topological facts above, Milnor's theorem, and the identification of\nthe components from their Jones polynomials." },
  ],
});
