# A check of the "6j share" reading of 1/(q[9][10]) (2027-01-02)

Research only. No page, number, label or definition is changed. No measured value enters any
statement or proof, and nothing is chosen by how well it matches. The CODATA value appears in §6
as a comparison, after every formula is fixed.

Input: an analysis that the owner pasted (relayed by the coordinator). It is treated as four
claims (a)–(d) to check, not as facts.

Lean: [`QOU/Audit/AlphaShareCheck.lean`](../../folio/quantum-observable-universe/lean/QOU/Audit/AlphaShareCheck.lean),
16 theorems, Mathlib only.
Script: [`scripts/alpha_share_check.py`](scripts/alpha_share_check.py), with exact sympy checks (48/48) and 60-digit mpmath values.

## 0. Where the numbered choices come from

The numbered choices #3, #4 and #5 are the list "Choices in this reading" of
[`2027-01-02-tetrahedral-flip-and-light.md`](2027-01-02-tetrahedral-flip-and-light.md) §10,
which is on main (last commit `c673eb5766`, 2027-01-02 20:36Z):

1. a loop of `a` and a loop of `b` strands beside each other, unlinked (the vacuum triangle);
2. one V joins them (then `b = a ± 1`);
3. 8 strands (then 9);
4. one letter of V counts alone, the one with weight `q⁻¹`;
5. the share is the strength of light.

That section already states the product `q⁻¹/([n][n+1])` as "the share of one letter of V". It
also says "by section 4 the flip-invariant network alone has strength zero", which is the
"flippable network has α = 0" of claim (d).

- Author: session `session_01EucfRm6QEdDzqJjxFoTDu5`. Its commits carry that `Claude-Session`
  trailer and are committed as `litlfred`. It is the same page-author session that
  `2027-01-02-chain-response.md` §1 names.
- It is dispatched by swarm manager #2. Its last commit is 17 minutes before this check, so it
  counts as active.
- The related lists are on main: the charge-field list (`2027-01-02-charge-field-and-chain-response.md`
  §14, eight choices, #4 = the direction q against 1/q) and the vacuum-strip and circuit lists
  (`2027-01-02-the-vacuum-strip.md` §6 and part two, `2027-01-02-what-the-circuit-says.md` §12).
- The formula 1/α = q[9]_q[10]_q (+ 2/(3π) + …) is main's
  `prop:em-coupling-projection`, `prop:alpha-em-categorical-trace-ratio` and
  `def:em-coupling-form-b-additive`.
- `git log --all -G'\[9\]\[10\]'` finds today's chain, strip, circuit and linked-loops commits,
  and the owner's `fsc` phase audits (`8c25e07a1c`, the +0.2128 residual).

## 1. Literature checked

- Corpus (`scripts/corpus-search.ts`): the queries "pivotal structure", "Clebsch-Gordan", "vacuum
  polarisation" and "bar involution" found `prop:pivotal-structures-torsor` (a pivotal structure
  is a choice on top of rigidity, and loop values depend on it, item 4),
  `prop:meson-qcg-fusion-identity`, `rem:vacuum-polarization-virtual-pairs` and
  `rem:pontryagin-sign-bar-involution`. None of them picks a letter of V. The library holds
  `reshetikhin-turaev`, `turaev1988` and `turaev2010`.
- Textbook facts, cited from memory and not re-derived:
  - The Clebsch–Gordan/theta-net identity Σ_x Δ_x = Δ_a Δ_b (Kauffman–Lins, *Temperley–Lieb
    Recoupling Theory*, 1994; Kirillov–Reshetikhin 1989). Main proves it as
    `MathlibExt.QuantumSixJ.VacuumTriangle.vacuum_triangle` and `shares`.
  - The two coproduct conventions of U_q(sl₂), which are exchanged by q ↦ q⁻¹ (Kassel,
    *Quantum Groups*, VI–VII; Jantzen, *Lectures on Quantum Groups*, ch. 3–4).
  - QED one-loop running, with coefficient 2/(3π) per unit-charge Dirac fermion multiplying a
    logarithm (Peskin–Schroeder §7.5). The sibling note below covers this in full.
  - Lindemann (1882): π is transcendental.
- Sibling work, not duplicated here: branch `claude/alpha-two-over-three-pi-2027-01-02` (head
  `09a54f88b9`, pushed) and its note `2027-01-02-alpha-two-over-three-pi.md`. They settle the
  2/(3π) clause of `def:em-coupling-form-b-additive`: six readings, no rule that picks one, and in
  QED 2/(3π) is always the coefficient of a logarithm.

## 2. Claim (a): the 6j share and the cancellation

**Arithmetic: true, and already on main.**

- `sum_even`: [2] + [4] + … + [2n] = [n][n+1], for every n, over any commutative ring and any loop
  value δ. It rests on `qint_add` ([a+b+1] = [a+1][b+1] − [a][b]) and `hopf_step`.
- Main already has the same identity twice: `VacuumStrip.hopf_sum` and `VacuumTriangle.sum_even`.
  It is re-proved here only so that the file imports Mathlib alone.
- `channel_shares_sum`: the shares of the n channels sum to one, in the cleared form N·Σp = N.
- `letter_share`: N·pV = [2] and [2]·pl = q⁻¹ give N·(pV·pl) = q⁻¹. **No unit is needed**,
  because [2] is never divided by. "The [2] cancels identically" is right in this cleared form.
  Written as fractions, it needs [2] to be a unit (it fails at q² = −1).
- The channels are the allowed colours x = 1, 3, …, 2n−1 of the vacuum triangle (n−1, n); x = 1 is
  one V, with loop value [2] (main: `one_strand`, `shares`).

This is the same number that `tetrahedral-flip-and-light` §10 states. It removes no choice: the
letter (#4), x = 1 (#2), n = 9 (#3) and "share = strength" (#5) are still read from the formula.
§10 itself says so: "It is not a derivation".

**"It acts on the force and the Bohr potential in the same way": moves the choice.**

The earlier problem is in `2027-01-02-nine-steps-between-letters-and-linked-loops.md` §8. The
premise [9][10]e₀² = ħc gives a potential of strength 1/([9][10]). The forward q-step (Jackson)
derivative of `CoulombVacuumRing.jackson_coulomb` then gives a force of strength q⁻¹/([9][10]),
so the two differ.

- `jackson_force_coeff`: for every potential coefficient a, the forward q-step force coefficient
  is q⁻¹·a.
- `force_potential_ratio`: this holds both for a = A (the earlier reading) and for a = q⁻¹A (the
  letter-share reading).

So putting q⁻¹ inside the coupling gives the potential q⁻¹/([9][10]) and the Jackson force
q⁻²/([9][10]). The mismatch is still there. The two agree only if the force is the ordinary
derivative of the potential, or if (q⁻¹ − 1)a = 0.

"Identically" therefore holds only after a new choice: the ordinary derivative instead of the
q-step one. That is the same forward/backward/none choice that §8 of that note recorded, in a new
place.

## 3. Claim (b): 1/q against q, and the vacuum doublet

**The quark test: true as a consistency argument.**

- If the probe's own letter carried q^{∓1}, then u and d would see q/([9][10]) and 1/(q[9][10]).
- The dual letters have inverse weights, so e⁺ and e⁻ would also see different strengths. The
  same observation is in `charge-field-and-chain-response` §13: "the two charges do not see the
  same strength at the same q".
- So a probe-letter reading conflicts with one α, scaled by Q², for every charged probe.
- "ν is the T₃ = +½ letter and is neutral" is the standard assignment.

**"So V must be the observer/vacuum doublet, which fixes the direction": moves the choice.**

- The axioms give V two letters of weight q⁻¹ and q: the pivotal map −diag(q⁻¹, q), and W2 moves
  the sign to the cap (`2027-01-01-three-selected-choices-cut.md` §4, `pivotal`, `w2_pivotal`).
  They give both letters, not one.
- The bar involution q ↦ q⁻¹ fixes every [n] (`bar_qint`). It sends a share of the q⁻¹ letter to
  a share of the q letter (`bar_letter_share`) and relabels the letters
  (`bar_relabels`: σ(w i) = w(swap i)).
- `no_invariant_rule_picks`: no bar-invariant property separates q from q⁻¹.
- `laurent_bar`, `laurent_q_ne_qi`, `laurent_letters_differ`: in ℤ[q, q⁻¹], bar is an
  automorphism and the two readings are different elements. The choice is real. At the pin the
  two readings give 136.82 and 111.05 (§6).

Taking the vacuum doublet on ℙ(V) makes the choice the same for every probe, which is the gain.
But the vacuum still has to choose one of the two weight lines (the two torus-fixed points of
ℙ(V)), and bar carries each choice to the other. Which physical letter gets q⁻¹ is also a
convention:

- with Δ(E) = E⊗K + 1⊗E (S² = Ad K), the pivotal element K gives the T₃ = +½ letter weight q;
- with the opposite coproduct, the pivotal element is K⁻¹ and the T₃ = +½ letter gets q⁻¹.

These two conventions are exchanged by q ↦ q⁻¹ (Kassel, VI–VII), and main fixes neither for the
letter basis of V.

Only a rule that is not bar-invariant breaks the tie. Every such rule on main is a choice of its
own: the forward q-step, the landing row Δ₁₀ against the leaving row Δ₉, the forward weight a, or
the orientation of the pin q₀ > 1 through ħ_q = 1 − q⁻¹. This agrees with main's earlier finding
that muon assumption 4 ("a letter weighs 1/q") is not derived.

## 4. Claim (c): nine from the blow-up

**The attribution to Cover A is false.**

- [`bring-and-exceptional-divisor.md`](../../folio/meqou-geometry-and-mass/brings-surface/bring-and-exceptional-divisor.md)
  does not mention T(3,5), crossings, 9 or a rate q⁹.
- Cover A is the degree-3 Segre ruling π₃ : ℬ → ℙ(V), with Euler number −3.
- The only 10 on the page is Cover B's C(5,2) = 10 pair projections. It is a count of
  projections, not of crossings.

**The conclusion is true: main has no nine-state strand.**

- On main, 9 and 10 come from the two genus-4 torus knots T(2,9) and T(3,5)
  (`prop:force-carrier-bring-uniqueness`, `prop:alpha-em-categorical-trace-ratio`).
- Their top-channel decorations are q⁹ − q⁻⁹ = h[9] and q¹⁰ − q⁻¹⁰ = h[10]: writhes, that is
  crossing counts of 2- and 3-strand braids, not strands with 9 or 10 states.
- A search for Sym⁸/S⁸, "nine states", JW₈, "colour 8" and "spin 4" on the pages found nothing
  on point.
- Every note of today says "nine by hand" (`the-vacuum-strip` §4 and part two; `tetrahedral-flip`
  §10: "nothing stops at 8"; `linked-loops`: two bound strands give [5] + [4], not [9]).

So no page gives Sym⁸V or [9]_q as a state count. Choice #3 stands as a choice.

## 5. Claim (d): why the share would be α, and the residual

- **"The flippable network has α = 0": true, and cited on main** (`tetrahedral-flip-and-light`
  §2 item 3: the 6j network is three-dimensional SU(2) gauge theory without its coupling term).
- **Numbers: confirmed** (§6). q₀[9][10] = 136.8232088536, and 137.035999177 − q₀[9][10] =
  0.2127903.
- **"Closing it needs +2/(3π)": partly false, and fit-shaped.**
  - 2/(3π) = 0.2122066 closes 0.2122 of the 0.2128. The remaining 5.84 × 10⁻⁴ needs main's Form C
    loop terms.
  - The sibling note shows that both 2/(3π) and its reading were chosen by the miss. By
    `calibration-and-fitting` ("selection against the target"), "needs" is not a reason. The
    derived readout is the tree term alone.
  - In QED, 2/(3π) is the coefficient of a logarithm, not a constant (sibling note §1).
- **Can a share in K_q equal α?**
  - As a function of q: only the tree term. q[9][10] ∈ ℤ[q, q⁻¹]. The constant 2/(3π) is not in
    ℚ(q), because a constant of ℚ(q) is rational and π is irrational (Mathlib `irrational_pi`;
    Lindemann gives more).
  - So Form B's α⁻¹ is not an element of K_q at generic q, and no K_q share equals the Form B α.
  - At the point q₀ the question is empty as a numerical test: ℚ(q₀) is dense in ℝ, so some
    element of K_q at q₀ comes close to any measured number. The content is structural.
- **Is α⁻¹ transcendental?**
  - If q₀ is algebraic, then q₀[9][10] is algebraic, and q₀[9][10] + 2/(3π) is transcendental.
  - q₀ is pinned by m_μ/m_e = Vol(4₁)/ħ_q², and the transcendence of Vol(4₁) = 2Cl₂(π/3) is open.
    So for the actual q₀ this is undetermined, and it is not proved here.

## 6. Numbers (60 digits, registered proton pin q₀ = 1.10997858275138080759…)

| quantity | value |
|---|---|
| [9][10] at q₀ | 123.26653052568763805 |
| q₀[9][10] (q⁻¹ letter) | 136.82320885358258431 |
| [9][10]/q₀ (q letter, bar image) | 111.05307115038053208 |
| α for the q⁻¹ letter | 0.0073087015600556569 |
| 2/(3π) | 0.21220659078919378103 |
| q₀[9][10] + 2/(3π) | 137.03541544437177809 |
| *comparison only:* CODATA 2022 − q₀[9][10] | 0.212790323417 (−1.5528 × 10⁻³ relative) |
| *comparison only:* CODATA 2022 − (q₀[9][10] + 2/(3π)) | 5.8373 × 10⁻⁴ |

## 7. Verdicts

| claim | verdict | Lean |
|---|---|---|
| (a) Σ_{k=1}^n [2k] = [n][n+1]; shares sum to 1 | true (already on main) | `sum_even`, `hopf_step`, `qint_add`, `channel_shares_sum`; main `VacuumStrip.hopf_sum`, `VacuumTriangle.sum_even`, `shares` |
| (a) P(V)·P(v₋\|V) = 1/(q[n][n+1]), [2] cancels | true; ring-first it needs no unit | `letter_share`, `letter_shares_sum` |
| (a) q⁻¹ in the coupling acts on force and potential alike | moves the choice (to ordinary vs q-step derivative) | `jackson_force_coeff`, `force_potential_ratio` |
| (b) quark universality excludes the probe doublet | true (consistency argument; e⁺/e⁻ too) | by hand |
| (b) the vacuum doublet fixes which letter | moves the choice (one choice for all probes, still q or q⁻¹) | `bar_qint`, `bar_letter_share`, `no_invariant_rule_picks`, `bar_relabels`, `laurent_bar`, `laurent_q_ne_qi`, `laurent_letters_differ` |
| (c) Cover A explains 10 crossings of T(3,5) and the 9 | false (no 9, no T(3,5) on the page; its 10 is Cover B's C(5,2)) | by reading |
| (c) nothing gives a nine-state strand | true | by search |
| (d) flippable network has α = 0 | true (cited on main) | — |
| (d) 136.823 and +0.2128 | true | script |
| (d) closing needs +2/(3π) ∉ K_q | ∉ K_q true; "needs" is selection against the target, and 2/(3π) leaves 5.8 × 10⁻⁴ | by hand; sibling branch |

## 7a. Corrections for `tetrahedral-flip-and-light` §10

These three points are for the owner of
[`2027-01-02-tetrahedral-flip-and-light.md`](2027-01-02-tetrahedral-flip-and-light.md) §10. This
audit does not edit that note: check it on main before either side changes these lines.

1. **Cover A.** The page `bring-and-exceptional-divisor.md` has no T(3,5), no crossings, no 9 and
   no q⁹. Its only 10 is Cover B's C(5,2) pair projections. On main, [9] and [10] come from the
   writhes of T(2,9) and T(3,5).
2. **Choice 4 (q⁻¹ against q).** No bar-invariant rule can pick the letter:
   `AlphaShareCheck.no_invariant_rule_picks`. Taking the vacuum doublet fixes one letter for
   every probe, but leaves the choice itself open.
3. **Force and potential.** With the Jackson (forward q-step) derivative, the force coefficient is
   q⁻¹ times the potential coefficient (`AlphaShareCheck.force_potential_ratio`). So
   "q⁻¹ acts on force and potential alike" holds only if the ordinary derivative replaces the
   q-step one, which is a further choice.

## 8. Files and build

- `folio/quantum-observable-universe/lean/QOU/Audit/AlphaShareCheck.lean`: 16 theorems over a
  commutative ring (plus the model ℤ[T, T⁻¹]).
  - No `sorry`, no new axiom, and no `Matrix`, `LinearMap`, fraction or `classical`.
  - `#print axioms`: `letter_share` uses none; `force_potential_ratio` uses `propext` and
    `Quot.sound`; the others use `propext`, `Quot.sound` and `Classical.choice`. The
    `Classical.choice` comes in through Mathlib's `Finset` and `simp` lemmas, not through this file.
  - Compiled with `lean` v4.35.0 directly (`-DautoImplicit=false -s 65536`): exit 0, no warnings.
    The Mathlib oleans, `.ir` and `.ir.sig` come from `cat/folio-assistant-sci/lake-cache/mathlib-v4-35-0`,
    extracted for the import closure only (1162 Mathlib and 279 package modules).
- `docs/audits/scripts/alpha_share_check.py`: exact 48/48 for n ≤ 12, and the 60-digit table.
