# μ–p residual: Wick-paired lifts of 6 move the slot down, but the natural ones are the wrong size (2026-12-11)

Beans `qou-6gf9`, `qou-2002`, `qou-hebw`. Owner card 2026-12-11 14:25Z: "Yes, open the PR" (math PR with the sign theorem and this note).
Lean: `folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/MuPWickPairedLift.lean` (sorry-free, linearly ordered commutative ring, no fractions).
Probe: `computations/probes/mu_p_wick_paired_lift_probe.py`, output `mu_p_wick_paired_lift_probe.out.txt` (exact: Fraction and integer square-root enclosures).

q₀ is the proton pin and is used as given. Nothing is fitted or wired. Process note: the three candidates were written down from the existing 2026-12-05 lifts after the needed coefficient (−1.885·w²) was already known from that audit, so this is a record, not a preregistration. All three are negatives, so nothing was selected.

## Literature and corpus first

- `2026-12-05-mu-p-positive-dressing-no-go.md`: positive bar-even dressings only move a slot up; signed lifts open; lifts C (`[2][3]`) and E (`2[3]`, the E_Z centre-averaged 6) are negatives.
- `2026-12-06-muon-identity-correction-scope-a-negative.md`: the real-q continuation of the Kashaev series (K4a, ℏ_q vs log q) is the live muon-side question.
- `QOU/Observations/ConnectorVol41Chain.lean` (`g_conj_V`, `rho_g_isConj_RL`): see section 4.
- Quantum integers as products over w: `[n]² = ∏_{k=1}^{n−1}(w + 4 sin²(πk/n))` follows from `[n] = ∏_{k=1}^{n−1}(v − ζ_{2n}^k v⁻¹)`-type factorisations (Kassel, *Quantum Groups*, GTM 155, ch. VI). Conway polynomials `∇(3₁) = 1 + z²`, `∇(4₁) = 1 − z²` are standard (Lickorish, *An Introduction to Knot Theory*, GTM 175, ch. 8).

## 1. The pairing and why it kills the linear term

Let z = v − v⁻¹ (v² = q), the Hecke/HOMFLY skein variable. Then w = q + q⁻¹ − 2 = z². The substitution z ↦ iz sends w ↦ −w. It exchanges real q (w > 0) with unitary q = e^{iθ} (w < 0). Given a lift f with f(0) = 6, the Wick-paired lift is the S with S² = f(w)·f(−w). S² is unchanged by w ↦ −w, so it is a function of w² and its linear w term is zero. The reason is the pairing, not the size of any miss. This is the structural reason the 2026-12-05 audit asked for.

## 2. Sign (Lean, scope (b) for the class)

Square any product of symmetric quantum integers and it becomes a product of linear factors `cᵢ + w` with every `cᵢ > 0`. Its Wick pair is `∏(cᵢ + w)(cᵢ − w) = ∏(cᵢ² − w²)`, and each factor lies between 0 and `cᵢ²` once `|w| ≤ cᵢ`. So the pair sits at or below its classical value: a Wick-paired lift can only move the 6 **down**, which is the direction the data needs. The positive-dressing theorem of 2026-12-05 pushes the other way, and the pairing is exactly what evades it.

- `wickPair_even`: the paired product is even in w.
- `wickPair_le`: `|w| ≤ cᵢ` for all i ⇒ `∏(cᵢ + w)(cᵢ − w) ≤ ∏ cᵢ²`.
- `wickPair_lt`: strict for `w ≠ 0`, `|w| < cᵢ`, at least one factor.
- `conway_trefoil_figureEight_pair`: `6(1 + w)(1 − w) = 6 − 6w²`. Since ∇(4₁)(z) = ∇(3₁)(iz), the trefoil and the figure-eight are one Wick pair.

The factorisation of `[n]²` over w is cited, not formalised.

## 3. Size (probe, scope (a))

Needed at the proton pin: 6 → 6 − 2.2388e-4 = 6 − 1.885·w², with w = 0.0108969. The CODATA σ on the 211 ppb gap is ±22 ppb, so the coefficient is known to about ±10 %.

| Lift | S − 6 | (6 − S)/needed |
|---|---|---|
| C, `[2][3]` unpaired (2026-12-05) | +2.999e-2 | −134 |
| W1, Wick pair of `[2][3]` | −5.07e-5 | 0.23 |
| W3, Wick pair of `2[3]` (lift E) | −3.96e-5 | 0.18 |
| W2, `6·∇(3₁)·∇(4₁) = 6(1 − w²)` | −7.12e-4 | 3.18 |

All three paired lifts go the right way. None closes the gap: they miss by factors of 3 to 6, far outside the 10 % σ. **Scope (a):** these objects alone do not close it. The pairing stays open.

**Look-elsewhere warning.** The paired coefficient is `Σᵢ mᵢ/(2cᵢ²)` with `cᵢ = 4 sin²(πk/n)`, and choosing quantum integers tunes it. With only ±10 % on the target, many hand-picked products land inside 1σ. Any such hit is a fit and is not evidence. A candidate needs a corpus reason for which object is paired, written down before evaluation.

## 4. Why Vol(4₁) appears in the muon relation when μ = T(2,4)

This is already proved on main and is recorded here only to close the question. `ConnectorVol41Chain.lean` proves the connector g = μe⁻¹ equals σ₀²·V·σ₀⁻² in B₃, with V = σ₀σ₁⁻¹ (`g_conj_V`). Its image ρ(V) = RL = [[2,1],[1,1]] is the cat map, whose punctured-torus bundle is the 4₁ complement. So Vol(4₁) belongs to the ratio word μe⁻¹, not to μ (T(2,4) has volume 0). Still open: the reading is word-level, not Markov-invariant (2026-12-01 F18e), and the 1/ℏ_q² is not derived (conj:muon-lepton-relation; `ProtonTowerBound.lean` shows it is not a tower rest mass).

## 5. Update after the Dec 14–15 muon work on main (2026-12-18)

- #14384 (`ConeJacksonVolume.lean`, `rem:hbar-square-cone-jackson`) and #14627 (`MuonBlochRelation.lean`, `MuonConeBlochMass.lean`) restate the muon relation before the archimedean step: 1/ħ_q² is the cone sum Σ(n+1)p^n, p = q⁻¹, and Vol(4₁) enters as the Bloch class 2[ζ]. #14717 does the same for the proton, where the 12 becomes the term 12ħ_q² beside F_Bor·ι(4[ζ]). None of these changes the sign or size results above. The 6 (equivalently the 12) is still a fitted input there.
- #14323 records a look-elsewhere count for the same target: 13 of 432 plain readings land within 1σ. That matches the warning in section 3.
- **Muon side, same pairing (#14375).** The first correction of the readout depends on the chart only through its Schwarzian S, linearly: 6e₁ = 6f₁ − V·S (`six_mul_firstCorrection`). In that audit's convention z = 2 sinh(t/2) has S = −¼. Its Wick partner 2 sin(t/2) has S = +¼ (checked symbolically). So the Wick-paired average of the two z-charts has the first correction of an S = 0 chart. That is the log-q chart, where #14375 finds hits for Simpson or Gauss–Legendre shifts but a leading term V/t² that is 9.8 % below the carrier at q₀. The pairing applied to the muon side therefore reproduces the #14375 null and does not close the gap (scope (a), sign of S checked, no new number).

## Next

1. A corpus reason for which object is paired. Candidates to derive, not to fit: the real-q continuation of the 4₁ Kashaev series (K4a, the real/unitary pairing is the same z ↦ iz); and the trefoil/4₁ Conway pair.
2. No Conditional row is proposed.
