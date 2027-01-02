# No form "prefactor times a power of q" can be a law for v/m_e

**Date:** 2027-01-02. **Bean:** qou-5lib.
**Lean:** `QOU/Observations/VevNoPowerLaw.lean` (ordered commutative ring; no `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`).
No page, number, scorecard row or named choice changes. No measured value is used in the proof.

## Question

The closed form `v/m_e = 40 q₀⁹⁰` has two selected integers. Bean qou-5lib asks for a derivation in which each Hecke generation rescales the mass scale by `q`, so that `v/m_e` is proportional to `q^depth`. Can such a derivation exist beside the paper's other mass relations?

## Answer: not as a law in q

Two relations are already in the paper, with masses in units of `m_e`:

- the lepton relation `M(1 − q⁻¹)² = Vol(4₁)`, for the muon mass `M`;
- the proton relation `m = 2M·|t q⁻³[3]_q!| − 12`.

As `q` comes down to 1, `M` grows without bound. The Borromean factor stays at least 1 for `1 < q ≤ 5/4` (`one_le_factor`), so `m` grows without bound too. If `v` is at least the proton mass, then `v/m_e` also grows without bound. But `c qⁿ` is at most `c·2ⁿ` there. So for every prefactor `c ≥ 0` and every depth `n`, `c qⁿ` is below `v/m_e` once `q` is close enough to 1 (`power_lt`), and no pair `(c, n)` gives `v/m_e` for all `q` (`no_power_law`).

This is about every pair, not only 40 and 90.

## What it means for the bean

- Items (i), (ii) and (iv) ask for a tower whose every step multiplies the scale by `q`. A mechanism of that kind works for every `q`, so it contradicts the two mass relations.
- What is left is an equality at the single value `q₀`. That needs a reason special to `q₀`, and none is known. This is the smallest missing premise: **a statement that holds at q₀ and not near 1, and that ties the two integers to it.**
- The paper also has another relation for `v`, the electroweak fixed point `ident:electroweak-vev-fixed-point`, in units of the proton mass. It is not a power of `q` either, so the two relations for `v` cannot both be laws in `q`. Which one to keep is not decided here. Their distances from the measured value are on their pages and were not used.

## Limits

- The lepton and proton relations are themselves choices or conjectures of the model. The result says that the power form is inconsistent with them, not that it is false on its own.
- The premise `v ≥ m_p` is assumed for `1 < q ≤ 5/4`. It holds on the weak-coupling branch of the fixed point (`α_v ≤ 1`). Near `q = 1` the fixed-point equation has further positive roots with `α_v > 1`, and for those nothing is claimed.
- It is a statement about laws in `q`. It does not exclude a derivation that uses `q₀` itself.

## Earlier work

`depth_exists_unique` shows that every prefactor has one fitting depth, so the fit is no evidence. The length spectrum of Bring's surface does not supply 40 (bean note of 2026-12-07). The action of `S₅` on the Hecke algebra does not single out 120. Nothing here is claimed as new mathematics.

## Sentences proposed for two pages (not applied)

- `rem:n-v-leading-order-derivation`: "**Not a law in $q$.** In units of the electron mass, the muon and the proton grow without bound as $q$ comes down to $1$, by the lepton relation and the proton relation, and a form $c\,q^n$ does not. If $v$ is at least the proton mass for $q$ near $1$, no prefactor and depth give $v/m_e$ for every $q$. The closed form can hold at single values of $q$ only."
- `def:pauli-ladder-fermi-spacing`: "The gas is not a consequence of nucleons that move on the sites one to a site. If sharing a site costs at least $72$ times the hop, the energies of such nucleons cannot follow the ladder with this spacing." (from `2027-01-02-packed-sites-no-fermi-ladder.md`)
