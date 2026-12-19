# Φ (08a2, germ route): Bring's curve at 2 — from `v₂(j) < 0` to a totally degenerate dual graph

Date: 2026-12-04. Bean `qou-l4t2`, epic 08a2. Follows
[`2026-12-04-phi-bring-degeneration.md`](2026-12-04-phi-bring-degeneration.md), finding 3.
Exploration only: no instance or term of `GermPeriodShare`, no core definition, axiom or master
parameter changed, nothing wired into compute. Φ stays open.

## Question

Finding 3 of the previous audit cites a 2-adic route: `Jac(Bring) ~ E⁴`, `j(E) = −25/2`,
`v₂(j) = −1 < 0`, so `E` has potentially multiplicative reduction at 2; toric rank is an isogeny
invariant and equals `b₁` of the dual graph of the stable reduction (Raynaud), so Bring's curve
has totally degenerate stable reduction over a finite extension of `ℚ₂`. This audit (1) checks
the literature for each step, (2) formalises the implication chain in Lean with the deep theorems
carried as explicit hypotheses, and (3) asks whether this closes `GermDegenerationIsMumford`.

## Literature check

### `Jac(Bring) ~ E⁴` and which `E`

- **G. Riera, R. Rodríguez, *The period matrix of Bring's curve*, Pacific J. Math. 154 (1992)
  179–200**, p. 188, section "Observation": *"It was known that the abelian variety of Bring's
  curve is isogeneous to the product of four times the elliptic curve"* `y² = x³ − 675x − 79650`,
  `j = −25/2`, *"by Serre (cf. [4])"*. Confirmed from the MSP scan
  (<https://msp.org/pjm/1992/154-1/pjm-v154-n1-p09-p.pdf>); the scan is OCR-garbled in the signs
  and the `/2`, so the reading rests on the corpus's independent check
  (`QOU.QBeta.bring_serre_j_invariant`: `1728·4A³/(4A³ + 27B²) = −25/2` for `A = −675`,
  `B = −79650`, proved by `norm_num`). The abstract does not mention the isogeny; the statement is
  a remark in the body, attributed to Serre, not proved in the paper.
- **H. W. Braden, L. Disney-Hogg, *Bring's curve: old and new*, arXiv:2208.13692.** Gives the
  elliptic quotients `E1` (`j = −5·29³/2⁵ = j(τ₀)`), `E2` (`j = −25/2 = j(5τ₀)`, identified with
  Riera–Rodríguez's `E₂`), `E3` (`j = 5·211³/2¹⁵ = j(3τ₀)`), `E4` (`j = −5²·241³/2³ = j(15τ₀)`),
  and Weber's `T` (`j = −25/2`), and says these form a complete `ℚ`-isogeny class of four curves
  (citing Birch–Kuyk 1975 labels 50E, 50H and Serre's 15-isogeny). It does **not** state the
  decomposition `Jac ~ E⁴` explicitly. Its maps are defined over `ℚ(ζ₅)`, some quotients over
  `ℚ(i)`. It states it does not treat positive characteristic; nothing on stable reduction.
- **LMFDB, isogeny class 50.a** (<https://www.lmfdb.org/EllipticCurve/Q/50/a/>): the four
  `j`-invariants above are exactly the four curves 50.a3 (`−25/2`, Cremona 50a1, optimal),
  50.a2 (`−121945/32 = −5·29³/2⁵`), 50.a4 (`46969655/32768 = 5·211³/2¹⁵`), 50.a1
  (`−349938025/8 = −5²·241³/2³`), with isogeny degrees 3, 5, 15. Conductor `50 = 2·5²`. Bad
  L-factor at 2 is `1 + T` (non-split multiplicative reduction **over `ℚ` already**), at 5 it is
  `1` (additive). So all four candidate `E` agree on the 2-adic question, and the reduction at 2
  is multiplicative, not just potentially so.
- `j = −25/2` is right: `v₂ = −1`, `v₅ = 2` (`serreJ_padicVal_two`, `serreJ_padicVal_five`).

### The reduction theorems

- **Tate criterion.** J. Silverman, *The Arithmetic of Elliptic Curves*, GTM 106, 2nd ed.,
  Prop. VII.5.4 (semistable reduction after a finite extension) and Prop. VII.5.5 (potential good
  reduction iff `j` integral), hence potentially multiplicative iff `v(j) < 0`. Same criterion in
  LMFDB knowl `ec.potential_good_reduction` (Cremona). Tate curve: Silverman, *Advanced Topics*,
  GTM 151, Thm V.5.3 (`E ≅ E_q`, `G_m/q^ℤ`, over an extension of degree ≤ 2 when `v(j) < 0`).
- **Raynaud.** M. Raynaud, *Spécialisation du foncteur de Picard*, Publ. IHÉS 38 (1970); BLR
  *Néron Models* §9.5 Thm 4 (`Pic⁰` of a semistable model is the identity component of the Néron
  model of the Jacobian) and §9.2 Ex. 8 (its toric rank is `rk H¹(Γ, ℤ) = b₁(Γ)`). The §9.2
  Ex. 8 citation is confirmed second-hand: S. Anni, P. Lemos, S. Siksek, arXiv:1507.05913,
  Prop. 1.1, "the rank of the torus `T` is equal to the rank of `H¹(Γ, ℤ)`", citing BLR §9.2
  Ex. 8. The toric rank does not depend on the choice of semistable model (same source, §1.2).
- **Stable reduction of curves ⇔ semistable reduction of the Jacobian.** P. Deligne,
  D. Mumford, Publ. IHÉS 36 (1969), Thm 2.4 (and 1.11: the automorphism scheme of a stable curve
  is finite and unramified). Grothendieck, SGA 7 I, Exp. IX (LNM 288), semistable reduction theorem.
- **Isogeny invariance of the toric rank.** I found no single online statement to quote. The
  argument used here: over `K` where `A` is semistable, `dim V_ℓ(A)^I = 2a + t` with
  `dim A = a + t` (Grothendieck SGA 7 IX §2; `T_ℓ(A)^I = T_ℓ(Ã⁰)`, Serre–Tate, *Good reduction of
  abelian varieties*, Ann. Math. 88 (1968) §1), so `t = 2 dim A − dim V_ℓ(A)^I`, which depends only
  on the Galois module `V_ℓ(A)`; an isogeny gives `V_ℓ(A) ≅ V_ℓ(B)`. The structure of `Ã⁰`
  (torus `T`, abelian part `B`, `t + a = d`) is also quoted from [Gr §2.5] in Brumer–Kramer,
  arXiv:math/0011270 §2. BLR §7.3 was not checked online.

### Disagreements found

1. **arXiv:1009.6116 is not Braden–Northover.** It is P. Padovani, *The microJy and nanoJy radio
   sky* (astronomy). The Braden–Northover Bring paper is **arXiv:1206.6004**, SIGMA 8 (2012) 065,
   titled *Bring's Curve: its Period Matrix and the Vector of Riemann Constants*. The previous
   audit's title ("its period matrix, boundary behaviour, and conjugate curves") is wrong. That
   paper does **not** state `Jac ~ E⁴`, and does not cite Serre.
2. **Labels of `τ₀` vs `5τ₀`.** Braden–Disney-Hogg put `j(τ₀) = −5·29³/2⁵` and
   `j(5τ₀) = −25/2`. The comments in `QOU/Nuclear/BringEllipticCurveJInvariant.lean`
   (`bring_j_five_tau_zero`) call `−5·29³/2⁵` "`j(5τ₀)`", i.e. the opposite assignment. Immaterial
   here (every `j` in class 50.a has `v₂ < 0`), but the corpus label should be checked against
   Riera–Rodríguez Thm 2. Not edited (existing file).
3. **Field of definition.** The isogeny `Jac(Bring) ~ E⁴` is not stated over `ℚ` in any source
   found; Braden–Disney-Hogg's maps live over `ℚ(ζ₅)` / `ℚ(i)`. Over `ℚ` the factors could be
   twists or other members of 50.a. The route needs only a finite extension of `ℚ₂`, and every
   quadratic twist or isogenous curve has the same `j` up to the class, so this does not break it.
4. **No source states the conclusion.** No paper found says Bring's curve has totally degenerate
   (Mumford) reduction at 2, or computes its stable reduction. The conclusion is a deduction from
   the cited theorems, not a cited result.
5. **Herrlich at small `p`.** Cornelissen–Kato–Kontogeorgis (arXiv:math/9908173) quote Herrlich's
   `|Aut| ≤ 12(g − 1)` only for `p ≥ 7`. I did not find Herrlich's bounds for `p = 2, 3, 5`, so I
   cannot confirm independently that `|S₅| = 120 = 40(g − 1)` is allowed for a 2-adic Mumford
   curve of genus 4. The deduction above implies it is; no contradiction was found, but this is
   unchecked.

**Corpus grep** (`folio/`, `docs/`, `lean/QOU`: toric rank, Raynaud, Néron, potentially
multiplicative, Tate curve, 2-adic + Bring): only the previous audit and
`BringEllipticCurveJInvariant.lean` (which notes `v₂(j) < 0` ⇒ Tate curve at 2). No prior
formalisation of the chain.

## Result (Lean)

Sorry-free; no `axiom`, no `instance`. `#print axioms` (scratch copy) gives `propext`,
`Classical.choice`, `Quot.sound` only, for every theorem below
(`totallyDegenerate_iff_b1_eq_arithGenus` needs only `propext`, `Quot.sound`). Checked with
lean-direct (`lean` 4.24.0, no `lake`).

**Arithmetic/combinatorial**:
`folio/quantum-observable-universe/lean/QOU/MassTheory/BringTwoAdicReduction.lean`
(namespace `QOU.MassTheory.BringTwoAdicReduction`).

- `totallyDegenerate_iff_b1_eq_arithGenus`: a stable graph is totally degenerate iff
  `b₁ = arithGenus` ("toric rank = g ⇔ abelian rank `Σ g_v` = 0"). Proved.
- `SplitReduction p g`: reduction data at `p` of a Jacobian isogenous to `E₁ × ⋯ × E_g`, over a
  fixed finite extension `K/ℚ_p`. Fields carrying cited theorems (hypotheses, not proved):
  `tate` (`potMult i ↔ v_p(j i) < 0`, Silverman VII.5.4–5.5), `factor_toric` (toric rank 1 iff
  multiplicative, Tate curve), `product_additive` (Néron models of products), `isogeny_invariant`.
- `toricRank_eq_count`, `toricRank_eq_card_of_forall_neg`, `toricRank_eq_zero_of_forall_nonneg`:
  toric rank of `Jac` = number of factors with `v_p(j) < 0`; all negative ⇒ `g`; all `≥ 0` ⇒ `0`.
- `RaynaudBridge Γ g t`: fields `toric_eq_b1` (`t = b₁(Γ)`, Raynaud / BLR 9.2 Ex. 8, 9.5 Thm 4)
  and `arithGenus_eq` (special fibre has arithmetic genus `g`). Hypotheses, not proved.
- `totallyDegenerate_of_forall_neg`: `v_p(j) < 0` for every factor + Raynaud bridge ⇒ `Γ`
  totally degenerate with `b₁ = g`. `b1_eq_zero_of_forall_nonneg`: the opposite case gives a tree
  with `Σ g_v = g`.
- `bring_two_adic_totallyDegenerate`, `bring_two_adic_b1_eq_four`: with `g = g(Bring)` (from
  the tiling, `bringFactorCount_eq`) and every `j = serreJ` (`serreJ_eq` reuses
  `bring_serre_j_invariant`), the 2-adic dual graph is totally degenerate, `arithGenus = g(Bring)`,
  `b₁ = 4` — exactly the hypotheses of `BringMaximalDegeneration.b1_eq_four`.
- `bring_five_adic_b1_eq_zero`, `bring_five_adic_not_totallyDegenerate`: at 5, `b₁ = 0`,
  `Σ g_v = 4`; not totally degenerate.
- `dipole5`, `dipole5_b1`, `dipole5_arithGenus`, `dipole5_not_trivalent`,
  `dipole5_rot_order_five`: two rational components meeting in five nodes is a totally degenerate
  stable graph of Bring's genus (`b₁ = 5 − 2 + 1 = 4`), not trivalent, with a non-trivial
  automorphism of order 5. So `aut_trivial_of_pow_five` (trivalent only) does not obstruct a
  `C₅`-compatible total degeneration. **Not** claimed to be Bring's 2-adic graph.
- `modelSplitReduction`, `hypotheses_consistent`: the hypothesis fields are jointly satisfiable
  (a model with all factors multiplicative and `Γ = dipole5`), so the chain is not vacuous. The
  model is not a claim about Bring's curve.

**Period**:
`folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/BringTwoAdicVanishingPeriods.lean`
(namespace `QOU.Archimedean.BringTwoAdicVanishingPeriods`).

- `graphCycleSum_two_adic (Core; formerly graphPeriodSum_two_adic)`: under the same hypotheses, `graphPeriodSum Γ = vanishingPeriodSum 4`.
- `phi_equation_two_adic`: the Φ *equation* `channelCount · (1/‖graphPeriodSum Γ‖) = a₀` holds on
  the 2-adic dual graph. An equation, not the class `GermPeriodShare`. Caveat below.

Both files are imported in `QOU.lean`. No existing Lean file was edited.

## Deep theorems carried as named hypotheses (not proved, not axioms)

| Field | Theorem | Source |
|---|---|---|
| `SplitReduction.tate` | `E` potentially multiplicative ⇔ `v(j) < 0` | Silverman AEC VII.5.4, VII.5.5 |
| `SplitReduction.factor_toric` | over `K`, identity component `G_m` (mult.) or `E~` (good) | Tate curve, Silverman ATAEC V.5.3 |
| `SplitReduction.product_additive` | Néron model of a product = product | Néron mapping property, BLR §1.2 |
| `SplitReduction.isogeny_invariant` | toric rank is an isogeny invariant; `Jac(Bring) ~ E⁴` over `K` | SGA 7 IX §2, Serre–Tate §1; Riera–Rodríguez p.188 (Serre) |
| `RaynaudBridge.toric_eq_b1` | toric rank of Néron model of `Jac` = `b₁` of stable dual graph | Raynaud 1970; BLR §9.2 Ex. 8, §9.5 Thm 4 |
| `RaynaudBridge.arithGenus_eq` | special fibre of the stable model has arithmetic genus `g` | Deligne–Mumford 1969 |

The isogeny `Jac(Bring) ~ E⁴` itself (Serre, as quoted by Riera–Rodríguez) enters only through
the choice `g = 4` factors all with `j = −25/2`; it is not formalised.

## Does this close `GermDegenerationIsMumford`?

**No. It is still open.** What the 2-adic route shows, conditional on the cited theorems, is
that Bring's curve has **some** totally degenerate stable reduction: the one over a finite
extension of `ℚ₂`. It is canonical (stable reduction is unique), it is forced by `v₂(j) = −1`
and not chosen, and its `b₁ = 4` comes from the toric rank, not from picking a graph. That answers
the "which boundary stratum of `M̄₄`?" objection of finding 1 *in the arithmetic setting only*.

It does not reach the germ, for three reasons.

1. **Different base.** `GermDegenerationIsMumford` is about the Legendre/Tate family of the
   elliptic factor over the complex `q`-disc (germ steps G1–G3): a one-parameter archimedean
   family with monodromy at `q → 0`. The 2-adic degeneration is the fibre of `Bring/ℤ_K` over the
   closed point of `Spec 𝒪_K`, `K/ℚ₂` finite. There is no family parameter; the "degeneration" is
   reduction mod a prime. The common structure is Tate uniformisation `G_m/q^ℤ` (complex `q` vs
   2-adic `q_E` with `v(q_E) = −v(j) = 1`), but nothing in the corpus or the literature maps one
   to the other, and Bring's curve itself is rigid over `ℂ` (finding 1 of the previous audit).
2. **The period is archimedean.** `graphPeriodSum Γ` assigns `∮ dq/q` (norm `2π`) to each cycle.
   For a 2-adic `Γ` that is a transfer of the count `b₁(Γ) = 4` into the archimedean period sum,
   not a period computed on a family. `phi_equation_two_adic` therefore says "the 2-adic graph has
   the right count", nothing about which complex period Φ's `μ₁` inverts.
3. **The extension step is the hypothesis.** `GermDegenerationIsMumford` asserts that the
   germ's degeneration (the Legendre cusp of `E`) *extends to a degeneration of Bring's curve*
   with totally degenerate special fibre. The 2-adic result does not produce any family of curves
   through Bring's curve, complex or otherwise, and `E_τ⁴` is still not shown to be a family of
   Jacobians.

So the Lean results remove one worry (total degeneration of Bring with `b₁ = 4` exists and is
canonical, at 2, given the cited theorems) and leave the germ link exactly as open as before.

**Remark (not formalised).** By Deligne–Mumford 1.11 the `S₅` action specialises faithfully to the
2-adic special fibre, and since every rational component has at least three special points it
acts faithfully on the half-edges of `Γ`. With `|V| ≤ 6`, `|E| ≤ 9` this is a strong constraint:
the bouquet of four loops is excluded (its automorphism group, of order `2⁴·4! = 384`, has no
element of order 5), trivalent graphs are excluded (`aut_trivial_of_pow_five`), and the five-edge
dipole is compatible (`S₅` permuting the edges, with `H₁(Γ) ≅` the standard 4-dimensional
representation). Whether Bring's 2-adic graph is the dipole is not computed; it would need a
2-adic model of the curve. Residue characteristic 2 divides `|S₅|`, so wild ramification may
occur and this remark should not be over-read.

## What is still open

- `GermDegenerationIsMumford` (unchanged).
- The cited theorems in the table above (none in Mathlib).
- The actual 2-adic dual graph of Bring's curve, and the 2-adic field over which it is reached.
- The `τ₀`/`5τ₀` labelling in `BringEllipticCurveJInvariant.lean` (disagreement 2).
- The bibliographic error in the previous audit (Braden–Northover title / arXiv number;
  disagreement 1). Not edited here.
