# Selecting the nucleon word by largest symmetry — PREREGISTRATION

**Status:** preregistration. Written and committed BEFORE any symmetry group, candidate
list or Q_β number below was computed.
**Date:** 2026-12-04 · **Branch:** `claude/project-thread-0bhk21` · **Bean:** `qou-99qc`.
**Asked by:** the project coordinator, on the owner's request to apply the
largest-symmetry idea of the Bring/SU(2) thread (PR #11197) wherever it could close a gap.

## 0. The gap, and what may not be used to close it

`nuc11_interleaved`, the scored nucleon element, is 11 letters:

- a 6-letter core `(σ₀σ₁⁻¹)³ = V³ = β_Bor` (γγ-produced, ruled);
- a 3-letter quark block (proton `σ₀ · σ₀^{-h/2} · σ₁^{-h/2}`, neutron
  `σ₀^{-h/2} · σ₀^{-h/2} · σ₁⁻¹`, shift notation of
  `qbeta_altchar_is_a_shift_multiset_invariant_probe.py`);
- a 2-letter gluon `σ₀σ₀`.

The last 5 letters come from the census, against the γγ ruling (`qou-ales`, 2026-09-08).
The idea under test: among γγ-admissible words, select the closure with the **largest
symmetry group**, as a census-free rule.

**Fixed in advance:** nothing below may be chosen, preferred or re-ranked by its effect on
Q_β, any trace value, any mass, binding energy or CODATA number. The candidate set, the
group, the rule and the tie rule are stated here. If a rule is undecided, that is reported;
no new rule is added afterwards to decide it.

## 1. Literature (read first)

- **Michel (1971)**, and **Gaeta–Morando, *Michel theory of symmetry breaking and gauge
  theories*, arXiv:math-ph/0207002**: for a compact Lie group `G` acting smoothly on a
  manifold, an orbit that is isolated in its stratum (in particular one whose isotropy is
  maximal and whose stratum is discrete in the orbit space) is a critical orbit of **every**
  smooth `G`-invariant function. This is what makes maximal-isotropy points candidates
  without fitting in the Bring/SU(2) setting.
- **Scope of that theorem.** It is about smooth actions on a manifold. A set of braid words
  is discrete; there is no smooth invariant function on it and no notion of "critical". So
  the rule below is **not** a consequence of Michel's theorem. It is a selection rule in the
  same spirit, and every result from it is labelled **Reading**.
- **Link symmetry groups.** Whitten (1969, *Symmetries of links*) defines the group
  `Γ_μ = Z₂ × (Z₂^μ ⋊ S_μ)` acting on oriented `μ`-component links in `S³` (mirror image,
  orientation reversal of each component, permutation of components). For `μ = 3`,
  `|Γ₃| = 2 · 8 · 6 = 96`. The symmetry group `Sym(L)` is the stabiliser of the isotopy class
  of `L`, and the *intrinsic symmetry group* is its image in `S_μ`. Tables:
  Cantarella et al., *Intrinsic symmetry groups of links with 8 and fewer crossings*,
  arXiv:1010.3234; Henry–Weeks (1992) for hyperbolic links via the complement.
- **Earlier repo attempt:** `docs/audits/2026-11-15-bring-s5-distinguished-unit-preregistration.md`
  asked whether Bring's `S₅` singles out a unit `u`. It failed on the action leg: the corpus
  does not establish that `S₅` acts there. The analogous check here is §2: the action of
  `Γ₃` on oriented links is standard topology, so that leg does not fail. Whether the
  *nucleon* should be maximally symmetric is the unestablished leg (§5).

## 2. The candidate set (fixed)

`S` = the U(1)-neutral words of the ruled γγ grammar on 3 strands:

1. letters: arm **B** of `computations/probes/gg_twist_reading3/gg_ruled_photon_grammar_probe.py`
   (all 12 non-identity terms of `γ(φ)γ(ψ)`, ruled photon `γ = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹`);
2. products of letters, freely reduced, **at most 12 crossings** (the probe's engine uses 10;
   12 is fixed here so that `V⁴` and two-step neutral products are in range);
3. **whole-word U(1) neutrality** (owner, 2026-11-21, adopted as the γγ selection rule):
   every component has self-writhe 0 and every pair of components has crossing sum 0
   (`neutral()` in `u1_neutral_cut_probe.py`, mirror of `QOU/Photon/U1NeutralCut.lean`).

Words are grouped by the oriented isotopy class of their closure.

**Primary filter (fixed):** the closure has **3 components** (one per quark) and is
**non-split**. Reason, recorded before computing: caveat 2 of the 2026-11-21 D2 result says a
one-component closure cannot carry three different uud charges, and a split link is not a
bound state. Results without this filter are also reported.

## 3. The group and the rule (fixed)

- Group: Whitten's `Γ₃`, order 96. For each closure `L`, compute `Sym(L) ⊆ Γ₃`.
- Method: SnapPy (`snappy` 3.3.2). For a hyperbolic closure, the symmetries of the link are
  the isometries of the complement that preserve the set of meridians; their action on
  meridians and components gives `Sym(L)` (Mostow rigidity). For a non-hyperbolic closure,
  the isotopy class is identified and its group taken from the literature, stated as such.
- Also reported: the image in `S₃` (the "colour" permutations), and the cyclic/flip moves on
  the word (conjugation, reversal, `σ₀ ↔ σ₁`) checked directly on the braid.
- **Rule S:** the selected class is the one with the largest `|Sym(L)|`. **Decided** iff
  exactly one isotopy class attains it.
- **Tie rule (fixed, not new):** if several classes tie, the ruled cost of `qou-ales`
  applies unchanged — reading-3 FrobeniusSelected feasibility, then fewest crossings. If that
  still ties, Rule S is reported **undecided**.

## 4. Predictions (made before computing)

1. The five census letters are **not in `S`** and cannot be selected by any rule on `S`:
   the quark block has odd length (against `gammaGamma_length_even`) and the quark and
   gluon blocks have writhe ≠ 0 (against neutrality). This is a property of the set, not of
   the rule.
2. Rule S (primary filter) selects the **Borromean rings, `V³`**, with `Sym = Γ₃` (order 96),
   possibly tied with longer neutral words such as `V⁶`; the tie rule then returns `V³`.
3. Without the filter, the 3-component unlink (if reachable) ties at order 96.
4. The selected word contains **no flavour letter**, so the proton and neutron words
   coincide, `Δ = n − p = 0`, and `Q_β = |ε(Δ)|·E₀ = 0` under the scoring path
   (`qbeta_qbeta_scores_a_difference_probe.py`). That is −100 % against CODATA. Reported,
   not tuned. The rule therefore cannot close the gap on its own: maximal symmetry is
   flavour-blind, and flavour must break the colour `S₃`.

## 5. What would not follow even if a unique word is selected

- That a nucleon should be maximally symmetric is an assumption (labelled **(H-max)**),
  not a corpus fact and not Michel's theorem.
- Any row in ACCURACY or the dashboard needs a compiled Lean conjecture class first
  (standing rule, 2026-12-03). None is wired by this preregistration.

---

## 6. RESULTS (added after measurement; §§0–5 above are as committed in `18278c7c0`, unchanged)

Producer: `computations/probes/nucleon_max_symmetry/max_symmetry_probe.py`, output
`results.json`. SnapPy 3.3.2. No rule was changed after measuring. No Q_β, CODATA, mass or
trace value was read.

### 6.1 The candidate set is tiny

Arm B reaches 29,211 freely reduced words of at most 12 crossings. **Only 6 are U(1)-neutral,
and they are exactly the powers `V^k`, k = 1…6** (`V = σ₀σ₁⁻¹`).

| word | crossings | components | closure | `|Sym(L)|` in `Γ_μ` | `|Γ_μ|` | isometries of complement |
|---|---|---|---|---|---|---|
| `V` | 2 | 1 | unknot (not hyperbolic) | 4 (literature: unknot is invertible and amphicheiral) | 4 | — |
| `V²` | 4 | 1 | figure-eight knot | 4 | 4 | D4 (8) |
| **`V³`** | **6** | **3** | **Borromean rings 6³₂ = L6a4** | **48** | **96** | Z/2 × octahedral (48) |
| `V⁴` | 8 | 1 | hyperbolic knot, vol 12.3509 | 4 | 4 | D8 (16) |
| `V⁵` | 10 | 1 | hyperbolic knot, vol 17.0857 | 4 | 4 | D10 (20) |
| `V⁶` | 12 | 3 | L12a1882, vol 21.6316 | 12 | 96 | D12 (24) |

Check: every link symmetry SnapPy finds acts on every cusp by a diagonal `±1` matrix, so the
map to `Γ_μ` is well defined (orientation of `S³` = determinant, component orientation =
longitude sign, colour = cusp permutation).

### 6.2 Rule S: decided, and it picks `V³`

Primary filter (3 components, non-split): `{V³, V⁶}`. **Rule S picks `V³` uniquely**,
`|Sym| = 48` against 12. The tie rule was not needed. Without the filter `V³` still has the
largest `|Sym|` (48 against 4); normalised by `|Γ_μ|` the four knots tie at 1 and `V³` is at
1/2, so the filter matters for the normalised variant only.

**Prediction 2 was right about the class and wrong about the order.** I predicted the full
`Γ₃` (96). The measured group is index 2. The missing half is fixed by one sign rule,
measured on all 48 elements: **`ε₁ε₂ε₃ = sgn(π)`** (product of component orientations equals
the sign of the colour permutation), with mirror image free. So all six colour permutations
occur (intrinsic symmetry group `S₃`, as in Cantarella et al.), but an odd colour permutation
must come with an odd number of orientation reversals. This is the sign behaviour of Milnor's
`μ̄(123)`, which is consistent with `docs/audits/2026-08-29-colour-antisymmetry-from-milnor-mu-bar.md`.
That identification is a reading, not checked here.

### 6.3 The five census letters, and Q_β

- **Prediction 1 holds.** No quark or gluon letter is in the neutral set, so no rule on it can
  select them. The selected word is the bare core `V³`, which the γγ ruling already gave.
  Rule S **adds nothing** to the γγ result at this crossing bound; the neutral set was already
  a single 3-component class up to `V⁶`.
- **Prediction 4 holds.** `V³` carries no flavour letter, so the proton and neutron words are
  the same word, `Δ = n − p = 0`, and `Q_β = |ε(Δ)|·E₀ = 0`: −100 % against CODATA. Reported,
  not tuned. Maximal symmetry is flavour-blind: any proton/neutron difference has to break
  the colour `S₃`, which is exactly the symmetry Rule S maximises.

### 6.4 Labels and Lean

- `Sym` orders: **Derived** in the computational sense (SnapPy isometry search on a
  hyperbolic structure; floating-point, not a verified certificate).
- "`V³` is the nucleon because it is maximally symmetric": **Reading**, resting on (H-max).
  Michel's theorem does not apply to a discrete set of words (§1).
- **No Lean added, no row wired.** The outcome gives `Q_β = 0`, so there is no Conditional
  row to back with a class. The census-letter exclusion already rests on sorry-free Lean
  (`gammaGamma_length_even`, `writhe_eq_zero_of_neutral`).

### 6.5 Verdict

Negative for the gap. The largest-symmetry rule is decided and census-free, but on the
γγ-admissible set it returns `V³` alone, which drops the five census letters instead of
replacing them, and gives `Q_β = 0`. Flavour (p vs n) cannot come from a symmetry-maximising
rule; it needs a rule that breaks colour `S₃` down to the `S₂` of uud/udd. Bean `qou-99qc`
stays open.

---

## 7. CORRECTION (2026-12-04, same day) — the scored element and the Q_β claim

A red-team pass on this thread found two errors in §0, §4 and §6.3. Both were mine.

- **The scored element is not `nuc11_interleaved`.** Since 2026-11-20 the dashboard scores
  `V³` for **both** nucleons, and the proton/neutron split comes from the flavour weighting of
  conjecture C1 (`QOU.QBeta.DecayConjectures`, PR #8617): `Q_β = |ε_n − ε_p|·E₀ = 0.3254339287`
  MeV, conditional on C1–C3, none proved. `nuc11_interleaved` (0.6519 MeV) is unscored history.
  I took the premise from AGENTS.md, which is stale on this point, and did not check the witness
  (`per-observable-100x-status.witness.json`, row `Q_beta`).
- **So prediction 4 and §6.3's "Q_β = 0" are wrong about the scoring path.** `Q_β = 0` holds for
  the plain trace difference of identical words (`photonPair_trace_n_eq_p`), not for the scored
  C1 functional. Rule S selects `V³`, which **is** the currently scored element, so its effect on
  the scored Q_β is **none**: 0.3254 MeV (−58.40 %), still conditional on C1–C3.
- **What survives.** Rule S is decided and picks `V³`; `|Sym| = 48` vs 12; the census letters are
  outside the γγ set; maximal symmetry does not derive flavour (flavour still rests on C1).
- **The 12-crossing bound was unnecessary.** `folio/quantum-observable-universe/lean/QOU/MassTheory/GammaGammaNeutralSelectionAllN.lean` already proves that the neutral photon-term
  words are exactly `V^k` at every length, so the candidate set is `{V^k}` without a bound.
  The symmetry comparison itself was only computed for `k ≤ 6`.
