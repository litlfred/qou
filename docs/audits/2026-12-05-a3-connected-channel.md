# A ≥ 3 binding in the connected channel of the convention-D Markov trace: close at A ≤ 4, falsified at A = 5, 6

**Date:** 2026-12-05 · **Bean:** `qou-3q7t` · **Requested by:** ofri (project thread "Derive A≥3 binding in the connected channel") ·
**Probe:** `computations/probes/a3_connected_channel/` (exact in ℚ(q) with sympy; values at the proton pin) ·
**Tier:** zero-fit diagnostic under a preregistered rule. Nothing wired. No Lean yet (see §6).

## 0. Result in one paragraph

The deuteron row of #11448 reads the binding as `E⁺ · C`, where `C` is the connected part of the
convention-D trace of the channel word `σ³`. The same rule on the torus word `c^(A+1)` (closure `T(A, A+1)`;
`A = 2` is `σ³`) gives, with no fitted number:

| nucleus | `C_A` (exact) | `E⁺(A)` MeV | `B = E⁺ C_A` MeV | AME MeV | miss |
|---|---|---|---|---|---|
| ²H | `(q⁴ − q² + 1)/q²` = `∇₃(h)` | 2.13064 | 2.22376 | 2.22457 | −0.036 % |
| ³H | `(q¹⁴ − q¹⁰ + q⁸ − q⁴ + 2q² − 1)/q⁸` | 4.59962 | 7.42735 | 8.48180 | −12.43 % |
| ³He | same | 4.59962 | 7.42735 | 7.71804 | −3.77 % |
| ⁴He | `(q²⁴ + q²⁰ − 2q¹⁸ + 2q¹⁴ − 2q¹² + 3q⁸ − 3q⁶ + q⁴ + q² − 1)/q¹²` | 8.29715 | 28.19461 | 28.29566 | −0.357 % |

Before this, the same producer's first-order tier missed T/³He/⁴He by −49/−44/−72 %.

**The forward test kills the rule as a law in A.** Same rule, fixed in advance (addendum to the
preregistration), computed before comparing:

| A | `C_A` | `B` MeV | AME (A = 5: ⁵He 27.41, ⁵Li 26.33; A = 6: ⁶He 29.27, ⁶Li 31.99) |
|---|---|---|---|
| 5 | 9.17078 | 124.6 | ~4.6× too large |
| 6 | 30.6541 | 643.6 | ~20× too large |

`C_A` grows roughly ×3 per nucleon (the Jones growth of `T(A, A+1)`), and `E⁺(A)` grows too, so the product
runs away while real binding saturates. The A ≤ 4 agreement is therefore most likely a coincidence of two
growing factors crossing the data, not a derivation. Scope (a): this word family with this scale, alone,
does not give nuclear binding. It does not exclude a connected-channel reading with a different word or a
saturating scale. The word sensitivity in §4 points the same way.

## 1. Preregistration (written 09:44:33Z, before any A ≥ 3 number; first run 09:45:20Z)

Copied from `/mnt/project-files/a3-connected-channel/preregistration.md`:

1. **Channel word.** `W_A = c^(A+1)` in `H_A(q)`, `c = σ₁⋯σ_{A−1}`. `c^A = Δ²` is the full twist (every
   pair of strands gets one full twist, as `σ²` does for `A = 2`); the extra `c` is one Coxeter connector, as
   the extra `σ` is in `σ³ = σ²·σ`.
2. **Connected part.** Expand `W_A` in the standard basis `T_w`. Keep the `T_w` whose `w` uses every
   generator (no proper standard parabolic subgroup: the Coxeter/cuspidal support). `C_A =
   tr_D(P_conn W_A)/tr_D(T_c)`; `tr_D` is the Ocneanu trace with `tr 1 = 1`, `tr(a σ_n b) = z_D tr(ab)`,
   `z_D = q³/(q²+1)`. `A = 2` must give `∇₃(h)`.
3. **Energy.** `E⁺(A) = m_e [3A/2]_q [3A/2+1]_q / 3`, the bar-even rotational tier at `j = 3A/2`
   (`binding_qhamiltonian_rotational_scale.py`, the same producer the deuteron row uses at `j = 3`).
4. **Labelled arm (b):** the bar-even part of `C_A` instead of `C_A`.
5. Outcome is reported whatever it is; any later variant is labelled post hoc.

## 2. Literature

* Ocneanu trace and HOMFLY/Jones from `H_n(q)`: Jones, Ann. Math. 126 (1987).
* Cuspidal (Coxeter) classes, and characters of `H_n(q)` fixed by values on `T_w` for minimal cuspidal
  `w`: Geck–Pfeiffer, *Characters of finite Coxeter groups and Iwahori–Hecke algebras* (2000), ch. 3, 8;
  recent: [arXiv:2412.00540](https://arxiv.org/abs/2412.00540) (character values on Coxeter basis elements).
  This is the sense in which "connected" = full support is a standard notion, not one made up here.
* Jones polynomial of torus knots `V(T(m,n)) = t^{(m−1)(n−1)/2}(1 − t^{m+1} − t^{n+1} + t^{m+n})/(1 − t²)`
  (used as the implementation check, §3).
* Nuclear physics context: with realistic two-nucleon forces alone the triton binds ~7.5–7.7 MeV and a
  three-nucleon force adds ~0.5–1 MeV (e.g. [nucl-th/9704001](https://arxiv.org/abs/nucl-th/9704001)).
  So `B(³H) ≫ 3 B(²H)` is not mainly a three-body force; it is the non-additive three-body bound state.
  The connected channel is the place where such non-additivity can live; the Markov trace of a connected
  sum (`σ₁³σ₂³`) is additive and gives only ~2 B_D.

## 3. Checks

* `A = 2`: `C_2 = 1 + h²` exactly (asserted), so the deuteron row is reproduced, −0.036 %.
* Trace implementation: the framed value `λ_D^{(e−A+1)/2} tr_D(W_A)/z_D^{A−1}`, `λ_D = q⁻⁴`, equals
  the Jones polynomial of `T(A, A+1)` at `t = q⁻²` exactly for `A = 2, 3, 4` (`a3_connected_channel_checks.py`).
* Counts: `W_3` has 6 basis terms, 3 connected; `W_4` has 24, 13 connected.

## 4. Red-team (post hoc, labelled)

**Word sensitivity.** Other words that also reduce to `σ³` at `A = 2` give very different answers:

| word (all equal `σ³` at A = 2) | ³H/³He MeV | ⁴He MeV |
|---|---|---|
| `c^(A+1)` (preregistered) | 7.427 | 28.195 |
| `Δ² σ₁` | 2.764 | 13.601 |
| `σ₁³σ₂³⋯` (chain of deuteron words) | 5.010 | 9.433 |

So `A = 2` does not fix the family, and choosing `c^(A+1)` is the substantive step. The rule was fixed
before any number, so this is not selection against the target; but it is one rule, and a referee will
ask why `c^(A+1)` and not `Δ²σ₁`. The best argument I have is symmetry: `c^(A+1)` treats every strand alike
(it is central up to `c`, and `c` is the unique cuspidal minimal element), while `Δ²σ₁` and the chain
single out strands. That is an argument, not a theorem.

**No isospin.** The trace is flavour-blind: nnp, ppn and nnn get the same 7.43 MeV. That would bind the
trineutron as strongly as the triton, so isospin must enter elsewhere (bond letters), and ³H vs ³He here
is only the Coulomb difference left to other rows.

**Arm (b) fails** (−39/−33/−52 %). `C_A` is not bar-invariant for `A ≥ 3` (convention D is not). The primary
reading is "connected part of the D trace", which is how #11448 justified the deuteron row inside D; arm (b)
is the convention-C-style reading and is recorded as a negative.

**Scale.** `E⁺(A)` grows like `q^{3A}`; the agreement at ⁴He depends on it and on `C_4` together. Neither
was tuned, but neither is derived as *the* nuclear scale beyond the deuteron row's own conditional class.

**A = 3 miss.** Against the strong part (³H, or ³He with its ~0.7 MeV Coulomb added back) the miss is about
−12 %; ⁴He is about −3 % on the same basis. The ³He −3.8 % is partly the absent Coulomb.

## 5. What this does and does not change

* Production binding is unchanged; the scorecard is unchanged.
* `C_knot` stays retired (#11669); this replaces it with a split-multiplicative functional.
* If adopted it would be a Conditional row on a class "binding counts the connected channel of the
  torus channel word", extending `DeuteronCounitSkeinBinding`. Wiring needs a compiled Lean class and the
  owner's tap; not done here.

## 6. Open next steps (bean `qou-3q7t`)

1. (Low priority now.) Lean: state `C_3`, `C_4` from the `H_3`, `H_4` relations and the Ocneanu trace (no measured values).
2. A reason for `c^(A+1)` from the corpus (γγ construction or confinement SDP), or a refutation.
3. Done (`a3_connected_channel_forward.py`): A = 5, 6 overbind 4.6× and 20×. Any revival needs a word whose
   connected trace saturates in A (e.g. bounded-degree bonding, as `CoordinationSaturation` requires), chosen
   by a rule fixed before comparing.
