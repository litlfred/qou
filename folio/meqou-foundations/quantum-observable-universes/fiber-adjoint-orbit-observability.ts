import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fiber-adjoint-orbit-observability",
  renamedFrom: ["conj:fiber-adjoint-involution-conjecture"],
  title: "Coadjoint orbits through the Frobenius form, and observability for irreducible gauge groups",
  lean: { ref: "qou:QOU.FiberAdjointOrbit.orbit_observability", validation: "not_checked" },
  uses: ["prop:fiber-adjoint-involution", "thm:fai-projector-coadjoint-orbit-full", "def:frobenius-pairing", "def:projective-line-object", "thm:su2-emergence"],
  proofs: ["prf:fiber-adjoint-orbit-observability"],
  tags: ["involution", "adjoint", "coadjoint-orbit"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Restated from a conjecture and proved (bean qou-3e6u; owner card 2026-12-22, verbatim option \"Open one PR with all seven\"; issue #17141). The orbit is that of the functional of $\\sigma_0 = \\tfrac12\\mathrm{diag}(1,-1)$, which spans the weight-zero line of $\\mathrm{Ad}(A)$; the conjecture called it a highest-weight vector. Lean: `QOU.FiberAdjointOrbit.orbit_observability` for the two items; the consequence for $\\mathbb{P}(V)$ combines it with `QOU.ProjectorOrbit.projector_coadjoint_orbit` and is not formalised as one theorem." },
  ],
});
