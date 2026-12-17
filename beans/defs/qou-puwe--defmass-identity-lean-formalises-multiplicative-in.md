---
# qou-puwe
$schema: bean/1.0.0
title: 'def:mass-identity — Lean formalises multiplicative integration, prose defines a categorical trace; and MassIdentity is ℝ-valued inside a generic-k tree'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-16T02:47:59Z
updated_at: 2026-11-24T09:21:04Z
parent: qou-ywyq
---


## The two defects, separated

They are usually discussed as one thing. They are not, and they have different fixes.

**Defect 1 — formulation mismatch.** `mass-identity.md` *defines* mass as the
Frobenius–Hopf categorical trace,
`m(ϱ) = ‖tr((∫_A ⊗ id) ∘ Δ ∘ ϱ)‖`, `tr : End_C(A) → R`. The declaration the ref
points at, `QOU.Torsion.MassIdentity` (`QOU/Torsion/MassIdentity.lean:17`),
formalises **nonabelian multiplicative integration** — its own docstring says
`m = ‖MI∫_Σ (∇_A q, L ∧ F⁺)‖ = ‖Hol_{∇_A}(γ; 𝔊)‖`. Neither text mentions the
other's formula. The ref is correct (it carries the block's `\label`), the
*mathematics* is a different object.

**Defect 2 — wall side.** `GroundRingAnnotations.lean` lists `Torsion/` as
**generic `k`, formal chain ✓**. `MassIdentity` sits in `Torsion/` and is ℝ-valued.
That is an in-tree contradiction, not an inference.

## The two archimedean anchors, and how deep each goes

| field | anchor | removable? |
|---|---|---|
| `sp : SubstrateParameter M` | `SubstrateParameter.field : M → ℝ` with `field_pos`, `field_ge_one`, `not_root_of_unity` — irreducibly ordered and archimedean | **yes, trivially** — nothing in the tree ever reads `MassIdentity.sp` (verified by grep; the `.sp` hits are `Symplectic.sp`, `cr.sp`, `eigenvalue.sp` on unrelated structures). It is an inert field. |
| `integrand_nonneg : 0 ≤ connectionGradient p * leviCurvatureCoupling p` | an **order** on the codomain | no — but it belongs in the archimedean layer, which is where its only consumer already is |
| `connectionGradient`, `leviCurvatureCoupling : M → ℝ` | none — never ordered, never normed, never fed to a real-analytic function inside this file | **yes** → `M → R` |

`vortexCycle : Set M` / `cycle_nonempty` are ring-free.

## Blast radius — small, and the archimedean consumer already exists

Consumers of `QOU.Torsion.MassIdentity`, exhaustively:

- `QOU/Torsion/TopologicalMass.lean:63` — `TopologicalMassDecomposition.mi`. That
  structure is thoroughly ℝ already (`baselineHolonomy : ℝ`,
  `exceptionalContribution : Fin n → ℝ`, `totalMass : ℝ`, three `0 ≤ _`
  hypotheses). It **is** the archimedean layer; it just is not labelled as one.
- `QOU/Torsion/TopologicalMass.lean:214` — `mass_dim_zero_pointwise`, whose entire
  body is `mi.integrand_nonneg p hp`.
- `QOU/Torsion/MassIdentity.lean:28` — `MassIdentityC extends MassIdentity`.
  **Zero consumers anywhere in the tree.**
- Four `.ts` blocks: `mass-identity`, `mass-identity-C`, `mass-identity-exists`,
  `mass-identity-unique`. The last two point at `QOU.MassIdentity.exists` /
  `.unique`, **neither of which exists** — they are `qou-2u26` backlog. So only two
  live refs constrain any rename.

## The pattern to copy is already in this namespace

`QOU/Torsion/HeckeMassElement.lean` does exactly what the owner asked for, in the
same directory, and nothing here needs inventing:

- `structure HeckeMassElement (R : Type u) [CommRing R]` — generic;
- `def frobeniusMassSquared … : R` — "Valued in `R` (no Archimedean norm)";
- `noncomputable def HeckeMassElement.mass {R} [NormedCommRing R] : ℝ := ‖…‖` —
  docstring: "**Post-Arch** … lives downstream of the formal chain. Per
  `QOU.GroundRingAnnotations`, this is **not** part of the pre-Arch chain."

Generic core → `[NormedCommRing R]` evaluation at the wall. That is the template.

## Prior bean 8jaf was closed on the prose alone

`8jaf` ("wall-side §7c: mass-identity — acknowledge (R-valued trace over generic
R)", completed 2026-07-05) is **title-only** — no body. What exists is the
"Archimedean specialisation" paragraph in `mass-identity.md`, which names two
identifiers, `frobeniusMass` (generic `R`) and `scalarMass` (the `R → ℝ`
realisation). **Neither exists in the Lean tree**; the closest is
`frobeniusMassSquared` in `HeckeMassElement.lean`. The acknowledgement was
written into the prose and the Lean was never touched. (The shallow clone here
cannot show the commit that closed 8jaf, so this is a stated correlation, not a
proved causal link.)

This is the same failure mode as the five cluster beans triaged in #5113: an
empty bean marked done, with the real gap surviving it.

## Options (for owner decision — not yet chosen)

1. **Generalise in place, split at the wall.** Follow `HeckeMassElement`: generic
   `MassIdentity (R) [CommRing R]` with `sp` dropped and `integrand_nonneg`
   moved out; an archimedean specialisation carries `sp` + the ordering, and
   `TopologicalMassDecomposition` consumes *that*. Fixes defect 2 only.
2. **Write the prose's declarations.** Add `frobeniusMass` (generic `R`) and
   `scalarMass` (`R → ℝ`), repoint `def:mass-identity` at `frobeniusMass`. Fixes
   defect 1, but leaves the existing structure carrying a `\label` it would no
   longer own, and with no block of its own.
3. **Treat the block as an identity, not a definition.** The label says
   *identity*; the Lean docstring is a chain of `=`. Define mass once
   (categorical trace, generic `R`) and carry "multiplicative integration agrees
   with it" as a §3b-conditional class field, since it is asserted and unproved.
   Fixes both, and is the only option that makes the docstring's own `=` chain
   auditable.
4. **Record only.** Status quo; `qou-qc6s` already records it.

Options 1 and 2 compose (1 then 2). Option 3 subsumes both but is the largest.

## DONE 2026-08-22 — option 1 implemented (owner instruction)

Owner said proceed. Took **option 1** (generalise in place, split at the wall)
rather than my recommended option 3, because 1 is the cheap prerequisite half
and 3 composes on top of it.

### What shipped

`QOU/Torsion/MassIdentity.lean` is now the **generic core** over
`{R : Type*} [CommRing R]` — the vortex cycle, its non-emptiness, and the two
multiplicative-integration factors. `QOU/Torsion/ArchimedeanMassIdentity.lean`
(new) holds the post-wall layer: `sp : SubstrateParameter M` and
`integrand_nonneg`. `MassIdentityC` moved with it. `TopologicalMassDecomposition`
and `mass_dim_zero_pointwise` now take `ArchimedeanMassIdentity`.

**The split cost nothing**, exactly as the analysis predicted:

- `sp` was **inert** — nothing in the tree ever read `MassIdentity.sp`, so the
  deeper archimedean anchor came out free;
- the only consumer, `TopologicalMassDecomposition`, is `ℝ` throughout already
  — it wanted this layer all along and merely was not labelled as one.

This resolves the in-tree contradiction: `GroundRingAnnotations` lists
`Torsion/` as generic `k`, formal chain ✓, and the core now is.

### The checker caught a real mistake, and the fix is instructive

My first attempt put **both** structures in one file. `check-wall-side`
**FAILED** it: *"mixes a real-field type with generic-R markers — split into two
files"*. That was correct — one file holding a `CommRing` core beside an `ℝ`
layer is precisely the MIXED state §7c forbids, and it is the same trap
`OmegaOrder` hit in #5255. There the escape was to remove the `ℝ`; here the `ℝ`
is genuinely required, so the checker's own remedy applies: two files.

Worth recording because "split at the wall" is ambiguous between *two
structures* and *two modules*, and only the second satisfies the rule.

### Verification

`lean-direct-cone -k QOU.Torsion` → **33 modules, err = 0**. `check-base-ring`
PASS ×2, `check-wall-side` PASS ×2 (both halves, after the split). Siblings gate
exit 0, orphan gate exit 0. Registered in the `QOU.Torsion` umbrella.

`content_validate`: **exit 1, `✗ Invalid — 29 issues`, exactly one `✗` error** —
the pre-existing `def:qou-motivic-galois-instance` failure tracked in
`qou-s0ip`. Identical before and after this change; **no regression**, and
`main` was already red.

### Still open — option 3, and it is the defect a reader actually hits

Defect 1 is untouched. `mass-identity.md` defines mass as the Frobenius–Hopf
**categorical trace** `m(ϱ) = ‖tr((∫_A ⊗ id) ∘ Δ ∘ ϱ)‖`; the Lean formalises
**nonabelian multiplicative integration**. Neither text mentions the other's
formula. The ref is correct — it carries the block's own label — but the
mathematics is a different object.

Option 2 (write the `.md`'s named `frobeniusMass` / `scalarMass`, neither of
which exists) now composes cleanly onto this split, since the generic core is
where `frobeniusMass` would live and the archimedean module is where
`scalarMass` would. Option 3 subsumes both by treating the block as an
*identity* — the label says so and the Lean docstring is a chain of `=` — and
carrying "multiplicative integration agrees with the categorical trace" as a
§3b-conditional field rather than an unstated assumption.



## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-08-22 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.


## 2026-10-10 — reparented to the mass-endomorphism epic

This bean is carrier M1 of epic `qou-d8c7` (issue litlfred/qou#7547). Parent moved from `qou-wp3h` to `qou-d8c7`; nothing in the body above was changed by the move.


## 2026-10-10 — untracked residue found in the epic survey

Two declarations claim `def:mass-identity`. The block's `mass-identity.ts:12` points at `qou:QOU.Torsion.MassIdentity` (`validation: not_checked`), while the sibling `mass-identity.lean` defines `frobeniusMass` (line 74) and `scalarMass` (line 92). Which one the block means is part of this bean's formulation question; nothing was changed.

## 2026-10-10 — state re-measured; annotation fixed; defect 1 caveat recorded (branch claude/mass-identity-wall-2026-10-10, c9253142e + 90af5742a)

**Defect 2 was already fixed on main** by option 1 (2026-08-22): `Torsion/MassIdentity.lean` is generic `[CommRing R]`, `sp` is gone from it. Re-verified by grep: no `.sp` read of `MassIdentity`/`ArchimedeanMassIdentity` anywhere (remaining `.sp` hits: `gas.sp`, `r.sp`, `Symplectic.sp`). `ArchimedeanMassIdentity.sp` is still inert but is in the post-wall module by design, so left.

**Residual contradiction fixed in the annotation, not by moving files.** GroundRingAnnotations still said Torsion/ = generic k / formal chain ✓, while `ArchimedeanMassIdentity`, `TopologicalMass` (ℝ throughout) and `HeckeMassElement.mass` are ℝ by design. Row now reads generic k + named ℝ realisation modules, 'partial' (the GaugeFieldFluidDynamics precedent). Chose this over moving the files out of Torsion/ because the files already self-declare as post-wall and a move renames a module two live refs reach. Six other Torsion files mention ℝ/Real. (MassGap, neutron_proton_splitting, quantum_dilogarithm, BraneTower, weak_equiv_invariance, mass_decomposition_categorical) — listed as untriaged, not classified.

Verified lean-direct (-DautoImplicit=false -s 65536, fresh oleans): MassIdentity, ArchimedeanMassIdentity, TopologicalMass, GroundRingAnnotations, sibling mass-identity.lean all exit 0, no sorry. run-validate: 9 issues (baseline 9).

**Defect 1: caveat added** to mass-identity.ts authorNotes (2026-10-10). Two new observations beyond the body above: (i) the sibling `mass-identity.lean` DOES define `frobeniusMass`/`scalarMass` (this body's 'neither exists' was about the library tree), but `frobeniusMass` takes the trace value as an input `R` rather than computing it, so it does not formalise the trace formula either; (ii) the prose formula is ill-typed as written: `tr` is on End(A) but its argument `(∫_A⊗id)∘Δ∘ϱ` is 𝟙 → 𝟙⊗A ≅ A. The endomorphism is `(∫_A⊗id)∘Δ` before ϱ (the sibling's `massComposite : A ⟶ 𝟙 ⊗ A` confirms this). Any resolution (options 2/3 above) must also fix this typing.

Not closeable: defect 1 is an open owner decision.

## 2026-10-10 — defect 1: the trace–integral identity, typed and proved (branch claude/mass-trace-identity-2026-10-10)

New library file `QOU/Torsion/MassTraceIdentity.lean`, sorry-free, axioms `propext, Classical.choice, Quot.sound` only, over any braided monoidal `C`, using only the `FrobeniusHopfData` axioms. Verified with `scripts/lean-library-sweep.py --only-exact QOU.Torsion` (37 ok, 0 red; 5 stale deps rebuilt in a shadow, including `CategoricalFoundations`, whose restored olean predates its `one_mul`/`counit_comul` fields).

- Typing fix: the cycle `x : 𝟙 ⟶ A` enters as `L_x = λ⁻¹ ≫ (x ▷ A) ≫ μ`; mass endomorphism `L_x ≫ Ψ`, `Ψ = (∫_A ⊗ id) ∘ Δ`.
- `massIntegrand_eq_leftMul_density`: `Ψ = L_u`, `u = Ψ ∘ η` (unit law + Frobenius relation only).
- `density_eq_unit_of_frobeniusForm_eq_counit`: `∫_A = ε ⇒ Ψ = id`. This is the counit law; `categorical-mass-markov-proof` Step 2 attributes `Ψ = id` to the Nakayama automorphism / `S² = id`, which is not the reason.
- `leftTrace_leftMul`: `tr(L_y) = ∫_A(y · c)`, `c = μ ∘ coev`.
- `massTrace_eq_functional_hol`: `tr(L_{hol w} ≫ Ψ) = ∫_A(u · hol w · c)`, where `hol w` is the ordered product (discrete multiplicative integral) in the monoid `Hom(𝟙, A)` (`conv_assoc`, `unit_conv`, `conv_unit`, `hol_append` proved).

Open, recorded not fixed: the functional `x ↦ ∫_A(u x c)` is the categorical trace of `A` on itself; in free `R`-modules it is the regular trace `Tr_A(L_{ux})`, which is not a Markov trace. Exact check (sympy over ℚ(q), scratch probe): normalised regular trace on `H_3(q)` gives `tr(σ₁σ₂) = h²/6` against `tr(σ₁)² = h²/4`, `h = q − q⁻¹`. So `categorical-mass-markov-proof` Step 1 ("categorical trace descends to the Jones–Markov trace") fails for the trace of `A`; the Markov trace is the quantum trace of `V^{⊗n}` (already stated in `MassLeftMulEndomorphism.lean`). Also: the corpus form `m = ‖Hol‖` would make every unitary SU(2) holonomy have mass 1; the trace form above is the one that carries content.

2026-10-10: reparented under owner GOAL #1 milestone qou-ywyq (defect 1 is the subject of that goal).

## 2026-10-10 — PR #7632 (session_01HjpvdM6z2jkKWYbBfwkCZG)
- PROVED (sorry-free, library sweep 15/15): `QOU.Torsion.MassTraceMarkov.braidTrace_wordBraid` — tr_M(β_ℓ) = wi^{m+1}·Tr(K^{⊗(m+1)}·Hol(ℓ)), Hol = ordered product of R-matrix transports (Ř for +, Ř⁻¹ for −); `jonesFn_wordBraid` is the framing-corrected form.
- `def:mass-identity` retyped: m(ϱ)=‖∫_A Ψ ϱ‖, Ψ=(∫_A⊗id)Δ = id when ∫=ε (counit law).
- STILL OPEN (bean stays open): Markov's theorem (link invariance); qou-0fmb abstract Ocneanu trace; H_n/rad ≅ TL_n; ∫=ε for the actual data; continuous KZ holonomy (Drinfeld–Kohno cited only).

## 2026-11-15 — PR #7990 (`f6c6c9e`, owner ruling Q-YWYQ-1 = "try 1 and 3")
- **Option 1 (Non-abelian ordered holonomy before taking the trace):**
  - `QOU/Torsion/MassTraceIdentity.lean` (sorry-free): added `hol_nil`, `hol_cons`, `hol_singleton`, `leftMul_hol_append`, `frobeniusForm_massIntegrand_hol`, and `frobeniusForm_massIntegrand_hol_of_frobeniusForm_eq_counit`.
  - `QOU/Torsion/MassTraceMarkov.lean` (sorry-free): added `hol_nil`, `hol_cons`, `hol_append`.
  - `folio/quantum-observable-universe/mass-endomorphism/mass-identity.lean` (sorry-free): imported `QOU.Torsion.MassTraceIdentity` and added `cycleFrobeniusEval`, `cycleFrobeniusEval_eq`, `cycleMassTrace`, `cycleMassTrace_eq` ontop of `frobeniusMass`, `scalarMass`, `scalarMass_nonneg`, `massComposite`.
- **Option 3 (Temperley–Lieb / Markov-trace state-sum expansion on $B_n$):**
  - `QOU/Torsion/MassTraceMarkov.lean` (sorry-free, generic `[CommRing R]` with `q * qi = 1`): defined `tlProjector`, proved `tlProjector_sq` ($e_a^2 = (q + q^{-1}) e_a$) and `transport_eq_lead_sub_tlProjector` ($T(a, \varepsilon) = \mathrm{letterLeadScalar}(q, qi, (a, \varepsilon)) \cdot 1 - e_a$), proved the algebra-level bridge `hol_eq_tlStateSum` between Option 1 and Option 3, the Markov-trace state sum `braidTrace_wordBraid_eq_tlStateSum`, the leading $s \equiv \mathrm{false}$ scalar product isolation `braidTrace_wordBraid_eq_leadProd_add_tlStates`, and the framing-corrected state sum `jonesFn_wordBraid_eq_tlStateSum`.
  - `QOU/Torsion/MassTraceMarkovClass.lean` (sorry-free): added `massClass_wordBraid_eq_tlStateSum`.
- **Prose / TS parity:** updated `mass-identity.md` with the `**Non-abelian holonomy and Temperley–Lieb state sum.**` paragraph (preserving `**Archimedean specialisation.**` §7c verbatim) and updated `mass-identity.ts` `authorNotes`. Kept `status: in-progress` for owner review.

Closed via post-merge reconciliation: landed on origin/main in PR #7990 (7a404ff23c4).
