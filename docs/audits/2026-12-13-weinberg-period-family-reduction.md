# Weinberg running period: reduction of the candidate family (beans qou-mr0u, qou-d69e)

Date 2026-12-13. Branch `claude/weinberg-period-prune-2026-12-13`. Scope-(a) result: nothing is selected (owner card 2026-12-10, `selected = none`). No measured value enters any proof or the probe.

## Literature first
Georgi-Quinn-Weinberg 1974 (one-loop running from sin^2 = 3/8), Amaldi-de Boer-Furstenau 1991 (minimal SM does not unify), Mohapatra-Senjanovic (two-stage LR). Corpus: `WeinbergAngleRgAndStrangeMesonChannel.lean`, `TwoStageWeinbergThresholdRG.lean`, `two-stage-weinberg-chiral-threshold-*`, accuracy row in ACCURACY.md line ~968. Nothing in the corpus derives the period; this audit did not find a derivation.

## Result
With t = ln(M_U/M_Z)/(2 pi), h = q - 1/q, s = [2]_q:
- G (genus) t = 4; F ([2]^2) t = 4 + h^2 exactly (`s_sq`); Q ([4]) t = s(2 + h^2) = 4 + (5/2) h^2 + O(h^4) (`q4_eq_s_mul`, probe series).
- All three equal 4 at q = 1, are bar-even, and are strictly ordered 4 < [2]^2 < [4] for s > 2 (`classical_limit`, `bar_even`, `strict_order`).
- The cleared GQW shift between candidates is exact: 24 A (x_G - x_F) = 109 h^2 (`gqw_shift_genus_to_fibre`), and 109([4]-4) for Q.
- So the open datum is ONE q-correction coefficient c in t = 4 + c h^2: c in {0, 1, 5/2}. Target-free structure (classical limit, bar parity) does not choose c.
- Sweedler 4-hop t_S = 4 ln(1/(q^2-1))/(2 pi) = 0.92997 at the proton q0 diverges as q -> 1. Excluding it needs the premise "the period has a finite classical limit"; that premise is NOT proved here, so S is reported as backup, not excluded.

q0 (proton) = 1.10997858275138...; t values: S 0.929969, G 4, F 4.043706, Q 4.109682 (60 dps, `computations/probes/weinberg_period_family_probe.py`, `.out.json`).

## Not done / next
1. A derivation of c (what q-invariant of Sigma_4 the period is). Candidates: Verlinde/TQFT-type genus-4 invariants, Euler characteristic of a quantum moduli; untested.
2. Two-stage pair (M_R, M_U) (S2): unchanged, `TwoStageWeinbergThresholdRG` class has no instance.
3. Exhaustion count: whether the candidate list is complete is the ledger thread's question ("Find total number of SM terms"); here only the structure above is claimed.
4. Existing lemma `sm_orderedRing_rg_threshold_obstructions` carries the hypothesis `127 < invAEM` (an empirical-looking bound) inside a proof statement; worth replacing with a structural hypothesis (not changed here).
5. Lean verified lean-direct exit 0, no sorryAx (one import fixed: Mathlib.Tactic.Linarith).

## Follow-up (same day): which q-invariant fixes c — conditional answer c = 5/2

Preregistration `computations/probes/PREREGISTRATION_weinberg_period_s5_qdim.md` (written before the run);
probe `computations/probes/weinberg_period_s5_qdim_probe.py` (exact sympy), output `.out.json`.
Lean: `fibre_ne_dim4_s5_qdims`, `bar_even_monomial_shift` in `WeinbergPeriodFamilyReduction.lean`.

**Input already proved in the corpus.** H^1(Bring; R) = 2 (W (x) sgn) as a real S_5-module
(`rem:equivariant-hodge-moduli-calibration-reading`). So H^{1,0} is the 4-dimensional irreducible Specht
module S^(2,1,1,1); its classical dimension is the genus 4.

**Result.** With the corpus's q-hook dimension (`young_qdim.dim_q`):
- the S_5 irreps (5), (4,1), (3,2), (3,1,1), (2,2,1), (2,1,1,1), (1^5) have dim_q 1, [4], [5], [3][4]/[2], [5], [4], 1;
  the two 4-dimensional ones, S^(4,1) and S^(2,1,1,1), both have dim_q = [4]_q;
- every 4-dimensional S_5-module therefore has q-dimension 4 (four 1-dimensional summands) or [4]_q;
- [2]_q^2 is the q-dimension of NO 4-dimensional S_5-module (Lean `fibre_ne_dim4_s5_qdims`, q > 1);
- the fake-degree and generic-degree versions differ from [4]_q by a monomial q^k, and only k = 0 is
  bar-even (Lean `bar_even_monomial_shift`).

So, **conditional on three premises** (P-gen: the period is the q-dimension of H^{1,0}(Bring);
P-dim: q-dimension = sum of q-hook dimensions; P-bar: the period is bar-even), the period is
t = [4]_q, c = 5/2. G is its q = 1 shadow; F is excluded under these premises. P-dim and P-bar are
corpus conventions; **P-gen is not derived** — nothing in the corpus shows why ln(M_U/M_Z)/(2 pi)
should be a dimension of H^{1,0}(Bring) at all. So the row stays `selected = none`; at most a
Conditional row on P-gen, and none is wired here.

**Comparison column (read after the verdict, from the existing witness; PDG 0.23122(4)):**

| candidate | t at q0 | sin^2 theta_W(M_Z), mesonic arm | baryonic arm |
|---|---|---|---|
| S Sweedler 4-hop | 0.92997 | 0.34197 | 0.34221 |
| G genus | 4 | 0.23273 | 0.23378 |
| F [2]^2 | 4.04371 | 0.23117 | 0.23224 |
| Q [4] (survivor under P-gen) | 4.10968 | 0.22882 | 0.22990 |

The structurally selected candidate is **not** the closest one: on the mesonic arm F is 0.0002 from
PDG and Q is 0.0024 below (about 1 %). Under the anti-fit rule that is reported as is, and it is a
point against P-gen (or against one-loop running with the two arms as inputs), not a reason to
prefer F.

**What would settle P-gen.** A derivation that the GQW log-period is an index or trace on H^1(Bring)
(for example a Lefschetz / equivariant-index formula whose trace over H^{1,0} is the running length).
Not attempted here; recorded as the open step on bean qou-mr0u.

**Side note (not changed).** `sm_orderedRing_rg_threshold_obstructions` takes `127 < invAEM` as an
explicit hypothesis of an implication, so no measured value is inside the proof; part 2 only needs
the weaker structural bound `10900 < 108 invAEM`. Tightening it is cosmetic and left for the owner.

## Follow-up 2: colour-coupling check (preregistered, 2026-12-13)

Preregistration: `computations/probes/PREREGISTRATION_weinberg_period_colour_consistency.md`.
Probe: `computations/probes/weinberg_period_colour_consistency_probe.py` (mpmath, 60 dps).
Inputs are the derived couplings of PR 13905: alpha_U^-1 (Kashaev 42.276, backup T_ew
41.765) and its ten alpha_s(M_Z) arms.

Under premise P-col (alpha_3 meets alpha_U at the same M_U, b3 = -7), the colour period is
t_c = (alpha_U^-1 - alpha_s^-1)/7. Over all 20 arm pairs it lies in [4.7233, 4.8348].

| candidate | t | vs envelope | alpha_s it implies (Kashaev / T_ew) |
|---|---|---|---|
| S Sweedler 4-hop | 0.92997 | outside | 0.0280 / 0.0284 |
| G genus | 4 | outside | 0.0700 / 0.0726 |
| F [2]^2 | 4.04371 | outside | 0.0716 / 0.0743 |
| Q [4] | 4.10968 | outside | 0.0740 / 0.0769 |

Reading, scope (a): no candidate, with P-col and these couplings, gives the colour period.
This is mainly a statement about P-col, not about the candidates. The period that fits
sin^2 theta_W (near 4.04) and the period that fits alpha_s (near 4.78) differ by about 17 %,
which is the known one-loop non-unification of the SM gauge couplings (Amaldi, de Boer,
Furstenau 1991; Langacker and Luo 1991). So a single-stage period cannot serve both
couplings with SM matter alone. A second threshold (the two-stage class of S2) or extra
coloured matter is needed, and the S1 candidates should be read as candidates for the
electroweak period only. Nothing is selected or wired.

## Follow-up 3 (2026-12-13): the Sweedler premise F5, attacked in Lean

The re-sweep listed F5 as the premise that settles the Sweedler candidate S: "the period has a
finite classical limit as q → 1". That premise is replaced here by a weaker, named one, and the
rest is proved.

Files: `QOU/StandardModel/WeinbergPeriodFiniteLimit.lean` (algebraic step) and, behind the
transcendental boundary, `QOU/Transcendental/StandardModel/WeinbergPeriodFiniteLimit/{SweedlerUnbounded,SweedlerExcludedOnFamily}.lean`
(one archimedean step each) (lean-direct exit 0, axioms
`propext, Classical.choice, Quot.sound`, no `sorryAx`).

| theorem | what it proves |
|---|---|
| `sin2_neg_of_period_large` | over any ordered commutative ring, `24·A·s = 9·A − 109·t` with `A > 0` and `9·A < 109·t` gives `s < 0` |
| `sweedler_unbounded` | `t_S(Q) = 2·log(1/(Q−1))/π` exceeds every bound on every interval `(1, Q₀)` |
| `sweedler_excluded_on_family` | if the one-loop form holds on all of `(1, Q₀)` with `0 < α⁻¹ ≤ B`, the Sweedler period gives `sin²θ_W < 0` somewhere on the family |

**Named premise that remains (U-fam):** the one-loop cleared form holds uniformly on the q-family
near q = 1, with α⁻¹ bounded there. This is weaker than "finite classical limit": it asks only that
the formula is a family statement, not a single-point identity at q₀. If the formula is read as a
statement at q₀ only, nothing here excludes S.

**Scope.** This excludes S under U-fam (scope (b) relative to U-fam: the invariant is sin² ≥ 0).
It does not choose among the finite-limit candidates c ∈ {0, 1, 5/2}; that selection stays open.
No measured value enters the Lean.
