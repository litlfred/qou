# Where the part of the symmetry term that is linear in `|N - Z|` comes from

Bean `qou-w1dk`, route 1. The symmetry term in production has the shape `D² + D(D+4)`, `D = |N - Z|`. The first half follows from Pauli filling. The second half is labelled a reading. This note asks what the forces in the four spin-isospin channels give, for any range.

**Answer.**

1. For filled levels, to first order in the force, the linear term is made **only by pairs of nucleons in one level**, or in levels within the reach of the exchange part. Proved.
2. A contact force between waves gives **no** linear term, for any strengths. Proved.
3. So `D(D+4)` does not follow from the channel strengths. It needs in addition how much more two nucleons overlap in one level than in two. For the two simplest cases the condition is explicit (section 3). Proved.
4. The energy per contact in `prop:wigner-coefficient-from-channel-split` assumes that all space-even pairs count the same. For a contact force between waves they do not: a pair in one level counts half. This is the whole difference between its `T(T+1)` and the `T²` found here.

Lean: `folio/quantum-observable-universe/lean/QOU/Nuclear/FilledLevelIsospinEnergy.lean`, over a commutative ring, no measured value. No paper text and no scored value was changed. No probe was run against data.

## 1. The energy

Protons fill the levels below `z`, neutrons those below `n`, two of each in a level. `V_ST` is the strength for a pair of spin `S` and isospin `T`. Exclusion makes a pair even in space for `(S,T) = (1,0), (0,1)` and odd for `(0,0), (1,1)`. For the levels `i` and `j` let `a(i,j)` be half the sum of the direct and the exchange part and `b(i,j)` half their difference. In one level the two parts are equal, so `b(i,i) = 0`. Then

    E = (3V₁₀ + V₀₁) Σ_{i<z, j<n} a + (V₀₀ + 3V₁₁) Σ_{i<z, j<n} b
        + V₀₁ (Σ_{i,j<z} a + Σ_{i,j<n} a) + 3V₁₁ (Σ_{i,j<z} b + Σ_{i,j<n} b).

The coefficients count spin states. I checked the formula in exact arithmetic against the full sum over all pairs of nucleons, for random strengths and up to five levels. The formula is the definition `energy` in Lean; its derivation from the states is not formalised.

## 2. The linear term

Take `a = α` between different levels and `α + s` in one level, and `b = β` between different levels. On an isobar put `z = m - k`, `n = m + k`, so `D = 4k` and `T = 2k`. Then (`energy_uniform`)

    E = const + k² [α(V₀₁ - 3V₁₀) + β(3V₁₁ - V₀₀)] - k [s(3V₁₀ + V₀₁) - β(V₀₀ + 3V₁₁)].

The reason is simple. Sums over all pairs of levels depend on the product `z n = m² - k²` and on `z² + n²`. Both are quadratic in `k`. A pair in one level needs a level filled by both kinds, and there are `min(z, n) = m - k` of these.

If the exchange part reaches over `w` levels, the step on the isobar is constant once the excess is larger than `w` levels (`step_far`). Its size is the total exchange strength of one level to all others. So a longer reach moves the linear part to larger `|N - Z|`.

## 3. Which shape

| Case | `α, s, β` | Shape for equal even strengths and no odd force |
|---|---|---|
| Contact, waves | `s = β = 0` | `k²`, that is `D²` |
| Contact, standing waves on a line | `s = α/2`, `β = 0` | `k(k+1)`, that is `D(D+4)` |
| Long range | `α = s = β` | `k(k+2)`, that is `D(D+8)` |

- For a pure space-exchange force of long range the shape is `k(k+2)` too (`majorana_shape`). That is Wigner's `T(T+4)`, as it should be.
- For a force of long range the shape is `D(D+4)` if and only if `V₀₀ = V₀₁` (`shape_iff`).

The second row (`standing_waves`) gives the shape that production uses, from a force with no range and one strength. **It is not a derivation of that term.** It holds on a line. In three dimensions two different levels can agree in one or two directions, so the overlaps take several values. For levels in a cube, the ratio of the linear to the quadratic part is not 1; an exact sum for 240 nucleons gives roughly 2, and it depends on the order in which equal levels are filled. The strengths and the coefficient are also not derived.

## 4. What this says about the contact counting

`prop:wigner-coefficient-from-channel-split` spreads the contacts evenly over the space-even pairs and finds `T(T+1)`. The proposition is correct under that assumption. For filled waves and a contact force the assumption fails. Two nucleons in different levels, in the even state, meet twice as often as two in one level. If this is included, the linear term cancels exactly. So the coefficient `κ_W` depends on the assumption, not on the channel strengths alone. The choice is between the assumption as a property of the packed network, where there are no waves, and filled levels. It is not settled here.

## 5. What is still open

- The ratios `s/α` and `β/α` need the shape of the levels and the range of the force. The earlier probes of route 1 found the same: they stopped at the localisation length of a nucleon, which the paper does not derive (`computations/nuclear/RESULTS_w1dk_route1_odd_L_range_overlap.md`).
- The strengths `V₀₀`, `V₁₁` are not derived.
- Second order. The pairs of `docs/audits/2026-12-27-pair-blocking-wigner.md` add a cusp at `N = Z` that this first-order result does not contain.

So the label "Reading (virial)" on the `D(D+4)` half is still right, and the bean stays open.

## 6. Literature

The mechanism is known. Neergård (arXiv:0905.4095) reports it: Myers traced the linear term to pairs of nucleons in identical orbital states, and Jensen, Hansen and Jonson added the exchange terms for a contact force. The same paper reports that Satuła and Wyss found about `T²` from the isospin-independent part of a mean field and nearly `T(T+1)` from the rest. Wigner's `T(T+4)` is [@wigner1937]. I read Neergård's introduction, not the papers it cites. I did not find sections 2 and 3 in this form, but the search was short.
