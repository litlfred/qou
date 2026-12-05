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
