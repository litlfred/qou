# m_K/m_π: the sl₂ fusion and GMOR routes (2026-12-05)

Bean `qou-mk34`. Owner go-ahead 2026-12-05 ("Go") to run the two routes left on
the alternatives card after the no-meson-total lemma (PR #9502).

**Verdict: both routes leave the row Selected.** Both are scope-(a) results: the
named construction, alone, does not derive the pair `(3,4)`. Neither excludes an
ingredient.

## 1. sl₂ fusion `V₃ ⊗ V₄`

The meson label half-sums are 3 (pion, `(3,3)`) and 4 (kaon, `(3,5)`), and
`dim_q(V₃ ⊗ V₄) = [3]_q[4]_q`. Two facts stop this being a derivation.

- **The identity selects nothing.** `QOU.BraidsAndKnots.MesonFusionIndexSelection`
  already proves the q-Clebsch–Gordan fusion for every pair `(m, m+d)`.
- **The fusion rule is not forced (new).**
  `QOU.EightfoldWay.MesonFusionReadingNotSelected` gives two sl₂ fusion rules:
  - "fuse with the pion", `[3]_q[h]_q`;
  - "fuse with the predecessor", `[h]_q[h−1]_q`.

  Both read the kaon as `[3]_q[4]_q`, so the kaon data point cannot tell them apart.
  At the next half-sum, `h = 5` (labels `(3,7)` or `(5,5)`), they differ by
  `[5]_q([3]_q − [4]_q)`. That difference is a nonzero polynomial in `t = q + q⁻¹`;
  at `q = 1` the two rules give 15 and 20. Everything is over a generic `CommRing`,
  with no division and no `q₀`.

A further oddity: in the fusion reading the pion appears in the kaon's numerator.
A ratio `f(K)/f(π)` equals a product `g(π)g(K)` only if the kaon's own mass
depends on the pion label. Nothing in the corpus defines such a dependence.

## 2. GMOR quark-mass route

GMOR at leading order gives `m_K²/m_π² = (1 + m_s/m̂)/2`. In the isospin limit,
`m_K²/m_π² = [3]_q[4]_q` holds exactly when `m_s/m_d = 2[3]_q[4]_q − 1`
(`MesonThreeByFourCharacterization.gmor_isospin_quark_ratio_iff`, already on
`main`). Three points:

- The route is an **equivalence, not a derivation**. It can close only if
  `m_s/m_d` is derived independently of `[3]_q[4]_q`. The corpus records the
  quark scales `μ_u, μ_d` as open inputs, and the fitted quark masses were
  removed (#9875, #9884).
- The bare generation-knot attempt, `T(2,5)/T(2,3)` for `m_s/m_d`, has already run
  (`computations/derive_ms_md_torus_knot.py`). It does not reproduce
  `2[3]_q[4]_q − 1`. That is a scope-(a) negative, so it is not re-run here.
- GMOR also brings in chiral perturbation theory: the condensate scale and the
  leading-order truncation. Neither is derived in the corpus. Using it to fix
  `m_s/m_d` would import an empirical relation.

No new Lean is needed for this route. The iff already states the equivalence,
and a further lemma would be arithmetic on top of it.

## What would close the row

Two ways the row could close:

- a definition of the K and π Hecke objects from which a mass functional yields
  `[3]_q[4]_q` without choosing a channel or a fusion rule;
- an independent derivation of `μ_s/μ_d`.

Both stay open in `qou-mk34`.

## 3. K and π defined from strands (owner tap 2026-12-05, card `cmsg_01CLiYvjTLE97k3bqmy2GDQMNooGEPNTqJbeW95eS7xQAK`)

Probe: `computations/probes/meson_clasp_jones_trace_ratio_probe.py`, which works in
exact sympy with no floats. K and π are the corpus clasp words
`β(n₁,n₂) = σ₁^{n₁}σ₂^{−n₂}σ₁σ₂^{−1}` in `H₃(q)`, with labels (3,5) for K and (3,3)
for π. The mass functional is the convention-D Markov (Jones) trace
`T = [4]χ_(3) + [2]χ_(2,1)`; convention D kills the `(1³)` block.

- **The trace ratio is not `[3][4]`.** `T_K/T_π` is an exact rational function
  that tends to 1 at q = 1. It differs from `[3][4]`, and so do its square, its
  inverse and its inverse square. Each word has `T(1) = 2`, the same for both.
  This agrees with `claspHecke21_pion_eq_kaon_at_one`: at q = 1 the labels enter
  only mod 2.
- **The energy sees the labels additively, but not as 3 and 4.**
  `U = −q d/dq log T` at q = 1 gives π: 0, K: 4, (3,7): 8 and (5,5): 0. That is
  −2 × writhe, so it reads the label difference `n₂ − n₁`. The pion energy is 0,
  so no ratio of energies is defined, and nothing gives 3 and 4.

Verdict: scope-(a). On the clasp words, neither the canonical trace nor its energy
gives `[3][4]`, so the row stays Selected. A different K/π word, or a mass
functional that is not a trace, is not excluded.

## 4. K and π on the γγ word (standing pick, card `cmsg_01CLiYvjTLE97k3bqmy2GDQMArdSHz4rEK1GSTqLQr6kRr`)

`QOU.EightfoldWay.MesonGammaGammaRatioEquivalence`, sorry-free (lean-verify exit 0).

The γγ-selected meson is the Hopf word `σ₀^{±2}`, and K and π are the **same word**
(`Composites.kaon_pion_same_word`). Any functional of the word alone therefore gives
the ratio 1, so the ratio has to come from the strand weights.

Using the convention-D pair mass, `S_{us} = r·S_{ud}` holds iff
`μ_s = r·μ_d + (r−1)·μ_u·z_D/(z_D − h)` (`pair_ratio_iff`). At q = 1 this becomes
`μ_s = r·μ_d + (r−1)·μ_u`. In the isospin limit it becomes `μ_s/μ_d = 2r − 1`,
which is the same shape as the GMOR equivalence.

Verdict: on the γγ word the strands route collapses into the quark-scale route.
`[3][4]` follows only from an independent `μ_s`, and the quark scales are open
inputs. This is scope (a), so the row stays Selected.

## 5. The corpus generation-word reading of μ_s/μ_d (2026-12-11)

Section 4 reduced every γγ and GMOR route to the single condition μ_s/μ_d = 2[3][4] − 1. The corpus reading of a quark (`QuarkWordMassDeterminant.lean`) splits the quark mass into a word part m_k, inherited from the lepton link T(2,2k), and a weight part on the Cartan line K = q^{2T₃}. Since s and d sit on the same weight line, the reading gives μ_s/μ_d = m_2/m_1, up to a jet weight ℏ_q^j with ℏ_q = (q − 1)/q.

`StrangeDownRatioFromGenerationWords.lean` closes this reading. The two-strand ring mass of σ₁ⁿ is [3]q⁻ⁿ + (−1)ⁿq^{−3n}, which at q = 1 equals 3 + (−1)ⁿ, that is 2 or 4. Any ratio of two such masses is therefore 1/2, 1 or 2 at q = 1, whereas 2[3][4] − 1 is 23 there. Clearing denominators, `no_ring_ratio_eq_target` shows that no ratio of ring masses times a power of q equals the target, and `no_ring_ratio_jet_up` and `no_ring_ratio_jet_down` show that a net jet weight (q − 1)^{j+1} on either side cannot repair it, since it vanishes at q = 1 while both sides of the comparison do not. The proofs evaluate at q = 1 only; no measured value enters.

Scope (a): within the corpus quark reading, the strange-to-down ratio that would derive m_K²/m_π² = [3][4] is not produced. The row stays **Selected**. What remains open is a quark word part that does not descend from T(2,2k), or a mass functional other than the trace (a change to def:mass-identity, which needs the owner's own decision).

## 6. Any single braid word (2026-12-11)

Carl chose to look for a quark word part that does not descend from T(2,2k). `StrangeDownRatioAnyWord.lean` settles the single-word case for every word at once. By `CategoricalMassAtOne.mass_at_one`, the trace mass of `def:mass-identity` evaluates at q = 1 to 2^c, where c counts the closure components, whatever the word and the number of strands. Two word masses therefore stand in ratio 2^(c − c′) at q = 1, and the target 2[3][4] − 1 is 23 there. Since 23 is prime and divides no 2^a·3^b, the conclusion survives a colour factor 3 per component as well (`colour_counts_ne_target`). Weights q^k equal 1 at q = 1 and jet weights (q − 1)^(j+1) vanish, so neither changes this (`jet_up_ne_target`, `jet_down_ne_target`).

Scope (a): no single word under the trace mass gives μ_s/μ_d = 2[3][4] − 1, so m_K²/m_π² = [3][4] is not derived on this route and the row stays **Selected**. Two openings remain. A quark may be a linear combination of words, as the photon 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹ is; integer combinations of 2^c values can reach 23 at q = 1, so this route is not closed by the argument above. The other is a mass functional other than the trace, which changes `def:mass-identity` and needs the owner's decision.

## 7. Quark as a sum of words (2026-12-11)

Carl chose the sum-of-words route. To keep it from becoming a fit, the rule was preregistered and pushed before evaluation (`computations/eightfold_way/PREREGISTRATION_strange_down_sum_of_words.md`, commit b9ec27fe5a9). Rule R1 assigns a word g₁⋯g_L the subword sum ∏(1 + gᵢ) with unit coefficients, which is the photon's pattern with every field set to 1. The mass is the trace mass extended linearly, and the words are the corpus generation words σ₁² for d and σ₁⁴ for s.

`StrangeDownRatioSumOfWords.lean` evaluates this at q = 1. Even powers of σ₁ have mass 4 there and odd powers have mass 2. Multiplying by 1 + σ₁ mixes the even and odd parts evenly, so (1 + σ₁)^L has mass 3·2^L for L ≥ 1 (`subwordMassAtOne_eq`). That gives m_d = 12 and m_s = 48, a ratio of 4 against the target 23 (`strange_down_subword_ratio`). More generally the prime 23 divides no 3·2^L and does not divide 4, so no two such sums stand in ratio 23 (`subwordMass_ratio_ne_target`).

Scope (a): the preregistered rule does not derive μ_s/μ_d = 2[3][4] − 1, and the row stays **Selected**. A sum with free coefficients can reach any value, so it would be a fit and is excluded. A sum over other words would need its own structural reason, fixed in advance.

## 8. The sl₃ channel reading on main, tested against quark–antiquark content (2026-12-11)

Main now carries `QOU.StandardModel.WeinbergAngleRgAndStrangeMesonChannel`. Among the isotypes V_n ⊗ W_(a,b) of U_q(sl₂) × U_q(sl₃) with 2 ≤ n and 2 ≤ a + b, its theorem `minimal_nonsinglet_rankTwo_splitBundle_channel_unique` finds a unique one of least weighted degree, V₂ ⊗ W_(0,2), whose quantum dimension is [3]_q[4]_q. The premise class `StrangePseudoscalarFusionChannelClass`, which has no instance, then identifies m_K²/m_π² with that dimension. Main also has `StrangeFusionPairSelectionAndDashenShift`, which characterizes (3,4) as the only sl₂ pair whose Clebsch–Gordan range runs from [2] to [6]. Both results are characterizations under named premises, so neither is a derivation.

`MesonQQbarChannelNotThreeFour.lean` tests the sl₃ reading against the content of a meson. W_(0,2) = Sym²_q W₃* is a channel of two antiquarks. A quark–antiquark state lies in W₃ ⊗ W₃* = W_(1,1) ⊕ W_(0,0), whose quantum dimensions are [2]_q[4]_q and 1. No spin factor fixes this. The identity [n]_q = [3]_q[4]_q fails for every n: at q = 1 it forces n = 12, and at t = 3 it then reads 46368 = 168. The identity [n]_q[2]_q[4]_q = [3]_q[4]_q fails because at q = 1 it reads 8n = 12. So the [3][4] channel is not a quark–antiquark channel. The sl₃ route needs either content that a meson does not carry or a further premise.

## 9. Status recorded as a formal selection (owner tap 2026-12-11 14:37Z)

m_K²/m_π² = [3]_q[4]_q is a **selection**. Sections 1–8 show that every route available without changing a core definition reduces to an independent input or fails. Those routes are fusion, Jones trace, the γγ word, GMOR, the generation words, any single word, the preregistered subword sum and the sl₃ channel reading. All of them reduce to μ_s/μ_d = 2[3][4] − 1, which is 23 at q = 1. The one route not yet tried, a mass functional other than the trace, would change `def:mass-identity`. Bean qou-mk34 stays open.

## 10. The [2] to [6] range, derived from the strand words (2026-12-11)

Carl chose to derive the range. `StrangeFusionPairSelectionAndDashenShift` on main rests (3,4) on three named premises. S1 says the bottom Clebsch–Gordan channel is the fundamental [2]. S2 says the top channel is the pion crossing count [6]. S3 says the pair is the half-sums of the clasp words π = (3,3) and K = (3,5).

`KaonChannelRangeFromStrands.lean` proves that S1 and S2 are a single condition. Take clasp words with a common first exponent n₁ and half-sums h_π ≤ h_K. Then the following are equivalent (`range_conditions_equiv`):

- the bottom channel is [2];
- the top channel is the pion's crossing count n₁ + n_π;
- n_K = n_π + 2.

The corpus words satisfy this, so S3 implies S1 and S2. The range [2] to [6] is therefore derived from the strand definitions (`kaon_pion_range`).

The step from fusion to mass is not derived. Read m_X²/m_π² as the fused dimension [h_π][h_X]. Applied to the pion itself, this gives [3]² rather than 1, which is 9 at q = 1. The predecessor reading has the same defect and gives [2][3], which is 6 at q = 1. Normalising the first reading by its pion value gives [4]/[3], and that is not [3][4]: cleared at q = 1 it reads 4 = 36. So the value [3][4] needs a fusion-to-mass rule that is not normalised at the pion, and that rule is now the whole of the selection. The row stays **Selected**.

## 11. Search for a pion offset (2026-12-11)

§10 showed that reading m_X²/m_π² as the fused product [h_π][h_X] gives [3]² for the pion itself. Any rule m_X²/m_π² = F(h_π, h_X) has to satisfy F(h, h) = 1. Five canonical U_q(sl₂) fusion rules satisfy that condition by construction, because each is a Clebsch–Gordan quantity divided by its own value at b = a. They were preregistered before evaluation (`computations/eightfold_way/PREREGISTRATION_pion_offset_fusion_rules.md`, commit a68c8ce2ede):

1. the total dimension, normalised, [b]/[a];
2. the lowest channel, [b − a + 1];
3. the highest channel, normalised, [a + b − 1]/[2a − 1];
4. lowest times highest, normalised;
5. the channel count, normalised.

`PionOffsetFusionRules.lean` evaluates each rule at (3,4). At q = 1 the five rules give 4/3, 2, 6/5, 12/5 and 1, and none of these is 12. So no derived pion offset makes the fusion reading return [3][4]. Choosing a weight per channel to reach [3][4] would be a fit, and that is excluded. Scope (a): the row stays **Selected**. The value [3][4] comes only from the unnormalised product [h_π][h_K], and that product fails at the pion.

## 12. Cabling, relabelling average, cups and caps (2026-12-11)

Carl asked at 15:34Z about strand cabling, averaging and cups and caps. The readings were preregistered before evaluation in `computations/eightfold_way/PREREGISTRATION_meson_cable_and_average.md` (commit 1a153cf3fec), and `MesonCableAverageReadings.lean` evaluates them.

**Cable chain.** `ColourCableChart` (PR 13461) shows that gluing along an n-strand cable multiplies the chart by [n+1] per interface. Read a meson as a quark piece and an antiquark piece glued along a cable of width set by its half-sum: interface [3] for the pion and [4] for the kaon. The kaon chart is then [3][4] times the pion chart if and only if the strange piece is [3]² times the down piece (`cable_ratio_iff`). The cable supplies only [4]/[3], and the remaining [3]² is again an independent strange input. This is the same shape as the γγ and GMOR equivalences.

**Relabelling average.** This is the corpus technique of bean qou-3q7t, used in PR 13472. On three strands the trace mass at q = 1 is 2^c with 1 ≤ c ≤ 3, so it lies in [2, 8] (`three_strand_mass_at_one_bounds`). Any average with non-negative weights summing to 1 stays in [2, 8] (`average_mem_two_eight`). Two such averages are never in ratio 12, the value of [3][4] at q = 1 (`average_ratio_ne_twelve`).

**Cups and caps.** On the two-row representation σ = q − e, so both readings are already cup–cap evaluations.

Scope (a): the row stays **Selected**.

## 13. Non-trace mass candidates, explored and none adopted (2026-12-11)

Carl tapped "Explore it, adopt nothing", so `def:mass-identity` is unchanged. Five parameter-free functionals of the clasp words π = β(3,3) and K = β(3,5) were preregistered in `computations/eightfold_way/PREREGISTRATION_nontrace_meson_masses.md`. That file discloses which values were seen while scouting. The fixed target is [3][4], which is 12 at q = 1.

1. **Monodromy trace.** The SL₂(ℤ) image has trace 2n₁n₂ + n₁ + n₂ + 3, which is 27 for π and 41 for K. The ratio is 41/27, and the squared ratio is about 2.31 (`trace_ratio_ne`).
2. **Dilatation.** A dilatation λ ≥ 1 lies in (τ − 1, τ], so λ_K < 12λ_π and λ_K² < 12λ_π² (`dilatation_ratio_ne`). This holds over any strict ordered ring.
3. **Link determinant.** det(I − M) = 2 − tr M, which gives 25 and 39, a ratio of 39/25 (`determinant_ratio_ne`).
4. **Alexander polynomial.** Both closures have Δ(1) = 1, so under any substitution t = q^m the ratio is 1 at q = 1 (probe `computations/probes/meson_nontrace_mass_candidates_probe.py`).
5. **Burau determinant.** It is the monomial (−t)^{writhe}, whose ratio t⁻² is 1 at t = 1 (same probe).

None of the five gives [3][4], so nothing is put forward for adoption. The Lean is in `NonTraceMesonMassCandidates.lean`. Scope (a): the row stays **Selected**.
