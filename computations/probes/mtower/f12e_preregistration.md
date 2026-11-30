# F12e pre-registration — Stokes sector, orientation and the S2 slot statistic

Written 2026-12-01 before computing. Lead task F12e. Owner (relayed): *"I want you to
prioritize chipping away at the the polylog mass Tower 9 billion Stokes and derivation gaps.
Fill in everything that you can"*. Rules: derived only, no fitting, no binding numbers used to
choose anything.

Objects (fixed now). Real q > 1, p = q⁻², K_m = q^{−(2m+1)}.
- Exclusion (fermionic) slot product: E(x) = ∏_m (1 + x K_m). The tower term is f = h·ln E.
- Bosonic slot product: B(x) = ∏_m (1 − x K_m)⁻¹.
- Orientation O: f(x) ↦ f(1/x). Slot statistic S2: exclusion ↦ bosonic.

Questions and decision rules:
1. Is S2 the same choice as the Stokes sector / orientation? Test the exact maps.
   - (i) E(x)·B(−x) = 1.
   - (ii) Jacobi triple product: E(x)E(1/x) = θ(x)/(p;p)_∞ with θ(x) = Σ p^{n²/2} xⁿ.
   - SAME if S2 ∘ O^{±1} is the identity modulo θ. DISTINCT if the two maps generate a group
     of order 4.
2. Is the choice selected by a derived principle? Test each:
   - (a) Analyticity and positivity on the physical fugacity range x > 0. E is entire and
     positive there; B has poles at x = q^{2m+1}. A selection of S2 holds if the chart's
     fugacities reach x ≥ q.
   - (b) Markov positivity / the F12c Doob walk.
   - (c) Stokes data of the q-difference equation E(q²x) = (1 + qx)E(x). Uses the
     Ramis–Sauloy–Zhang dimension formula dim 𝓕 = Σ_{i<j} rᵢrⱼ(μⱼ−μᵢ), library
     arxiv-0903.0853v3.
   - (d) q-Borel resummation direction: only meaningful if the formal solution diverges.
3. If nothing selects it, record the result as one choice (or two), with the exact relation.

Verdict per question: DERIVED / CHOSEN / REFUTED. Lean for the finite identities.
