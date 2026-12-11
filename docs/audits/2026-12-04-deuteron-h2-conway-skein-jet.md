# The deuteron bar-even gap `h²` is the trefoil Conway polynomial (exact jet, `g₂ = 1`)

**Date:** 2026-12-04 · **Requested by:** Carl (project thread "Pin the deuteron h2 gap exactly") ·
**Lean:** `QOU/MassTheory/DeuteronConwaySkeinJet.lean` (sorry-free, generic `CommRing`/`Field`, no `ℝ`) ·
**Probe:** `computations/probes/deuteron_conway_skein_jet/` · **Tier:** structural derivation;
nothing wired to production.

## 0. The open coefficient

The canonical first-order deuteron binding is `E_rot = μ₀ ħ_q [3]_q[4]_q = E⁺ (1 − t)` with
`E⁺ = m_e [3]_q[4]_q / 3` (bar-even) and `t = (q−1)/(q+1)` (bar-odd), see
[`2026-07-24-eunit-magnus-order2.md`](2026-07-24-eunit-magnus-order2.md). The remaining bar-even
gap on `E⁺` was read against `1 + g₂ h²`, `h = q − q⁻¹`, with `g₂ ≈ 1.0087` measured and
underived. `FourDilogFirstOrder.lean` and `octahedral_barsplit_convergence_probe.py` record it
as the shared open of the octahedral and Magnus routes.

## 1. Literature first

* Conway skein `∇(L₊) − ∇(L₋) = z ∇(L₀)` (Conway 1970); Kauffman, *Formal Knot Theory* (1983).
* The Conway polynomials of the torus links `T(2,n)` are the Fibonacci polynomials
  `Fₙ(z)`: `F₀ = 0, F₁ = 1, Fₙ₊₂ = Fₙ + z Fₙ₊₁` (standard; e.g. Koseleff–Pecker, Chebyshev knots).
* Jones (1987): the Hecke algebra `H_n(q)` with `σ − σ⁻¹ = (q − q⁻¹)` carries the HOMFLY skein;
  at `a = 1` it is the Conway skein with `z = q − q⁻¹`.
* Melvin–Morton–Rozansky (Melvin–Morton 1995; Bar-Natan–Garoufalidis 1996): the coloured Jones
  function at large colour `N`, `Nħ` fixed, has leading term `1/Δ_K(e^{Nħ})`.
* 4₁ exact-jet method (PR #11408, `FourOneShapeDilogJet.lean`): Faddeev inversion parity, exact jet
  coefficients, difference recursion for the remainder.

## 2. The derivation

1. **The skein is the counit.** #4117 fixed the source of `E_unit` as the per-crossing weight
   `h = q − q⁻¹`, the skein difference `L₊ − L₋`. In the Hecke algebra this is the relation
   `σ² = h σ + 1`. This is the Conway skein with `z = h`.
2. **The deuteron word resolves exactly.** The pn channel word is `σ³` (single generator, so the
   Magnus tower vanishes, #4158 §2). Under the skein, `σ³ = h·1 + (1 + h²)·σ` (`hecke_cube`).
   In general `σⁿ⁺¹ = ∇ₙ(h) + ∇ₙ₊₁(h) σ` (`hecke_pow_eq`): the coefficients are the Conway
   (Fibonacci) polynomials, and the recursion `∇ₙ₊₂ = ∇ₙ + z∇ₙ₊₁` is the difference recursion of
   the method. It terminates, so **the remainder is identically zero**, not bounded.
3. **Parity.** `∇ₙ(−z) = (−1)^{n+1}∇ₙ(z)` (`conwayT2_neg`). The trefoil (`n = 3`) is bar-even, so
   no bar-odd linear term enters: `g₁ = 0`. The constant `h` in step 2 is bar-odd and sits with the
   first-order impurity.
4. **The value.** `∇₃(h) = 1 + h² = q² − 1 + q⁻²` (`one_add_h_sq`), the balanced Alexander
   polynomial of the trefoil at `t = q²`. So `g₂ = 1` and `g₄ = g₆ = … = 0` (`trefoil_jet_exact`).
5. **Projection order does not matter.** The bar-even projection commutes with multiplying by
   a bar-even factor (`bar_even_part_mul_even`), so `E⁺ ∇₃(h)` is the bar-even part of
   `E_rot ∇₃(h)` (`even_part_rot_times_conway`).
6. **Why one dilogarithm cannot give `h²`.** Faddeev inversion parity (#11408) leaves only odd
   `ħ` orders in one quantum dilogarithm. A bar-even quadratic is therefore a cross term
   (`FourDilogFirstOrder.e2_bar_even`). Here it is the step `z·∇(Hopf) = z·z`.
7. **Centre average (PR #11420).** `H₂(q)` is commutative, so `E_Z` is the identity on the
   deuteron channel word, and `[j]_q[j+1]_q` is central. Nothing here changes under `E_Z`.

## 2b. Re-check under the centre average `E_Z` (PR #11420, adopted 18:09Z)

* `centre_avg_pow` / `centre_avg_cube`: for any map `E` linear over the coefficient ring
  (`E_Z` is one), `E(σ³) = h·E(1) + (1 + h²)·E(σ)`. The skein resolution, and so `g₂ = 1`
  with zero tail, passes through `E_Z` unchanged.
* `conwayT2_binet`: `(q + q⁻¹)∇ₙ(q − q⁻¹) = qⁿ − (−q⁻¹)ⁿ`. The channel characters of `σ` are
  `q` and `−q⁻¹`, so `∇₃(h) = (q³ + q⁻³)/(q + q⁻¹)` is a quotient of central character data,
  exactly what `E_Z` keeps (`t_J/d_J` per channel).
* Scope: this is the rotational tier (`E⁺ = m_e[3][4]/3`). The mass-tower G cell (²H 0.522 MeV
  after the ×0.7136 from `E_Z`) is a different producer. The rotational tier with `∇₃` gives
  2.2238 MeV, 4.26× the G-cell value, so a derived deuteron at the right size exists outside
  the tower; the tower's under-binding is specific to the tower. Handed to sibling M1.

## 2c. Which Markov traces give back `∇₃`

An Ocneanu–Markov trace with `tr σ = w` gives `tr(σ³)/tr(σ) = h/w + ∇₃(h)`
(`markov_cube_ratio`). When `w` is bar-invariant, `h/w` is bar-odd and the bar-even part is exactly
`∇₃(h)` (`even_part_markov_barinvariant`). This is the same odd ⊕ even split as
`E_rot = E⁺(1 − t)`.

| Markov parameter `w` | bar-invariant? | bar-even part | `E⁺ ×` that, vs AME |
|---|---|---|---|
| `√q/(q+1)` (convention C) | yes | `∇₃(h)` = 1.043706 | −0.036 % |
| `q` | no | 1.021853 | −2.13 % |
| `q³/(q²+1)` (convention D, ruled for the decay channel) | no | 0.955339 | −8.50 % |

So the Conway reading is the reading of every bar-invariant Markov trace. This holds for every
two-strand word (`markov_pow`, `even_part_markov_knot`, `even_part_markov_link`):
`tr(σⁿ⁺¹) = ∇ₙ + ∇ₙ₊₁ w`, and with `w` bar-invariant the bar-even part of `tr(σⁿ⁺¹)/tr(σ)` is
`∇ₙ₊₁(h)` for knots `T(2, 2k+1)` and `∇ₙ(h)/w` for links `T(2, 2k+2)`. Convention D, which
the owner ruled for the decay channel on 2026-09-08, is not bar-invariant. Which trace the
deuteron channel uses is a convention question for the owner. **Tension (owner asked 23:56Z):** the wired row is trace-free
(the σ-coefficient), so convention D is untouched, but it coincides with the convention-C bar-even part; under D the
row would be −8.50 %. **Resolved inside D (00:00Z, Dec 5 UTC):** `connected_part_cube` shows `tr_D(σ³)/tr_D(σ) − h·δ_D = ∇₃(h)`
with `δ_D = tr 1/tr σ` the unlink value: the row is the connected part of the D trace, with the split
(unlink, unbound-nucleon) channel removed. The conjecture is now "binding counts the connected channel".
The full framed D invariant is the trefoil Jones polynomial `q⁻² + q⁻⁶ − q⁻⁸` (`zD_trefoil_jones`).
Consistent with PR 11624 (KZ forces D or the trivial trace).

## 3. Forward numbers (proton pin, no fit)

| reading | MeV | vs AME 2.2245662 |
|---|---|---|
| `E_rot` (first-order tier) | 2.019583 | −9.21 % |
| `E⁺` (bar-even projection) | 2.130638 | −4.22 % |
| **`E⁺ ∇₃(h)`** (counit skein through the whole word, `g₂ = 1`) | **2.223761** | **−0.036 %** |
| `E⁺ / ∇₃(h)` (MMR large-colour form) | 2.041416 | −8.23 % |

The measured `g₂ = 1.00865` now has an exact derived value `1`. The leftover `−0.036 %` is a model
miss of the skein reading, not a truncation error, because the jet has no tail.

## 4. Honest scope

* **Provenance.** The unit `h²` was first spotted in #4158 by comparing the bar-even remainder
  with AME (a near-match). What is new here is that `g₂ = 1` and the vanishing tail follow from
  the skein, with no reference to AME.
* **The reading is a choice.** Two placements of `∇₃` are structurally available: the counit
  skein (the numerator, fixed colour, the regime of the deuteron) and the MMR form (`1/∇`, the
  large-colour regime). The argument for the numerator is the regime, not the miss. Adopting
  either as the deuteron binding is a model change and is the owner's call.
* **A ≥ 3 untouched.** T, ³He, ⁴He keep their 40–70 % per-representation deficit; no channel word
  for them is fixed here.
* **Not wired.** Production binding is unchanged.
* **Owner ruling (2026-12-04, 18:40Z card tap):** keep both readings open, wire neither.
* **Superseded 2026-12-04 23:50Z, the owner's own words: "Lean proven wire up".** The skein reading wired by owner as
  the Conditional scorecard row `deuteron_counit_skein` (`conj:deuteron-counit-skein-binding`, Lean class
  `DeuteronCounitSkeinBinding`, no instance). Producer: `computations/binding_qhamiltonian_rotational_scale.py`
  (witness key `deuteron_counit_skein`). The large-colour reading `E⁺/∇₃` stays recorded as the alternative.
