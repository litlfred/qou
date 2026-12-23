import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-stopping-depth",
  lean: { ref: "qou:QOU.PhotonStoppingDepth.photon_filtration_exact" },
  title: "The photon stopping depth is $\\lfloor n^2/4 \\rfloor$",
  uses: ["prop:photon-filtration-depth-bounds", "prop:photon-stopping-depth-upper-bound"],
  cites: ["iwahori1964"],
  tags: ["photon", "hecke-algebra", "filtration", "sliding-photon"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Proved for every n, over every nontrivial commutative ring (issue #18301): label conj:photon-stopping-depth -> prop:photon-stopping-depth. Lean: `photon_filtration_exact` in the sibling `.lean`, from `QOU/StandardModel/PhotonStoppingDepthExact.lean` (`photonSpace_pow_eq`, `photon_stopping_depth`) and `HeckeTemperleyLieb/PhotonBlockLength.lean`. No condition on q, so the earlier root-of-unity hypothesis is not needed. Agrees with the exact computation at n = 5: four permutations have beta = 6, so rank F_1^5 = 116. Bean qou-80x0." },
    { kind: "status", date: "2026-12-15", body: "Upper half proved for every n (`prop:photon-stopping-depth-upper-bound`, Lean `QOU.PhotonStoppingDepth.photonSpace_pow_eq_top` on presentation C); the open part is the lower half. The named Prop is restated by transport on presentation C as `QOU.PhotonStoppingDepth.PhotonStoppingDepthConj` (hypothesis `q * qi = 1`), with `conj_iff_lower`; the old `QOU.Hecke.IwahoriHecke` statement is retired to fsh-guts (owner card 2026-12-15, transport option A). L(5) = 6 is exact over Q(q): the probe `computations/probes/photon_stopping_depth_exact/` (preregistered) certifies F_6 = H_5 by an exact integer determinant and dim F_5 = 116 by four q-independent coordinate functionals, the T_w-coefficients of w = 53412, 53421, 54312, 54321 (one-line notation), which vanish identically on all 19,608 words of length at most 5. Bean qou-80x0." },
    { kind: "status", date: "2026-12-08", body: "Open conjecture; tracked by bean qou-80x0 (exact L(n) beyond n = 6, Lean lower bound)." },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: OK (reasonable), UNFORMALIZED. Both proved bounds are n²/4 + O(n), gap ≈ n/4; computed equality n = 3..6; n = 2 holds (F₁ = H₂). L(n) is independent of the Hecke normalisation (F₁ is scale invariant). Now stated as `QOU.StandardModel.PhotonStoppingDepthConjecture.PhotonStoppingDepthConj` (named Prop over the qou Hecke algebra, no instance); the .md carries the matching \"Lean statement.\" paragraph.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    {
      kind: "status",
      date: "2026-11-25",
      body: "Evidence: exact modular rank in $H_n(q)$ for $n = 3, 4, 5, 6$ gives $L(n) = 2, 4, 6, 9 = \\lfloor n^2/4 \\rfloor$ (two primes, random $q$; full rank certified, non-fullness one step earlier probabilistic). $L(3) = 2$ is proved in Lean. Pre-registered as P14/P15 in the audit §12.0 before computing.",
    },
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): **Lean statement.** `QOU.StandardModel.PhotonStoppingDepthConjecture.PhotonStoppingDepthConj K q m` says: let $K$ be a field, $q \\in K$ a unit, and $H$ the Hecke algebra over $K$ with generators $\\sigma_0, \\dots, \\sigma_{m-1}$ (so $H = H_{m+1}(q)$), quadratic relation $\\sigma_i^2 = (q-1)\\sigma_i + q$ and the braid relations. Let $F_1 \\subseteq H$ be the $K$-span of $1$, the $\\sigma_i$ and the vertices $\\sigma_i \\sigma_{i+1}^{-1}$. If $q^r \\neq 1$ for every $r > 0$, then the least $k$ with $F_1^{\\,k} = H$ is $\\lfloor (m+1)^2/4 \\rfloor$. Rescaling the generators to the symmetric normalisation changes no span, so the statement is normalisation-independent. It is a named proposition with no instance." },
  ],
});
