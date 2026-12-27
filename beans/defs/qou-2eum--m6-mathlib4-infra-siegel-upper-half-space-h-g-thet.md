---
# qou-2eum
$schema: bean/1.0.0
title: 'M6 [Mathlib4 Infra]: Siegel Upper Half-Space H_g, Theta Characteristics, Bring''s Curve S₅ & X₀(15) Period Isogeny'
status: in-progress
type: feature
priority: high
tags:
    - lean
    - mathlib-gap
    - siegel-modular
    - brings-curve
created_at: 2026-11-19T08:19:50Z
updated_at: 2026-12-23T01:22:43Z
parent: qou-dxbw
targets:
    - 'rem:maximal-ideal-defect-remark'
    - 'def:unit-particle-state'
---

## Scope & Audit Metrics (`M6_SIEGEL_THETA_MODULAR_CURVES`)

- **Source Witness:** `computations/audits/lean-axiom-field-and-mathlib-gap-audit.witness.json`
- **Mathlib4 Target Surface:** Siegel upper half-space H_g & Sp(2g,Z) modular action, Riemann theta functions & even/odd theta characteristics, Jacobian & Prym varieties, Bring's genus-4 curve S_5 automorphism representation & period matrix, modular curve X_0(15) & elliptic period isogenies, Kronecker limit formula, and polarized Epstein zeta
- **Cross-Linked Existing Beans:** `qou-k7ad`, `qou-r7qm`, `5lcg`, `qou-c8p8`, `qou-rtxm`
- **Uninstantiated / Toy Carriers:** **12** (`0` uninstantiated `class`es, `11` uninstantiated `structure`s, `1` `TOY_ONLY_INSTANCE`) across `11` `.lean` files
- **Total `Prop` Fields:** `32`  |  **Downstream Theorem/Def Consumers:** `4`
- **Standalone `axiom` / `opaque` Declarations in Cluster:** `0` `axiom`, `0` `opaque`

---

## Concrete Mathlib4 / QOU Build Plan

1. **Siegel Upper Half-Space $\mathfrak{H}_g$ & Riemann Theta Characteristics:** Define $\mathfrak{H}_g = \{\Omega \in M_g(\mathbb{C}) \mid \Omega^T = \Omega,\, \mathrm{Im}\,\Omega > 0\}$, $\mathrm{Sp}(2g, \mathbb{Z})$ action, and Riemann $\theta[\varepsilon,\delta](z, \Omega)$ parity/periodicity.
2. **Bring's Genus-4 Curve $S_5$ Automorphisms & Klein Icosahedral Bridge:** Replace the toy instance on `KleinBringIcosahedralBridge` (`brings-surface/klein-bring-icosahedral-bridge.lean:217`) and instantiate `DescartesSchurWeyl`, `DescartesBraidStructure`, `DescartesBraidRep`, and `Dic3Data` on the explicit homogeneous equations $\sum_{i=1}^5 x_i^k = 0$ ($k=1,2,3$).
3. **Modular Curve $X_0(15)$ & Elliptic Period Decomposition:** Formalize the genus-4 $\mathrm{Jac}(\mathrm{Bring}) \sim E_{15}^4$ isogeny decomposition (`JetSWArchDecomposition`) and Kronecker limit / polarized Epstein zeta identities.

---

## Top Priority Uninstantiated / Toy Carriers (Ranked by Consumer Count)

| Status | Kind | Carrier (`class` / `structure`) | Consumers | Prop Flds | Data Flds | Location (`folio/quantum-observable-universe/...`) |
|---|---|---|---:|---:|---:|---|
| `UNINST` | `structure` | `QOU.Archimedean.DescartesSchurWeyl` | 2 | 2 | 5 | `brings-surface/descartes-knot-eigenbasis.lean:219` |
| `UNINST` | `structure` | `QOU.Dic3Data` | 1 | 4 | 4 | `brings-surface/su2-generators.lean:27` |
| `UNINST` | `structure` | `QOU.Brings.JetSWArchDecomposition` | 1 | 2 | 4 | `brings-surface/jet-sw-tau-decomposition.lean:52` |
| `TOY_ONLY` | `class` | `QOU.KleinBringBridge.KleinBringIcosahedralBridge` | 0 | 6 | 0 | `brings-surface/klein-bring-icosahedral-bridge.lean:217` |
| `UNINST` | `structure` | `QOU.Archimedean.DescartesBraidStructure` | 0 | 4 | 5 | `brings-surface/descartes-braid-structure.lean:31` |
| `UNINST` | `structure` | `QOU.Archimedean.DescartesBraidRep` | 0 | 4 | 4 | `brings-surface/descartes-knot-eigenbasis.lean:254` |
| `UNINST` | `structure` | `QOU.Archimedean.GenerationScheme` | 0 | 3 | 4 | `brings-surface/generation-completeness.lean:68` |
| `UNINST` | `structure` | `QOU.Brings.BriggsKleinChart` | 0 | 2 | 3 | `brings-surface/briggs-klein-chart.lean:41` |
| `UNINST` | `structure` | `QN` | 0 | 2 | 3 | `brings-surface/orbital-fourier-decomposition.lean:71` |
| `UNINST` | `structure` | `QOU.Archimedean.TorusKnotRep` | 0 | 1 | 3 | `brings-surface/cohomological-embedding.lean:44` |
| `UNINST` | `structure` | `QOU.AlgebraicSubstrate.LocalCohomologyGroup` | 0 | 1 | 4 | `brings-surface/local-cohomology-group.lean:34` |
| `UNINST` | `structure` | `QOU.AlgebraicSubstrate.MaximalIdealDefect` | 0 | 1 | 4 | `brings-surface/maximal-ideal-defect.lean:35` |

---

## Standalone `axiom` / `opaque` Declarations in `M6_SIEGEL_THETA_MODULAR_CURVES` (Sample up to 15)

- *(none)*

## 2026-11-22 applicability review (wave-2 sibling bring-riemann-gerbes, session_01Qmmkt7Jw9nSDCzSdsd8hLX)

RESCOPE. Item 3 names 'modular curve X₀(15)' and 'Jac(Bring) ~ E_15^4'. The held source does not say that. Braden–Disney-Hogg, Bring's curve: old and new (library/arxiv-2208.13692v1, §2.2 'The period matrix'): τ₀ is a distinguished point of X₀(5); the elliptic quotients are the conductor-50 curves 50H and 50E, which Serre notes are 15-isogenous over ℚ. The 15 is an isogeny degree, not a level. The corpus already uses conductor 50 (commit 3c4c98fcc: colour cubic mapped to Cremona 50a1; Bring period-matrix gate with isogeny tuple (1,5,5,5)). Corrected question for item 3: formalize Jac(Bring) ~ E⁴ with E of conductor 50 and the 15-isogeny 50H → 50E (Riera–Rodríguez; Serre Ex. 8.3.2c), not X₀(15). Items 1–2 (Siegel H_g, theta characteristics, S₅ carriers) APPLY unchanged.

## Progress Update (2026-11-28)
- Landed `QOU/BringsSurface/BringNewtonIdealAndConductor50Arithmetic.lean` (932 lines over `[CommRing R]`) via PR #10232 (`bc4e8af41fab4141edf45332e3494d0098d0bc78`).

2026-12-15 (thread "Build Riemann-surface and Bring Lean layer", session_01Qmmkt6KbKDCAexMvPyNHc9): step 1 Siegel upper half-space PROVED in MathlibExt/SiegelUpperHalfSpace.lean (draft PR #14726, issue #14725, head 8c1c4eb00): siegel_identity in any ring, act_mem / act_one / act_mul for real symplectic M over a field with involution. Matrix-use ratchet NEW crossing (41) awaits the owner card. Theta characteristics, Bring period matrix, X0(15) remain. Keep open.

2026-12-15 (same thread): owner card chose 'Restate over Module.End first'. PR #14726 now head 9187b99: basis-free over Module.End, zero Matrix uses, act_mem for Artinian V over a commutative ring; strangler clean, KG PASS; handed to merge steward.

2026-12-15 (same thread): step 2 theta characteristics for every genus in MathlibExt/ThetaCharacteristicCount.lean (PR #14806, issue #14804): q0 zero/one counts 2^(g-1)(2^g±1), q_c refines ω with #{q0 = q0(c)} zeros, so 2^(g-1)(2^g+1) even / 2^(g-1)(2^g-1) odd characteristics; genus 4 gives 136/120. Open: every refinement is some q_c for general g; Bring period matrix; conductor-50 isogeny.

2026-12-15 (same thread): period-matrix gate, algebraic side, in MathlibExt/BringPolarizationForm.lean (PR #14822, issue #14821): C = 5 − e eᵀ, C² − 6C + 5 = 0 (eigenvalues 1,5,5,5), positive as a sum of squares, Z = τC ∈ Siegel set ⇔ ι(τ̄−τ)h(v,Cv) > 0. Open: S₅-fixed locus of 𝔥₄ equals {τC}; τ₀ stays transcendental.

- 2026-12-15 step 4: S₅-symmetric locus, PR #14893 (issue #14892), MathlibExt/BringSymmetricLocus.lean. Commutant of S₅ on H₁ = span of M₀..M₃ (kernel integer certificate, any CommRing); u(f)²=−1 ⇔ two-sheeted hyperboloid of signature (1,2); each preserves ω. Open: positivity picks one sheet (upper half-plane ⇒ line τC). Downstream beans waiting on this layer: l1je, m117, jlto, mxnu, vbz4, x581.

- 2026-12-15 step 5: positivity, PR #14927 (issue #14926), MathlibExt/BringSymmetricLocusPositivity.lean. On Q(f)=4, ω(v,u v) is positive definite ⇔ f₀−2f₁−2f₂>0 (integer SOS certificate via commutant ≅ M₂(ℚ), n=M₂−M₁, x=−2M₀+M₁−M₂). So the S₅-symmetric Siegel points form one sheet ≅ upper half-plane. Not yet done: the explicit identification with the line τC in Riera–Rodríguez period-matrix coordinates (needs the symplectic basis change and polC from BringPolarizationForm).


## 2026-12-19 claim (thread "Audit Dirac operator usage across compute and Lean", session_0151ZZJyonfKuSN3javurozQ)
Claimed at the coordinator's request while D3 of the Dirac audit waits. The last activity here was 2026-12-15 (Bring layer thread), and no PR since. Next step: identify the positive S₅-symmetric sheet (PR #14927) with the line τC in Riera–Rodríguez period-matrix coordinates, using the symplectic basis change and polC from BringPolarizationForm. Backup: qou-g0n2.

## 2026-12-22 claim (thread "Build Riemann-surface and Bring Lean layer", branch claude/bring-tau-line-91dt9i)
Re-claimed: coordinator assigned the τC step here; the Dirac-twist thread confirms it is not working it. Next: identify the positive S₅-symmetric sheet (#14927) with {τC : Im τ > 0} in Riera–Rodríguez period-matrix coordinates.

- 2026-12-22 step 6: the τC line, PR #17097 (issue #17096), MathlibExt/BringSiegelFixedLine.lean. An integral symplectic basis S (SᵀCS=J) in which α, β are block diagonal [[g,0],[0,g⁻ᵀ]]; the invariant forms are t·P (P = 5 − eeᵀ = polEnd); the fixed Siegel points are exactly τP with Im τ > 0. This closes the Riera–Rodríguez "S₅-symmetric period matrices = τP" statement in Lean. Still open on this bean: theta characteristics and X₀(15) period isogeny items (not this lane).

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claim and scope (thread "Clear stalled milestone items, part 1", session_01Qmmkt7PMZNBmBucEeLrTrE)
Claimed at the coordinator's request, for one self-contained piece of item 3 as corrected on 2026-11-22: the lattice isogeny Jac(Bring) ~ E⁴. New file MathlibExt/BringJacobianIsogeny.lean, branch claude/bring-jacobian-isogeny-2026-12-22. For P = N − e eᵀ in genus g with N = g + 1 and signs e: coker P ≅ (ℤ/N)^(g−1), and V/(ℤ^g + τPℤ^g) → E_τ^g is onto with kernel (ℤ/N)^(g−1); Bring is g = 4, N = 5, order 125. Over any commutative ring K with 1, τ independent over ℤ; no Matrix.
Not in this piece: Abel–Jacobi (that the Jacobian is this quotient), the conductor-50 identification of E, the uninstantiated carriers, the Kronecker limit formula and the Epstein zeta. The pull request waits for an owner card.

2026-12-22: draft PR #17649 (issue #17648) opened on the owner's card tap "Open it". The merge waits for a second card.

## 2026-12-22 second piece: LocalCohomologyGroup and MaximalIdealDefect (thread "Clear stalled milestone items, part 1")
Proved in MathlibExt/LocalCohomologyPrincipal.lean, branch claude/local-cohomology-at-one-2026-12-22, no pull request yet (owner card first).
- For t not a zero divisor in a commutative ring A, and any embedding of A in an injective module, R¹Γ_t(A) ≅ A[1/t]/A. It is nonzero exactly when t is not a unit, and then it is not finitely generated.
- In R[z,1/z]: ker(ev₁) = (z − 1); it is maximal exactly when R is a field; H¹ there is nonzero for every R ≠ 0. The antipode z ↦ 1/z fixes z = u exactly when u² = 1.

What this says about the paper (nothing changed yet):
- The Lean structures LocalCohomologyGroup and UnitParticleState are not about cohomology; UnitParticleState asks for a generator while its uniqueness field makes all maps from the unit equal, so in an additive category the generator is 0.
- rem:maximal-ideal-defect-remark calls z = 1 the fixed point of the antipode; z = −1 is another.
- The remark blowup-local-cohomology-origin says H¹ at z = 1 vanishes for q > 1. For R[z,1/z] it does not, whatever R is.
- def:unit-particle-state calls Li_q a generator of H¹; H¹ has no single generator as a module.
- Its remark says the q → 1 limit is the dilogarithm Li₂. The equation becomes d Li = dz/log z, whose solution is the logarithmic integral li(z).

2026-12-22: PR #17649 merged (Jacobian of Bring's curve maps onto E^4 with kernel (Z/5)^3). PR #17753 approved by the owner and with the merge steward: MaximalIdealDefect and LocalCohomologyGroup replaced by LocalCohomologyPrincipal. Still weak: UnitParticleState (its Subsingleton field forces the generator to be 0 in an additive category and contradicts the corrected text), DescartesSchurWeyl, DescartesBraidRep, BriggsKleinChart, TorusKnotRep.

2026-12-23, thread "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE): PR #17753 merged (local cohomology at z = 1, two placeholder carriers retired). PR #17804 is with the merge steward: it replaces the UnitParticleState carrier by the proved principal part of 1/log_q z. Weak carriers that remain: DescartesSchurWeyl, DescartesBraidRep, BriggsKleinChart, TorusKnotRep.

2026-12-23: PR #17804 merged (1660e970c0f2): principal part of 1/log_q z proved, UnitParticleState carrier replaced.

## 2026-12-26 complement (thread "Audit Dirac operator usage across compute and Lean", session_0151ZZJyonfKuSN3javurozQ)
Found after the fact that step 6 (PR #17097, BringSiegelFixedLine) already closed the Siegel-side statement. Branch claude/project-thread-ai9aeg head 01176e7f95 holds a complement, MathlibExt/BringPeriodMatrixLine.lean, not a PR (owner card first): it maps the complex-structure side of #14927 onto that line. Each S₅-invariant complex structure u(f) on the hyperboloid bringQ f = 4 has period matrix τ(f)·C, τ(f) = (i − (2f₀ + f₂ + f₃))/(5(f₀ − f₁)); positive sheet ⇔ f₀ − f₁ > 0 ⇔ Im τ > 0; every τ arises. Different integer symplectic basis (built from the idempotent M₂ of the commutant). lean-direct exit 0, sorry-free, standard axioms.
