# Preregistration: γγ ladder to one and two nucleons, read in the flavour weight sectors (bean qou-4f8t)

**Date:** 2026-12-19. **Status:** preregistered. Nothing has been run. This file is committed before the probe exists, and the probe may not change anything below except by a dated amendment at the end.

## 1. The ask and what is already settled

Owner, 2026-10-11, verbatim: *"let's go through gamma-gamma production step by step to get to one and two nucleons. each collision/interaction shifts things up the tower."*

Already on main, and not repeated here:
- **Rigid climbing shifts.** These fail at order zero (`gamma-gamma-two-nucleon-tower-scope`). The climbing family is excluded by the writhe invariant (#9530).
- **Six-strand selection.** On six strands, 58 γγ words survive neutrality and reading 3 at every level m = 3..6 (#9536; witness `six-strand-neutral-selection.witness.json`, sha256 prefix `4d7df2f5d5df`). Their H₃ residue is the V³ core times 1 + O(h²) (#9556).
- **Flavour is invisible to γγ.** The u/d scalar is 1 on every γγ word, and no γγ word carries a net orientation (`2026-11-27-nucleon-down-quark-strand.md`).

**What changed since the bean's last open item.** The open item "which parity letter is u, which is d" was superseded by two rulings:
- 2026-12-03: flavour is the strand weight T₃, and u and d both carry positive crossings.
- 2026-12-18: the weight dictionary is K = q^(−2T₃), with the down quark on K = q.

Front G (`2026-12-04-flavour-c1-labelled-trace.md`) showed what this means on the Hecke side. A flavour sector is a q-permutation module M^μ, with character Σ_λ K_{λμ} χ_λ (Kostka numbers K_{λμ}). The pivotal factor K^{⊗n} supplies the flavour scalar.

So the open step is now well posed: **read the γγ ladder, one level at a time, in the flavour sectors of one nucleon (n = 3, 6) and two nucleons (n = 6, 12), with the ruled weights.** No letter is picked.

## 2. Literature first

**Read for this note.**
- **The braid-preon programme** (prior-art review `2026-11-22-knots-particles-prior-art-review.md`): Bilson-Thompson 2005, Bilson-Thompson–Markopoulou–Smolin 2007, Gresnigt 2017 and 2018, Chester–Arsiwalla–Kauffman 2025.
  - None of these builds a nucleon from photon pair creation, and none uses a Hecke quotient or a Markov trace.
  - Charge is read from ribbon twists, and the u/d assignment is a choice of twists. The flavour step here replaces that choice with the ruled weight K = q^(−2T₃).
  - The helon reading is a recorded fallback (ruling 2026-11-22) and is not used.
- **Jimbo 1986.** U_q(sl₂) and H_n(q) are mutual commutants on V^{⊗n}. Only two-row λ occur. This is consistent with convention D, where y_(1³) = 0.
- **Dipper–James 1986, 1987; Du–Fu survey.** The q-permutation module M^μ = Ind from H_μ of the trivial representation. Its character is Σ_λ K_{λμ} χ_λ. The weight space of V^{⊗n} with composition μ is M^μ as an H_n-module.
- **Jones 1987, Wenzl 1988.** The Markov trace and the conditional expectation E_{n→m} used for the level-by-level descent. On V^{⊗n}, the partial quantum trace over the closed strands equals E_{n→m} up to the normalisation [2]^(n−m).

**Not found.** I looked for a published result on photon-pair (γγ) braid words descended through a Hecke tower into flavour sectors, and found none:
- among the braid-preon papers above;
- in the library (`library/INDEX.md` hits on braid / Hecke / nucleon);
- in the corpus audits (grep "weight space" together with nucleon or deuteron).

This is a statement about what I searched, not proof that no such paper exists.

## 3. Objects (fixed now)

- **Strands and grammar.** Strand counts n ∈ {3, 6, 12}. Generators σ₀ … σ_{n−2}. The vertex is V_i = σ_iσ_{i+1}⁻¹. Convention D, z = q³/(q² + 1).
- **One-nucleon words (n = 6 → 3).** The 58 survivors in the frozen witness above, taken in its row order.
- **Two-nucleon words (n = 12 → 6 → 3).** For each ordered pair (A, B) of minimal survivors (the four cubes V₀³ … V₃³):
  - put A on strands 0..5 and B on strands 6..11;
  - optionally join them with the single interface cube V₅³ = (σ₅σ₆⁻¹)³ across the cut, as in `gamma-gamma-two-nucleon-tower-scope`;
  - so there are 4 × 4 × 2 = 32 words.
  - Longer survivors are excluded at n = 12, because of the cost of the computation.
- **Flavour sectors.** Strand weight u ↦ K = q⁻¹ (T₃ = +½), d ↦ K = q.
  - One nucleon on 3 strands: p = uud (μ = (2,1)) and n = udd (μ = (1,2)).
  - On 6 and 12 strands, the sectors are the compositions of the quark content:

    | n | sectors (μ) |
    |---|---|
    | 6 | (4,2), (3,3), (2,4) |
    | 12 | (8,4), (7,5), (6,6), (5,7), (4,8) |

  - Two nucleons read as: pp ↔ (4,2) on 6 strands and (8,4) on 12; pn ↔ (3,3) and (6,6); nn ↔ (2,4) and (4,8).
  - The 12-strand (7,5) and (5,7) sectors are reported but not named as a nucleon pair.
- **Measured quantity.** S_μ(W, m) = Tr_{M^μ_m}(K^{⊗m} · E_{n→m}(W)) for every level m from n down to 3.
  - Computed with an independent R-matrix on the weight space of V^{⊗m}. The weight space has dimension C(m, μ₁), at most 924.
  - Exact over ℚ(q) where feasible. Otherwise exact rationals at q ∈ {11/10, 23/20}, plus 80 dps at the proton q₀.

## 4. Hypotheses and how each is decided

Each hypothesis is a yes/no question with its decision rule fixed here.

- **H1 (reading 3 per sector).** For every word and every level m, S_μ(W, m) ≥ 0 at all three q points.
  - Decided per (word, μ, m). Report counts.
  - A sign failure at q = 1 is an order-zero fact. A failure only at q > 1 is a deformation effect. Report which, as the scope document does.
- **H2 (flavour enters only through K).** S_μ(W, m) = Σ_λ K_{λμ} · w_μ(q) · χ_λ(E_{n→m}(W)), with w_μ the pivotal K-factor of the sector.
  - Check that the probe's independent R-matrix computation agrees with this Kostka formula exactly.
  - A mismatch is a defect in one of the two computations. It is never a physics result.
- **H3 (p/n split).** For each word, report whether S_(2,1) − S_(1,2) is nonzero at m = 3, and at m = 6 the three differences among pp, pn and nn.
  - Front G predicts the m = 3 split is −h·(χ_(3) + χ_(2,1)) times the pivotal factor. That is restated here as a check.
  - No sign or size is expected for the two-nucleon differences.
- **H4 (interface).** For the 16 joined pairs, report whether the interface cube V₅³ changes S_μ at m = 6 by more than a factor 1 + O(h²) (the result already proved for disjoint blocks).
  - Decided by the exact h-order of S_μ(joined) / S_μ(disjoint) − 1. Report the order.

## 5. What this does not do

- It uses no measured value: no Q_β, no binding energy, no mass.
  - F_required = 1.75923699418 from the bean is not computed, not compared and not printed.
  - No word, sector or level is ranked by closeness to anything.
- It selects nothing.
  - H1 is reading 3 applied exactly as ruled. A word that fails is reported, not dropped from the other tables.
- Negatives are scope (a), "these words, these sectors, this length", unless a proved invariant (Kostka positivity, the writhe, order-zero permutation characters) supports scope (b). The invariant will be named.
- Lean only for exact identities the run produces, with no `sorry`.
  - The Kostka formula of H2 for n = 3 is the first candidate. A general-n statement is a separate bean.

## 6. Outputs (named now)

- **Probe:** `computations/probes/gg_flavour_sector_tower/flavour_sector_tower_probe.py`, using exact sympy and mpmath. No float64.
- **Witness:** `flavour-sector-tower.witness.json`. It records the q₀ anchor (proton), the input witness hash `4d7df2f5d5df`, and every S_μ(W, m).
- **Results note:** `docs/audits/2026-12-19-qou-4f8t-flavour-sector-tower-results.md`. It answers H1–H4 in the order above.

## Amendments

(none)
