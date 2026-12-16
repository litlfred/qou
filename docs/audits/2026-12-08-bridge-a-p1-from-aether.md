# Bridge A's P1 from the aether colimit

**Date:** 2026-12-08 · **Base:** main `0c251307f` · bean `qou-xp08` (structural gap 9)
**Lean:** [`QOU/MassTheory/BridgeAP1FromAether.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/BridgeAP1FromAether.lean),
[`QOU/MassTheory/BridgeAHeckeTypeFromFusion.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/BridgeAHeckeTypeFromFusion.lean),
[`QOU/MassTheory/BridgeAHeckeNStrand.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/BridgeAHeckeNStrand.lean),
[`QOU/MassTheory/BridgeAAetherInstance.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/BridgeAAetherInstance.lean)
(all sorry-free, no new axiom; axioms among `propext, Classical.choice, Quot.sound`)
**Earlier:** [`2026-12-07-bridge-a-one-postulate.md`](2026-12-07-bridge-a-one-postulate.md) (PR #13161),
[`2026-11-15-bridge-a2-lagrangian-kz.md`](2026-11-15-bridge-a2-lagrangian-kz.md) §P1,
aether colimit (PR #13145), aether network shunt (PR #13152),
`QOU/BraidsAndKnots/HeckeReebHolonomyLaplacian.lean`.

No measured value enters anything here. No content block changes. §5 is a proposal.

## 1. Result in one paragraph

P1 says the action's `n`-body sector is a factorizable local system on `Conf_n / S_n`. It has
three parts. **The algebraic part is now proved** from the aether colimit: level `n` of the
Temperley–Lieb tower `TL_∞ = colim TL_{n+1}(q + t)` carries the representation `σᵢ ↦ gᵢ = q − eᵢ`
of the Artin group, and every half-twist goes to the image of **one** two-body element under an
algebra map `TL_2 → TL_{n+1}`. The Hecke quadratic, and the two-idempotent shape that #13161
takes from Levelt–Deligne, follow from the loop relation `eᵢ² = (q + t)eᵢ`. **The topological
part is cited**: `B_n = π₁(Conf_n/S_n)` (Artin; Fox–Neuwirth) and the loop that rotates a cluster
once is the full twist `Δ²`. With it, the Reeb-loop holonomy of a cluster is `Δ²_k`, and on the
top channel it is `q^{k(k+1)}`. Drinfeld–Kohno is not needed for that reading.

**The identification is derived from the fusion rule** (§2b, owner "derive what you can",
2026-12-08). Read the `n`-body sector in the aether's own braided category `C` as
`End(V^{⊗n})`. Its braid action comes from the braiding. If `V ⊗ V` is two non-isomorphic simple
objects, each once (`V₁ ⊗ V₁ = V₀ ⊕ V₂`; for the `𝔰𝔩₃` fundamental `S²V ⊕ Λ²V`), Schur makes
`End(V ⊗ V) = K × K`. Then the braiding and both three-strand crossings satisfy one two-parameter
Hecke quadratic, and each crossing is an algebra image of the one two-body braiding. For
self-dual `V` the braiding lies in the span of `1` and the cup-cap, and the braid relation forces
the loop value to be `δ = q + t` and the braiding to be a scalar times `q − e`: the aether tower's
generator. **What is left** is the fusion rule itself, with semisimplicity, which is the
hypothesis of `thm:su2-emergence` and `thm:braiding-eigenvalue-extraction` (rank two from N46).
§2c extends all of this to every number of strands, so no Joyal–Street citation is needed.

## 2. Proved

All in `QOU.MassTheory.BridgeAP1FromAether`, over a commutative ring `K` with `q t = 1`.
`E i` is the generator `eᵢ` of `TLFin K (q + t) n` (`n` generators, `n + 1` strands).

| Statement | Lean |
|---|---|
| `gᵢ = q − eᵢ` has inverse `t − eᵢ` | `heckeGen_mul_inv`, `heckeGenInv_mul` |
| Hecke quadratic `(gᵢ − q)(gᵢ + t) = 0`, from `eᵢ² = (q+t)eᵢ` | `heckeGen_quad` |
| far commutation, braid relation, from the TL relations | `heckeGen_far_comm`, `heckeGen_braid` |
| with `u(q + t) = 1`: `Π₋ = u eᵢ`, `Π₊ = 1 − u eᵢ` complementary orthogonal idempotents and `gᵢ = qΠ₊ − tΠ₋` | `heckeGen_normalForm` |
| **P1, algebraic:** `BraidGroup n →* (TL_{n+1})ˣ`, `σᵢ ↦ gᵢ` | `monodromy`, `monodromy_σ` |
| **Cluster factorization:** `pairEmbed i : TL_2 →ₐ TL_{n+1}`, `e₀ ↦ eᵢ`, and `ρ(σᵢ) = pairEmbed i (g₀)` (one two-body element, trivial transport) | `pairEmbed`, `monodromy_local_factor` |
| the tower inclusion keeps `gᵢ`: a cluster's monodromy does not see the spectators added above | `incl_heckeGen` |
| the Artin full twist goes to `Δ² = (g₀⋯g_{n−1})^{n+1}` | `monodromy_fullTwist` |
| on the Jones–Wenzl projector `p_n`: `p_n gᵢ = q p_n`, so `p_n Δ² = q^{n(n+1)} p_n` | `jw_mul_heckeGen`, `jw_mul_heckeFullTwist` |

`#print axioms`: `heckeGen_quad` and `incl_heckeGen` use `propext, Quot.sound`. The others use
`propext, Classical.choice, Quot.sound`. No `Ring.inverse` in the new file, no field, no `exp`.

**Why the TL tower is the aether's.** #13145 defines the aether colimit as
`TL_∞ = colim_n TL_{n+1}(δ)` with a tracial Markov state (`MarkovColimitState.markovState_comm`).
#13152 proves that the Markov weights on its Bratteli diagram, the half-line, are forced to be
`[j+1]` at `δ = q + t` (`markov_weights_unique`, `tl_weights_unique'`), and that the aether
network is that half-line. So `δ = q + t` is the aether's loop value. The file uses nothing
beyond the TL relations at that value.

**What this changes in #13161.** Both of its cited inputs lose their role on this route. The
braid relations come from the TL relations, so Artin is needed only to read `B_n` as
`π₁(Conf_n/S_n)`, not to prove anything. The quadratic comes from the loop relation, so the
Levelt–Deligne normal form is not needed: `heckeGen_normalForm` gives its shape directly, with
`c = 1`.

## 2b. Proved: Hecke type in the aether's category, from the fusion rule

All in `QOU.MassTheory.BridgeAHeckeTypeFromFusion`. Part 1 is over any `K`-linear braided monoidal
category `C` (Mathlib's `Linear`, `MonoidalPreadditive`, `MonoidalLinear`, `BraidedCategory`),
`K` a commutative ring. Part 2 is in any `K`-algebra.

| Statement | Lean |
|---|---|
| in `A₂ ≃ₐ K × K`, every `c` has `(c − λ)(c − μ) = 0`, `(λ, μ) = φ c`, and `c = λΠ₁ + μΠ₂` with complementary orthogonal idempotents (no square root: both scalars are in `K`) | `quad_of_algEquiv_prod`, `normalForm_of_algEquiv_prod` |
| `f ↦ X ◁ f` and `f ↦ α⁻¹(f ▷ X)α` are `K`-algebra maps `End(X⊗X) → End(X⊗(X⊗X))` | `whiskerLeftAlg`, `conjWhiskerRightAlg` |
| **cluster factorization in `C`:** both three-strand crossings are these images of the one braiding `β_{X,X}` | `cross₀_eq`, `cross₁_eq` |
| **Hecke type from the fusion rule:** given `End(X⊗X) ≃ₐ K × K`, the braiding and both crossings satisfy `(σ − λ)(σ − μ) = 0` with the same `λ, μ`; with Yang–Baxter this is the two-parameter Hecke algebra `H₃(λ, μ)` | `braiding_quad`, `cross₀_quad`, `cross₁_quad`, `three_strand_hecke` |
| for TL elements and `g = a + bE`: `gᵢgⱼgᵢ − gⱼgᵢgⱼ = b(a² + abd + b²)(Eᵢ − Eⱼ)` | `kauffman_braid_defect` |
| **the loop value is forced:** braid relation, `b` a unit, `Eᵢ − Eⱼ` faithful on scalars ⟹ `a` a unit, `q = −ab⁻¹`, `t = −ba⁻¹` have `qt = 1`, `d = q + t`, and `a + bE = (−b)(q − E)` | `loopValue_of_braid` |

`normalForm_of_algEquiv_prod` uses `propext, Quot.sound`; the others `propext, Classical.choice,
Quot.sound`.

**What this answers.** #13161 §4.1 found that reading P1 off the braiding of `C` leaves "β_{V,V}
has two eigenvalues" posited, since `def:frobenius-hopf-aether` takes an arbitrary braiding. That is
now a consequence of the fusion rule: any braiding on a multiplicity-free two-summand `V ⊗ V`
is of Hecke type, with its two eigenvalues the two Schur scalars. And for `𝔰𝔩₂` the TL loop value
is not a second choice: the braid relation forces `δ = q + t`, so the cup-cap algebra of `C` is
the aether tower of §2, generated by `heckeGen q t` up to the scalar `−b` (the writhe
normalisation `c` of #13161).

**Relation to the corpus.** `thm:braiding-eigenvalue-extraction` states the same spectral step
in prose; its Lean `QOU.braiding_eigenvalue_extraction` rests on
`axiom spectral_decomposition_of_braiding`, whose hypotheses are bare `Prop`s, and
`QOU.Core.BraidingQuadratic` proves the quadratic over a field from `finrank = 2`. Part 1 is the
ring-first, braiding-carrying form, with the crossings and the cluster factorization. It could
back that block's Lean reference (owner's call; not applied).

**`𝔰𝔩₃`.** Part 1 covers the colour fundamental: `V ⊗ V = S²V ⊕ Λ²V` is two summands, so the
three-strand colour braid action is two-parameter Hecke with cluster factorization. Reached in §2f:
the `𝔰𝔩₃` analogue of §2, a tower with a Markov trace whose quotient is the `A₂` web (Kuperberg)
relations, and the Markov weights the colour rows would use.

## 2c. Proved: every number of strands

All in `QOU.MassTheory.BridgeAHeckeNStrand`, any braided monoidal category (Part 1) and any
`K`-linear one (Part 2). `tpow X n = X^{⊗(n+1)}`, bracketed to the right; the crossing of strands
`i, i+1` is `α⁻¹(β ▷ Y)α` for `i = 0` and `X ◁` the crossing one level down otherwise.

| Statement | Lean |
|---|---|
| Yang–Baxter on `X⊗(X⊗(X⊗Y))`, from Mathlib's `yang_baxter'` whiskered by `Y` (coherence by the `monoidal` tactic) | `first_braid_whiskered` |
| the first crossing commutes with `X ◁ X ◁ f` (interchange law) | `first_comm_whiskered` |
| braid relation and far commutation for the crossings on `X^{⊗(n+2)}`, every `n` | `crossN_braid`, `crossN_far` |
| **P1, topological half, every `n`:** `BraidGroup (n+1) →* Aut(X^{⊗(n+2)})`, `σᵢ ↦` crossing `i` | `monodromyN`, `monodromyN_σ` |
| **cluster factorization, every `n`:** each crossing is `ψ(β_{X,X})` for a `K`-algebra map `ψ : End(X⊗X) → End(X^{⊗(n+2)})` | `crossN_eq_algHom` |
| **Hecke type, every `n`:** with `End(X⊗X) ≃ₐ K × K`, every crossing satisfies `(σ − λ)(σ − μ) = 0` | `crossN_quad` |

Axioms: `propext, Classical.choice, Quot.sound`. So P1, read in the aether's category, is a
theorem for every `n`: a braid group representation on `V^{⊗n}`, factorizing through the one
two-body braiding, of two-parameter Hecke type once the fusion rule holds. The postulate class
of #13161 needs nothing else on this route except a Markov trace (the tower side, §2).

## 2d. Proved: the postulate class has an instance on the aether colimit

All in `QOU.MassTheory.BridgeAAetherInstance`, on `TL_∞ = colim TL_{n+1}(q + q⁻¹)`, `q : Kˣ`.
#13161 (merged) gave `BridgeAFactorizableAction` a two-eigenvalue toy model. This is the aether.

| Statement | Lean |
|---|---|
| the Markov state of any `MarkovTower (q + q⁻¹) ε` is an Ocneanu `MarkovTrace` on `TL_∞`: tower = level images, `gₙ = q − eₙ`, inverse `q⁻¹ − eₙ`, Markov parameters `q − ε`, `q⁻¹ − ε` | `aetherTrace` |
| the stable braid group `B_∞` (Artin presentation on `ℕ`) satisfies `ArtinBraidRelations` | `BraidInf`, `braidInf_artin` |
| `B_∞ →* TL_∞ˣ`, `σᵢ ↦ gᵢ` | `monodromyInf`, `monodromyInf_s` |
| **instance of `BridgeAFactorizableAction`**: monodromy as above, pair embedding `TL_2 → TL_∞` at strands `i, i+1`, one two-body element `g₀`, transport `1`, scalar `1` | `aetherFactorizable` |
| with `u[2] = 1`, the Levelt–Deligne normal form of the two-body element (derived) | `aether_levelt` |
| `heckeMonodromy_of_factorizable` applied: `HeckeMonodromy (aetherTrace MT) q ε'` for any shadow with `ε'(q) = 1` | `aether_heckeMonodromy` |
| non-vacuity: `spinMarkovTower` (any field, `[2] ≠ 0`) is a Markov tower it applies to | docstring |

Axioms: `propext, Classical.choice, Quot.sound`. On the aether colimit both cited inputs of #13161
(Artin, Levelt–Deligne) are proved, and every field of the postulate is constructed. The only
remaining content of Bridge A is the identification of §4, now split into the sibling items.

## 2e. Proved: the TL relations of the cup-caps, from rigidity, every `n`

All in `QOU.MassTheory.BridgeACupCapTL`. `V` self-dual: Mathlib's `ExactPairing V V`, with
`η : 𝟙 ⟶ V ⊗ V`, `ε : V ⊗ V ⟶ 𝟙` and the two zigzag identities. The cup-cap is `e = ε ≫ η`, and
`Eᵢ` is `e` on strands `i, i+1` of `V^{⊗(n+2)}`, by the same recursion as the crossings of §2c
(`localN`, with `crossN = localN β` by `crossN_eq_localN`).

| Statement | Lean |
|---|---|
| two-strand operators two or more strands apart commute (interchange), so `EᵢEⱼ = EⱼEᵢ`, `\|i − j\| ≥ 2` | `localN_far`, `cupCapN_far` |
| the zigzag identities give `(e ⊗ 1)(1 ⊗ e)(e ⊗ 1) = e ⊗ 1` and `(1 ⊗ e)(e ⊗ 1)(1 ⊗ e) = 1 ⊗ e` on `V^{⊗3}` (coherence by the `monoidal` tactic) | `cupCap_zigzag₁`, `cupCap_zigzag₂` |
| any three-strand relation of this shape lifts to every position on `V^{⊗(n+2)}`, so `EᵢEᵢ₊₁Eᵢ = Eᵢ` and `Eᵢ₊₁EᵢEᵢ₊₁ = Eᵢ₊₁` | `localN_word010`, `localN_word101`, `cupCapN_iji`, `cupCapN_jij` |
| in a `K`-linear category with loop value `η ≫ ε = d • 𝟙`: `Eᵢ² = d Eᵢ` | `cupCap_sq`, `cupCapN_sq` |
| with a Kauffman-form braiding `β_{V,V} = a + b e`, every crossing is `a + b Eᵢ` | `crossE_eq_skein` |
| **the loop value is forced, every `n`:** `b` a unit and `Eᵢ − Eᵢ₊₁` faithful on scalars ⟹ `a` a unit, `qt = 1`, `d = q + t`, every crossing `= (−b)(q − Eᵢ)`, `q = −ab⁻¹`, `t = −ba⁻¹` | `loopValue_cupCap` |
| in `A ≃ₐ K × K`, if the Schur scalars of `x` differ by a unit `u` and those of `c` by a unit `v`, then `c = a + bx` with `b = vu⁻¹` a unit (no fraction) | `span_of_algEquiv_prod` |
| **the Kauffman form from the fusion rule:** `End(V ⊗ V) ≃ₐ K × K`, with the Schur scalars of `e` and of `β` each differing by a unit, gives `β = a + be`, `b` a unit, and the conclusions of `loopValue_cupCap` for every `n` | `loopValue_cupCap_of_fusion` |

Axioms: `propext, Quot.sound` for `cupCapN_far`, `cupCapN_sq`; `propext, Classical.choice,
Quot.sound` for the rest. No braiding is used for the TL relations themselves; the braiding enters
only in `crossE_eq_skein` and `loopValue_cupCap`. So for every `n` the cup-caps of the category
generate a quotient of `TL_{n+2}(d)` in `End(V^{⊗(n+2)})`, and the crossings are `heckeGen q t`
of §2 up to the scalar `−b`.

**Instance: the TL category.** `QOU.MassTheory.BridgeACupCapTLInstance` checks that the
hypotheses of `loopValue_cupCap` hold in the braided TL category of PR #14263 (`TLCat K δ` with
`kaufBraided A hδ`, `δ = −(A² + A⁻²)`, one strand self-dual), over any commutative ring:
`tl_loop` (`η ≫ ε = δ`), `tl_cupCap` (`e = U₀`), `tl_skein` (`β = A + A⁻¹e`), `tl_faithful`
(`E₀ ≠ E₁` as diagrams), and `tl_loopValue` applies the theorem, returning `q = −A²`, `t = −A⁻²`,
`δ = q + t`, the Kauffman loop value. Non-vacuity over `ℚ` at `A = 2`. Axioms: `propext,
Classical.choice, Quot.sound`. So the hypotheses of §2e are consistent and met by a concrete
category; what the instance does not give is `Rep U_q(𝔰𝔩₂)` itself, which needs the monoidal
functor of #14263's M10.

## 2f. Proved: the `𝔰𝔩₃` tower with a Markov trace

The structural part is in [`QOU.MassTheory.BridgeASl3Tower`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/BridgeASl3Tower.lean)
(stage T2: no module, no matrix); the Jimbo realisation and the trace are in
[`HeckeTemperleyLieb.Sl3JimboTower`](../../folio/quantum-observable-universe/lean/HeckeTemperleyLieb/Sl3JimboTower.lean),
stated basis-free: `ρ_d` is an algebra map `H_n(q) → Module.End R V` on the function module
`V = (colour configurations) → R`, with no `Matrix` (owner ruling 2026-12-14). All over a commutative
ring `R` with `q qi = 1`, on the Iwahori–Hecke algebras `H_n(q)`. `q̄ = −qi`.

| Statement | Lean |
|---|---|
| the four-strand `q`-antisymmetriser `Alt₄ = Σ_{w∈S₄} q̄^{ℓ(w)} T_w`, written over `S₄/S_{1,2,3}` and over `S₄/S_{0,1,2}`; the two agree (twelve braid-word identities) | `alt4`, `alt4'`, `alt4_eq` |
| each `Fᵢ = 1 + q̄σᵢ` is a right factor of `Alt₄`, so `Alt₄(σᵢ + qi) = 0`, `i = 0, 1, 2` | `alt4_factor`, `alt4_absorb` |
| in any `R`-algebra with a separating family of three-colour columns on which `σᵢ` acts as `q` (equal neighbours) or `a·u c + u(swapᵢ c)`, `Alt₄` maps to `0`: equal neighbours die on `Fᵢ`, zero columns survive adjacent swaps, four strands in three colours reach equal neighbours in at most two swaps; no `[2]` is cancelled | `alt4_eq_zero_of_columns`, `adjEq_within_two_swaps` |
| the Jimbo representation over `Module.End`: `(σₖ f)(c) = j(cₖ, cₖ₊₁) f(c) + [cₖ ≠ cₖ₊₁] f(swapₖ c)` satisfies the quadratic, far-commutation and braid relations, so it is an algebra map from `H_n(q)` | `jEnd`, `jEnd_quadratic`, `jEnd_far`, `jEnd_braid`, `jHom` |
| the weighted diagonal trace `τ(A) = Σ_c q^{2|c|} A(δ_c)(c)` is a Markov trace on the image, for every `d ≥ 1`: `τ(1) = (1+…+q^{2d−2})^n`, `τ(xy) = τ(yx)`, `τ(ι x) = (1+…+q^{2d−2})τ(x)`, `τ(ι x·σ) = q^{2d−1}τ(x)`, `τ(ι x·σ⁻¹) = qi τ(x)` | `wtr`, `wtr_mul_comm`, `jTrace_one`, `jTrace_symm`, `jTrace_embed`, `jTrace_markov_pos`, `jTrace_markov_neg` |
| **`ρ₃(Alt₄) = 0`** (the Jimbo columns satisfy those hypotheses) | `jimbo_alt4_eq_zero` |
| the `A₂` quotient tower `H_{m+4}/⟨Alt₄⟩`, its inclusion, and `ρ₃` through it | `A2Quot`, `a2Embed`, `a2Lift`, `a2Jimbo` |
| **Markov trace on it:** `τ̄(1) = (1+q²+q⁴)^{m+4}`, `τ̄(xy) = τ̄(yx)`, `τ̄(ι x) = (1+q²+q⁴)τ̄(x)`, `τ̄(ι x·σ) = q⁵τ̄(x)`, `τ̄(ι x·σ⁻¹) = qi τ̄(x)` | `a2Trace`, `a2Trace_axioms` |
| colour weights `1, q², q⁴`; loop value `1+q²+q⁴ = q²[3]`; normalised parameters `[3]z₊ = q³`, `[3]z₋ = qi³` (the `𝔰𝔩_N` parameter of `tr_alt_slN` at `N = 3`) | `qDimPoly_three_eq_qint`, `markov_params_sl3` |
| block weights: `Λ²` gets `[2]e₂(1,q²,q⁴)`, `S²` gets `[2]h₂(1,q²,q⁴)`, the four-box column gets `0` | `twoStrand_block_weights`, `jTrace_alt4` |
| three boxes ([`Sl3ThreeBoxWeights`](../../folio/quantum-observable-universe/lean/HeckeTemperleyLieb/Sl3ThreeBoxWeights.lean)): `Sym₃ = Σ q^{ℓ(w)}T_w` and `Alt₃ = Σ (−qi)^{ℓ(w)}T_w` are the `S³` and `Λ³` blocks (every `σᵢ` acts by `q`, resp. `−qi`); `τ(Sym₃) = P·h₃`, `τ(Alt₃) = Q·e₃`, and `PQ·1 − Q·Sym₃ − P·Alt₃` has trace `2PQ·s₍₂,₁₎`, at `(1,q²,q⁴)`, with `P = Σ q^{2ℓ(w)}`, `Q = Σ qi^{2ℓ(w)}` | `sym3_mul_σ`, `alt3_mul_σ`, `jTrace_sym3`, `jTrace_alt3`, `jTrace_hook3` |
| **uniqueness** ([`Sl3MarkovUniqueness`](../../folio/quantum-observable-universe/lean/HeckeTemperleyLieb/Sl3MarkovUniqueness.lean)), with `D·dinv = 1`: the Jimbo trace is Markov inside each algebra, `τ(xσ_k)·D = q⁵τ(x)` for `x` generated by `σ₀,…,σ_{k−1}`; every normalised, cyclic functional on `H_N(q)`, or on `H_{m+4}/⟨Alt₄⟩`, that is Markov with `z = q⁵·dinv` is `dinv^{N+1}τ`, resp. `dinv^{m+4}τ̄` (Jones normal form, `JonesNormalForm.markov_unique_of_adjoin_eq_top`) | `jTrace_markov_within`, `hecke_markov_unique`, **`a2_markov_unique`** |
| **faithfulness** ([`Sl3AltFirstColumn`](../../folio/quantum-observable-universe/lean/HeckeTemperleyLieb/Sl3AltFirstColumn.lean), the thin coordinate file [`Sl3AltBlockUnits`](../../folio/quantum-observable-universe/lean/BraidKnotOctonion/Sl3AltBlockUnits.lean), [`Sl3JimboFaithful`](../../folio/quantum-observable-universe/lean/BraidKnotOctonion/Sl3JimboFaithful.lean)), over a linearly ordered field with `q` not a root of unity: `ker ρ₃ = ⟨Alt₄⟩`. On a seminormal block with at least four rows, `Alt₄` fixes the column-superstandard matrix unit up to `χ(Alt₄) = (1+q⁻²)(1+q⁻²+q⁻⁴)(1+q⁻²+q⁻⁴+q⁻⁶) ≠ 0`, so every matrix unit of that block lies in `⟨Alt₄⟩` (Wedderburn, `heckeWedderburnF`); the normalised trace is the level-3 Wenzl trace (Markov uniqueness, `eq_wenzlWtrace_of_markov`), so `ker ρ₃` is the trace radical, which is the sum of the blocks with more than three rows (`JimboGL.jimbo_eq_zero_iff_rowCap_blocks_vanish`). No Murphy basis is used | `seminormalRep_altAt_mul_single`, `toA2_eq_zero_of_blocks`, `sl3MarkovFamily_eq_wenzl`, **`jHom_eq_zero_iff_toA2`**, **`a2Jimbo_injective`**, `jimboGL_eq_zero_iff_toA2` |

Axioms: `propext, Classical.choice, Quot.sound`; no `sorry`, no `native_decide`; no field except in the faithfulness row, which needs one for the Wedderburn blocks.

**Cited, not formalised.** Since `ker ρ₃ = ⟨Alt₄⟩` (proved above), `A2Quot` is the image of
`H_n` in `End(V)`; that image is Kuperberg's `A₂` web algebra on upward strands (Kuperberg,
CMP 180, 1996; Härterich, Arch. Math. 72, 1999; Du–Parshall–Scott, CMP 195, 1998). The block
weight `s_λ(1,q²,q⁴)` for every diagram with at most three rows (Wenzl, Invent. Math. 92, 1988)
is proved only for at most three boxes and the four-box column (the `(2,1)` weight through the trace of the complement of the two one-dimensional blocks, not through a primitive idempotent). Uniqueness of the trace on the tower is proved (`a2_markov_unique`); uniqueness of the
weights over the whole three-row Bratteli diagram, like `markov_weights_unique` for TL, is not.
`ker ρ₃ = ⟨Alt₄⟩` is proved over a linearly ordered field with generic `q` (faithfulness row);
over a general commutative ring it is open, and that version needs the Murphy basis (bean
`qou-phir`).

## 2g. Proved: the fusion rule with semisimplicity, from the cup and the cap

`QOU/MassTheory/BridgeAFusionSemisimple.lean` (2026-12-14) discharges the hypothesis
`φ : End(X ⊗ X) ≃ₐ[K] K × K` of `braiding_quad` and `crossN_quad`, ring-first.

* The cup-cap `e = ev ≫ coev` satisfies `e ≫ e = δ e` from `coev ≫ ev = δ • 𝟙`, so
  `TL₂(δ) → End(X ⊗ X)`, `e ↦ ev ≫ coev` is an algebra map (`cupCapAlg`).
* `TL₂(δ) ≃ₐ K × K`, `e ↦ (δ, 0)`, when `δ` is a unit (`tl2Split`, from
  `TemperleyLiebWedderburn.tl2AlgEquiv`), and over a domain only then
  (`isUnit_of_tl2_algEquiv`). Semisimplicity of the two-strand sector is the invertibility of
  the loop value; it is not a separate hypothesis.
* In the aether's TL category `TLCat K δ`: `endTwoSplit : End(2) ≃ₐ K × K` with no hypothesis
  on the category, since `End(2) = TL₂(δ)` is `toEndEquiv`. The Kauffman crossing
  `A + A⁻¹ U` (the braiding of PR #14263) has `φ σ = (−A⁻³, A)` at `δ = −(A² + A⁻²)`.
* In any `K`-linear braided category: if `End(X ⊗ X)` is free on `{1, ev ≫ coev}` and `δ` is
  a unit, then `fusionSplit` is `φ`, the braiding is `a + b e`, and every crossing on
  `X^{⊗(n+2)}` satisfies `(σ − (a + b δ))(σ − a) = 0` (`crossN_quad_of_cupCap`). `b` is a unit
  iff the two eigenvalues differ by a unit (`isUnit_coeff_iff`).

**What remains for the abstract category of `def:frobenius-hopf-aether`:** only that
`End(V ⊗ V)` is free on `{1, ev ≫ coev}`, the two-strand case of "the category at `V` is
generated by the cup and the cap". It holds in `TLCat` (`toEndEquiv`) and for
`O(SU_p(2))`-comodule maps of `K² ⊗ K²` (quantum Schur–Weyl, `TLRectFibreFull.rhoM_full`, with
M7 faithfulness over a domain). For the abstract `C` it is the two-strand case of the aether
conjecture (`C` at `V₁` is `Karoubi(TL)`).

**Route once PR #14263 lands.** `KaroubiTLEquivalence.tlEquivComod : TLCat ≌ TPComod` (full by
`rhoC_full`, faithful over a domain) makes the comodule `End(K² ⊗ K²)` equal to `TL₂`, free on
`{1, e}` (with `tl2_linearIndependent`), and `TLRectFibreBraided` identifies ρ of the Kauffman
crossing with the R-matrix braiding. That instantiates `hbij` and the Kauffman form for
`C = Karoubi(TL)` ≃ comodule summands. What then stays open is that the `A` of
`def:frobenius-hopf-aether` is that coend (`OqSU2FRTCoend`). Convention: M9a has
`δ = −(q + q⁻¹)`, `p = q⁻¹`; the Bridge A files have `δ = q + t`; map by `q ↦ −q` (`A² = −q`).

**Freeness derived from the transcription fibre (2026-12-14).**
`BridgeAFusionFreeness.cupCapAlg_bijective_of_model` (T2) shows freeness from a faithful
comparison. Suppose `F : End(V ⊗ V) → B` and `R : TL₂(δ) → B` are injective algebra maps with
`F(End(V ⊗ V)) ⊆ R(TL₂(δ))`. Suppose also that `δ` is a unit, `K` is a domain, and the cup-cap
is not a scalar. Then `End(V ⊗ V)` is free on `{1, ev ≫ coev}`. `F` need not send the cup-cap to
`e`: `s² = δ s` leaves only `e` or `δ − e` (`sq_coord_cases`).
`TLRectFibre.cupCapAlg_bijective_of_fibre` and `fusion_of_fibre` supply `R` as the fibre
representation on `K² ⊗ K²`. It is faithful by M7, and its image is every
`O(SU_p(2))`-comodule map by M8 (`rhoM_full`). So for the abstract `C` the gap reduces to three
properties of the transcription functor on two strands:
1. it is faithful;
2. it lands in `O_q(SU(2))`-comodule maps, because the coend is `O_q(SU(2))` given rank two
   (N46);
3. `V ⊗ V` is not simple.

Nothing about `C` being `Karoubi(TL)` is assumed.

`TLRectFibre.cupCap_not_scalar` (2026-12-14) derives property 3 from monoidality of the
transcription on the cup-cap (it factors through `τ(𝟙) = K`) and `End(𝟙) = K`.

**Property 2 is independent of rank two.** Take `C = Rep(Q₈)` with `V = ℂ²`, the quaternion group
inside `SL₂`. Then `V` is simple, `End(V) = ℂ`, and `V` is self-dual through `det`. The loop value
is `−2`, a unit, and the fibre has rank two, so N46 holds. The braiding is the flip, `q = 1`.
Yet `End_{Q₈}(V ⊗ V) ≅ ℂ⁴`, not `ℂ × ℂ`: under `Q₈/±1 = ℤ/2 × ℤ/2`, `Sym²V` splits into three
characters. Exact rank check: commutant dimension 4. The transcription lands in `O(Q₈)`-comodule
maps, and `O(Q₈)` is a proper quotient of `O(SL₂)`. So the axioms with N46 do not force
property 2. But `Rep(Q₈)` breaks the two-strand chirality of QOU axiom 5, since `β² = id`.
Inside the QOU axioms the question is different. The coend `A` of `⟨V⟩` (the subcategory generated by the fundamental object `V`) is a Hopf quotient of
the coend of the cup and the cap, which is `O_q(SU(2))` (`coendEquiv`). For `q` not a root of
unity, the proper quantum subgroups of `SU_q(2)` are torus subgroups (Podleś 1995, for real `q`).
`V` splits under every one of them. So property 2 follows from `End(V) = R·id_V` (`V` simple, named choice N68)
together with `q` generic. That route cites Podleś and does not formalise it. Property 2 says the coend of the whole subcategory generated by `V` is all of
`O_q(SU(2))`, not a quotient. That holds by construction when the morphisms of `C` on tensor
powers of `V` are generated by the cup and the cap, which is the network reading of the aether.
It fails when `C` has extra morphisms.

## 3. Cited, not formalised

| Input | Use | Source |
|---|---|---|
| `π₁(Conf_n(ℂ)/S_n) = B_n` | the representation above is the monodromy of a local system on `Conf_n/S_n` (the associated bundle of the universal cover) | Artin 1925; Fox–Neuwirth 1962 |
| the loop rotating a cluster of `k+1` points once about its centre, far from the rest, is `Δ²_k`, and `Δ²` generates the centre of `B_{k+1}` | the Reeb loop of a cluster has holonomy `ρ(Δ²_k)` | Chow 1948; Kassel–Turaev 2008, ch. 1 |

Both stay cited; §3b says what is now formalised around them and what Mathlib lacks for the
rest. Neither is a physical input.

**The geometric reading of the Reeb Laplacian.** `HeckeReebHolonomyLaplacian` says its Murphy
elements are relative full twists, `Δ²_{k+1} = Δ²_k · L_{k+1}`, and its docstring leaves "`Δ²_k` is
the holonomy of the Reeb loop of a cluster" to Bridge A and Drinfeld–Kohno. On this route the
reading needs only the two cited facts above: the local system is the one built from `ρ`, so its
holonomy along the cluster's rotation loop is `ρ(Δ²_k)` by construction. Drinfeld–Kohno would be
needed only to identify this local system with the KZ local system of a connection, which is the
analytic half of Bridge A (P3), not P1. On the top channel the value is `q^{k(k+1)}`
(`jw_mul_heckeFullTwist`), which is `Π_{j≤k} q^{2j}`, the product of the Murphy eigenvalues
`L_j ↦ q^{2c_j}` on the one-row shape. Not done here: feeding `heckeGen` into
`HeckeGeneratorsBelow` (that file is over a field).

## 3b. The topology of `Conf_n`: formalised part and scoping verdict (2026-12-14)

Open item 4 asked to formalise the two inputs of §3 against Mathlib (pin `f897ebc`, October
2025), or to say exactly what stays cited and why.

**Proved** (sorry-free, axioms `propext, Classical.choice, Quot.sound`, strangler diff clean):

| Statement | Lean |
|---|---|
| `Conf n X` (injective `Fin n → X`, subspace topology) and `UConf n X = Conf n X / S_n` (quotient topology); a group acting on `X` acts on both, continuously when it acts continuously | [`ConfigurationSpace/Unordered.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/ConfigurationSpace/Unordered.lean) (definitions and instances) |
| for a continuous monoid action and a loop `α` at `1`, the orbit loop `t ↦ α(t)·x` commutes up to homotopy rel endpoints with every loop at `x`: its class is central in `π₁(X, x)` | [`orbitLoop_central`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/ConfigurationSpace/OrbitLoop.lean) |
| the loop rotating a configuration of `n` points of `ℂ` once about the origin is central in `π₁(UConf n ℂ, x)` (and lifts to a loop of `Conf n ℂ`: a pure braid) | [`fullRotation_central`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/ConfigurationSpace/FullRotation.lean) |
| `D(x) = ∏_{i≠j}(xᵢ − xⱼ)` is invariant under relabelling, nonzero exactly on injective `x` (over a domain), and `D(c·x) = c^{n(n−1)} D(x)` | [`offDiagDisc_perm`, `offDiagDisc_ne_zero_iff`, `offDiagDisc_smul`](../../folio/quantum-observable-universe/lean/QOU/Core/ConfigurationDiscriminant.lean) (Core, any commutative ring) |
| `Circle.exp : ℝ → S¹` is a covering map (Mathlib's `todo`), fibre `ℤ` | [`isCoveringMap_circleExp`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/ConfigurationSpace/CircleCovering.lean) |
| the degree of a loop at `1` in `S¹` (end point of its lift, over `2π`) is a homotopy invariant | [`degree_eq_of_homotopic`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/ConfigurationSpace/CircleDegree.lean) |
| every loop homotopic to the full rotation of `n` points of `ℂ` has discriminant degree `n(n − 1)` | [`rotation_degree`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/ConfigurationSpace/RotationDegree.lean) |
| for `n ≥ 2` the full rotation is not null-homotopic: a nontrivial central element of `π₁(UConf n ℂ)` | [`fullRotation_not_nullhomotopic`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/ConfigurationSpace/RotationNontrivial.lean) |
| the half-twist `σᵢ` (points `i`, `i+1` of `0, …, n−1` exchanged counterclockwise) is a loop in `UConf n ℂ` with discriminant degree `1` | [`halfTwist_degree`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/ConfigurationSpace/HalfTwist.lean), algebra in [`HalfTwistPositions`](../../folio/quantum-observable-universe/lean/QOU/Core/HalfTwistPositions.lean) |
| far commutation: for `i + 2 ≤ k`, `σᵢ ⬝ σₖ ≃ σₖ ⬝ σᵢ` rel end points (square of two independent twists) | [`halfTwist_far_comm`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/ConfigurationSpace/FarCommute.lean), algebra in [`TwoTwistPositions`](../../folio/quantum-observable-universe/lean/QOU/Core/TwoTwistPositions.lean) |
| conjugation: with `Δ` the half-turn of the block `{i, i+1, i+2}` about `i+1`, `Δ ⬝ σᵢ₊₁ ≃ σᵢ ⬝ Δ` rel end points (square: twist the pair, then turn the block) | [`blockTurn_conj`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/ConfigurationSpace/Conjugation.lean), algebra in [`BlockRotationPositions`](../../folio/quantum-observable-universe/lean/QOU/Core/BlockRotationPositions.lean) |
| the straight line from `σᵢ ⬝ (σᵢ₊₁ ⬝ σᵢ)` to `Δ` (same time `τ`, `ρ = e^{iπτ}`; twist parameters `(1 ∓ ρ²)/2`, `(1 ∓ ρ⁴)/2`) stays in `Conf_n(ℂ)` | [`braidMix_injective`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/ConfigurationSpace/BraidMix.lean), algebra in [`BraidHomotopyPositions`](../../folio/quantum-observable-universe/lean/QOU/Core/BraidHomotopyPositions.lean) |
| `σᵢ ⬝ (σᵢ₊₁ ⬝ σᵢ) ≃ Δ` rel end points (that straight line) | [`halfTwist_braid_turn`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/ConfigurationSpace/BraidTurn.lean) |
| **braid relation**: `σᵢ₊₁ ⬝ (σᵢ ⬝ σᵢ₊₁) ≃ σᵢ ⬝ (σᵢ₊₁ ⬝ σᵢ)` rel end points (`σᵢ` cancels in the fundamental groupoid) | [`halfTwist_braid`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/ConfigurationSpace/BraidRelation.lean) |
| **`B_n → π₁`**: `σᵢ ↦ [halfTwist i (i+1)]` is a group homomorphism `BraidGroup n →* FundamentalGroup (UConf (n+1) ℂ) x₀` (Artin presentation, `HeckeTemperleyLieb/BraidGroup.lean`) | [`braidToPi1`, `braidToPi1_σ`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/ConfigurationSpace/BraidToFundamentalGroup.lean) |
| **Fadell–Neuwirth** (plane): forgetting the last point `Conf_{n+1}(ℂ) → Conf_n(ℂ)` is locally trivial, `forgetLast⁻¹ U ≃ₜ U × (ℂ ∖ {x₀, …, xₙ₋₁})` over `U`; trivialised by push maps (tents of radius `R` about the base points, onto by Banach's fixed point) | [`fadellNeuwirth_locallyTrivial`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/BraidsAndKnots/ConfigurationSpace/FadellNeuwirth.lean) |

Reading: with Chow's theorem (`Z(B_n) = ⟨Δ²⟩`, cited) and the cited `π₁(UConf_n ℂ) ≅ B_n`, the
centrality line already places the rotation loop in `⟨Δ²⟩`. The discriminant phase
`UConf_n ℂ → S¹` sends the rotation loop to a loop of degree `n(n − 1)` (now proved), which is
the exponent sum of `Δ² = (σ₁⋯σ_{n−1})^n`; since each `σᵢ` has degree one, the rotation loop is
`Δ²` itself and not a higher power. Both degrees are now proved (`rotation_degree`,
`halfTwist_degree`); the homomorphism `B_n → π₁`, `σᵢ ↦ halfTwist`, is now proved too
(`braidToPi1`); what stays cited in that step is that it is bijective (`π₁ ≅ B_n`) and Chow's
theorem. A cluster
of `k + 1` points far from the others is the same statement in a small disc, pushed into
`UConf_n` by an embedding; only the `k + 1 = n` case is written here.

**What stays cited, and the precise reason.** Mathlib at the pin has the fundamental groupoid,
products of paths, covering maps with path and homotopy lifting
(`Mathlib/Topology/Homotopy/Lifting.lean`) and the open quotient by a group action. It has
none of the following, and each one is on the path to `π₁(Conf_n(ℂ)/S_n) ≅ B_n`:

1. **Winding numbers. Closed here.** `IsCoveringMap Circle.exp` was a `todo` comment in
   `Mathlib/Analysis/SpecialFunctions/Complex/Circle.lean`; it is now `isCoveringMap_circleExp`,
   and with Mathlib's lifting library it gives the homotopy-invariant degree used above. (That
   the degree is a group isomorphism `π₁(S¹) ≅ ℤ` is not written, as nothing here needs it.)
2. **Quotients by free finite actions are coverings.** Mathlib gives an open quotient map, not
   `IsCoveringMap` for a free properly discontinuous action. Needed to pass from `Conf_n` to
   `UConf_n` (`1 → P_n → B_n → S_n → 1`).
3. **Seifert–van Kampen**, or another way to compute `π₁` of `ℂ` minus `k` points as a free
   group `F_k`. Absent.
4. **Fibrations and their long exact sequence.** The Fadell–Neuwirth map `Conf_n → Conf_{n−1}`
   (forget the last point) is a fibration with fibre `ℂ \ {n−1 points}` and a section; with the
   exact sequence it gives `P_n = F_{n−1} ⋊ P_{n−1}`. **Local triviality is closed here**
   (`fadellNeuwirth_locallyTrivial`, an explicit trivialisation by push maps). Mathlib has no
   homotopy long exact sequence, so the step from local triviality to `P_n = F_{n−1} ⋊ P_{n−1}`
   stays cited.
5. **Comparison with the Artin presentation.** Even with 1–4, identifying the iterated
   semidirect product with the presented group `BraidGroup n` (here `PresentedGroup`) needs
   Markov's presentation of `P_n` and a Reidemeister–Schreier step, or the Fox–Neuwirth cell
   decomposition. **The algebraic half is closed here:** the half-twists satisfy far commutation
   and the braid relation by explicit homotopies in `Conf_n` (`halfTwist_far_comm`,
   `halfTwist_braid`), so `σᵢ ↦ [σᵢ]` is a homomorphism `B_n → π₁` (`braidToPi1`). Injectivity
   and surjectivity are what need 2–4.

Item 1, local triviality in item 4 and the algebraic half of item 5 are closed here, and item 2 is a modest Mathlib contribution; 3–5 are a multi-month formalisation
project, and no proof assistant library we found contains this theorem (literature check: the
Lean braid-group work, e.g. arXiv:2611.09787, is combinatorial; arXiv:2511.19142 computes `π₁`
of the circle, torus, Klein bottle and `ℝP²` in its own computational-path framework, with no
configuration spaces). **Verdict:** keep
`π₁(Conf_n/S_n) = B_n` and "the rotation loop is exactly `Δ²`" cited; the centrality of the
rotation loop, its discriminant degree `n(n − 1)` and its nontriviality are now proved and narrow
what the citation carries. Neither uploaded reference is importable: arXiv:2511.19142 postulates
the circle as an axiomatic higher inductive type (`axiom Circle`), against the no-new-axiom
rule, and arXiv:2611.09787's braid groups are a presentation on another Mathlib pin, with no
topology.

## 4. What is missing, exactly

*Updated by §2b and §2c.* The identification below now follows, for every `n`, from the fusion
rule `V ⊗ V = two simple summands, each once` with semisimplicity (Schur), the hypothesis
`thm:su2-emergence` already uses. What remains: that hypothesis; that the two Schur scalars of the
cup-cap, and those of the braiding, differ by units (hypotheses of `loopValue_cupCap_of_fusion`,
§2e; from them the Kauffman form `β = a + b e` is proved); and the `𝔰𝔩₃` tower. The Temperley–Lieb relations of the cup-caps on `V^{⊗n}` are now
proved from rigidity for every `n` (§2e). The
earlier wording follows.

**The identification.** `def:categorical-lagrangian` is an endomorphism of one object `A`. It
assigns no state space to `n` points. P1 needs:

> the `n`-body sector of `ℒ_q` is `End(V₁^{⊗n})`, level `n` of the aether colimit `TL_∞`,
> with `V₁` the generating object.

Everything after that line is proved (§2) or cited topology (§3). There are two ways to get it.

1. **As a definition.** Define the `n`-body sector of the action as level `n` of the aether
   colimit. P1 then holds by §2 and §3, and the postulate class of #13161 has an instance on the
   aether tower (one step remains: a `MarkovTrace` on `TL_∞` with `g = c⁻¹ρ(σ)`, which is the
   `MarkovTower` link #13152 lists as open).
2. **As a consequence of the aether conjecture.** The aether-colimit verdict states as conjecture
   that the Frobenius–Hopf aether is the coend of the category the networks generate, and the
   Karoubi plan (milestones M4 onward, after #13145) aims at `Karoubi(TL) ≃ Rep U_q(𝔰𝔩₂)`. If
   `def:frobenius-hopf-aether`'s braided category `C` is `Karoubi(TL)` at `V₁`, the
   identification follows, and Bridge A's postulate is no longer a separate assumption: it is
   that conjecture.

**Scope.** §2 covers the `𝔰𝔩₂` sector, where the producers' weights are `[j+1]`
(`markov_fn = qint(j+1)` in `tetrahedral_3d_simplicial_binding.py`, Tier 1 of #13161 §6). The
colour sector (`𝔰𝔩₃`, three-row Hecke) is not a TL quotient. §2b reaches its Hecke type and
cluster factorization; §2f builds the tower `H_n/⟨Alt₄⟩` with its Markov trace, the `A₂`
analogue of TL, and cites its identification with Kuperberg's web algebra.

**What P1 does not need.** No value of `q`, no measured quantity, and no Sugawara relation. The
Sugawara/Ward-identity gap of #13161 §4(b) concerns deriving the eigenvalues from a connection
(P3). On this route the eigenvalues are those of the aether's TL tower.

## 5. Proposal (not applied)

Option (1) of §4 is a content decision for the owner: it would add one sentence to the Bridge A
conjecture block proposed in #13161 §5, making P1 a theorem from the aether colimit plus cited
topology, and leaving as the only postulate the identification of the action's `n`-body sector
with the aether tower (option 1) or the aether-coend conjecture (option 2).

## 6. Literature

* **Artin 1925**, *Theorie der Zöpfe*, Abh. Math. Sem. Hamburg 4; **Fox–Neuwirth 1962**, *The braid
  groups*, Math. Scand. 10.
* **Chow 1948**, *On the algebraical braid group*, Ann. Math. 49: the centre of `B_n` is generated
  by `Δ²`.
* **Kassel–Turaev 2008**, *Braid Groups*, GTM 247, ch. 1: configuration spaces, the full twist.
* **Jones 1983**, *Index for subfactors*, Invent. Math. 72; **Jones 1987**, *Hecke algebra
  representations of braid groups and link polynomials*, Ann. Math. 126: `g = q − e` and the
  braid representation of the TL tower.
* **Goodman–de la Harpe–Jones 1989**, *Coxeter Graphs and Towers of Algebras*, MSRI 14.
* **Kohno 1987**; **Drinfeld 1990**: needed only for the analytic identification with KZ.
* **Joyal–Street 1993**, *Braided tensor categories*, Adv. Math. 102.
* **Kassel 1995**, *Quantum Groups*, GTM 155, ch. VIII, XIII: Schur's lemma, the braiding on
  `V ⊗ V`.
* **Kauffman 1987**, *State models and the Jones polynomial*, Topology 26: the crossing
  `A + A⁻¹e` and the loop value `−A² − A⁻²`, which `loopValue_of_braid` shows is forced.
* **Kuperberg 1996**, *Spiders for rank 2 Lie algebras*, CMP 180: the `A₂` web relations.

The corpus grep (`folio/`, `docs/`; "n-body sector", "Conf_n", "aether colimit", "TL_∞",
"Reeb loop") found the P1 hypotheses of `BridgeAStokesNBody` and `BridgeAP2Regular` (which take
P1 as given) and no statement identifying the action's `n`-body sector with the aether tower.

## 7. Not done

* No content block, ACCURACY.md, computation or bean status changed.
* `𝔰𝔩₃` colour tower: built in §2f (quotient, Markov trace, colour weights, and
  `ker ρ₃ = ⟨Alt₄⟩` over a linearly ordered field with generic `q`); the web-algebra
  identification and the general three-row block weights are cited.
* No Lean example of a category satisfying `End(X⊗X) ≃ K × K` (e.g. `Rep U_q(𝔰𝔩₂)`); the
  hypotheses of `loopValue_of_braid` other than faithfulness are met by `heckeGen` in §2.
* Topology of `Conf_n`: the identification `π₁(Conf_n/S_n) = B_n` and "rotation = `Δ²` exactly" stay cited; centrality of the rotation loop, `IsCoveringMap Circle.exp`, the degree, the rotation's degree `n(n − 1)` and its nontriviality are proved (§3b), and §3b lists the remaining Mathlib gaps.
* That the Schur scalars of `e` and of `β` on `End(V ⊗ V) ≃ K × K` differ by units, the two
  remaining hypotheses of `loopValue_cupCap_of_fusion` (§2e), is not derived; the TL relations and
  the Kauffman form are proved there.
