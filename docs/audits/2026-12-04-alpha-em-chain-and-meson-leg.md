# α_EM chain and the m_K/m_π meson leg: status ledger and one shared family

**Date:** 2026-12-04 · **Beans:** `qou-3l2l` (epic), `qou-aemx`, `qou-6ufi`; meson children `qou-mk34`, `qou-mkem` · **Accuracy epic:** `qou-myts`
**Lean:** `folio/quantum-observable-universe/lean/QOU/EightfoldWay/ParabolicPairFamily.lean`
**Compute:** `computations/per_observable_100x_status.py` (provenance text only; no number moves)

## 1. Result

1. **The α_EM tree and the kaon/pion core are one family.** Both are `P_N = [N]_q [N+1]_q`:
   the α_EM tree is `q · P_9`, the meson core is `m_K²/m_π² = P_3 + (EM addend)`. Over any
   commutative ring with a unit `q`, for **every** `N`:
   `∑_{m=1}^{N} [2m]_q = P_N` (quantum Clebsch–Gordan count for `V_N ⊗ V_{N+1}`),
   `[N+2]_q! = [N]_q! · P_{N+1}` (parabolic index `H_N ⊂ H_{N+2}`),
   `[2]_q · dim_q Sym²_q V_N = P_N`, and `P_N(1) = N(N+1)` with `N` fixed by that value.
   The corpus had the Clebsch–Gordan count only at `N = 9` and `N = 3`.
   **Consequence:** each row's selection is exactly one natural number (`N = 9` ↔ `90`,
   `N = 3` ↔ `12`). Nothing derives either index. `9 = 3²` is noted, not claimed.
2. **α_EM is not the meson leg's error source.** At the proton pin, replacing the Form B
   α_EM (`137.035999126951`) by Form C (`137.035999173696`) moves m_K/m_π by
   **−3.5 × 10⁻⁵ ppb** (`+51.427927` → `+51.427893` ppb). The EM addend is `2.03 × 10⁻⁴` of
   `m_K²/m_π²`. So the whole `+51.43 ppb` budget is the (3,4) pair and the EM addend form.
3. **Stale provenance fixed.** The m_K/m_π row's docstring, comments and scorecard note
   still said α_EM came from the Witten-κ CS tower "conditional on the open Witten-κ sorry".
   The code has used the Form B cubic (`_alpha_em_inv_form_b_at`) since the 2026-11-21 lift;
   the Witten arm is a retired labelled backup (owner card 2026-12-04 16:53Z). Text now says so.

## 2. Ledger of the α_EM chain (Form C conjecture, Form B its one-loop truncation)

`1/α = q[9]_q[10]_q + 2/(3π) + α·H·(1 − h²α) [+ c₂^{Bloch} α²]`, `H = [2]_q/(8π)`, `h = q − q⁻¹`.

| link | status | where |
|---|---|---|
| tree `q[9][10]` as algebra (CG sum, parabolic index, Sym²) | proved | `AlphaEmParabolicCosetDim`, now general `N` in `ParabolicPairFamily` |
| why `N = 9` (and the factor `q`) | **selected** (one integer, §1) | this file; 2026-12-02 Q1-Option 2 reading |
| zero mode `2/(3π) = b₁/Area` on Bring | proved, `iff g = 4` | `em_betti_period_eq_gauss_bonnet_iff_g4` |
| one-loop vertex-pair scalar `−h²` | proved; its use as the α² coefficient is the 2026-11-28 bar-odd ruling | `EmFermionLoopFourTopology`, `barOdd_eq` |
| `μ₁ = 1/(8π)` | conditional on Φ (`GermPeriodShare`); Clause A proved; Betti route `1/(π b₁)` adopted | PR #11449, #11470 |
| additive assembly `Δ₂ = 0` | open, restated as one Dyson chain (iff) | `AlphaEmDysonChain.photonDysonChain_iff_additive` |
| two-loop Bloch defect `c₂` | conditional (`AlphaEmTwoLoopBlochSchwingerClass`); exact ħ-jet | PR #11449, #11455 |
| canonical form | **settled by owner card 2026-12-04 16:53Z**: Form C is the conjecture, Form B its truncation; Seifert and Witten arms retired to labelled backups | `em-mass-conjecture-tests` thread |

Comparison only (from the EM-conjecture thread, PR #11609): `2/(3π)` equals the QED one-loop
coefficient of `μ d(1/α)/dμ` for one unit-charge Dirac fermion, and `H(1) = 1/(4π)` differs
from the QED two-loop `1/(2π²)` by `2/π`. Neither enters any proof here.

## 3. The meson leg

`m_K²/m_π² = P_3(q) + (α/π)(1 + log(1 + ℏ_q))`, `ℏ_q = 1 − q⁻¹`. **Selected**, unchanged:

- **(3,4) → N = 3:** open (`qou-mk34`). Formal negatives on main: clasp readings collapse at `q = 1`
  (`MesonRatioSelectionStatus`), no label total gives 12 (`MesonLabelEmbeddings`, PR #9502).
  New here: within the `P_N` family the open premise is the single integer `N = 3`.
- **EM addend:** open (`qou-mkem`): its scale `(α/π)·m_π²` and UV endpoint `1 + ℏ_q` are chosen;
  it is not the Dashen shift. α_EM's arm does not matter (§1.2).

## 4. Beans

- `qou-aemx` ("two rival α constructions; which is canonical"): the canonical question is
  answered by the owner card of 2026-12-04 16:53Z, and the uncited `AlphaEmGluonOctetConjecture`
  class is gone from main (only the provenance `def alphaEmInvGluonOctet` stays). Recommend
  completion after this PR merges.
- `qou-6ufi` (B2 τ-identification of the loop weight): untouched; superseded in practice by the
  `μ₁` work in #11449/#11470.
- `qou-3l2l`: stays open on `qou-mk34`, `qou-mkem`, Φ, and the Dyson-chain premise.

## 5. Literature

Kassel, *Quantum Groups* (GTM 155), §VII.7: Clebsch–Gordan decomposition `V_a ⊗ V_b` for
`U_q(sl₂)`, whose quantum-dimension form is §1's sum. Geck–Pfeiffer (2000) §8–9 for the parabolic
Poincaré polynomial. No measured value enters any statement.

## 6. Verification

- `scripts/lean-verify.sh folio/quantum-observable-universe/lean/QOU/EightfoldWay/ParabolicPairFamily.lean`
  (result in the PR body); `#print axioms` on every theorem.
- Sensitivity numbers in §1.2: 60-digit `mpmath`, same cubic as `_alpha_em_inv_form_b_at`,
  Form C `c₂ = H(ζ(3) − Li₃(q⁻²))/(8π)` as in `alpha_em_two_loop_bloch_schwinger_probe.py`;
  comparison target PDG 2024 `493.677/139.57039` (comparison only).

## 7. Follow-up leads (Carl, 2026-12-04 23:26Z: "pursue all leads and keep trying to derive")

### 7a. The two indices as torus-knot labels of a genus (Reading)

`QOU/EightfoldWay/TorusGenusIndexReading.lean`. A torus knot `T(p,r)` has `2g = (p−1)(r−1)`.

- **Derived:** the torus knots of genus 4 are exactly `T(2,9)` and `T(3,5)` (`torusGenus_four_iff`).
  These are the two knots that `prop:em-coupling-chern-simons` places on Bring's surface, which has
  genus 4. Once the block asks for the torus knots of the surface's genus, that pair is forced.
- **Derived:** the only torus knot of genus 1 is the trefoil `T(2,3)` (`torusGenus_one_iff`). The
  corpus light-quark label 3 is the exponent of `σ³`, the trefoil braid.
- **Reading:** the rule `N = 2g + 1` gives the label of the 2-strand torus knot of genus g
  (`twoStrand_genus_iff`). It returns `P_9` at g = 4 and `P_3` at g = 1 (`genusIndex_reading`).
  Two choices remain open. First, why the 2-strand knot sets the α_EM index and not `T(3,5)`, which
  also has genus 4 (`twoStrand_not_unique_at_four`). Second, why the meson sector has genus 1. The
  rule was found with both targets in view, so it is post hoc and stays a Reading.

### 7b. The meson EM endpoint is not a ratio of quantum dimensions (scope-(a) negative)

`QOU/EightfoldWay/MesonEmEndpointNotQDim.lean`. In any strictly ordered commutative ring with a
positive unit q where `q⁻¹ = 2`, take any monomial in q times a ratio of products of balanced
quantum integers. It never equals `1 + ℏ_q = 2 − q⁻¹` (`endpoint_ne_monomial_qdim_ratio`, with the
concrete case ℚ, q = 1/2). The reason is that `2q − 1` has the root 1/2, while every `[n]_q` has only
roots of unity as roots. So `log(1 + ℏ_q)` is not the log of a `U_q(sl₂)` quantum-dimension ratio.
This closes the "mass in the ring, log at comparison" route to the endpoint. It does **not** exclude
other objects (a series, a cut, a non-sl₂ character), and it does not exclude readings of the scale α/π.

Comparison only (literature, never in a proof): the Das–Guralnik–Mathur–Low–Young pion EM splitting
has the same shape, `(3α/4π)·M²·log(m_{a₁}²/m_ρ²)`, i.e. α/π times the log of a mass-squared ratio.
With Weinberg's `m_{a₁}² = 2m_ρ²` that ratio is 2. The corpus endpoint `1 + ℏ_{q₀} ≈ 1.099` is not
that ratio, and the corpus addend is not the Dashen shift (2026-11-27 audit). Recorded as a lead
with no match. [Das et al., Phys. Rev. Lett. 18 (1967) 759.]

### 7c. Status after the leads

| premise | before | after |
|---|---|---|
| α_EM CS knot pair `T(2,9), T(3,5)` | selected | **derived** given genus 4 (all torus knots of that genus) |
| α_EM index N = 9 | selected | Reading `N = 2g+1` with g = 4, open: why the 2-strand knot |
| meson index N = 3 | selected | Reading `N = 2g+1` with g = 1 (trefoil = light-quark label), open: why g = 1 |
| meson EM endpoint `1 + ℏ_q` | selected | selected; the quantum-dimension-ratio route is closed (scope a) |

## 8. Follow-up 2026-12-11: the meson sector as a Bring quotient (Readings, no instances)

`QOU/EightfoldWay/MesonQuotientGenusReading.lean`. Carl's card 2026-12-11 15:04Z: "Open Lean PR, readings only". Nothing is wired into compute and no number changes.

**8a. Genus 1.** Read the meson's charge conjugation `q ↔ q̄` as an order-2 element of `S₅ = Aut(Bring)`, and the meson sector as `Bring/H`. Chevalley–Weil (`BringSymmetryQuotientGenus.quotient_genus_table`) gives:

- **Derived:** `g(Bring/1) = 4`, `g(Bring/⟨(01)⟩) = 1` (a torus), and `g(Bring/⟨(01)(23)⟩) = 2`. These are `trivial_quotient_genus_four`, `transposition_quotient_genus_one` and `doubleTransposition_quotient_genus_two`. All three are rows of the 19-class table (`candidates_in_table`).
- **Derived:** with `N = 2g + 1` these give `N = 9, 3, 5` (`quotient_index_values`). Of the two order-2 classes, the meson index 3 holds **iff** the swap is a transposition (`mesonIndex_three_iff_transposition`).
- **Reading (named hypothesis, no instance):** `MesonSwapIsTransposition`. Under it the meson sector is a torus with index 3 (`meson_genus_one_index_three`).
- **Open:** why the swap is a transposition and not a double transposition. On the torus, the trefoil is the only torus knot of genus 1 (`torusGenus_one_iff`), so the "why 2 strands" ambiguity that appears at genus 4 does not arise.

**8b. The scale α/π.** Provenance: α/π is only the premise `meson_ratio_sq_closure` of `MesonKaonPionGMOREmBridgeClass`, which has zero instances. In `computations/meson_em_residual_alpha_em.py` the factor `(α/π)·m_π²` was picked from a list of `(α/π)·Λ²` candidates by comparing each with the measured residual. So the 1/π scale was selected, not derived. The 2026-08-22 red-team audit does not list it among the knobs.

- **Derived:** the Habiro norm on a genus-g surface, `(q + q⁻¹)/(p·2g)`, is `habiroNormP` at g = 4 (`quotientHabiroNorm_four`). On the torus it is `(q + q⁻¹)/(2p)` (`quotientHabiroNorm_one`). At q = 1 that equals exactly `1/p` (`quotientHabiroNorm_one_at_one`), which is `2·μ₁(T²)` on the Betti route (`inv_p_eq_two_torus_measure`). At general q it is `([2]_q/2)·(1/p)` (`quotientHabiroNorm_one_factor`).
- **Reading (named hypothesis, no instance):** `MesonEmScaleReading p q s atUnit`. The scale is the torus Habiro norm at q = 1 (`atUnit = true`, `s = 1/p`, the shipped `1/π`; `mesonEmScale_atUnit`) or at the substrate q (`s = ([2]_q/2)/p`; `mesonEmScale_q`). Which one is meant is open. No comparison with data is made, and production keeps `α/π`.

So one surface, `Bring/⟨transposition⟩`, would account for both the meson index 3 and the 1/π scale, given the two named hypotheses. Everything is over a commutative ring with `p`, `2` and `q` units (base-ring rule §7c). No `ℝ`, no measured value.

| premise | before | after |
|---|---|---|
| meson genus 1 | open | Reading: `Bring/⟨transposition⟩` (genus derived); open: why a transposition |
| meson EM scale `α/π` | premise, selected against data | Reading: torus Habiro norm at q = 1; the q-reading differs by `[2]_q/2`; open which |
