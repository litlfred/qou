# Endpoint confinement: tying confinement to γγ production

Project thread "Tie confinement to γγ production", 2026-11-28. Branch `claude/project-thread-aajydi`.
Lean: `folio/quantum-observable-universe/lean/QOU/MassTheory/GammaGammaEndpointConfinement.lean`.
Research only: no content block is edited. Options for the paper text are put to the owner on a card.

## 0. Owner input

Verbatim, 2026-11-28:

- *"Make sure confinement and gamma gamma production definitions are tight and tied together. … Should every step be confined?... How do we get to one that is not confined?"*
- *"Where did the character positivity test come from? What's it used for? Why do we have it and do we need it?"*
- *"Not every step of a normal form calculation needs to be confined, think of quantum tunneling and such. It's only the inputs and outputs should be in confined States"*
- *"Like a local minimum of an ILP or sdp problem. Check the corpus especially for the paper by fuery"*
- *"I guess during a particle collision, the momentum/energy of that collusion allows larger jumps between confined States during the unconfined state in the reflow in the exceptional divisor"*. The owner framed this as a guess, so it is treated as a heuristic and kept out of proofs.

## 1. What the corpus says now, and where the looseness is

| object | what it says | problem |
|---|---|---|
| `def:confined-particle` (`knots-particles-confinement/confined-particle.md`) | confinement = feasibility of the Frobenius PSD cone | `prop:confinement-sdp` enters the word only through the cost, so a scaled identity is feasible for every word. As written, the definition is vacuous, which is why the Lean `confined := True` was deleted on 2026-09-02. |
| reading 3, `FrobeniusFeasible` (`GammaGammaFrobeniusSelection.lean`) | `tr π_λ(w) ≥ 0` on every block with `y_λ > 0` | Adopted by the owner on 2026-09-12 (*"try PSD confinement 3 for now, but keep 1 2 for later"*). It is the only reading that selects anything. 1 ⇒ 3 and 2 ⇒ 3 are proved. Reading 1 fails even for V³. |
| γγ selection (rulings 2026-11-21, 2026-11-25) | linking neutrality term by term on the expanded photon product, then reading 3 | Both tests are already applied to the **finished** product, never to a step, but no definition says so. |
| intro atlas row for V | "the smallest neutral step that confines strands" | Contradicts the atlas row (V fails, min χ/dim = −0.52). The strict intro review flagged it: `/mnt/project-files/intro-strict-review-2026-11-28/report.md` l. 139. This sentence is the likely source of the impression that confinement and γγ production disagree. |

So the two notions are not in conflict. What is missing is the sentence that says *which* objects confinement is tested on. The owner's tunnelling guidance supplies it.

## 2. Definitions

A **process** is a finite sequence `x₀, x₁, …, x_m` of elements of `H_n(q)`. Each step is a photon insertion (multiplication by a photon factor) or a Gröbner–Shirshov rewrite.

- `EndpointConfined(x, m)`: `x₀` and `x_m` pass reading 3. **No condition on `x₁ … x_{m−1}`.**
- `StepwiseConfined(x, m)`: every `x_j` passes. Stated only for contrast.
- `ConfinedIsland(x, k)`: `x_k` passes and `x_{k−1}`, `x_{k+1}` do not. Along the chain, an island is a strict local minimum of any cost on the feasible set. This is the owner's ILP/SDP picture.
- **γγ-produced confined state**: the output of an endpoint-confined process whose input is the vacuum `1`. The vacuum always passes, since `χ_λ(1) = dim λ`.

"Confined" means exactly `FrobeniusFeasible`. No new predicate is introduced.

## 3. Theorems (Lean, sorry-free; axioms `propext, Classical.choice, Quot.sound`)

All the `H₃` statements hold at the Hoefsmit data, for every `1 < q ≤ 23/20` (the proton pin is inside) and every weight with `y_(2,1) > 0`.

| statement | declaration |
|---|---|
| Confinement depends only on the element's block images. A normal-form rewrite cannot change it, so in a computation only partial products and individual terms can be unconfined. | `frobeniusFeasible_congr` |
| Sign table on the vertex chain `V^k`, `V = σ₀σ₁⁻¹`, for `k = 0…7`: confined at 0, 3, 6 and unconfined at 1, 2, 4, 5, 7. New: `χ₆ = x⁶+6x⁵+9x⁴−4x³−12x²+2 > 0` and `χ₇ < 0`, `x = h²`. | `vertexChain_table`, `hoefsmitVtx_traces_six_seven` |
| **Tunnelling into β_Bor.** `1 → V → V² → V³` is endpoint-confined and both interior steps are unconfined. | `vertexChain_tunnel_vacuum_borromean` |
| `V³ → V⁴ → V⁵ → V⁶` is endpoint-confined in the same way. | `vertexChain_tunnel_borromean_six` |
| **The stepwise reading selects nothing.** No stepwise-confined vertex path of positive length leaves the vacuum. | `vertexChain_not_stepwise` |
| V³ and V⁶ are confined islands. Each jump between consecutive islands crosses two unconfined steps. | `confinedIsland_three`, `confinedIsland_six` |
| The Hoefsmit matrices satisfy the braid relation. The full twist `Δ² = (σ₀σ₁)³` maps to `1` on `(2,1)`, and to `q⁶`, `q⁻⁶` on the 1-dim blocks. | `hoefsmit_braid`, `hoefsmit_twist_std`, `trivChar_twist`, `altChar_twist` |
| **Twist invariance.** `Δ²·w` is confined iff `w` is. | `frobeniusFeasible_twist_append_iff` |
| **The pion word `(σ₀σ₁)²σ₁σ₀` has the block images of `Δ²·σ₀σ₁⁻¹`** in all three blocks. In `B₃` the identity follows in one line from the braid relation. | `h3Blocks_pion_eq`, `hoefsmit_pion_std` |
| So the pion is not confined, and **no endpoint-confined process of any length ends at it**. | `pion_not_frobeniusFeasible`, `pion_not_endpoint` |
| The twist-dressed nucleon `Δ²·β_Bor` is confined. | `twist_borromean_frobeniusFeasible` |

Lean check: `scripts/lean-verify.sh` reports exit 0, sorry-free and warning-free. The γγ cone (`GammaGammaWordSelection`, `…SelectorH3`, `…VertexOrder`, `…FrobeniusSelection`) was rebuilt from source first, because the restored `QOU/MassTheory` oleans predate `HoefsmitRoot`. A symbolic cross-check in sympy over `ℚ(q)` gave `tr V = tr π_(2,1)(pion) = −(q⁴−q²+1)/q²` and `π_(2,1)(Δ²) = I`.

## 4. Answers to the owner's questions

**Should every step be confined?** No. The theorem `vertexChain_not_stepwise` shows the stepwise reading is empty: it cannot even reach β_Bor, because the first photon vertex V is unconfined. Every γγ derivation in the corpus already passes through unconfined points (V, V²). Confinement is a property of the inputs and outputs. That is the owner's tunnelling statement, and it is now a theorem about the corpus's own selection.

**How do we get to one that is not confined?** There are two ways, and both are now explicit.

1. A partial photon product (V, V², V⁴, …) is unconfined. These are the interior points of the path.
2. An individual term (history) of an expanded product can be unconfined even when the sum passes, because reading 3 is linear.

A normal-form rewrite can never change confinement (`frobeniusFeasible_congr`).

**Character positivity: origin, use, need.** It is constraint (1) of `prop:confinement-sdp`, applied to the word. It was adopted as reading 3 on 2026-09-12. It is used for:
- the β_Bor selection (`frobeniusSelected_borromean`, `…_all`),
- the K_A nuclei and the deuteron bond,
- the nuc11 rejection,
- the magic-shell positivity margin.

It is needed, because without it `def:confined-particle` is vacuous. It is the weakest of the three readings (1 ⇒ 3, 2 ⇒ 3), so switching to 1 or 2 later can only shrink the confined set.

**Does the pion need a γγ derivation, and does one exist?** As a confined output, none exists. The obstruction is the pion's own `(2,1)` character, which equals that of one vertex. So no choice of path can help. What the word identity gives instead is a structural reading: **the pion is the first interior point of the vacuum→β_Bor tunnelling path, dressed by the central full twist.** This matches the earlier search (no one-component 3-strand γγ word with k ≤ 22 passes) and explains it.

## 5. Corpus links (checked, not asserted)

- **Furey 2018** (`library/furey-2018-epjc-78-375/`, §3.3, §4.3, abstract). Stable states are minimal left ideals `Cl(2n)·v` with `v` idempotent, defined as subspaces *stable under left multiplication*. Particles are "surviving subspaces of some fundamental algebra" (§3.3, citing Furey's thesis ch. 2). Forbidden transitions are those that "would incorrectly mix distinct algebraic actions" (abstract). Both are conditions on states and allowed transitions, never on intermediate algebra steps, so they are the same shape as endpoint confinement. The corpus's formalisation of the ideals is `QOU/Eightfold/FureyMinimalLeftIdeal.lean`, with verdict (c) on the tower embedding (`docs/audits/2026-11-15-furey-cxo-ideal-embedding-test.md`). This is an analogy of shape, not a derivation. The Wedderburn blocks reading 3 tests are two-sided ideals of `H_n(q)`, which is as far as the parallel goes.
- **Exceptional divisor.** `prop:vertex-is-exceptional-divisor` (`mass-theory/vertex-is-exceptional-divisor.md`) puts every Hecke generator on `𝒮_p` with the identity on `A₀`, observed through the blow-down. `observations/virtual-particles-exceptional-divisor.md` calls level `A_n`, `n ≥ 1`, excitations unobservable at `A₀`. Read together, the interior of a process lives on `𝒮_p` and only its endpoints are projected. That is the natural home for the owner's collision heuristic. Which jumps a collision allows (island → island across `j` unconfined steps) is not derived. The sibling thread "Formalize collisions on the exceptional divisor" builds on `EndpointConfined` with no change to it.
- **Conjugation (elastic step).** For invertible γ, `χ_λ(γψγ⁻¹) = χ_λ(ψ)`, so an elastic photon collision never changes confinement. Only an inelastic step (multiplication) can. This was shared with the thread "Prove coherent q-tower structure survives collisions".

## 6. What is not claimed

- Nothing about `k > 7`. The `3 ∣ k` pattern breaks at `k = 23` at the pin, measured in `GammaGammaSelectionAllK`'s docstring.
- Nothing about the twelve-term grammar in general, about `H₆`, or about multi-strand bonded words beyond what the existing per-level tests do.
- No energy scale or collision parameter enters any proof. No AME, CODATA or PDG value is read.
- Reading 3 is still the owner's provisional reading.

## 7. Options for the paper text (owner's call; nothing edited)

1. Restate `def:confined-particle` as reading 3 on finished elements, add `def:gg-process` with the endpoint condition, and fix the intro atlas row for V.
2. Do 1, and also record the pion as `Δ²·σ₀σ₁⁻¹`, an interior point of the γγ path (unconfined), in `def:categorical-meson`.
3. Change nothing in the text yet. Keep the Lean and this audit as the record.
