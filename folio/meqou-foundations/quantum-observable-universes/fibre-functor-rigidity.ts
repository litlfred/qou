import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:quantum-observable-universe",
  label: "rem:fibre-functor-rigidity",
  title: "Rigidity of $\\tau$ and relaxation of observability",
  uses: ["rem:yekutieli-stokes", "prop:quantum-gauge-group-maximal-torus", "prop:fibre-functor-gerbe"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Corrected: the remark said that observability kills all infinitesimal automorphisms of $\\tau$. It excludes only the $G$-invariant ones when $\\mathrm{Ad}(A)$ is the adjoint representation of an algebraic group, and for $\\mathcal{O}_q(\\mathrm{SU}(2))$ it does not constrain the torus of automorphisms (bean qou-6w0j)." },
  ],
  tags: ["fibre-functor", "adjoint-cohomology", "yekutieli", "obstructions"],
  cites: [
    "yekutieli2008",
    "yekutieli2009",
    "yekutieli2010",
  ],
});
