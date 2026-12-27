# The bond between two nucleons: four options, formalised first

**Date** 2026-11-29 · **Owner instruction** (22:46Z, verbatim): *"Explore all the options. See what we can derive formalize first"* (`docs/coordination/owner-rulings.md`, top row) · **Lean** [`QOU/Nuclear/BondWordOptions.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/BondWordOptions.lean), sorry-free · **Scripts** [`computations/probes/bond_word_options/`](../../computations/probes/bond_word_options/).

**Tags.** **[Lean]** proved in the file above, sorry-free, `#print axioms` = `[propext, Classical.choice, Quot.sound]`. **[exact]** an identity in ℚ(q) from the exact seminormal-form script (sympy rational-function field, no floats). **[numeric]** that exact rational function evaluated at the proton pin with mpmath (50–60 dps). **[ruled]** an owner ruling. **[hyp]** a named hypothesis in the Lean file. **[S]** speculation. **No AME value is read anywhere in this note.** Nothing is compared with data.

**Setting.** Deuteron on six strands. Free word `F = V(0)³ V(3)³`, with `V(s) = σ_s σ_{s+1}⁻¹`. Convention-D two-row Markov trace. `r₂ = tr(F·bond)/tr(F)` and `L₂ = −ln r₂`. Write `h = q − q⁻¹`, `x = h²` and `[2] = q + q⁻¹`. Reading 3 means that every character `χ_μ(E_{6→m}(F·bond))` is non-negative, for `m = 1..6` and every two-row `μ ⊢ m` (`crates/qou-gg-eval/src/tower_gt.rs`).

**Script check.** The script `hecke_exact.py` checks `tr(1) = 1`, `z_D = q³/(q²+1)`, the braid relation, `σσ⁻¹ = 1` and the Markov property, all exactly. It reproduces every corpus value used here at q₀ to every digit shown: L₂(V³) = 0.0015039697629465839038, L₂(T) = 0.67696307703798078263, L₂(σ) = 0.48989938425513485141, L₂(e) = 0.69858082489417387604, and L₂(B10) = 0.78946334877834 / 0.81103806261478 (reverse). It also reproduces the T_z level-4 (2,2) value −0.028377949100765.

---

## 1. Exact trace ratios r₂ ∈ ℚ(q) and their q → 1 limits

The reduction **r₂ = tr₂(ℓ) for an interface letter ℓ = α + βσ₂, whatever the nucleon blocks** is proved in [Lean] (`ratio_eq_tr2`). It assumes the one-strand law `τ(a·b·σ₂) = z_D·τ(a·b)`, carried as [hyp] `OneStrandLaw`. That law is `markovTrace_disjointProduct` plus the Markov property, both proved in `mass-endomorphism/` but outside the `qou` Lake package.

| option | letter | r₂ (exact) | status | q = 1 | L₂ exact | mirror q ↦ q⁻¹ |
|---|---|---|---|---|---|---|
| B | V(2)³ [ruled] | `t₄/t₁`; `1 − r₂ = x²(1+x)(3+x)/(4+x−3x²−x³)` | [Lean] given t₁, t₄ (`DeuteronBondDrop`); [exact] | 1 | `(3/4)h⁴ + (13/16)h⁶ + …` | invariant |
| C | T = σ − h/2 = (σ+σ⁻¹)/2 | `z_D − h/2 = (q⁴+1)/(2q(q²+1))` | **[Lean]** `tr2_Tz` | 1/2 | **`ln[2] − ln(1 + h²/2)`** [Lean] `logDrop_Tz` | invariant [Lean] |
| D | e = q − σ | **`1/[2]`** | **[Lean]** `tr2_cupcap` | 1/2 | **`ln[2]_q`** [Lean] `logDrop_cupcap` | invariant [Lean] |
| — | σ | `z_D = q³/(q²+1)` | [Lean] `tr2_sigma` | 1/2 | `ln(1 + q⁻²)` | σ ↦ σ⁻¹ [Lean] |
| A | B10 = V(1)V(2)²V(1)V(2)² | `q⁴N₂₂(q²)/((q²+1)P(q)²)` (degrees in the Lean file) | [exact]; closed form is a `def` in Lean | **1/4** | `ln4 − 3h + (7/4)h² − (53/8)h³ + …` | **not** invariant |
| A | reverse V(2)²V(1)V(2)²V(1) | `N₃₆/(q⁴(q²+1)P²)` | [exact] | **1/4** | `ln4 − 3h + (7/4)h² − (29/8)h³ + …` | not invariant |

Here `P(q) = q¹² − 3q¹⁰ + 2q⁸ − 4q⁶ + 2q⁴ − 3q² + 1 = −q⁶(4 + x − 3x² − x³)`. This polynomial is the numerator of `t₁ = tr₃(V³)`: [Lean] `t1Factored_eq` proves `t₁ = 1 − x²(3+x)/(4+x)`, the form `DeuteronBondDrop` uses.

**Structural facts about options C and D [Lean, `cupcap_and_Tz_algebra`, `tr2_cupcap_add_Tz`].**
- In the Hecke algebra, `e² = [2]·e`. So the cup–cap is a quasi-idempotent with loop value `[2]`, and `L₂(e) = ln[2]` is the log of the loop value.
- `T² = ([2]/2)²`. So `2T/[2]` is an involution: it is the q-transposition, and at q = 1 it is the transposition s.
- `e = [2]/2 − T`, hence `r₂(e) + r₂(T) = [2]/2`. Options C and D are affinely the same letter.

**q → 1 limits.**
- [Lean] `tr2_at_one`, `classicalTrace_transposition`, `interface_letter_classical_drop`: the three interface letters (σ, T, e) all have r₂(1) = 1/2. That is the classical trace of one transposition, so L₂(1) = ln 2.
- [Lean] `classicalTrace_bondB10`, `b10_tie`: both B10 words have r₂(1) = 1/4. This was computed two independent ways, from the permutations and from the exact rational functions.

**Correction to `derive-nuclei.md` §2.** That table lists B10 as "transposition, L → ln 2". This is wrong. Both B10 words are 3-cycles at q = 1 and merge two closure components (`bondB10_merges_two`, by `decide`), so **L₂(1) = 2 ln 2** (`bondB10_classical_drop`). The value at q₀ (0.79, 0.81) sits far below 2 ln 2 because the O(h) term is −3h.

## 2. Option A on structural grounds

**[Lean] the converse pair, with a classically trivial free word (true of F, `freeDeuteron_eq_one`).**
- `classicalBond_eq_zero_iff`: for E₀ ≠ 0, the classical log binding of a bond is zero iff its permutation at q = 1 is the identity.
- `classicalBond_pos_iff`: for E₀ > 0, the classical log binding is positive iff the permutation is not the identity. It then equals E₀ ln2 · (Cayley length) (`classicalLogBinding_of_trivial_free`, already in the corpus).
- The new lemma both rest on is `orbitDefect_eq_zero_iff`: the Cayley length is zero exactly on the identity.

**[Lean] `classicalBond_ge_two_of_even`.** A non-trivial γγ bond is an even permutation, so it merges at least two components and has classical binding of at least 2E₀ ln 2. Under rule A, no γγ bond can sit at ln 2: the single-crossing value ln 2 is reachable only by a non-γγ letter (σ, T, e).

**[Lean] `optionA_excludes_V3`.** Rule A and the ruled V³ are incompatible: the deuteron permutation of V(2)³ is the identity. Adopting A therefore re-rules the bond. It does not add to the existing ruling.

What rule A says, read structurally: L(1) = 0 means the bond is classically the vacuum (the 2026-11-28 ruling). Rule A is therefore exactly the statement "a bond binds at the classical level". The Lean gives the rule a precise content, but **the rule itself remains a choice [S]**. No theorem forces it.

## 3. Reading 3

**Option C fails, as a theorem on an interval.**
- [exact] The level-4 (2,2) character of the T-bonded deuteron is
  `χ_(2,2)(E_{6→4}(F·T)) = (q²−1)³(q⁴+1)(q⁴+q²+1)·P(q) / (2q¹¹(q²+1)²)`.
- [Lean] `tzLevel4Block22_eq` rewrites this closed form as **`−(h³/2)(2+h²)(3+h²)·t₁`**.
- [Lean] `tz_fails_reading3`: the character is **negative for every q > 1 with h² ≤ 1/4**. That interval contains the proton pin, and no pin value is used. The value at q₀ is −0.028377949100765 [numeric].
- [Lean] `tz_block22_pos_mirror`: the same block is positive for the mirror range 0 < q < 1.
- So the failure is odd in h. It is a chirality effect of the nucleon blocks, even though r₂(T) itself is mirror-invariant.
- The identification of this closed form with the Hecke character is the script output, entered as a `def`. The seminormal H₆ machinery is not in Lean.

**Option D passes [exact; numeric at q₀].** No character is negative in the window 1 < q < 1.3 (`window.py` finds no sign change). The characters that vanish at q = 1, the blocks (4), (5) and (6), vanish identically, because e kills the symmetric part.

**Option B passes on the whole interval.** This is [Lean] already: `GammaGammaH6Interface.interface_frobenius_table` covers 1 < q ≤ 23/20. The minimum character at q₀ is 0.9915.

**Option A's B10 passes only in a window, not on the interval.**
- [Lean] `b10Block33_window`: the level-6 (3,3) character of the B10 deuteron is −1 at q = 1, still negative at q = 11/10, and positive at q = 111/100.
- [exact] The sign changes are the real roots of the exact characters:
  - B10 passes reading 3 only for **q > 1.10713468777**, set by the (3,3) block at level 6, with the (3,2) block at level 5 crossing at 1.10627960022;
  - the reverse word passes only for **q > 1.10412762862**, set by the (3,2) block at level 5.
- **Correction, 2026-12-27.** The two bullets above give only the lower ends. Both words pass in a **window**, not for every q above the threshold.
  - [Lean] The closed forms of the (3,3), (3,2) and (5) characters are now derived in the Hecke algebra (`QOU/Nuclear/BondWordB10Characters.lean`), and the thresholds are exact roots of explicit integer polynomials in q² (`QOU/Nuclear/BondWordB10Threshold.lean`, `b10_window`, `b10rev_window`). They lie between 1.107134 and 1.107135 (B10) and between 1.104127 and 1.104128 (reverse).
  - [Lean] The (5) block at level 5 is the same for both words and is negative above the root of `q⁶ − 3q⁴ + 2q² − 2`, between 1.587885 and 1.587886. So neither word passes there.
  - [Lean] The root for the reverse word is the only one in 1 ≤ q ≤ 3/2. [exact] It is not the largest real root: its polynomial has another at q ≈ 1.517971.
  - [Lean] The reverse word already fails above a lower end point, set by the (3,1) block at level 4. It is the root of an explicit integer polynomial in q², between 1.426743 and 1.426744 (`nc31_root_bracket` in `QOU/Nuclear/BondWordB10Signs.lean`).
  - [Lean] Every other character is non-negative inside the window, so reading 3 holds there **exactly**. For q ≥ 1, `b10_reading3_iff` and `b10rev_reading3_iff` (`QOU/Nuclear/BondWordB10Window.lean`) state all fifteen characters. B10 passes if and only if q lies between the (3,3) root and the (5) root. The reverse passes if and only if q lies between the (3,2) root and the (3,1) root.
  - [Lean] `b10_passes` and `b10rev_passes` give the same with rational end points: B10 passes for 1.107135 ≤ q ≤ 1.587885, and the reverse for 1.104128 ≤ q ≤ 1.426743.
- The proton pin q₀ = 1.1099785828 lies just 0.0028 (B10) and 0.0058 (reverse) above these thresholds.
- [exact] The mirror partners `V(1)²V(2)V(1)²V(2)` and its reverse have `r₂(q) = r₂(B10)(q⁻¹)`, and they fail reading 3 at q₀ on four or five blocks. So B10 survives only for one chirality, and only above a threshold near the pin.

**Enumeration [numeric, from exact].** `gg_enum.py` checks all 126 γγ interface words in {V(1), V(2)} of length ≤ 6 vertices at q₀.
- Exactly 14 pass reading 3.
- 12 of them are classically trivial (Cayley length 0). Their minimum characters are all ≥ 0.985, and L₂ ≤ 0.0059 or L₂ < 0 (V(1)V(2)V(1)V(2) unbinds).
- The two non-trivial passers are B10 and its reverse (Cayley length 2), with minimum characters 0.0332 and 0.0685.
- This confirms the "cheapest under A" claim within this alphabet.
- **At q = 1 the picture is reversed** (`gg_enum_q1.json`, the same exact functions evaluated at q = 1).
  - 30 of the 114 non-trivial words pass reading 3 at q = 1, among them V(1)V(2) at length 2. Every one of the 30 passes only marginally: its minimum character is exactly 0.
  - B10 and its reverse are **not** among them. Their minimum character at q = 1 is −1.
  - So, within this alphabet, the non-trivial words that pass at q = 1 and those that pass at q₀ form disjoint sets. A reading-3 pass under rule A is a q-deformation effect, not a property of the bond at q = 1.

## 4. The B10 tie

- **Different, exactly.** The two r₂ are different rational functions. [Lean] `b10_tie` shows that the closed forms differ at q = 2, and both equal 1/4 at q = 1. At q₀ the values are L₂ = 0.789463348778 and 0.811038062615 [numeric]. Their series agree through h² and first differ at h³: −53/8 against −29/8.
- **Related how.** The reverse word is a cyclic rotation of B10. Writing A = V(1) and B = V(2)²V(1)V(2)², B10 = A·B and the reverse is B·A. So `tr(F·B·A) = tr(A·F·B)`: the tie is *where the cut bond word is spliced relative to the nucleon blocks*, and V(1) does not commute with V(0)³.
- **No symmetry breaks or explains it.** The trace symmetries are the strand flip σ_i ↦ σ_{4−i}, the word reversal ι, and the mirror σ ↦ σ⁻¹ (which sends q to q⁻¹). The only composite of them that preserves both the γγ alphabet and F is Ψ = ι∘mirror∘flip, which sends V(s) to V(3−s). Ψ sends B10 to its mirror partner, not to the reverse [exact: `r₂(B10swap)(q) = r₂(B10)(1/q)`]. So no symmetry of the trace relates the two tied words, and none picks one.
- **Possible tie-breakers. All are [S]; none has been ruled.**
  - A splice convention: "the bond word starts on the newer nucleon". Both words touch the newer nucleon in every letter, so this would have to be made more precise first.
  - Taking both words, through a symmetrised splice.
  - The larger reading-3 margin (the reverse has a margin of 0.069 against 0.033, and a lower threshold).
  - **Not by data.**

## 5. Which option the derivations favour, on structural grounds alone (judgement)

**[S] The derivations favour option D, with C as its affine shadow, against A. They leave B as the only γγ option that is uniformly admissible.**
- D (e) is the only option where every item is exact and closed: r₂ = 1/[2], L₂ = ln[2]_q (the log of the loop value), mirror-invariant, and reading 3 passes in the whole window. Its cost is that it is not a braid word, so it leaves the γγ grammar.
- C differs from D by a scalar: T = [2]/2 − e. But it fails reading 3 at level 4 for every q > 1, which is a theorem on an interval.
- A's B10 is admissible only above q ≈ 1.1071, just below the pin. Its tie is unbreakable by any symmetry, and its classical drop is 2 ln 2, not ln 2. This is fragile on structural grounds.
- B is uniformly admissible but classically the vacuum.

The choice between "γγ grammar" (B) and "binds classically" (A, or D outside the grammar) remains the owner's.

## Left open (proposed work items)

1. *Lean: the one-strand law in the qou package.* Move or port `markovTrace_disjointProduct` so that `OneStrandLaw` stops being a hypothesis.
2. *Lean: the two-row seminormal H₆ trace.* Discharge the closed forms in §3 and §4 (the T_z (2,2) character, the B10 (3,3) character, and r₂(B10)) from a formal representation, not from the script. *2026-12-27: done for the B10 (3,3) character; the T_z character and r₂(B10) remain.*
3. *B10 reading-3 window as a theorem.* Prove the threshold by Sturm or interval arithmetic: B10 fails on (1, 1.1071) and passes above it, in Lean. *Done 2026-12-27 for q ≥ 1, for B10 and its reverse (`QOU/Nuclear/BondWordB10Window.lean`).*
4. *Reading 3 near q = 1 for non-trivial γγ words.* The words that pass marginally at q = 1 (minimum character 0) all fail just above q = 1 (§3). Is the passing set for q ∈ (1, 1.107) empty at every length, not only for length ≤ 6?
5. *Owner decision.* The bond letter among A, B, C and D, and for A the splice tie-breaker. Present it on a card. Do not pick by data.
