# Red team of the γγ derivation chain, step by step (2026-12-04)

Requested by the owner on 2026-12-04: *"start from categorical action → NS-Stokes, tetrahedra → Frobenius
pairing, Wedderburn etc. Check EACH step critically. Red team. What's not derived? Where guessed
constant / truncated terms. Document. Swarm to close gaps."*

The chain was split into six segments, and an independent read-only auditor red-teamed each one. The
full reports are in [`2026-12-04-gg-red-team/`](2026-12-04-gg-red-team/), A to F. This document merges
them. Photon throughout: γ(φ) = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹, with V = σ₀σ₁⁻¹.

**Limits of the method.** No Lean file was compiled in the audit. "Sorry-free" means that a grep
found no `sorry` or `axiom` token outside comments in the named file and the cone the auditor opened.
Each DERIVED row below is therefore checked by text, not by the kernel. Wave 2 (§5) restores the
olean cache and reruns the load-bearing ones with lean-direct and `#print axioms`.

**One correction carried in.** Report F row 15 quotes "Q_β = 0 under the max-symmetry rule" from
commit `1856f21b5`. That claim was mine and it was wrong; commit `26527974a` corrects it. The
max-symmetry rule picks V³, which is already the scored element, so the scored Q_β stays
0.3254 MeV (−58.40 %), conditional on C1 to C3.

## 1. Classes used

| Class | Meaning |
|---|---|
| DERIVED | Proved from definitions or cited theorems (grep-checked; kernel unverified) |
| CONDITIONAL | Proved from a named Lean class that has no instance |
| ASSERTED | Stated as an axiom of a definition, or in prose, with no proof |
| RULED | An owner ruling, recorded, not derived |
| GUESSED | A constant chosen or sized against data |
| TRUNCATED | A series or search cut (justified when a theorem bounds the cut) |
| CENSUS | An object chosen from a list because it fits |

## 2. The chain, one row per step

| Step | What it claims | Status | Weakest link | Report |
|---|---|---|---|---|
| 1. Categorical action | Braided C acts on V^⊗n; braiding has two eigenvalues with product −1; dim V = 2 | Braid relations DERIVED. Spectrum ASSERTED through a **vacuous axiom**. dim V = 2 is a definitional choice (Λ²V ≅ 1) | `spectral_decomposition_of_braiding` (`braiding-eigenvalue-extraction.lean:104`): bare `Prop` hypotheses, conclusion never mentions the braiding | A 1a–1f |
| 2. "NS-Stokes" → Hecke quadratic | Substrate connection's monodromy gives the Hecke tower | The Yekutieli attribution is ASSERTED (no construction). KZ → Hecke is DERIVED (n = 2 surely; all n by grep, `kz_conj_jimbo`). Aether connection = KZ is CONDITIONAL, no instance | `HeckeMonodromy` class is the Hecke presentation itself, with no geometric field; its instance's q = 1 shadow is the trivial character | A 2a–2h |
| 3. Alexander + Markov | Closure of braids; a unique Markov trace on H_n(q) | Uniqueness DERIVED (with cross-level hypothesis). Existence DERIVED only for n ≤ 4. Both former axioms were **false** and are removed | Nuclear traces use n = 3A ≥ 6, where existence is not in Lean (the Ocneanu-weight route of step 5 may close it: see C 5d) | B 3.1–3.9 |
| 3b. z_D | Convention D | Mass channel: CONDITIONAL on N = 2. Decay channel: RULED | `QSubstrate.markovParameter` is still convention C | B 3.6–3.8 |
| Tetrahedra / Vol(4₁) | m_μ/m_e = Vol(4₁)/ℏ_q² | Vol(4₁) DERIVED (cited). The mass relation is ASSERTED (the CAL-2 definition) | It also sits inside the default proton pin, together with a fitted integer 12 and a factor 2 | B T.1–T.11, E 2–4 |
| 4. Bring | Genus 4; 6 basis ↔ 6 torus knots ↔ 6 particles | Genus 4 is a definition. "6 ↔ 6 ↔ 6" is numerology | `cohomological_embedding` sets `spanning_rank := 5` by `rfl`; the corpus itself proves rank ≤ 4 | B 4.1–4.7 |
| 5. Wedderburn | H_n(q) ≅ ⊕ M_{d_λ}; Hoefsmit reps; tr_M = Σ y_λ χ^λ | DERIVED, general n (`heckeWedderburn`, `ocneanuMarkovTraceEveryZ`) | The L-3 theorems sit on `WedderburnDecomp`, a class inhabited by a 1-dimensional algebra | C 5a–5f |
| 6. Frobenius pairing | tr_M(ab) is a non-degenerate form; Ψ = S² = id; mass = \|tr_M\| | Pairing is **degenerate** under D (proved). S² = id is an axiom. Mass = \|tr_M\| is an unformalised identification | `∫_A = ε` on H_n/rad is assumed, never built. "Modulus = bar-even part" is false and was excised by the owner 2026-11-15 | C 6a–6e |
| 7. GB filtration, E₁ collapse | Spectral sequence collapses at E₂ | ASSERTED and **contradicted**: the probe finds d₄ ≠ 0, stabilising at E₅ | `GbSpectralSequenceCollapseAtE2 := (2 = 2)`, discharged by `rfl` | F 1–3 |
| 8. Jet / q-Plancherel / q → 1 | Convergence bounds | CONDITIONAL on classes over free reals; only instances are reflexivity or δ ≡ 0 | `ConvergenceBound` constant C_q sized against a numerical error | F 4–9 |
| γγ words | Photon pair → V³ for both nucleons | Photon RULED. Neutrality RULED. Neutral = V^k DERIVED for all lengths, but nearly forced by the photon's writhe. Weights solved **from** the target V³ | The selection is three rulings and a definition around one Lean lemma | D 1–8 |
| 10. Confinement SDP | Selects canonical T_w | Reading 3 RULED; cost = crossings RULED; selection proved on the real window 1 < q ≤ 23/20 only. The LP's optimum is 0, so it selects nothing | Reading 3 is magnitude-blind; no second criterion exists | D 6–6b, F 16–17 |
| Flavour (p vs n) | Q_β = \|ε_n − ε_p\|·E₀ | CONDITIONAL on C1 (no instance). The plain trace is **proved** identical on p and n | The only separator is the K^⊗3 weighting in C1 | D 9–10 |
| 9. Archimedean evaluation | Q_β, m_n, Δ_pn in MeV | E₀ ASSUMED (called derived in three places). Tower factor RULED. c_k ladder TRUNCATED at N = 0 | Two different per-nat units for log energies on one scorecard | E 1–22, F 10–11 |

## 3. Ranked gaps across the chain

1. **E₀ is not derived, and three places say it is.** `rem:energy-scale-planck`,
   `qbeta_e0_is_derived_probe.py` and the dashboard role label all call E₀ = m_e/(q(q−1)) derived; the
   owner ruled on 2026-11-22 that it is a candidate scale. The tower factor 1/(1 − ℏ_q²) is ruled
   (`qou-y3bm`). Every MeV number on Q_β, m_n, Δ_pn and the log-law bindings carries it. (E, F)
2. **Flavour is not derived.** Every construction step is flavour-blind by proved theorems. The scored
   Q_β exists only through C1, a class with no instance, on an assumed u/d doublet. (D)
3. **Geometry → Hecke has no Lean content.** `HeckeMonodromy` is the Hecke presentation; the real open
   statement `KZPullbackGeneratorsKZ` has no instance; the one framework connection tried has trivial
   holonomy. (A)
4. **Mass = |tr_M| rests on an unbuilt structure, and the Frobenius form is degenerate under D.**
   (C)
5. **The q₀ pin carries unproved structure.** Vol(4₁)/ℏ_q² is a postulate; the proton pin adds a
   factor 2, F_Bor's normalisation and a fitted −12; AGENTS and ACCURACY disagree on what CAL-2 is. (B, E)
6. **Step 7's "collapse" is `2 = 2`, and the corpus measures E₅.** (F)
7. **Step 4's 6 ↔ 6 ↔ 6 is numerology with a self-assigned rank.** (B)
8. **Convergence and truncation bounds are vacuous or fitted.** `ConvergenceBound` (C_q sized to
   data), `jet-tower-uniform-delta-max` (instance δ ≡ 0), the c_k ladder (N = 0), Mayer cut at b₃,
   α_em loop order. (F)
9. **Measured values inside a Lean proof.** `A3PrecisionOrderSeparation.lean` runs `norm_num` on AME
   literals; this breaks the owner rule. 28 Lean files carry literals matching measured values (count
   only, not triaged). (F)
10. **Step 1's spectral axiom is vacuous.** (A)

## 4. Labelled derived (or proved) but not

| Where | Says | Actually |
|---|---|---|
| Cheat sheet row 1 | ✅ proved | Relations proved; B_n hom only for n = 3; spectrum is an axiom |
| Cheat sheet row 2 / `NaStokesKeystone.lean:28` | Stokes (Yekutieli); q = 1 shadow derived | No Yekutieli construction; the Lean is swap² = 1 |
| Cheat sheet row 3 | 🟢 derived, two cited axioms | Both axioms were false and are removed; existence for n ≥ 5 is not in Lean |
| Cheat sheet row 4 | 🟢 derived, settled | Genus 4 is a definition; rank 5 is assigned by `rfl` against a proved ≤ 4 |
| Cheat sheet row 6 | Ψ = S² = id ✅ proved | S² = id is an axiom; Ψ = id needs an unbuilt hypothesis |
| Cheat sheet row 7 | 🟢 E₁ collapse | `2 = 2`; probe measures E₅ |
| Cheat sheet row 10 | 🟢 confinement SDP selects T_w | LP optimum is 0; T_w is selected under rulings |
| `prop:cohomological-embedding` (iii) | Jones polynomials of the 6 torus knots span | False: rank ≤ 4 |
| `figure-8-muon-mass-cross-check.lean` | Verifies Vol(4₁)/ℏ_q² = m_μ/m_e | Restates its hypothesis, with a 10-digit decimal |
| `rem:energy-scale-planck`, `qbeta_e0_is_derived_probe.py` | E₀ derived | Ruled a candidate 2026-11-22 |
| Dashboard Q_β row | role "derived (CAL-1+CAL-2)", "c₂ = −1 PROVED" | Conditional on C1–C3; c₂ is structural; stale source text |
| Owner-rulings l.105 | Q_β derived from γγ | Rests on C1–C3, no instances |
| `jet-tower-uniform-delta-max` | canonical instance | δ ≡ 0, vacuous |
| `A3PrecisionOrderSeparation` | machine-checked prune | `norm_num` on measured literals |
| Weyl-balanced row | Conditional | The class field is the formula; the 8 is selected |

**Understated, the other way.** General-n Wedderburn and the Ocneanu-weight Markov trace are
derived, though the cheat sheet still calls them debt. The n-strand Drinfeld–Kohno theorem
`kz_conj_jimbo` appears proved, though bean `qou-9634` and `HeckeMonodromy.lean:33` call it open. The
all-length V^k result removes the ≤ 10 and ≤ 12 bounds still quoted in the rulings and in the 12-04
preregistration.

## 5. Closing plan (wave 2)

**Closable without changing content (corpus-derived, precision, new theorems):**

| # | Item | Report |
|---|---|---|
| W1 | Replace the vacuous step-1 axiom with a theorem: a 2-dim End(V⊗V) forces a quadratic braiding | A 1c |
| W2 | Kernel-check `kz_conj_jimbo` (lean-direct + `#print axioms`) | A 2c |
| W3 | A real rank theorem for the torus-knot evaluation matrix (it will say ≤ 4) | B 4.5 |
| W4 | Weighted normalisation Σ y_λ d_λ = 1 at n = 3 | B 3.5 |
| W5 | C2 bridge: Hoefsmit H₃ selection → weight-space V³ | D 10 |
| W6 | `QSubstrate.markovParameter` → convention D | B 3.8 |
| W7 | Dashboard: read m_e and σ(m_μ) from CODATA strings; fix the Q_β role and source text | E 1, 20, 21 |
| W8 | Cite Féray–Méliot in `SkewSYT`; route the 6 LP witnesses missing duals through `lp_dual_solver` | F 5, 18 |
| W9 | Relabel the cheat-sheet rows of §4 | all |

**Needs the owner's consent (content or deletion):** retire the `2 = 2` predicate and the δ ≡ 0
instance to fsh-guts; move the A3 literals out of Lean; excise "modulus = bar-even" from
`prop:categorical-mass-markov`; demote `prop:cohomological-embedding` (iii); one log unit for
log-energies; which datum CAL-2 is in compute.

**Research, not closable in a day:** E₀ and its tower (`qou-y3bm`); C1 flavour functional; aether = KZ
(`qou-d0qq`); Markov existence for n ≥ 5 on the Jones normal form; the Frobenius–Hopf structure on
H_n/rad; a D-frame c_k ladder (`qou-cds1`); a magnitude criterion beyond reading 3; a reason for three
strands.

## 6. Follow-up, front B: the Frobenius form on H_n/rad (2026-12-04, evening)

Gap 4 and report C rows 6a and 6c were partly **stale when written**. The quotient was already
built and proved, sorry-free, over any `CharZero` field, at convention D and generic q:

| Claim | Lean |
|---|---|
| rad(tr_D) is a two-sided ideal; tr_D descends to `H_n/rad` | `MarkovTraceQuotient.traceRadicalIdeal`, `TraceQuot`, `quotTrace` |
| The descended pairing is non-degenerate (right side) | `MarkovTraceQuotient.quot_pairing_nondegenerate` |
| rad(tr_D) = the sum of the blocks with ≥ 3 rows | `TraceQuotGeneric.mem_rad_iff_twoRow_blocks_vanish`, `traceRadicalIdeal_eq_ker` |
| `H_n/rad ≃ₐ ∏_{ℓ(λ) ≤ 2} M_{f^λ}(K)`, dimension `catalan (n+1)` | `TraceQuotGeneric.traceQuotEquiv`, `finrank_traceQuot_eq_catalan` |
| The descended trace is **not** a bialgebra counit | `MarkovQuotientCounit.no_algHom_eq_quotTrace` |

New in `BraidKnotOctonion/TraceQuotFrobeniusGram.lean` (the missing link to the Gram matrix):

**Statement (human).** Let K be a field of characteristic zero and q ∈ K nonzero and not a
root of unity, and let tr_D be the Ocneanu–Markov trace on H_{n+1}(q) at z = q³/(q²+1). Then

1. tr_D(x) = Σ_{ℓ(λ) ≤ 2} y_λ · tr ρ_λ(x): the three-row blocks have weight zero
   (`wtrace_eq_weightedTrace`);
2. under `traceQuotEquiv` the descended trace is the weighted trace Σ_λ y_λ tr(f_λ) on
   ∏_{ℓ(λ) ≤ 2} M_{f^λ}(K) (`quotTrace_symm_eq_weightedTrace`), with every y_λ ≠ 0
   (`twoRowWeight_ne_zero`);
3. in the matrix-unit basis of the quotient, the Gram matrix of (a, b) ↦ tr_D(ab) is
   `weightedGram y` (`quotTrace_gram_eq_weightedGram`), with determinant
   ∏_λ (−1)^{f^λ(f^λ−1)/2} y_λ^{(f^λ)²} (`quotGram_det`), which is nonzero
   (`quotGram_det_ne_zero`);
4. the descended form is symmetric and non-degenerate on both sides (`quotTrace_comm`,
   `quot_pairing_nondegenerate_left`).

So H_n/rad with tr_D is a symmetric Frobenius algebra, and G⁻¹ exists there: the master
formula T^∨ = Σ x_i^* (G⁻¹)_{ij} b_j is well posed on the quotient, though not on H_n(q).

**Revised status.** Row 6a: the degenerate pairing on H_n(q) stands; on H_n/rad it is
DERIVED non-degenerate, with explicit Gram determinant. Row 6c: `∫_A = ε` holds only for the
Frobenius-coalgebra counit (content-free), and is **refuted** for a bialgebra counit; the
"Frobenius–Hopf structure on H_n/rad" item in §5 Research is therefore answered in the
negative for Hopf and in the positive for Frobenius. Row 6d (mass = |tr_D|) is unchanged: it
is a definition (`MarkovQuotientCounit.singleLevelMass`), not derived.

### 6.1 What the Frobenius form buys (same evening)

`MathlibExt/WeightedTraceCasimir.lean` (over any commutative ring, weights as units) and its
transport in `TraceQuotFrobeniusGram.lean` give, for K a field of characteristic zero and q
generic:

5. **Dual basis and Schur elements.** The matrix units E^λ_{ab} and y_λ⁻¹ E^λ_{ba} are dual
   bases for tr_D(xy) on H_n/rad (`quotTrace_unit_mul_dualUnit`). So the Schur element of the
   two-row block λ is 1/y_λ.
6. **Separability.** The handle element h = Σ_p E_p E_p^∨ acts on block λ as f^λ/y_λ; it is
   central (`quotHandle_mul_comm`) and a unit (`isUnit_quotHandle`). So (H_n/rad, tr_D) is a
   separable symmetric Frobenius algebra, which is the input of a 2D open TQFT.
7. **Genus sums.** tr_D(h^g) = Σ_{ℓ(λ) ≤ 2} y_λ f^λ (f^λ/y_λ)^g (`quotTrace_quotHandle_pow`).
   Genus one is Σ (f^λ)² = dim H_n/rad (`quotTrace_quotHandle`). Genus zero is the sum rule
   Σ_{ℓ(λ) ≤ 2} y_λ f^λ = 1 (`twoRow_weight_dim_sum`): under convention D the two-row blocks
   carry the whole normalisation tr_D(1) = 1.

What this does **not** give: a reason why mass is |tr_D|. The Frobenius structure fixes the
form up to the weights y_λ, and the weights are the convention-D choice. Row 6d stays a
definition.

### 6.2 Braids on the quotient (same evening)

8. **The master formula with G⁻¹ explicit.** Every class in H_n/rad is its dual-basis
   expansion x = Σ_{λ,a,b} tr_D(x · E^{λ∨}_{ab}) E^λ_{ab} (`quot_eq_sum_dualBasis`), with
   E^{λ∨}_{ab} = y_λ⁻¹ E^λ_{ba}. This is T^∨ = Σ x_i^* (G⁻¹)_{ij} b_j, which has no meaning on
   H_n(q) under D but holds on the quotient.
9. **Braid words.** For a word w in the generators σ_i (`braidWord`), its class in H_n/rad is a
   unit (`isUnit_quotMk_braidWord`); its closure functional is
   tr_D(w) = Σ_{ℓ(λ) ≤ 2} y_λ tr ρ_λ(w) (`quotTrace_braidWord`); and each Hoefsmit matrix entry
   is a Frobenius pairing, tr_D([w] · E^{λ∨}_{ab}) = ρ_λ(w)_{ab}
   (`quotTrace_braidWord_mul_quotDualUnit`). So the form recovers the whole two-row
   representation of w, not only its trace.

Next: front C's `JimboImageTower` (PR 11624) shows ker ρ_n is the three-row part on the Jimbo
image. Together with `traceRadicalIdeal_eq_ker` this should identify H_n/rad with the Jimbo
image (TL_n acting on (K²)^{⊗n}), which `MarkovQuotientCounit` lists as not yet in the corpus.

### 6.3 On Temperley–Lieb (Dec 5)

The identification proposed at the end of §6.2 was already on main:
`JimboKernelGeneric.tlTraceQuotEquiv` gives TL_{n+1}(q + q⁻¹) ≅ H_{n+1}(q)/rad, with
e_i ↦ π(q − σ_i), and `ker_jimbo_eq_traceRadicalIdeal_generic` gives ker(Jimbo) = rad. Front C's
`JimboImageTower` puts these levels in a tower. Transported through that isomorphism
(`TraceQuotFrobeniusGram`, section `TemperleyLieb`):

10. With the descended Ocneanu trace, TL_{n+1}(q + q⁻¹) is a symmetric algebra
    (`tlTrace_comm`) whose trace form is non-degenerate (`tl_pairing_nondegenerate`). It is
    separable: its handle element is central and a unit (`tlHandle_central_isUnit`). Its
    genus-g sums are Σ_{ℓ(λ) ≤ 2} y_λ f^λ (f^λ/y_λ)^g (`tlTrace_tlHandle_pow`).

So the "Frobenius pairing" step of the chain holds on TL_{n+1}(δ), δ = q + q⁻¹, in its own
presentation, for q generic in any field of characteristic zero.

### 6.4 No weak-Hopf counit (Dec 5)

11. Let K be an ordered field and q ∈ K with q > 0, q ≠ 1, not a root of unity, and n ≥ 1, so
    that H_{n+1}(q)/rad has at least two blocks. Then no multiplicative Δ on the block centre
    K^m has the descended Markov trace f ↦ Σ_λ y_λ f^λ f_λ as a two-sided counit, even a weak
    one with Δ1 ≠ 1⊗1 allowed (`no_weak_counit_blockCentre`). The proof uses
    `QOU.Core.BlockWeakCounit.no_weak_counit_of_sum_one` from the braided-Leibniz thread, the
    positivity of the two-row Ocneanu weights, and the sum rule Σ y_λ f^λ = 1 (§6.1).

This strengthens `MarkovQuotientCounit.no_algHom_eq_quotTrace`, which excludes a bialgebra counit,
to exclude a weak-Hopf counit on the centre as well. Row 6c is now settled as follows. The
descended trace is the counit only of the Frobenius coalgebra, and that statement carries no
information. It is not the counit of any Hopf or weak Hopf structure on the block centre.
