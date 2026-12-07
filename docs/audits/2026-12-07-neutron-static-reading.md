# Neutron offset: is there a static reading of the one-sided vertex factor? (2026-12-07)

Issue #12595 (follows #12418). Scope (a), Conditional, nothing wired, nothing Derived, no scored row moves.
Preregistration (committed and pushed before the probe existed): `computations/probes/neutron_static_reading/PREREGISTRATION.md` (commit efe6b8937).
Probe and output: `computations/probes/neutron_static_reading/{probe.py,result.json}` (sympy exact; mpmath at `set_compute_dps()`, proton pin q0 = 1.10997858275138).
Lean: `QOU/Nuclear/NeutronStaticReading.lean` (lean-direct exit 0, sorry-free, no class, no measured value).
The CODATA difference `Q_target = m_n − m_p − m_e` is the comparison target only; `F_req = Q_target/Q_scored = 0.824946708`.

## Literature first
- Corpus: `2026-12-06-neutron-mass-offset-decomposition.md` (the whole +176.7 ppm is the Q_β excess), `2026-12-06-weak-vertex-factor-on-neutron-q.md` (the factor (1+o)⁻² and its backups), `2026-12-06-gibbs-state-two-leg-gap-survey.md` (vector 1: reversing the decay changes a handed factor by q⁴; vector 3 and the τ_n test), PRs 12585 and 12587 (open; full impact and forward versus average step), Lean `FlavourWeightSplit.fV3_bar_odd`.
- External (literature thread for option C, note `/mnt/project-files/neutron-kms-uniform-2026-12-07/findings.md`): Woronowicz 1987 (1.22) and Bichon–De Rijdt–Vaes math/0502018 (1.1): the Haar state is unique and gives each irreducible block the weight `Tr(Q·)/dim_q`. That weight is uniform only in the Kac case (q = ±1). Hadfield–Krähmer math/0405249: the Haar state is a twisted trace, KMS at β = 1, and the uniform state is β = 0. Habbestad–Neshveyev 2111.10911, Lemma 1.4: a uniform weight on C² forces [2] = 2. So "uniform instead of Gibbs" stays a named premise. No source proves it.
- Companion probe, PR #12600 (`computations/probes/kms_uniform_literature/`, preregistered): `[n] − n` is a sum of squares, so `([n]/n)^k ≥ 1` for k ≥ 1. A wider cross-block family `([n]/n)^k` with n ≤ 10 and k = −1…−4 gives 1 hit (n = 6, k = −3, +0.44 %) against a decoy mean of 1.08, which is null. This also covers the rank-5 case named in the disclosure below: the wider family shows no excess over chance.

## Premise
R. Reversing the decay (β⁻ ↔ β⁺) acts on the dimensionless Q functional as bar, q ↦ 1/q. Support: `ε_flavour(V³)` is exactly bar-odd (Lean `fV3_bar_odd`), and the per-state factor `[2]³/3` is bar-invariant, so the functional changes sign under bar, which is `m_n − m_p ↦ m_p − m_n`. This is a reading, recorded as a premise.

## Results
| test | prediction | result |
|---|---|---|
| T1: a static factor on a bar-odd functional must be bar-invariant | holds | **holds** (Lean `static_factor_bar_invariant`) |
| T1: `(1+o)⁻² = q⁻²·[2]²/4` | holds | **holds** (sympy; Lean `factor_split`) |
| T1: under bar, `(1+o)⁻² ↦ (1−o)⁻²`, ratio q⁴ | holds | **holds** (Lean `factor_bar`) |
| T1: the invariant piece `[2]²/4 ≥ 1` | holds | **holds**: `[2]²/4 − 1 = (q²−1)²/(4q²)` (Lean `inv_part_ge_one`) |
| T2: family `([2]/2)^a([3]/3)^b` with a, b ∈ {−3..3}, plus `ρ^k` with ρ = 4[3]/(3[2]²) and k = ±1, ±2 (N = 53) | 0 hits within 1 % | **0 hits** (null expectation 0.46). The smallest member is 0.942, which is 14.2 % above F_req |
| T2: first-order reach | ≤ 1.375 x | ln([n]/n) = (n²−1)x/24 + O(x²), with x = (q−q⁻¹)² = 0.043706. The needed value is ln F_req / x = **−4.403**. The family reaches 1.375 |
| T3: split of the wired column | q⁻² −1.6 %, [2]²/4 +1.09 % | **as predicted**: q⁻² −1.611 %, [2]²/4 +1.093 %, product −0.536 % |
| B: the muon pin in place of the proton pin | < 1e−6 relative | **+5.6e−9** |
| B: tower `1/(1−ħ²)` → 1 | ≥ 1 % | **+0.991 %** (just under the preregistered 1 %, so that prediction fails narrowly) |
| B: tower mode 2, `1/(1−ħ²[2]²)` | ≥ 1 % | **−3.02 %** |
| B: tower bar-pairing `q/(q²−q+1)` | ≥ 1 % | **+2.09 %** |
| B: class unit u removed | ≥ 1 % | **+7.51 %** |

## What this says
1. **On the functional, the wired column is not reversal-consistent.** Under premise R, any static factor on the Q functional must be bar-invariant. `(1+o)⁻²` is not: it is the handed `q⁻²` times the invariant `[2]²/4`. This puts vector 1 of the gap survey in exact form, and it no longer needs a β⁺ row.
2. **The invariant piece pushes the wrong way.** `[2]²/4 ≥ 1`, so it raises Q, and the literature thread finds the same for every single-block Haar-versus-uniform comparison. Within the corpus blocks (the doublet, the colour triplet, at most cubic as in V³), no bar-invariant factor gets below 0.942. To first order the family reaches 1.375x, and 4.40x is needed. A static, reversal-consistent factor from these blocks is excluded at the size required (scope a).
3. **The only static home for the handed piece is the energy unit.** E₀ (with the tower and the class unit) is the one factor of the cell that is not bar-covariant. The static rewrite of the wired column is "E₀ carries q⁻², and the functional carries [2]²/4". Neither piece has a derivation. q⁻² alone is −1.6 %, as already recorded in the decomposition audit (P4). This is a reading, not a selection.
4. **The near hits cannot yet be told apart.** The four near hits spread from −0.54 % to +0.54 %. The pin moves F_req by 6e−9. But each ruled link whose derivation is open (the tower mode k = 1 and jet coordinate, bean qou-y3bm; the class unit U-1) moves it by 1 % to 7.5 %, which is larger than that spread. Until those links are derived, the data cannot choose between (1+o)⁻² (−0.54 %), H_q (−0.17 %), 1/(1+2o) (+0.35 %) and the composed form (+0.54 %). This is a statement about resolution, not about which form is right.

## Disclosure (selection hygiene)
Before writing the preregistration, a hand estimate noted that `([5]/5)⁻⁴ ≈ 1 − 4x` would land near F_req, since its first-order coefficient (n²−1)/24 is exactly 1 at n = 5. The family was fixed to the corpus blocks (n ≤ 3, exponents ≤ 3) **before** any run, and n = 5 was left out on purpose: no rank-5 block occurs in the cell. Any rank-5 or higher-power reading would be post hoc and is not reported as a candidate.

## Status of the neutron lead (option D, recorded)
- The +0.166 MeV (+176.7 ppm) m_n offset is the scored Q_β excess (PR 12419, merged).
- Wired as a Conditional comparison column: the one-sided factor (1+o)⁻², which gives m_n −4.5 ppm. The owner premise of 2026-12-06 keeps it the default unless it fails in compute or Lean.
- Against it, all scope (a): the β⁺/β⁻ reversal (gap survey vector 1; exact here, T1); τ_n when the factor is stacked on the rate (+21.9 %); counting both vertices (vector 3); and no static, bar-invariant replacement from the corpus blocks (T2).
- For it: the leg-count reading (End V = V ⊗ V*, exponent 2) under premises P1 to P3, and the factor's size.
- Still open: why the uniform (β = 0) state replaces the Gibbs (β = 1) state (no source supplies it); which vertex carries the factor; and the ruled E₀ links, which set the resolution (B).

## Options for the owner (default: nothing changes)
1. Keep the column and add a label: "handed; not reversal-consistent as a factor on Q; static reading only through q⁻² in E₀". This is documentation only (recommended, judgement).
2. Move the handed piece into the E₀ unit as a labelled comparison reading (E₀·q⁻² with [2]²/4 on the functional). This gives the same numbers and an honest location, but it needs a derivation of q⁻² in the unit.
3. Spend the next effort on the ruled E₀ links (the tower mode k = 1 and the class unit), because they limit the resolution more than any vertex choice does.
4. Retire the column to fsh-guts. Not recommended: it is still the best-scoring reading, and no result excludes it as an amplitude statement.

## E₀ links, first pass: all handedness of the cell sits in the unit (issue #12625)

Owner card 2026-12-07 00:58Z: "Label it + attack E0 links". This pass is exact algebra only, so no preregistration was needed: nothing is scored and nothing is selected. Lean `QOU/Nuclear/NeutronCellHandedness.lean` (generic commutative ring, lean-direct exit 0, sorry-free). Check `computations/probes/neutron_cell_handedness/{check.py,check_out.json}`.

Literature and corpus first: `2026-12-04-e0-tower-sum-filament-length.md` §4b. There the tower is the Frobenius self-pairing of the generator's jet expansion in `Δ₋ = ℏ_q`, the coordinate where every jet level is populated. Also `E0BraidClassUnit` (T12: U-1 = m_e/f, f the rewrite share) and beans qou-y3bm and qou-mc6a. PR 12585 (forward versus average step) works on the same step question from the p/n side.

**Result.** The scored per-state cell in electron units has the closed form

  Q/m_e = ([2]³/3)·ε_flavour(V³)·T/f = P(q)(q⁴+1) / (3q⁷(2q−1)) = S(q) / (1+ℏ_q),

with S = (P/q⁶)(q²+q⁻²)/3 bar-invariant (`polyP_palindromic`, `cell_eq_invariant_div`). It agrees with `derived_masses.q_beta_scored_mev` at the proton pin to working precision (|ε| is used there, since P < 0 on (1, 23/20]).
- The flavour split and the per-state factor carry **no** handedness: ε_flavour is exactly bar-odd, [2]³/3 is bar-invariant, and the (q − q⁻¹) of ε cancels against the one in f.
- The **only** handed factor is 1/(1+ℏ_q) = q/(2q−1) = 0.909850 at q₀. It is the product of the q⁻¹ in 1/f (since 1/f = q⁻¹·(q²+q⁻²)/(q − q⁻¹)) and the tower 1/(1 − ℏ_q²) in the backward step. Its bar image is 1/(2 − q), which is the same tower in the forward step Δ₊.
- So the two "E₀ links" (the class unit and the tower coordinate) are one handed choice: the unit is read in the backward step Δ₋. The wired column multiplies this by a further q⁻²·[2]²/4 (T3 above), so the cell's handed content would become q⁻²/(1+ℏ_q).

**What this narrows.** The open E₀ question is now a single statement: why the unit of the β-decay channel is read in the backward step Δ₋ (the full-tower coordinate), with handed content exactly 1/(1+ℏ_q). The static reading of the wired column needs that handed content to be q⁻²/(1+ℏ_q), and no corpus step gives an extra q⁻². Not tested, and left for a preregistered next pass: whether any corpus object gives the unit a handed content other than 1/(1+ℏ_q).

## E₀ links, pass 2: handedness of every corpus unit form (preregistered)

Preregistration `computations/probes/neutron_unit_handedness/PREREGISTRATION.md`, pushed before the probe (branch `claude/neutron-unit-handedness-pass2-1796606274`, commit e4e3bbdc2e2, carried here as 160fecdccca). Probe and result: `computations/probes/neutron_unit_handedness/{probe.py,result.json}`. The decomposition audit's numeric grids (P2 step choices, P4 including 1/q²) are dead routes and were not re-scored.

Bar ratio ρ_U = U(q)/U(1/q), up to sign. The canonical unit has ρ = q(q−2)/(2q−1). The wired column needs ρ·q⁻⁴.

| test | prediction | result |
|---|---|---|
| T1: ρ of order-zero, tower-summed, class unit, canonical; the tower in Δ₋, Δ₊ and h; τ_e; framing q^(−2w), w = −2..2 | no unit form or step gives the needed ratio; only writhe w = +1 gives q⁻⁴ | **holds.** Ratios: order-zero −q⁻³, class unit −q⁻², tower in h 1 (bar-invariant), τ_e q⁶. **Only the framing shift w = +1 supplies q⁻⁴.** No unit form or step choice does. |
| T2: given w = +1, the invariant remainder R = F_req·q₀² = 1.016378 against ([2]/2)^a([3]/3)^b, a, b ∈ {0..3} | dense family, hits at about the decoy rate | **5 hits within 1 %; decoy rate 3.25 per target.** Null, as predicted. The nearest is ([2]/2)³ at +0.0056 %. Then [3]/3 at −0.18 %, ([2]/2)([3]/3) at +0.37 %, and ([2]/2)² (= the wired column) at −0.54 %. |
| T3: corpus writhe difference between the β channel and the electron class | report | `def:beta-decay-skein`: β⁻ inserts T₃,₅ = (σ₀σ₁)⁵ (10 positive crossings) = e⁻ (3) plus a positive residue of 7. β⁺ is the mirror with q ↔ q⁻¹, which **supports premise R** (reversal = bar). The stated writhe difference is 7 (or 10), **not 1**, so no corpus object gives the β unit exactly one extra unit of framing. |

**What this says.**
1. Of every corpus unit form and step choice, only a framing shift of writhe +1 can carry the handed part of the wired column. No corpus object states a writhe difference of 1 for the β channel. The one stated, T₃,₅ against e⁻, is 7.
2. The near-exact value q⁻²·([2]/2)³ (F = [2]³/(8q²), +0.0056 % from F_req, about 56 ppm) is a **hit in a dense family at the decoy rate**. It is not selected. The chance of landing that close is about 2 % per family, and many families have been scanned on this lead, so the look-elsewhere effect is large. It also sits far below the resolution set by the ruled E₀ links (1 % to 7.5 %, section B). It is recorded so that a future derivation of a writhe-1 framing can be tested against it. It is not wired, and it is not a candidate row.
3. The E₀ question is now reduced to one corpus-level statement: **is there a reason the β-decay unit is read with one more unit of framing than the electron class?** Without one, the handed part of the wired column has no static home in the corpus.

## E₀ links, pass 3: framing placements (preregistered) and the owner's Dirac and pressure seeds

Preregistration `computations/probes/neutron_unit_framing/PREREGISTRATION.md` (commit e5b202e9882, pushed before the probe). Result `computations/probes/neutron_unit_framing/result.json`.

| placement of the framing a = q⁻² in the electron split | class-invariant (2-braid = 3-braid) | unit multiplier | bar ratio |
|---|---|---|---|
| P0 global a^w(β) (corpus) | yes | 1 | 1 |
| P1 term-by-term a^w(term) (framed skein) | yes | 2q⁴/(q⁴+1) = 1.2057 | q⁴ |
| P2 rewrite term unframed | **no** | (excluded) | |
| P3 free term unframed | **no** | (excluded) | |
| P4 no framing | yes (equals P0, because a global factor cancels in the share) | 1 | 1 |

Predictions: P0 and P1 are class-invariant (held). P2 and P3 are not (held). P4 is not (**failed**: a uniform framing cancels in the share f, so P4 = P0). No admissible placement gives the needed q⁻² shift (held). **P1 shifts the unit by exactly one unit of writhe, but with the wrong sign** (bar ratio q⁴, multiplier +20.6 %). Its inverse (q⁴+1)/(2q⁴) is exactly the composed-rapidity reading (+0.54 % from F_req). So the framed-skein placement is the composed column run backwards. This is recorded as an observation, not a derivation.

**Owner seeds (2026-12-07 01:25 to 01:28Z, verbatim):** *"The ride one should come from the Dirac operator"*, *"It's what's gone up the tower that wants to come back down"*, *"the rate at which it comes down should be related to the quantum pressure … I just think it is a result of the pressure not being zero"*, *"That way we can divide by the pressure and then we've got a way to get the rate of decay"*. Exact facts that bear on them (sympy; corpus Lean cited):
- `def:categorical-dirac-operator`: 𝒟 = q⁻¹∇ + ℏ_q ι_ξ∇. Its square has weights q⁻² (X², horizontal), 2q⁻¹ℏ_q (mixed) and ℏ_q² (Y², Reeb), and they sum to 1 (`prop:dirac-power-expansion`). **The X² weight q⁻² equals the convention-D framing variable a**, which is the handed shift the wired column needs. **The Y² weight ℏ_q² is the ratio of the E₀ tower** (Σ ℏ_q^{2n}). So "up the tower" is the Y² weight, and "back down" through X² carries q⁻².
- `prop:tower-quantum-pressure`: the bulk pressure of the sl₂ fusion graph is P = [2] − 2 = (q−1)²/q = ℏ_q²·q (Lean `qp_fusion`). **P = 0 exactly when q = 1**, so a nonzero pressure gives q ≠ 1 as a result. Habbestad–Neshveyev Lemma 1.4 (PR #12600): a uniform weight on C² forces [2] = 2, i.e. P = 0. So **the uniform vertex state is the zero-pressure state**.
- **Dividing by the pressure:** E₀ = m_e/(q(q−1)) = m_e·(q⁻¹ℏ_q)/P exactly. The order-zero unit is the D² mixed weight (per term) divided by the pressure.
- In terms of P, the near hits are q⁻²·(1 + κP + O(P²)): the product reading has κ = 1, the composed reading κ = 2, and q⁻²([2]/2)³ has κ = 3/2. The target gives κ = (F_req q² − 1)/P = 1.503. Selection flag: this was read off after the T2 scan of pass 2.

## Pass 4: the excited electron and the pressure (preregistered)

Preregistration `computations/probes/neutron_excited_electron/PREREGISTRATION.md` (commit e8d4f5ca33e, pushed before the probe). Probe and result: `computations/probes/neutron_excited_electron/{probe.py,result.json}`. Lean `QOU/Nuclear/NeutronPressureUnit.lean` (sorry-free, generic ring): `pressure_mul` (qP = (q−1)²), `pressure_eq_zero_iff` (P = 0 ⟺ q = 1 for q > 0), `dirac_weights_sum`, `e0_eq_mixed_over_pressure` (E₀/m_e = q⁻¹ℏ_q/P).

**Step 0 (operation that raised the electron).** V = σ₀σ₁⁻¹ = T₀₁ − hT₀ exactly: a degree-raising part plus −h times a degree-lowering ("derivative") part. The prediction that **the electron word T₀₁₀ appears in V² with coefficient −h failed as stated**. Its net coefficient is **0** in V, V² and V³. Term by term in V² (step 0b, added after the run and reported as found):
- raise² (T₀₁T₀₁) contributes **+h·e⁻**, so the electron is made by what goes up;
- the mixed or derivative term −h(T₀₁T₀ + T₀T₀₁) contributes **−h·e⁻**;
- lower² contributes none.

So two γγ steps create the electron and its negative in two different terms, and they cancel. This is the "adding zero in a clever way" of the owner ruling of 2026-11-29 (virtual subwords, PR #10328), now exact for the electron in V². Its amplitude h = q − q⁻¹ satisfies h² = P(P + 4), so **the virtual electron pair is nonzero exactly when the pressure is**. A reading (not derived) in the owner's terms: β⁻ is the step in which the raised +h·e⁻ is released and the −h·e⁻ stays absorbed in the derivative term.

**Step 3 (second anchor).** Both predictions held.
- Bound β⁻ table (1009 transitions, ruled masses): the medians are 84.48 % to 84.81 % across the variants. The spread is **0.33 points**, against 82 % from the scored cell, so this table is binding-dominated and cannot separate κ.
- τ_n reads Δ = m_n − m_p, with d ln f/d ln Δ = 6.54. It ranks the variants exactly as m_n does: q⁻²([2]/2)³ gives τ_n −0.02 %, the product +2.15 %, the composed −2.10 %, and q⁻² alone +6.6 %. It is the **same datum**, not an independent anchor.
- κ needed = 1.50298. q⁻²([2]/2)³ (κ = 3/2) is +0.0056 % from F_req. This is still the post-hoc hit of pass 2, with a selection flag, and it is not wired.

**Conclusion of pass 4.** The owner's picture now has exact anchors in the corpus:
- the 𝒟² weights: up ℏ² (the tower) and down q⁻² (the framing a);
- the pressure: P ≠ 0 ⟺ q ≠ 1, the uniform state is the P = 0 state, and E₀ = m_e·q⁻¹ℏ/P;
- the γγ step: V = raise − h·lower, and in V² the electron is ±h·e⁻, split between the raise² and derivative terms.

No independent anchor in the corpus separates κ = 1, 3/2 and 2. The neutron gives one constraint, κ ≈ 1.503. A derivation must fix κ from the model, for example one pressure factor [2]/2 per strand released in the de-excitation. It cannot be selected from the data.

## Pass 5: κ from the release of the raised strands

Preregistered in `computations/probes/neutron_kappa_decay/PREREGISTRATION.md` before any
computation. Probe: `computations/probes/neutron_kappa_decay/probe.py`, result `result.json`.
Lean: `QOU/Nuclear/NeutronStrandRelease.lean` (sorry-free).

**Rule.** Each strand raised by `V = σ₀σ₁⁻¹` releases one factor `[2]/2 = 1 + P/2` as it
comes back down. The number of raised strands is read from the braid word: the support of
the permutation of `V` in `S₃`.

**Results.**

| Check | Outcome |
|---|---|
| Strands moved by `V` (3-cycle `s₀s₁`) | 3 (Lean `v_perm_moves_all`); `V³` returns all (`v_perm_cube`) |
| κ, first order | 3/2 exactly (`release_cube`); exact form `3/2 + 3P/4 + P²/8` |
| κ needed (comparison only) | 1.50298357 |
| κ effective at q₀ | 1.50818749 |
| Residual vs F_req, 3 strands | +0.0056 % (P3, ≤ 0.01 %: passes) |
| Residual for 1, 2, 4, 6 strands | −1.08 %, −0.54 %, +0.55 %, +1.65 % |

**Status.**

- The count 3 is now a consequence of the braid word, not of the target. Every 3-cycle in
  `S₃` moves three strands, though, so the count is not a sharp test of `V` in particular.
- The per-strand factor `[2]/2` remains a postulate. A natural reading is the ratio of the
  quantum loop value `[2]` to the classical value 2 (the `P = 0` state). This is offered as a
  reading, not a derivation.
- The needed κ lies between the first-order value 3/2 and the full cube. The residual,
  +0.0056 %, is about 50 times the experimental uncertainty of `Q = m_n − m_p − m_e`.
  So the rule is a near hit, not a match at experimental precision.
- Classification: **conditional**, on the per-strand release postulate.

## Pass 6: [2]/2 per strand as a loop-value ratio

Preregistered in `computations/probes/neutron_loop_release/PREREGISTRATION.md` before any
computation. Probe: `computations/probes/neutron_loop_release/probe.py`, result `result.json`.
Lean: `QOU/Nuclear/NeutronLoopRelease.lean` (sorry-free).

**Reading.** V³ returns every strand: perm(V³) = id has 3 cycles, while perm(V) has 1. The
returned identity closes to three loops. Each loop has quantum dimension [2] = 2 + P and
classical value 2. The release factor is then qtr(1₃)/tr_cl(1₃) = ([2]/2)³. The excess per
loop is exactly P/2 (`two_eq_two_add_pressure`). The quantum dimension splits over the
irreducibles as [2]³ = [4] + 2[2] (`two_cube_eq_irreps`).

**Results.**

| Check | Outcome |
|---|---|
| C1: cycles of perm(V³) | 3 (perm(V) alone: 1, which would give κ = 1/2 and −1.08 %) |
| C2: cell normalisation | The per-state ruling (2026-12-05) already multiplies by [2]³/3. The reading adds a second [2]³, so the corrected cell carries [2]⁶ |
| C3: decoy family, 55 products of [n]/n (n = 2..6, up to 3 factors) × q⁻² | 1 hit within 0.01 % (([2]/2)³, +0.0056 %); next closest [3]/3 at −0.18 %; chance estimate ≈ 0.03 hits |

**Status.**

- The per-strand factor is no longer a free postulate. It is the quantum-to-classical ratio
  of the loop value, and its excess is the pressure. The remaining modelling step is L3:
  that the release multiplies the cell by this ratio.
- C2 is the open question. The cell would then carry [2]⁶ = (qdim of the 3 strands)², a
  squared-dimension weight of the kind state sums use. Whether that is a natural weight or a
  double count of the per-state normalisation must be settled before any content changes.
- The decoy family was chosen after pass 5 found the hit, so the chance estimate is a guide,
  not a test.
- Classification: **conditional**, on L3 and on resolving C2.

## Pass 7: is the [2]⁶ a natural weight or a double count?

Preregistered in `computations/probes/neutron_two_six/PREREGISTRATION.md` before any
computation. Probe: `computations/probes/neutron_two_six/probe.py`, result `result.json`.
Lean: `QOU/Nuclear/NeutronReleaseClassical.lean` (sorry-free).

| Test | Outcome |
|---|---|
| D1: classical value with the release | 2, the same as the ruled per-state value. The release factor tends to 1 at q = 1 (`corrected_classical_value`) |
| D2: per-state factor | [2]³/3 = (8/3)·([2]/2)³ (`per_state_split`). The ruled per-state value already holds one ([2]/2)³ |
| D3: q⁻²·([2]/2)^k against the share × 8/3 cell, k = 0..9 | only k = 6 within 0.01 % (+0.0056 %); k = 5, 7 miss by ∓0.54 % |

**Verdict.**

- **Not a double count of the normalisation.** The release leaves the classical value and the
  constant 8/3 unchanged. It is a pure q-deformation.
- **The same ratio appears twice.** Relative to the share with its classical constant, the
  corrected cell carries ([2]/2)⁶. One ([2]/2)³ comes from the per-state ruling, which
  divides a quantum trace by the classical dimension 3. The other comes from the strand
  return. The data fix only the total power 6. They cannot tell whether these are two separate
  operations or one ([2]/2)⁶ with another origin. That is a modelling choice for the owner.
- The power scan is the same near hit as pass 5, seen from a different normalisation. It is
  not new evidence.
- Classification: **conditional**, on L3 (pass 6) and on the owner's reading of the two
  ratios.

## Pass 8: one cause for ([2]/2)⁶

Preregistered in `computations/probes/neutron_one_cause/PREREGISTRATION.md` before any
computation. Probe: `computations/probes/neutron_one_cause/probe.py`, result `result.json`.
Lean: `QOU/Nuclear/NeutronDoubledPerState.lean` (sorry-free).

| Test | Outcome |
|---|---|
| T1: S2, the per-state rule applied once on W ⊗ (V^{⊗3})* | exactly ε_share·[2]⁶/24 (`doubled_eq_share`); residual +0.0056 % |
| T2: S1, the squared-dimension (Plancherel) weight [4]² + 2[2]² over 24 | not [2]⁶; residual +2.39 %. The data separate S1 from S2 |
| T3: classical value of S2 | 8/3 at q = 1, so the cell's classical value stays 2 (`doubled_classical`) |
| T4: corpus | No β or mass trace over a doubled space. The only Hilbert–Schmidt uses (`hecke-branching-trace-decomposition`, `operator-valued-magnitude-budget`) are classical operator norms. S2 is a new step, not a reuse |

**Verdict.**

- **One cause exists.** The ruled per-state rule (quantum trace ÷ classical dimension), applied
  once on the sector together with the conjugate of the three returned strands, gives the
  whole ([2]/2)⁶. The two ([2]/2)³ of pass 7 are then one step, not two.
- The doubled space is the virtual pair of pass 4: three strands raised, three conjugate
  strands returned. Its size 3 is fixed by the braid word, not by the data.
- The squared-dimension (Plancherel) reading is ruled out (+2.39 %).
- **Still a modelling step.** Taking the per-state expectation on W ⊗ (V^{⊗3})* rather than on
  W is new to the corpus. The near hit is +0.0056 %, about 50 times the experimental error.
  Classification: **conditional**, on the owner accepting the doubled space.

## Pass 9: three derivation attempts in parallel (A rate, B q⁻², C E0)

The owner chose "try all", so three helpers ran in parallel. Each wrote a preregistration
before computing. The preregistrations sit beside each probe; they were committed together
with the results, so their order is as recorded by the helpers.

**Vertex spectrum (shared input).** V = σ₀σ₁⁻¹ = T₀T₁⁻¹ in H₃(q).
- Characters: 1 (trivial), 1 (sign), −1 − h² (2-dim, det 1).
- In the 2-dim block, V has eigenvalues e^{±iθ} with 2cos θ = −1 − h², h² = P(P+4).
- qtr(V) = [2]: its closure is the unknot.
- qtr(V³) is the Borromean rings: qtr(V³) − [2]³ = −(q−1)⁴(q+1)⁴(q²+1)(q²−q+1)(q²+q+1)/q⁷.
- The over-rotation satisfies 4sin²(δ/2) = 2 − tr V³ = h⁴[3] = P²(P+4)²[3].

### 9A: does "rate = |amplitude|²" derive the doubled space? No.
Probe `computations/probes/neutron_rate_9a/`. Lean `NeutronRateDoubled.lean`.

| Conjugate leg Y on W ⊗ (V^{⊗3})* | Residual | Status |
|---|---|---|
| (a) Y = 1, the classical permutation return | +0.0056 % | passes, but Y is a choice |
| (b) Y = V³, the quantum return (Borromean) | −0.138 % | the natural leg; misses |
| (c) Y = bar(V³) | −0.138 % | same as (b): the closure is amphichiral |
| (d) the literal quadratic rate \|ε\|² | −79.5 % | fails; the scored cell is linear in ε |
| (e) W ⊗ W* with Y = 1 | −11.4 % / +9.2 % | fails |

The rate argument motivates doubling the space but does not fix the leg. The hit needs the
classical return Y = 1.

### 9B: is q⁻² derivable from V's eigenweights? Narrowed, not derived.
Probe `computations/probes/neutron_qinv2_9b/`. Lean `NeutronQInvTwo.lean`.

- V is conjugate to its bar image and to V⁻¹, so every class function of V is bar-invariant.
  q⁻² is not bar-invariant, so **no spectral datum of V can give q⁻²**.
- Two mechanisms give exactly q⁻²: the one-sided vertex q⁻¹J applied at both vertices of the
  pair, and the X² weight of 𝒟². Both are the same monomial as the framing a, so they are not
  independent support. Each still needs one handedness bit and the count 2.
- Decoy family: 675 members × ([2]/2)³. Only q⁻² lands within 0.01 %; the chance estimate is
  0.016. The family was built after the hit, so this is a guide only.

### 9C: E0 from conservation at the β vertex. No new piece derived.
Probe `computations/probes/neutron_e0_9c/` (with RESULT.md). Lean `NeutronE0Conservation.lean`.

- **1/(q(q−1)) = q⁻¹ħ/P stays posited.** It has a simple pole at q = 1. Every
  "3 strands × P/2 × Dirac weight" candidate vanishes there instead, to order 2–4.
- **Tower factor 1/(1−ħ²) = 1/(q⁻² + 2q⁻¹ħ)**, exactly one over the 𝒟² "down" weights. Finite
  truncations are exact: (q⁻² + 2q⁻¹ħ)·Σ_{n<N}ħ^{2n} = 1 − ħ^{2N}. This is a renewal reading
  (the chain stays up with weight ħ²). V itself supplies no decay ratio, so "one V-cycle is one
  𝒟² step" remains an assumption.
- The over-rotation δ is the existing word correction (the −0.194 % term), not the scale. δ is
  not a rational function of q.
- The m_e unit is unchanged (CAL-1, U-1).

**Note on F_req.** The helpers compute F_req = 0.8249468667, against 0.824946708 quoted in
pass 1. That is a relative difference of 1.9e-7, from a different input value. No residual
in this audit changes at the quoted precision.

**Status after pass 9.**
- Conditional on two bits:
  - the conjugate leg is the classical return (9A);
  - the handedness of q⁻² (9B).
- E0 remains the `DecayEnergyScale` conjecture. Its tower factor now reads exactly as a 𝒟²
  renewal sum.

## Pass 10: q⁻² as the framing of the emitted antineutrino

Preregistered in `computations/probes/neutron_antineutrino_framing/PREREGISTRATION.md` before
any computation. Probe `probe.py`, result `result.json`. Lean
`QOU/Nuclear/NeutronAntineutrinoFraming.lean` (sorry-free).

**Reading.**
- β⁻ emits the antineutrino K_{0_1}^σ (`def:beta-decay-skein`).
- ν_L and ν_R^σ differ only by framing (`knot-notation-convention`).
- The right-handed antineutrino carries one right-handed curl, f = +1. Its convention-D framing
  factor is a = q⁻² (`def:mass-identity`).
- β⁺ emits ν_L (f = −1, factor q²). The two factors are bar images and multiply to 1
  (`mirror_product`, `bar_swaps`). This is the decay-reversal consistency of pass 1.

| Check | Outcome |
|---|---|
| C1 mirror consistency | holds exactly |
| C2 framing f = −3..3, × ([2]/2)³ | only f = +1 within 0.01 % (+0.0056 %); f = 0 is +23 %, f = 2 is −19 % (known from pass 2; completeness only) |
| C3 other writhe counts in the skein (T_{3,5}: 10, e⁻: 3, residue: 7) | all miss by more than 34 % |

**Status.**
- The handedness bit is now read from corpus definitions: the β⁻ product is the right-handed
  antineutrino. It is not chosen by the data, and it agrees with pass 9B's one-sided vertex
  q⁻¹J and with the owner's 2026-12-05 positive-crossing ruling.
- **Still assumed:**
  - A1: |f| = 1. The corpus says framing distinguishes ν from ν^σ but gives no value; 1 is
    the minimal choice.
  - A2: the emitted antineutrino's framing factor multiplies the released energy
    (placement).
- This does not conflict with pass 3, which ruled out framing placements on the cell's own unit
  forms. The antineutrino is a separate emitted component.
- Classification: **conditional** on A1, A2 and the classical conjugate leg (pass 9A).
- **Superseded in part by pass 11:** the sign argument "right-handed, f = +1" conflicts with the
  corpus word ν̄ = σ₁⁻¹ and is withdrawn.

## Pass 11: the antineutrino framing from the corpus words

Preregistered in `computations/probes/neutron_framing_size/PREREGISTRATION.md` before any
computation. Probe `probe.py`, result `result.json`. Lean `NeutronAntineutrinoFraming.lean`
(`writhe_nubar`), sorry-free.

**Corpus words.**
- `ChiralFermionBraidWords.lean` gives ν_e = σ₁ and ν̄_e = σ₁⁻¹, both closing to the unknot, with
  derived writhes +1 and −1. This agrees with the owner's 2026-12-03 ruling (positive crossings
  are matter).
- `TwistChargeAnomalyReduction.lean` reads `def:neutrino-knot` as the empty word (w = 0). The two
  readings conflict; this is a corpus inconsistency for the owner.

| Reading of the β⁻ factor | Factor | Residual |
|---|---|---|
| direct, a^{w(ν̄)} | q² | +51.8 % |
| carried away, a^{−w(ν̄)} | q⁻² | +0.0056 % |
| empty word, w = 0 | 1 | +23.2 % |

**Status.**
- **Size derived.** |w(ν̄)| = 1 under the braid-word reading.
- **Pass 10's sign argument is withdrawn.** The corpus ν̄ has writhe −1. The hit needs the
  carried-away reading: the vertex keeps the framing the antineutrino takes away. That is a
  placement choice, replacing pass 10's R2 and A2 with one assumption. The β⁺ factor is then q²,
  the bar image (H3).
- **Stronger route from a sibling thread ("Map the open problems").** With K = diag(q, q⁻¹), as
  convention D forces, the p → n transition operator satisfies K F K⁻¹ = q⁻² F. So the pivotal
  trace of the transition carries q⁻², with its direction fixed by the owner's 2026-12-05 label
  ruling and no framing placement needed. The Lean statement is owned by that thread and is cited
  here when it lands.
- Classification: **conditional**, on the placement (or on the K–F reading, pending its Lean
  statement) and on the classical conjugate leg (pass 9A).

## Pass 12: the K F K⁻¹ route on the doubled space

Preregistered in `computations/probes/neutron_kfk/PREREGISTRATION.md` before any computation.
Probe `probe.py`, result `result.json`. The identity K F K⁻¹ = q⁻² F is owned by the
"Map the open problems" thread; it is cited here, not restated in Lean.

| Transition placement on W ⊗ W* | Ad(K) weight | Residual (with ([2]/2)³) |
|---|---|---|
| F ⊗ 1 (one leg) | q⁻² | +0.0056 % |
| F ⊗ F* (dual transpose on both legs) | q⁻⁴ | −18.8 % |
| F ⊗ F† = F ⊗ E (Hermitian, the literal \|amplitude\|²) | 1 | +23.2 % |
| E ⊗ 1 (β⁺) | q², the bar image of β⁻ | — |

**Prediction check.** K1 predicted that 1 ⊗ F* would weigh q². It weighs q⁻²: adjoint weights
survive the dual transpose. So that prediction failed. The cancellation predicted for "both legs"
holds only for the Hermitian conjugate F† = E.

**Status.**
- With the 2026-12-05 label ruling, β⁻ is F, so q⁻² is the adjoint weight of the transition.
  No framing placement is needed, and pass 11's "carried-away" choice is retired in favour of
  this reading.
- **The two open bits merge into one condition: the transition acts on one leg of the doubled
  space.** The other leg is the classical return (pass 9A, Y = 1). Both-leg placements miss by
  about 19–23 %.
- Classification: **conditional**, on that one-leg condition, plus the per-state rule and E0.

### Pass 12 addendum: the sibling's K–F file, and three risks

The identity is now in Lean in PR #12833, `QOU/Nuclear/PivotVertexCommutation.lean`:
`QOU.Nuclear.PivotVertex.pivot_conj_lower` (K F K⁻¹ = q⁻² F), `pivot_conj_raise` (K E K⁻¹ = q² E),
`bar_lower_eq_raise_coeff` (β⁺ is the bar image of β⁻), `pivot_trace_three` (tr K^{⊗3} = [2]³) and
`identity_trace_three` (= 2³). Our doubled-space weights are in `NeutronTransitionLegs.lean`
(`one_leg`, `dual_both_legs`, `hermitian_both_legs`, `ad_kron`), sorry-free.

That thread's audit (`docs/audits/2026-12-07-weak-vertex-pivot-audit.md`) flags three risks:

1. **Side.** Placing β⁻ as E instead of F changes the factor by q⁴. The owner's 2026-12-05
   label ruling fixes β⁻ = F, so this is settled by an existing ruling, not by the data.
2. **`NeutronStaticReading.static_factor_bar_invariant`.** That theorem assumes the SAME factor
   G multiplies both β⁻ and β⁺ (a static factor), and concludes that G is bar-invariant. The K–F
   weight is directional: β⁻ carries q⁻² and β⁺ carries its bar image q² (`bar_lower_eq_raise_coeff`).
   So the theorem's hypothesis does not apply, and decay reversal holds as bar covariance. This
   is consistent with pass 1, which found that the reversal-consistent handedness sits in
   direction-dependent pieces.
3. **Double count with E0.** The canonical E0 = m_e(q⁴+1)/(q²(q²−1))/(1−ħ²) has a 1/q² in its
   written form. Whether that is "the same" q⁻² depends on how the unit is factorised:
   (q⁴+1)/(q²(q²−1)) = (q²+q⁻²)/(q²−1) carries no separate q⁻². **This stays open.** A test
   would need a reading of the class unit that separates a transition weight from a bar-even
   core. None is attempted here.

## Pass 13: does E0 already count the transition q⁻²?

Preregistered in `computations/probes/neutron_e0_double/PREREGISTRATION.md` before any
computation. Probe `probe.py`, result `result.json`. Lean `QOU/Nuclear/NeutronE0Handedness.lean`
(sorry-free).

| Test | Outcome |
|---|---|
| D1: framing in the class unit | **holds.** In the framed lift f = hz/(hz + 1), and ∂f/∂a = 0: the framing cancels between rewrite and free parts (`rewrite_fraction_frame_free`) |
| D2: tower factor T = q²/(2q−1) | **holds.** Its bar ratio q³(2−q)/(2q−1) is not a monomial, so no hidden q^{∓2} |
| D3: bar ratio of the class unit m_e/f | **FAILED.** Predicted 1, found −q⁻². In fact 1/f = q⁻¹·(q² + q⁻²)/(q − q⁻¹), q⁻¹ times a bar-odd core (`class_unit_monomial`). `rewrite_fraction_even` means even under q ↦ −q, not bar-invariant; I misread it |
| D4: counterfactual | if E0's q⁻¹ were half of the transition weight, the cell would need only one more q⁻¹: +11.0 %, a miss. The data need the full q⁻² on top of E0 |

**Verdict.**
- E0 carries no framing weight (D1) and no hidden q^{∓2} in its tower (D2). So the K–F q⁻²
  is **not counted twice as such**.
- E0's class unit does carry **one q⁻¹** of handedness (D3). It comes from h and z, the rewrite
  and free parts of the electron's class mass, not from the framing.
- Whether that q⁻¹ is one of the two one-sided vertex factors q⁻¹J of pass 9B is open. If it is,
  the total vertex content of the cell would be q⁻³ rather than q⁻². The data accept the cell
  only with q⁻² on top of this E0 (D4).
- Classification unchanged: **conditional**, now with a named sub-question, the q⁻¹ in E0.

**Detailed-balance reading (from the sibling thread's `lower_kms`, comparison only).**
tr(K F X) = q⁻² tr(K X F) is the KMS condition for the state tr(K ·). With the static split
Δ = 2E0 ln q (log chart), q⁻² = e^{−Δ/E0}, so the cell reads Q ≈ ([2]/2)³·Δ·e^{−Δ/E0}: the
split reduced by its own Boltzmann factor at scale E0.

## Pass 14: does the corpus word order make β⁻ vertex-first?

Probe `computations/probes/neutron_word_order/` (preregistered before running). Lean
`QOU/Nuclear/NeutronWordOrder.lean` (sorry-free, generic `CommRing` + `NoZeroDivisors`).

**Question.** Pass 12's q⁻² is the KMS factor tr(K F X) = q⁻² tr(K X F). It picks q⁻² over q²
only if the leg F is read *before* the vertex word. Does the corpus word N·β, with the forward-time
convention N29, fix that order?

**Results.**
- **W1 holds.** With the Jimbo Ř, every corpus word tested (V, V³, e⁻ = σ₀σ₁σ₀, T₃,₅, identity)
  commutes with K⊗K⊗K, and both tr(K₃ X F₁) and tr(K₃ F₁ X) are exactly 0. Lean
  `trace_equivariant_leg_zero` and `trace_leg_first_zero` prove this for any equivariant X and any
  leg with K A = c·A K, c − 1 not a zero divisor.
- **W2 holds.** The matrix element ratio ⟨out|K|out⟩/⟨in|K|in⟩ for F is q⁻² on every basis pair.
- **W3 holds.** Under the 2026-12-05 label ruling, n → p moves the converting strand from K = q to K = q⁻¹.

**Verdict.**
- The closed trace is **0 = 0**: it carries no ordering, so word order cannot make β⁻ vertex-first.
- The q⁻² survives only as K(out)/K(in), the pivot read on the **outgoing** state. That premise is
  the forward-time convention (N29, 2026-12-03 ruling), now named exactly. It is not derived from
  the braid word.
- Classification unchanged: **conditional**, with the premise sharpened from "vertex-first order"
  to "pivot on the outgoing state".
