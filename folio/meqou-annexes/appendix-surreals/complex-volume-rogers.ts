import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:complex-volume-rogers",
  title: "The complex volume is a value of the Rogers dilogarithm",
  lean: { ref: "qou:QOU.HyperbolicVolume.Neumann.complexVolume_eq_rogers", validation: "not_checked" },
  proofs: ["prf:complex-volume-rogers"],
  uses: ["meqou-geometry-and-mass:thm:hyperbolic-complex-volume-rogers", "def:special-singular-frame-field", "thm:chern-simons-exists"],
  cites: ["neumann2004", "neumann-cspaper"],
  tags: ["hyperbolic-volume", "ideal-tetrahedron", "chern-simons", "bloch-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Proved in Lean with no hypothesis left (bean qou-cvrd). The manifold is a `Surgery`, the Chern–Simons invariant is `IsChernSimons`, the extended pre-Bloch group is `ExtendedBloch.PreBloch`, the extended Dehn map is `PreBloch.dehn` with `exteriorPower.wedge`, its kernel is `extendedBloch`, and the class of the triangulation is `extendedClass`. Item 1 for every manifold of finite volume, with no triangulation, is `thm:complex-volume-finite-volume`." },
  ],
});
