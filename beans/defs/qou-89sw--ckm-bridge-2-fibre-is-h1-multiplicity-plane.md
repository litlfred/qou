---
# qou-89sw
$schema: bean/1.0.0
title: 'conj:ckm-hodge-dual-coupling bridge 2: identify the rank-two fibre tau(V) with the S5-multiplicity plane of H^1(Bring)'
status: completed
type: task
priority: normal
tags:
    - conjecture
    - result-completeness
    - sm-26
    - ckm
    - vacuum-algebra
created_at: 2026-12-18T21:15:00Z
updated_at: 2026-12-22T16:04:25Z
parent: qou-8lxd
---

Bridge 2 of conj:ckm-hodge-dual-coupling as restated over the rank-two vacuum algebra Vac(V) (owner card 2026-12-18 20:56:57Z, card cmsg_01CLiYvjTLE97k3bqmy2GDQMPNPUr9rhiJxgipmn4ugEPF, verbatim option "Restate over the vacuum ring"). The block states this as an interpretation step: tau(V) is the S5-multiplicity plane of H^1(B;R), with J the Hodge star and c acting as a reflection sigma = (a,b;b,-a), a^2+b^2=1, anticommuting with J. In Lean it is the explicit field `real_structure` of `VacuumMirrorCouplingPremise`; `vacuumMirrorCoupling_gives_orientationOddFlip` uses it to reach `OrientationOddFlipPremise`. Audit docs/audits/2026-12-18-sm-conditional-ckm.md §6h.

## Done when

The identification is derived (an S5-equivariant isomorphism tau(V) -> multiplicity plane carrying the rotation J to the Hodge star and the mirror E_s -> E_s^T to conjugation by sigma), with narrative + Lean, no proof holes; or a no-go is proved; or the owner keeps it as a named interpretation step.


## 2026-12-20 — claimed; derivation sketch narrows bridge 2 (EW lane drain)
Literature: Riera–Rodríguez 1992 (Aut(B) = S5 holomorphic, signature (2,4,5); coordinate conjugation c commutes with S5), Braden–Northover 2012; both already cited in QOU/StandardModel/BringRealStructureTransport.lean.

1. **H¹(B;C) ≅ 2·(4 ⊗ sgn) as an S5-module** (derived, not cited). Lefschetz for a holomorphic automorphism g ≠ 1: tr(g | H¹) = 2 − #Fix(g). Point stabilisers are the cone groups of (2,4,5): C2 = ⟨transposition⟩ (forced: the 4-cycle is odd, the 5-cycle even), C4, C5. #Fix(g) = Σ_H |C(g)|·|gᴳ ∩ H| / |H|.
   class:   1   (12)  (12)(34) (123) (1234) (12345) (123)(45)
   #Fix:    -    6     2        0     2      4       0
   χ_H¹:    8   −4     0        2     0     −2       2   = 2·χ(4⊗sgn) = 2·(4,−2,0,1,0,−1,1).
   Check: ⟨χ,χ⟩ = 480/120 = 4, ⟨χ,χ_{4'}⟩ = 240/120 = 2.
2. So H¹(B;R) ≅ 4'_R ⊗ M with M = Hom_S5(4', H¹) a real plane; 4' is absolutely irreducible, so End_S5(H¹) = End(M) = M₂(R) (Schur).
3. The Hodge star J commutes with holomorphic automorphisms, J² = −1; c* commutes with S5, c*² = 1, c*J = −Jc* (c reverses orientation). Both lie in End(M). In a basis with J = (0,−1;1,0), any σ with σ² = 1, σJ = −Jσ is (a,b;b,−a) with a²+b² = 1 (ring identity; Lean-able over any CommRing).
4. Uniqueness of the identification: for two reflections σ, σ₀ anticommuting with J, P = 1 + σσ₀ satisfies Pσ₀ = σP and PJ = JP over any commutative ring; det P = 2 + 2a, and when a = −1 use P = J. So any rank-two (J, σ)-plane is isomorphic to M, J ↦ J, σ ↦ c*, unique up to a scalar (M₂(R) is simple; Cl₁,₁ ≅ M₂(R)). On R[J] ≅ C, transpose = conjugation by any such σ, which is the block's mirror E_s ↦ E_s^T.

Narrowed open part: bridge 2 is derived once τ(V) is shown to carry a complex structure J and a J-anticommuting involution (its mirror). The S5-equivariance in "Done when" is automatic: S5 acts only on the 4' factor. Content change (block + Lean) needs an owner card before any PR (math repo rule).

Sharper (same day): the block already gives τ(V) its rotation J (J² = −1), and [2,1,1,1] in the block is exactly 4' = 4 ⊗ sgn, matching step 1. Any two real planes with a complex structure are isomorphic J ↦ J, the isomorphism unique up to R[J]^× (maps commuting with J are r + sJ). Transport c* back along it: τ(V) gets a reflection σ anticommuting with J, with angle (a,b) fixed only up to that R[J]^× choice, which is why the block's (a,b) is free. So bridge 2 as worded is a theorem, not an interpretation step; the physical content sits in bridge 1 (isometries of B acting on τ(V)). Proposed restatement: Proposition + ring-first Lean (reflection normal form, P = 1 + σσ₀ intertwiner, J-centraliser = R[J]); H¹ character cited via Riera–Rodríguez signature (2,4,5). Awaiting owner card.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T16:04:25Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Done. PR #17140 is on main: prop ckm-fibre-is-h1-multiplicity-plane derives the identification of tau(V) with the S5-multiplicity plane, carrying J to the Hodge star and the mirror to conjugation by sigma (Lean QOU.StandardModel.BringMultiplicityPlane, no sorry). The H^1 character and "c commutes with S5" are cited inputs. The remaining question, why the coupling is J, is qou-jyhx.
