import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:braid-closure-geometry",
  lean: { ref: "qou:QOU.BraidsAndKnots.BraidClosure.braid_closure_geometry" },
  title: "Closed braids in the solid torus: components, period, a collision-free rotor model and the Seifert count",
  uses: ["def:braid-group"],
  cites: ["birman1974", "seifert1935"],
  proofs: ["prf:braid-closure-geometry"],
  tags: ["braid-closure", "permutation", "seifert-surface", "simulator", "rotor"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Fail-drain 2026-12-11: `braid_closure_geometry` (same file) bundles items 1-4 and is the lean.ref; new lemma `odd_word_genus` proves the general odd-length genus $2g = L - 3$ in $B_3$. The component = cycle identification and $\\chi = n - L$ stay cited inputs (definition of `componentLengths`; hypothesis of `seifert_genus`), as the narrative proof now says." },

    {
      kind: "status",
      date: "2026-11-30",
      body:
        "Front F7 (epic qou-mfx2), owner paste rows P14/P15 (2026-11-30: \"work on a simulation for this one for any given braid word ... formalize it and put it into the paper\"; \"make sure all the results are lean proved\"). Lean, sorry-free, axioms propext/Classical.choice/Quot.sound: `lean/QOU/BraidsAndKnots/BraidClosureGeometry.lean` (`strandPerm`, `componentLengths`, `sum_componentLengths`, `lcm_componentLengths`, `period_iff`, `rotor_pair_dist`, `spectator_clear`, `seifert_genus`, `three_strand_period`, `sign_strandPerm`, `odd_word_two_components`, `nucleon_words_genus_four`). Cited, not formalised: Seifert's algorithm (n disks, L bands), and the identification of the closure's link components with the cycles of the strand permutation, which the Lean file takes as the definition. Review: `docs/audits/2026-11-30-braid-closure-dartboard-review.md`. The remark that genus 4 matches Bring's genus is numerology (forced by parity for every 11-letter 3-braid) and is not stated.",
    },
  ],
});
