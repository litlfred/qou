# Outside review of the α_EM / lepton results, and a standalone-paper scoping

**Date:** 2026-12-05 · **Kind:** audit, doc only (no content, Lean or compute change)
**Source of the claims:** a pasted outside review (third-party text, every claim treated as unverified).
**Method:** each number was read from `ACCURACY.md` and the cited audits; the α and Koide figures were
recomputed at 40 digits (script in §7). Literature items in §5 are from memory and were **not**
re-fetched in this session; check them before citing.

## 1. Verdict

The review is right that a short chain is internally consistent and unusually precise. It is wrong,
or flattering, on four points that a referee would find in an hour:

1. **"One q₀ locks everything" is false at the muon pin.** The α lock holds only at the
   *proton*-pinned q₀. At the CODATA-2022 *muon*-pinned q₀ the same Form B formula gives
   α⁻¹ = 137.0360100026, **+79.0 ppb = +515σ** (§3). The review's own "211 ppb muon pull" is the
   same disagreement seen from the other side.
2. **m_τ/m_e is the 1981 Koide prediction, not a new one.** The scored value 3477.442306 is
   Koide's Q = 2/3 relation fed (m_e, m_μ^QOU). Fed the *measured* m_μ it is 3477.441636
   (my recomputation, matches witness `R1`). The +61 ppm is Koide's own residual; QOU adds a
   derivation of Q = 2/3, not a number.
3. **The Q = 2/3 derivation rests on a premise isolated after the alternative failed.** The
   twisted Markov trace gives Q(q₀) = 0.659538 (−1402.6σ). The untwisted open-strand trace gives
   exactly 2/3. The corpus's own audit says the untwisted trace "was isolated after the twisted one
   failed against measurement" (`2026-12-01-tau-tie-breaker-and-koide-bridge.md` §2).
4. **α is Conditional, not Derived.** Both α rows carry a conjecture, a chosen integer index and a
   chosen normalisation (§2). "Sub-ppb lock" is a statement about a *selected* formula, not a
   derivation.

What stands up: the algebra is proved and sorry-free where claimed, the comparison is honest
about its own label, and the α formula is a genuine one-real-parameter prediction (§4).

## 2. Row by row

| Review claim | Corpus value (`ACCURACY.md`) | Label | Rests on | Verdict |
|---|---|---|---|---|
| α⁻¹ one-loop, −0.37 ppb, 2.4σ | 137.035999127, −0.365 ppb, −2.38σ (Form B) | **Conditional** on `conj:alpha-em-two-loop-bloch-schwinger` | tree `q[9]_q[10]_q`, zero mode `2/(3π)`, `H=[2]_q/(8π)`, `−h²` | Number right; "derived" wrong |
| α⁻¹ two-loop, −0.024 ppb, 0.16σ | 137.035999174, −0.16σ (Form C) | **Conditional** | as above plus two-loop Bloch defect `c₂` (class `AlphaEmTwoLoopBlochSchwingerClass`) | Number right; "proved one-loop Hecke defect algebra" overstates: the `μ₁=1/(8π)` normalisation is conditional on Φ, additive assembly `Δ₂=0` is open |
| m_τ/m_e +61 ppm, 0.9σ | 3477.442306, +61.06 ppm, +0.92σ (+22 ppm, +0.44σ with PDG-24) | **Derived** (Q1-B ruling, 2026-12-01) | Q = 2/3; m_e, m_μ^QOU | The σ is small because the τ ratio's own uncertainty is 66 ppm. Output of Koide 1981 |
| v = 246.21964 GeV, −29.4 ppb, 0.1σ | −29.37 ppb, −0.11σ | **Conditional** on `conj:electroweak-vev-fixed-point` | tree `q[2]/2·[4][6][8]`, `1/p`, `N_v`, named choices N12, N15 | σ(v) is 256 ppb, so 0.1σ is weak evidence of anything; the −29 ppb is inside the error |
| m_μ/m_e 211 ppb pull | +211.2 ppb, 9.70σ | **Conditional**, "discrepant" | the muon relation (ruled a calibration, #9952) and the proton identity | Correctly reported by the corpus as a miss |
| Koide Q = 2/3 for every q from n = 2 | Q = n²/(3(n²−2)) at n = 2 | N14 **Derived**; q-version `d=[2]_q` is a **DIAGNOSTIC**, −1.07 % | trace premise above | See §1 point 3 |
| Hopf-electron shell 2l+1, Δl = ±1, (−1)^m | Lean `TwoComponentSeifertOrbitalAndSpinStats` | proved for the *defined* family `e_n = σ₀σ₁σ₀σ₂⋯σₙ` | the choice of that ladder | Not audited line by line here. The family is a definition, so the shell count is a property of the chosen words |
| TL collapse at z = q³/(q²+1) | `ocneanuWeight_conventionD_eq_zero_of_three_rows` | proved | convention D, owner-ruled | Solid as mathematics. "Explains why UV traces stay finite" is not in any theorem |

## 3. What is a calibration, what is a prediction

- **Calibrations (CAL-1/2/3):** m_e; the CAL-2 slot, pinned numerically by m_p/m_e; m_π.
- **q₀ is not predicted.** It is solved from `2·Vol(4₁)·F_Bor(q)/ℏ_q² − 12 = m_p/m_e`.
  The integer **12** is load-bearing and has no derivation. Eight audits chase it
  (`2026-11-21-proton-two-twelve-count-survey.md`); the best partial result reduces it to
  `−k²·3` with `k = 1` giving −3, not −12. The audit that scores m_μ says "the 12 would need to be
  11.99955" to remove the 211 ppb.
- **Why the integer matters for α.** d ln α⁻¹ / d ln q ≈ 6.84 (computed). Moving 12 to 11.99955
  shifts q₀ by roughly 10 ppb and α⁻¹ by about 80 ppb, i.e. hundreds of σ, the same size as the muon-pin
  number above (a linearised estimate; the muon-pin figure is the computed one). So the sub-ppb α result and the 211 ppb muon miss are the **same** fact: the proton
  pin and the muon pin disagree, and α sides with the proton pin.
- **Predictions given q₀:** α⁻¹, v, m_τ/m_e (via m_μ^QOU), the kaon/pion ratio. Each has its own
  selected formula. They are not locked by q₀ alone: each adds integers or normalisations
  (α: N = 9, the prefactor q, 1/(8π), −h²; v: N12, N15, N_v; τ: the trace premise).
- **The corpus itself records that the α indices are one selection.** `ParabolicPairFamily`
  (§1 of `2026-12-04-alpha-em-chain-and-meson-leg.md`) shows α's `N = 9` and the meson's `N = 3`
  are two values of one family and "nothing derives either index". The "N = 2g+1" rule is
  post hoc, found with both targets in view, and is labelled Reading.

## 4. What is solid

- Recomputed (40 digits, proton q₀ = 1.109978582751380808): tree `q[9][10]` = 136.823209, off by
  1.55e6 ppb (0.16 %); adding `2/(3π)` leaves −4260 ppb; the Form B dressing closes it to −0.365 ppb.
  So the last step is a ~4000 ppb correction landing within 0.4 ppb, which is not nothing: it
  needs the `H` normalisation right to about 1e-4. That is evidence for the *form*, with the
  caveat below.
- Sensitivity to q₀ is small: the q₀ uncertainty (830 ppQ) moves α⁻¹ by ~0.006 ppb.
- The Lean is sorry-free where the corpus says so, and the conditional classes are named.

**Caveat on that evidence (look-elsewhere).** The formula was assembled with the target in view
(index 9, offset 10, normalisation 1/(8π)). A fair significance statement needs the count of
alternatives tried. The corpus does not hold that count. The `2026-05-02-alpha-fit-NOT-derivation-retraction.md`
audit shows a previous α formula was retracted as a fit; a referee will cite it.

## 5. Literature first (comparison class; from memory, unverified this session)

- **Eddington (1929, 1930s):** α⁻¹ = 136, then 137 by counting. Failed against measurement
  (α⁻¹ is not an integer). Same class as an integer-index formula, which is why N = 9 needs a derivation.
- **Wyler (1969):** closed form with π, rational numbers, volumes of symmetric domains,
  ≈ 137.0360824, ~4.5 ppm from experiment at the time it was celebrated. A volume-based formula
  with no free real parameter; criticised as numerology. QOU is more precise but selected the same way.
- **Koide (1981, 1983):** Q = 2/3 predicted m_τ ≈ 1776.97 MeV before the measurement settled.
  Holds for pole masses, fails for running MS-bar masses. Derivations since: Foot (1994, geometric,
  the vector (√mₑ, √m_μ, √m_τ) at 45° to (1,1,1)), Brannen (2006, circulant), Sumino (2009, family
  gauge symmetry). All leave the absolute scale free, which matches the note in `electron-mass-origin`.
  QOU's S₃ singlet/doublet equipartition is the Foot/Brannen geometry in trace language; claim
  novelty only for the rank-2 trace *derivation*, and cite them.
- **QED comparison:** the corpus's own audit records that `2/(3π)` equals the QED one-loop vacuum
  polarisation coefficient and that H(1) differs from the two-loop value by 2/π.
  A precision-QED referee will start there.

## 6. Standalone paper: scope

**Go/no-go belongs to the owner.** Contents that can stand alone, with honest labels:

| Section | Statement | Label it must carry | Lean |
|---|---|---|---|
| Algebra | `∑[2m]=P_N`, parabolic index, Sym² (`ParabolicPairFamily`) | Proved | existing |
| Rank two | fibre rank 2 from unitarity (BDV, cited) | Derived given the cited premises | `KoideFibreDimension` |
| Koide | Q = n²/(3(n²−2)); equals 2/3 at n = 2 | Proved as algebra; the trace premise is a **named choice** | `OpenStrandTraceUniqueness`, `KoideIdempotentRank…` |
| Koide negative | twisted Markov trace gives 0.659538 | Proved, stated first | `KoideFiniteQSectorDriftExclusion` |
| TL collapse | three-row weights vanish at convention D | Proved | existing |
| α | Form B / C | **Conditional**, with the full index selection stated | `AlphaEmFormCConditionalContent` |
| Hopf shells | `2l+1` for the defined family | Proved for the defined words | `TwoComponentSeifert…` |

**Minimal repo:** the Lean files above plus their import cone; one Python file that recomputes
the table in §2 with `mpmath` from three inputs (m_e, m_p/m_e, the integers 9, 10, 12); a
README that lists every named choice with its ID; CI = `lean` direct, `#print axioms`.
No measured value appears inside a Lean statement or proof (owner rule); comparisons live in the
Python only.

**What the paper must say plainly:**

1. q₀ comes from m_p/m_e through an integer 12 that is not derived.
2. At the muon-pinned q₀ the α result is +515σ off, and m_μ is +9.7σ off.
3. m_τ is Koide's relation fed two masses.
4. α, v and the meson ratio are Conditional / Selected, each on named integers.
5. The "N = 2g+1" and "untwisted trace" steps were found with the target visible.

**What is missing before it is referee-proof:** a derivation of the 12 (or of the proton–muon
tension); the count of formula alternatives tried for α; a derivation of the index 9 not using
α; a proof that the untwisted trace is forced. None is likely to close from the existing
chain this week. A paper that states 1–5 openly is still publishable as a *conditional
structure result with a striking numerical coincidence*; one that echoes "zero-fit, sub-ppb
lock" will not survive review.

## 7. Verification

- Script: `mpmath` at 40 digits; q[n] = (qⁿ − q⁻ⁿ)/(q − q⁻¹); Form B cubic
  `1/α = q[9][10] + 2/(3π) + αH(1 − h²α)`, `H = [2]_q/(8π)`, `h = q − 1/q`;
  reference α⁻¹ = 137.035999177(21). Output: proton pin −0.365226 ppb (−2.38σ); muon pin
  (q₀ = 1.1099785956427390) +78.998 ppb (+515σ); d ln α⁻¹/d ln q = 6.844.
- Koide: Q = 2/3 solved for m_τ at CODATA m_e and measured m_μ gives m_τ/m_e = 3477.441636,
  +60.86 ppm against 3477.23. Q at (m_e, m_μ, 1776.93 MeV) differs from 2/3 by −2.2e−6.
- Not run: Lean (no change to Lean); the 12-shift estimate in §3 is a linearisation, not a re-solve.
