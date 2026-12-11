import { theorem } from "../../schema/builders";

export default theorem({
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Owner ruling 2026-12-11 (Formalise now); partial. New Lean, sorry-free: `QOU.BringsSurface.DescartesRigidity.descartes_rigidity` in `QOU/BringsSurface/DescartesRigidity.lean`. Proved: existence and uniqueness of the S5-equivariant isomorphism from faithful actions whose images are the full automorphism groups (`equivariant_iso_exists_unique`), the trivial centre of S5, genus 4 from χ = −6, the Riemann–Hurwitz degree-one step, that S5 is not cyclic (so an equivariant map is non-constant), and terminality from the lifting hypothesis of item 2 (`terminal_of_lift`). Cited and entering as hypotheses: Hölder's theorem that every automorphism of S5 is inner; that a genus-4 curve with a faithful S5-action is Bring's curve with automorphism group exactly S5 [edge1978, weber2005]; the Riemann–Hurwitz formula and cyclicity of point stabilisers. Tracked in bean `qou-bqt0`. The older `QOU.Archimedean.descartes` is kept." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration descartes takes a context whose field asserts that every hom-set into Bring's universe is a singleton and returns that field; terminality of Bring's surface in $\\mathbf{C}_{-6}$ is assumed, not proved." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "thm:descartes",
  lean: { ref: "qou:QOU.BringsSurface.DescartesRigidity.descartes_rigidity",
    validation: "not_checked",
  },
  title: "Descartes theorem",
  tags: ["archimedean-universe", "terminal-object", "brings-surface"],
  uses: [
    "prop:brings-is-qou",
    "prop:genus-maximal-descent",
  ],
  proofs: ["prf:descartes"],
});
