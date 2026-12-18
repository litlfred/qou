# def:mass-identity measured relative to the vacuum loop (Dec 18 2026)

Carl's own tap, Dec 18 2026 21:22Z, card "Resolve the unknot's negative energy how?" →
"Reduced reading (divide by [2]^c)" (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMCHGJ3phDn9uq83bg9m6U4f).

## Change
Braid-class mass: `(1+q²)ⁿ q^{−n−2w} ∫ρ(β)` → `(1+q²)^{n−c} q^{−(n−c)−2w} ∫ρ(β)` = old / `[2]^c`,
`c` = number of components of the closure.

## Why
The unknot's old mass is `[2]`; its energy `−q ∂_q log [2] = −tanh(log q)` is negative for `q > 1`,
and the same term appears once per component in every particle. It is the vacuum loop, not a mass.

## Ring
For a knot the result is a Laurent polynomial (Jones: the unnormalised form is `[2]·V_K`). For `c ≥ 2` it is `V_L/[2]^{c−1}`, which needs `1 + q²` to be a unit (Hopf: `(q⁴+1) q⁻⁴ (1+q²)⁻¹`).

## Effect (checked on main 1d2cf7ba4)
- Production compute: none. Neither production mass table reads the braid-class ring mass or `U`.
- Energy reading: `Ũ = U + c·tanh(log q)`; the leading `3·lk` is unchanged.
- Probes, display at q₀ only: U_e 2.485 → 2.692; 4₁ word −2.395 → −2.291; Borromean proton −0.256 → +0.056.
- Value at `q = 1`: `2^c` → `1`.

## Follow-ups (not in this PR)
Exact ring values stated under the old normalisation (e.g. `m_e = [4]/q³` in prose and in
`QOU.Observations.MassReadingForced`, `LeptonLinkLadderReadings`) need reduced companions; the
Lean identities for knot words are in PR #15643.
