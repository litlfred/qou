import { example } from "../../schema/builders";

export default example({
  label: "ex:torus-ns-regular",
  title: "The torus quantum universe: $\\chi(A) = 0$ and NS regularity",
  uses: [
    "meqou-foundations:thm:channel-ranks", "meqou-foundations:conj:fibre-polynomial-growth",
    "def:ns-obstruction",
    "thm:ns-singularity-descartes",
  ],
  cites: ["tao2016"],
  tags: [
    "example",
    "torus",
    "euler-characteristic",
    "ns-regular",
    "contrast",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Rank two is proved for a free fibre of finite rank (thm:channel-ranks), so nothing here rests on conj:fibre-rank-naturality, which is retired. Supersedes the 2026-12-06 and 2026-12-07 notes." },
    { kind: "status", date: "2026-12-07", body: "**Derived given named choice N46** (`conj:fibre-polynomial-growth`, owner card 2026-12-07). Polynomial growth of the fibre ranks gives `n = 2`; at `n = 2`, with the rank-one antisymmetric channel of the volume axiom, the rank-naturality condition holds (Lean `QOU.BraidsAndKnots.FibreRankGrowth.rankNaturality_of_polyBounded`), so the argument here, stated under rank-naturality, applies. Supersedes the 2026-12-06 Conditional note." },
    { kind: "status", date: "2026-12-06", body: "**Conditional on `conj:fibre-rank-naturality`.** The dimension `dim su(2) = 3` used here is `n^2 - 1` at `n = 2`, which is conditional on rank-naturality. Nothing here is Derived; no instance of the rank-naturality class is asserted for the framework. See litlfred/qou#12554." },
    {
      kind: "refined-framing",
      date: "2026-11-15",
      body:
        "Re-scoped per owner decision (Q-VO9T-2 = 1, beans qou-nzyr, qou-507c, qou-hjl0): " +
        "(1) $\\mathrm{NS}(A)$ is now evaluated as the global surface Euler class $e(\\xi) = 0 \\in H^2(\\Sigma_1, \\mathbb{Z})$ " +
        "(rather than the vacuous curve restriction $\\kappa_0|_\\Sigma = 0$), restoring the non-degenerate contrast with Bring's surface ($e(\\xi) = -6$); " +
        "(2) the withdrawn Levi core-flattening sentence and the unqualified classical NS global regularity claim are scoped " +
        "against 2D Ladyzhenskaya regularity vs the 3D Tao averaged-NS barrier (`docs/audits/2026-10-12-ns-v3-tao-barrier.md`, row 9); " +
        "(3) 2D genus-1 spectral surfaces are distinguished from closed 3-manifolds (which all have $\\chi(M^3) = 0$ by Poincaré duality).",
      see: "../../../../docs/audits/2026-10-12-ns-v3-tao-barrier.md",
    },
  ],
});
