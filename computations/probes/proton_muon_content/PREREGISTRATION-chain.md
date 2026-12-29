# Preregistration: the muon along the chain from photon pairs to the proton (2026-12-26, bean qou-694w)

Owner, 2026-12-26: "γγ (two-photon) production" (card, 11:11:40Z) and "All the steps of repeated particle interactions starting
from (several pairs of) two photons to get the proton" (11:12:19Z). Committed before the script. Scope (a). No measured value.

**Steps allowed by the paper.** Two photons fuse by the product in the Hecke algebra (`prop:gamma-gamma-endpoint-selection`,
`def:breit-wheeler-pair-production`). The vertex is `V_i = σ_i σ_{i+1}⁻¹`. The chain is `x_k = V^k` with
`V³ = 1 + h²V − h²V²` (`prop:photon-pair-cubic`). The two photons `γ₊ = 1 + qhV`, `γ₋ = 1 − q⁻¹hV` satisfy `γ₊γ₋ = V³`
(`prop:borromean-two-photon-factorisation`). Only the endpoints have to be confined. No other rule is added.

**Recorded at each step k = 0, …, 9:** strands, permutation, confinement sign of `χ_(2,1)` for small `h`, muon multiplicity `B_k`
in `[x_k] = (1 − B_k)[1] + B_k [V²]`, and the electron coefficient.

**Several strands.** On 3, 4 and 5 strands, all products of at most 5 vertices `V_i^{±1}` that equal `V_0³` in the braid group
(tested by the faithful Artin action on the free group). Counted: how many paths pass through the figure-eight word `V_0²`.

**Expected, partly by hand.** `B_0 … B_3 = 0, 1/(1−h²), 1, h⁴/(1−h²)`; the electron coefficient is 0 at every step. On 3 strands every
path passes through `V²`. On more strands I do not know whether a path can avoid it.

**Electron masses lost.** They can be counted only if the paper has a rule that emits an electron at a step, or gives a mass to
an intermediate word. If it has none, that is reported as a gap and no count is given.
