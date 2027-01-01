import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:braid-closure-geometry",
  lean: { ref: "qou:QOU.BraidsAndKnots.BraidClosure.braid_closure_geometry" },
  title: "Closed braids in the solid torus: components, period, a collision-free rotor model and the Seifert count",
  uses: ["def:braid-group"],
  cites: ["birman1974"],
  proofs: ["prf:braid-closure-geometry"],
  tags: ["braid-closure", "permutation", "seifert-surface", "simulator", "rotor"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-10",
      body:
        "lean.ref is `braid_closure_geometry` (sibling `.lean`), which bundles items 1 to 4 from the library module and adds `strandPerm_setSigns` (signs do not affect the strand permutation) and `odd_word_genus` (2g = L − 3 for every odd word in B₃).",
    },
    {
      kind: "note",
      date: "2026-12-23",
      body:
        "Bean qou-t0no: the components and the surface are proved for the closed braid as a polygonal link in $\\mathbb{R}^3$. `link_components` (components are the cycles of the strand permutation), `surface`, `surface_euler`, `surface_connected`, `surface_hasGenus_iff` in `QOU/BraidsAndKnots/BraidClosureSurface.lean`; the construction is `braidSurface` in `QOU/BraidsAndKnots/GenBraid/SeifertSurface.lean`.",
    },
    {
      kind: "status",
      date: "2026-11-30",
      body:
        "Front F7 (epic qou-mfx2), owner paste rows P14/P15 (2026-11-30: \"work on a simulation for this one for any given braid word ... formalize it and put it into the paper\"; \"make sure all the results are lean proved\"). Lean, sorry-free, axioms propext/Classical.choice/Quot.sound: `lean/QOU/BraidsAndKnots/BraidClosureGeometry.lean` (`strandPerm`, `componentLengths`, `sum_componentLengths`, `lcm_componentLengths`, `period_iff`, `rotor_pair_dist`, `spectator_clear`, `seifert_genus`, `three_strand_period`, `sign_strandPerm`, `odd_word_two_components`, `nucleon_words_genus_four`). Review: `docs/audits/2026-11-30-braid-closure-dartboard-review.md`. The remark that genus 4 matches Bring's genus is numerology (forced by parity for every 11-letter 3-braid) and is not stated.",
    },
  ],
});
