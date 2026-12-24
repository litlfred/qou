# Gap A and G5: exchange sign of every identity junction word, and the spin-reading isospin class

**Date:** 2026-12-04 · beans `qou-1n5o` (closed earlier today), gap A and G5 of
[`2026-12-03-binding-gap-map-and-bond-exchange-sign.md`](2026-12-03-binding-gap-map-and-bond-exchange-sign.md) ·
owner, verbatim (thread "Test p-shell exchange sign on 14C", 06:18–06:21Z): *"work gap A"*,
*"negible but detived changes shold be implemented. wire G5 with gap a. lean prove what you can. wokr theorem"*.

**Status: the preregistered no-go is refuted; G5 is wired as a Conditional, unscored row. No scored value moves.**

## 1. Literature (checked first)

- Kohno 1987 (`library/kohno1987-aif`) and the Drinfeld–Kohno review (`library/arxiv-math-0205185v1`):
  the R-matrix braid representation at q = e^{ħ/2} is the KZ monodromy, so a **pure** braid acts as
  1 + O(ħ). Its ħ-expansion starts at its lower-central-series degree, with a Lie-polynomial leading term
  in the infinitesimal generators t_ij.
- Two-nucleon s-wave pair: P_x = +1 and P_x P_σ P_τ = −1, so P_σ P_τ = −1. This is the standard
  Pauli exchange identity; the ring-level proof is in the Lean file below.
- No corpus result on the sign of the leading term in the interface isospin channels. Searched: `docs/audits`,
  `computations/probes`, beans.

## 2. Gap A probe (preregistered)

Preregistration: [`computations/probes/identity_word_exchange_sign/preregistration.md`](../../computations/probes/identity_word_exchange_sign/preregistration.md)
(commit `fe714db1a`, before the run). Probe:
[`identity_word_exchange_sign_probe.py`](../../computations/probes/identity_word_exchange_sign/identity_word_exchange_sign_probe.py).

**Method.**
- Data: every junction word in {V(1), V(2)}^L, L = 1..10, whose q = 1 permutation is the identity.
  There are 184 such words.
- Quantity: 1 − r_T, with the operators of `edge_isospin_channels`.
- Evaluated at h = 10⁻⁶ and 10⁻⁸, mpmath 80 dps.
- Selected words were re-evaluated at the proton q₀ (40 dps).

| leading order k | words | sign at leading order | channels |
|---|---|---|---|
| 2 | 136 | wrong (91) or zero (45) | both repulsive (a₀, a₁ < 0) |
| 3 | 22 | wrong | 20 bind both (the V(1)³, V(2)³ family), 2 repulsive |
| 3 | 22 | physical | T = 1 repulsive; T = 0 repulsive or zero at this order |
| 4 | 2 | wrong | repulsive |
| 4 | **2** | **physical, both bind** | V(1)V(2)³V(1)² and V(2)²V(1)³V(2): (a₀, a₁) = (11/6, 29/18) |

- **T1 FAIL.** 136 words lead at k = 2, not k ≥ 3. No word leads at k = 0 or 1.
- **T2 FAIL.** 24 words have the physical relative sign (a₁ < a₀). Only two of them bind both channels.
- **T3 FAIL.** Leading vectors are not all multiples of (1/3, 5/9).

**At q₀** (h = 0.20906), from `q0_eval.py` (output `q0_eval.out.txt`):

| word | 1 − r₀ (T = 0) | 1 − r₁ (T = 1) | E₀(w₀ − w₁) |
|---|---|---|---|
| V(2)³ (ruled) | 0.0034616 | 0.0079269 | −0.0189 MeV (T = 1 lower, flavour reading) |
| V(1)V(2)³V(1)² | 0.0039830 | 0.0034337 | +0.0023 MeV (T = 0 lower) |
| V(2)²V(1)³V(2) | 0.0038290 | 0.0034843 | +0.0015 MeV |

Notes on these values:
- The V(2)³ row reproduces the edge witness.
- The leading-order estimate for the second word is h⁴·2/9 = 0.00042, against a measured gap of 0.00055.
- Both new words pass reading 3 at q₀: `gg_enum.json` gives minimum character 0.990 and 0.986.

## 3. What it means

1. **The forced-wrong-sign reading is false (scope a, up to 10 vertices).** There are identity junction
   words that pass reading 3 and give the flavour reading's physical sign. So gap A is not a no-go inside
   the junction alphabet.
2. **The two readings are complementary on these words.**
   - V(2)³ has the larger weight on the T = 1 computation, so it is right under the spin reading.
   - V(1)V(2)³V(1)² has the larger weight on T = 0, so it is right under the flavour reading and wrong
     under the spin reading.
   - No word up to 10 vertices is right under both readings at once.
3. **Gap A as stated ("positive weight at order h⁰") is unreachable for identity words.**
   - Every identity word leads at h² or later. This is measured to 10 vertices.
   - It is also what Drinfeld–Kohno gives at order h⁰: a pure braid is 1 + O(h).
   - So an order-h⁰ exchange needs a non-identity word, and §9 of the bond-letter comparison found that no
     non-identity word passes reading 3 on the whole interval.
   - Within the current rules, then, the size gap is structural.
4. **Size.** The physical-sign words give 0.0023 MeV, which is 520 times short of κ* = 1.2084 MeV.
   V(2)³ under the spin reading is 0.019 MeV, 122 times short. κ* is a comparison value only.
5. **Selection.** Swapping the ruled letter V(2)³ for V(1)V(2)³V(1)² *because* it gives the right sign
   would be selection against the target. It is not proposed, and nothing is wired from it.

## 4. G5 in Lean, and the wiring

[`QOU/Nuclear/SpinReadingSWaveIsospin.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/SpinReadingSWaveIsospin.lean),
sorry-free. Checked with `lean -DautoImplicit=false -s 65536`, exit 0. `#print axioms` shows only
propext, Classical.choice and Quot.sound.

- `ptau_eq_neg_psigma`, `isospinSinglet_eq_spinTriplet`, `isospinTriplet_eq_spinSinglet`,
  `spinReading_eq_flavourReading`: in any ring, on an s-wave pair the spin reading (a on S = 1, b on
  S = 0) equals the flavour reading (a on T = 0, b on T = 1).
- `isospinZero_lower_iff`, `isospin_splitting`: the T = 0 channel is lower iff its weight is larger, and
  the splitting is E₀(a − b).
- `SpinReadingPShellPair` is a conjecture class with no instance. Its content field is the underived
  premise: in the 0p shell under the spin reading, the larger weight sits on S = 1.
  `groundIsospin_eq_abs_Tz` derives T = 0 = |T_z| for the T_z = 0 pair from it.

**Wiring.** One row is added to the unscored structural table of `ACCURACY.md`, in the template, then
regenerated. It is labelled Conditional on `SpinReadingPShellPair`, never Derived.
- The ¹⁴N isospin term it carries is 0.019 MeV.
- No scored value or status moves.
- Nothing here is a derived numerical change: both readings and both letters are choices, and the size
  gap is open.

## 5. Not done

- No proof of the k ≥ 2 bound for identity words in Lean: the Drinfeld–Kohno order-h⁰ statement is
  cited, not formalised.
- No search past 10 vertices.
- No ruling on the reading. Spin against flavour stays an owner decision (spin-reading audit §4).
