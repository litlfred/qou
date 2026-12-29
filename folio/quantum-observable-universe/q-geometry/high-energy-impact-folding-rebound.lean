/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.ElectricalFoldingRebound

/-!
# Content-Block Formalisation: `prop:high-energy-impact-folding-rebound`

Conjunction witness packaging the $q$-tetrahedron hinge-fold Yekutieli Stokes identity and
gauge-invariant Frobenius lower bound, the Kron apex star–mesh kite Bianchi identity, the unit-`K₄`
`(1, 2, 2)` single-facet `4/3x` conductance stiffening, the two-stage fold-then-rebound energy
split, the Hecke double-crossing split, and the multi-fold restitution staircase from
`MathlibExt.Electrical.TopologicalFoldingRebound` and `QOU.Core.ElectricalFoldingRebound`.
-/

set_option autoImplicit false

namespace QOU.QuantumNetworks

open scoped Matrix
open MathlibExt.Electrical
open QOU.Core.ElectricalFoldingRebound
open _root_.QStep
open YekutieliIntegration
open QOU.QBeta.IotaOddSaddleOffsetAmphichiral

/-- **High-energy impact $q$-tetrahedron folding, Non-Abelian Yekutieli Stokes folding cost,
network-pleating stiffening, and two-stage rebound (`prop:high-energy-impact-folding-rebound`).** -/
theorem high_energy_impact_folding_rebound :
    (∀ {G : Type*} [Group G] (U₁₂ U₂₀ U₀₁ U₂₃ U₃₁ U₀₃ : G),
       let H₁ := holonomy [U₁₂, U₂₀, U₀₁]
       let H₂ := holonomy [U₁₂, U₂₃, U₃₁]
       let K_L := holonomy [U₀₁⁻¹, U₀₃, U₃₁]
       let K_R := holonomy [U₂₀, U₀₃, U₂₃⁻¹]
       let K_R_v1 := U₁₂ * K_R * U₁₂⁻¹
       H₁ = K_R_v1 * H₂ * K_L⁻¹ ∧ H₁ * K_L = K_R_v1 * H₂) ∧
    (∀ {G : Type*} [Group G] (g₁ g₂ g₃ b₁₂ b₂₃ b₃₁ : G),
       holonomy [g₁, b₁₂, g₂⁻¹] * holonomy [g₂, b₂₃, g₃⁻¹] * holonomy [g₃, b₃₁, g₁⁻¹] =
         g₁ * holonomy [b₁₂, b₂₃, b₃₁] * g₁⁻¹) ∧
    (∀ {n K : Type*} [Fintype n] [DecidableEq n]
       [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       {U₁₂ U₂₀ U₀₁ U₂₃ U₃₁ U₀₃ : Matrix n n K},
       IsOrthMatrix U₁₂ → IsOrthMatrix U₂₀ → IsOrthMatrix U₀₁ →
       IsOrthMatrix U₂₃ → IsOrthMatrix U₃₁ → IsOrthMatrix U₀₃ →
       U₁₂ * U₂₀ * U₀₁ ≠ U₁₂ * U₂₃ * U₃₁ →
       ∀ {E_cm : K},
         hingeFoldEnergy (U₀₁ᵀ * U₀₃ * U₃₁) (U₂₀ * U₀₃ * U₂₃ᵀ) < E_cm →
         let ΔE := hingeFoldEnergy (U₀₁ᵀ * U₀₃ * U₃₁) (U₂₀ * U₀₃ * U₂₃ᵀ)
         0 < ΔE ∧
         (1 / 4 : K) * frobNormSq (1 - (U₁₂ * U₂₀ * U₀₁) * (U₁₂ * U₂₃ * U₃₁)ᵀ) ≤ ΔE ∧
         foldRestitutionSq ΔE E_cm * E_cm = E_cm - ΔE ∧
         0 < foldRestitutionSq ΔE E_cm ∧
         foldRestitutionSq ΔE E_cm < 1) ∧
    (∀ {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K],
       let K4 := unitK4Net (K := K)
       let F_fold := K4.pleat hingeFoldMap
       F_fold.c 0 1 = 1 ∧ F_fold.c 0 2 = 2 ∧ F_fold.c 1 2 = 2 ∧
       K4.effCond 1 3 = 2 ∧ F_fold.effCond 0 2 = 8 / 3 ∧
       K4.effCond 1 3 < F_fold.effCond 0 2) ∧
    (∀ {V W : Type*} [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W] [Nonempty V]
       {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       (N : Network V K) {π : V → W},
       N.Liouville → Function.Surjective π →
       ∀ {a b : V}, π a ≠ π b →
         (N.pleat π).effRes (π a) (π b) ≤ N.effRes a b ∧
         N.effCond a b ≤ (N.pleat π).effCond (π a) (π b)) ∧
    (∀ {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {q qinv : R},
       q * qinv = 1 → ∀ (T : A),
       (T - algebraMap R A q) * (T + algebraMap R A qinv) = 0 →
       T ^ 2 = stepTwo q qinv • T + 1) ∧
    (∀ {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       {m : ℕ} (E_thresh : Fin m → K),
       (∀ i, 0 < E_thresh i) → StrictMono E_thresh →
       (∀ {i j : Fin m} {E_cm : K}, i < j → E_thresh j < E_cm →
         1 - E_thresh j / E_cm < 1 - E_thresh i / E_cm) ∧
       (∀ (i : Fin m) {E_cm₁ E_cm₂ : K}, E_thresh i < E_cm₁ → E_cm₁ < E_cm₂ →
         1 - E_thresh i / E_cm₁ < 1 - E_thresh i / E_cm₂)) ∧
    (∀ {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {q qinv : K},
       q * qinv = 1 → 1 < q →
       let h := stepTwo q qinv
       let K_L := (cayleySO2 h)ᵀ * (1 : Matrix (Fin 2) (Fin 2) K) * cayleySO2 (-h)
       let K_R := cayleySO2 h * (1 : Matrix (Fin 2) (Fin 2) K) * (cayleySO2 (-h))ᵀ
       hingeFoldEnergy K_L K_R = 128 * h ^ 2 / (qIntSym q qinv 2) ^ 4 ∧
       0 < hingeFoldEnergy K_L K_R) ∧
    (∀ {G : Type*} [Group G] (tail : List G) (W₁ W₂ H₁ H₂ : G),
       holonomy (tail ++ (tail.map (·⁻¹)).reverse) = 1 ∧
       (W₁ * H₁ * W₁⁻¹) * (W₂ * H₂ * W₂⁻¹)
         = W₁ * (H₁ * ((W₁⁻¹ * W₂) * H₂ * (W₁⁻¹ * W₂)⁻¹)) * W₁⁻¹ ∧
       ((W₁ * H₁ * W₁⁻¹) * (W₂ * H₂ * W₂⁻¹) = 1 ↔
         (W₁⁻¹ * W₂) * H₂ * (W₁⁻¹ * W₂)⁻¹ = H₁⁻¹)) ∧
    (∀ {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       {q qinv : K}, q * qinv = 1 → 0 < q → q ≠ 1 →
       (5 / 3 : K) < 1 + qIntSym q qinv 2 / 3) ∧
    -- Item 1: the hinge Stokes bound for all orthogonal transports, positive when `H₁ ≠ H₂`.
    (∀ {n K : Type*} [Fintype n] [DecidableEq n]
       [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       {U₁₂ U₂₀ U₀₁ U₂₃ U₃₁ U₀₃ : Matrix n n K},
       IsOrthMatrix U₁₂ → IsOrthMatrix U₂₀ → IsOrthMatrix U₀₁ →
       IsOrthMatrix U₂₃ → IsOrthMatrix U₃₁ → IsOrthMatrix U₀₃ →
       (1 / 4 : K) * frobNormSq (1 - (U₁₂ * U₂₀ * U₀₁) * (U₁₂ * U₂₃ * U₃₁)ᵀ) ≤
           hingeFoldEnergy (U₀₁ᵀ * U₀₃ * U₃₁) (U₂₀ * U₀₃ * U₂₃ᵀ) ∧
         (U₁₂ * U₂₀ * U₀₁ ≠ U₁₂ * U₂₃ * U₃₁ →
           0 < hingeFoldEnergy (U₀₁ᵀ * U₀₃ * U₃₁) (U₂₀ * U₀₃ * U₂₃ᵀ))) ∧
    -- Supplementary clauses. Item 1: covariant parallel wing frustration identity.
    (∀ {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
       (B : M →ₗ[R] M →ₗ[R] R) (T₁₃ T₁₀ T₂₃ T₂₀ T₀₃ : M ≃ₗ[R] M)
       (c₁₃ c₁₀ c₂₃ c₂₀ : R) (ψ₁ ψ₂ ψ₃ : M),
       let ψ₀ := T₀₃ ψ₃
       let K_L : M →ₗ[R] M := T₁₀.toLinearMap.comp (T₀₃.toLinearMap.comp T₁₃.symm.toLinearMap)
       let K_R : M →ₗ[R] M := T₂₀.toLinearMap.comp (T₀₃.toLinearMap.comp T₂₃.symm.toLinearMap)
       ((c₁₃ + c₁₀) *
         (c₁₃ * B (ψ₁ - T₁₃ ψ₃) (ψ₁ - T₁₃ ψ₃) + c₁₀ * B (ψ₁ - T₁₀ ψ₀) (ψ₁ - T₁₀ ψ₀)) =
         B ((c₁₃ + c₁₀) • ψ₁ - (c₁₃ • T₁₃ ψ₃ + c₁₀ • T₁₀ ψ₀))
           ((c₁₃ + c₁₀) • ψ₁ - (c₁₃ • T₁₃ ψ₃ + c₁₀ • T₁₀ ψ₀)) +
           c₁₃ * c₁₀ * B ((LinearMap.id (R := R) (M := M) - K_L) (T₁₃ ψ₃))
             ((LinearMap.id (R := R) (M := M) - K_L) (T₁₃ ψ₃))) ∧
       ((c₂₃ + c₂₀) *
         (c₂₃ * B (ψ₂ - T₂₃ ψ₃) (ψ₂ - T₂₃ ψ₃) + c₂₀ * B (ψ₂ - T₂₀ ψ₀) (ψ₂ - T₂₀ ψ₀)) =
         B ((c₂₃ + c₂₀) • ψ₂ - (c₂₃ • T₂₃ ψ₃ + c₂₀ • T₂₀ ψ₀))
           ((c₂₃ + c₂₀) • ψ₂ - (c₂₃ • T₂₃ ψ₃ + c₂₀ • T₂₀ ψ₀)) +
           c₂₃ * c₂₀ * B ((LinearMap.id (R := R) (M := M) - K_R) (T₂₃ ψ₃))
             ((LinearMap.id (R := R) (M := M) - K_R) (T₂₃ ψ₃)))) ∧
    -- Item 2: kite telescoping, unit-`K₄` apex weights, apex Stokes bound.
    (∀ {A : Type*} [Ring A] (K₁ K₂ K₃ : A),
       let u₁ := 1 - K₁
       let u₂ := 1 - K₂
       let u₃ := 1 - K₃
       1 - K₁ * K₂ * K₃ =
         u₁ + u₂ + u₃ - (u₁ * u₂ + u₁ * u₃ + u₂ * u₃) + u₁ * u₂ * u₃ ∧
       1 - K₁ * K₂ * K₃ = (1 - K₁) + K₁ * (1 - K₂) + K₁ * K₂ * (1 - K₃) ∧
       u₁ * u₂ - u₂ * u₁ = K₁ * K₂ - K₂ * K₁) ∧
    -- Item 2: Kron (star–mesh) elimination of the apex `v₀` of unit `K₄`, over a commutative
    -- ring with `3 * dinv = 1`: tent leg `dinv`, merged base conductance `3 * (1 + dinv) = 4`,
    -- harmonic weight `4 * w = 1` (`4 * (3 * w) = 3` over the three base edges), and the reduced
    -- Laplacian agrees with that of `K₄` on every potential harmonic at the apex.
    (∀ {R : Type*} [CommRing R] {dinv : R}, 3 * dinv = 1 →
       let c : Fin 4 → Fin 4 → R := fun x y => if x = y then 0 else 1
       MathlibExt.Electrical.degree c 0 * dinv = 1 ∧
       (∀ i j : Fin 4, i ≠ 0 → j ≠ 0 → i ≠ j →
         c i 0 * c 0 j * dinv = dinv ∧
         3 * starMesh c 0 dinv i j = 4 ∧
         ∀ w : R, starMesh c 0 dinv i j * w = c i j * (c i 0 * c 0 j * dinv) →
           4 * w = 1 ∧ 4 * (3 * w) = 3) ∧
       (∀ ψ : Fin 4 → R, ψ 0 = dinv * ∑ y ∈ Finset.univ.erase 0, c 0 y * ψ y → ∀ x : Fin 4,
         ∑ y ∈ Finset.univ.erase 0, starMesh c 0 dinv x y * (ψ x - ψ y) =
           ∑ y, c x y * (ψ x - ψ y))) ∧
    (∀ {n K : Type*} [Fintype n] [DecidableEq n]
       [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       {g₁ g₂ g₃ b₁₂ b₂₃ b₃₁ : Matrix n n K},
       IsOrthMatrix g₁ → IsOrthMatrix g₂ → IsOrthMatrix g₃ →
       IsOrthMatrix b₁₂ → IsOrthMatrix b₂₃ → IsOrthMatrix b₃₁ →
       let K₁₂ := g₁ * b₁₂ * g₂ᵀ
       let K₂₃ := g₂ * b₂₃ * g₃ᵀ
       let K₃₁ := g₃ * b₃₁ * g₁ᵀ
       let K_base := g₁ * (b₁₂ * b₂₃ * b₃₁) * g₁ᵀ
       (1 / 12 : K) * frobNormSq (1 - K_base) ≤ apexFoldEnergy K₁₂ K₂₃ K₃₁) ∧
    -- Item 3: unit-`K₄` resistances, anisotropy tensor, chiral `q`-tetrahedron stiffening.
    (∀ {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K],
       let K4 := unitK4Net (K := K)
       let F_fold := K4.pleat hingeFoldMap
       K4.effRes 1 3 = 1 / 2 ∧ F_fold.effRes 0 2 = 3 / 8 ∧ F_fold.effCond 0 1 = 2 ∧
       4 * K4.effCond 1 3 = 3 * F_fold.effCond 0 2) ∧
    (∀ {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K],
       let K4 := unitK4Net (K := K)
       let K4_perp := K4.pleat shortHingeCrease
       let F_perp := K4_perp.pleat foldSpinePerp
       K4_perp.effCond 0 2 = 8 / 3 ∧
       F_perp.effCond 0 1 = 4 ∧
       2 * F_perp.effCond 0 1 = 3 * K4_perp.effCond 0 2 ∧
       F_perp.effCond 0 1 / K4_perp.effCond 0 2 = 3 / 2 ∧
       K4.effCond 1 2 = 2 ∧
       (K4.pleat hingeFoldMap).effCond 0 1 = 2) ∧
    (∀ {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       {q qinv : K} (hq : q * qinv = 1) (hq1 : 1 < q) (hqinv_pos : 0 < qinv),
       let hq_pos := lt_trans zero_lt_one hq1
       let Q4 := chiralQTetNet q qinv (le_of_lt hq_pos) (le_of_lt hqinv_pos)
       let two_q := qIntSym q qinv 2
       let F_wing := Q4.pleat hingeFoldMap
       let Q4_perp := Q4.pleat shortHingeCrease
       let F_perp := Q4_perp.pleat foldSpinePerp
       F_wing.c 0 1 = 1 ∧
       F_wing.c 0 2 = two_q ∧
       F_wing.c 1 2 = two_q ∧
       F_wing.effCond 0 2 = two_q * (2 + two_q) / (1 + two_q) ∧
       Q4_perp.effCond 0 2 = two_q * (2 + two_q) / (1 + two_q) ∧
       F_perp.effCond 0 1 = 2 * two_q ∧
       F_perp.effCond 0 1 / Q4_perp.effCond 0 2 = 2 * (1 + two_q) / (2 + two_q) ∧
       (3 / 2 : K) < F_perp.effCond 0 1 / Q4_perp.effCond 0 2) ∧
    -- Item 3: peak-force threshold `S (1 - ΔE / E) > 1 ↔ E > S / (S - 1) · ΔE` for `S > 1`.
    (∀ {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {S ΔE E_cm : K},
       1 < S → 0 < E_cm →
       (1 < S * (1 - ΔE / E_cm) ↔ S / (S - 1) * ΔE < E_cm)) ∧
    -- Item 4: super-threshold fold-then-rebound arithmetic.
    (∀ {V W : Type*} [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W] [Nonempty V]
       {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       (N : Network V K) {π : V → W}, N.Liouville → Function.Surjective π →
       ∀ {a b : V}, π a ≠ π b → ∀ {ΔE_fold : K}, 0 < ΔE_fold →
       foldRestitutionSq ΔE_fold ΔE_fold = 0 ∧
       (∀ {E_cm : K}, ΔE_fold < E_cm →
         0 < foldRestitutionSq ΔE_fold E_cm ∧
         foldRestitutionSq ΔE_fold E_cm < 1 ∧
         reboundKinetic ΔE_fold E_cm + ΔE_fold = E_cm ∧
         N.effCond a b ≤ (N.pleat π).effCond (π a) (π b)) ∧
       (∀ (E_cm : K), generalOutgoingKinetic E_cm ΔE_fold (E_cm - ΔE_fold) = 0)) ∧
    -- Item 3: Dirichlet pullback over a commutative ring; pleating keeps connectivity and the
    -- Liouville property.
    (∀ {V W R : Type*} [Fintype V] [Fintype W] [DecidableEq W] [CommRing R]
       (N : RNetwork V R) (π : V → W) (ψ : W → R),
       (∑ u : W, ψ u * (N.pleat π).lap ψ u) = ∑ x : V, ψ (π x) * N.lap (ψ ∘ π) x) ∧
    (∀ {V W : Type*} [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W]
       {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       (N : Network V K) {π : V → W}, Function.Surjective π →
       (N.Connected → (N.pleat π).Connected) ∧ (N.Liouville → (N.pleat π).Liouville)) ∧
    -- Item 1: at `q = 1` the Cayley connection is trivial and the hinge-folding cost vanishes.
    (∀ {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K],
       hingeFoldEnergy ((cayleySO2 (0 : K))ᵀ * 1 * cayleySO2 (-0))
         (cayleySO2 (0 : K) * 1 * (cayleySO2 (-0))ᵀ) = 0) ∧
    -- Item 5: tail-invariant folding cost, series tail cancellation, bipyramid conductances.
    (∀ {A M : Type*} [Ring A] [StarRing A] {W : A},
       star W * W = 1 → W * star W = 1 → ∀ (H : A) (τ : A → M),
       (∀ a b : A, τ (a * b) = τ (b * a)) →
       τ (star (1 - W * H * star W) * (1 - W * H * star W)) = τ (star (1 - H) * (1 - H))) ∧
    (∀ {R : Type*} [CommRing R] (R_tail R_unfold R_fold : R),
       (R_tail + R_unfold) - (R_tail + R_fold) = R_unfold - R_fold) ∧
    (∀ {R : Type*} [CommRing R] {q qinv V_pos V_neg φ_eq : R},
       (q + qinv) * φ_eq = q * V_pos + qinv * V_neg →
       ∀ (c_eq : Fin 3 → Fin 3 → R) (i j : Fin 3),
       c_eq i j * (φ_eq - φ_eq) = 0 ∧
       q * (φ_eq - V_pos) + qinv * (φ_eq - V_neg) + ∑ k : Fin 3, c_eq i k * (φ_eq - φ_eq) = 0) ∧
    (∀ {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       {q qinv : K} (hq : q * qinv = 1) (hq_pos : 0 < q) (hq_ne : q ≠ 1)
       (c_eq : Fin 3 → Fin 3 → K)
       (heq_symm : ∀ r s, c_eq r s = c_eq s r)
       (heq_nn : ∀ r s, 0 ≤ c_eq r s) (hqinv_pos : 0 < qinv),
       let two_q := qIntSym q qinv 2
       let N_bip := bipyramidNet q qinv 0 c_eq (le_of_lt hq_pos) (le_of_lt hqinv_pos)
         le_rfl heq_symm heq_nn
       let N_p23 := bipyramidNet q qinv 1 c_eq (le_of_lt hq_pos) (le_of_lt hqinv_pos)
         zero_le_one heq_symm heq_nn
       ((5 : ℤ) - 9 + 7 - 2 = 1 ∧ (5 : ℤ) - 10 + 9 - 3 = 1) ∧
       N_bip.effCond 0 1 = 3 / two_q ∧
       N_p23.effCond 0 1 = (3 + two_q) / two_q ∧
       N_p23.effCond 0 1 / N_bip.effCond 0 1 = 1 + two_q / 3) ∧
    -- Item 5: amphichiral equatorial facet. Under the chirality swap `ι (a, b) = (b, a)` with
    -- `offset ι v = ½ (v - ι v)`, every diagonal pair has offset `0`; the chiral spoke pair
    -- `(q, qinv)` has `ι`-odd difference `q - qinv`, and adding its `ι`-image gives the
    -- `ι`-fixed pair `([2]_q, [2]_q)` with offset `0`.
    (∀ {R : Type*} [CommRing R] [Invertible (2 : R)] (a q qinv : R),
       offset (chiralitySwapLM (R := R)) (a, a) = 0 ∧
       ((q, qinv) - chiralitySwapLM (q, qinv)).1 = stepTwo q qinv ∧
       (q, qinv) + chiralitySwapLM (q, qinv) = (qIntSym q qinv 2, qIntSym q qinv 2) ∧
       offset (chiralitySwapLM (R := R)) ((q, qinv) + chiralitySwapLM (q, qinv)) = 0) ∧
    -- Item 5: bipyramid holonomy split and the lens holonomy across the equatorial edge `(v₁, v₂)`.
    (∀ {G : Type*} [Group G] (g_pos_1 g_pos_2 g_pos_3 g_neg_1 g_neg_2 g_neg_3 b₁₂ b₂₃ b₃₁ : G),
       let K_pos_12 := g_pos_1⁻¹ * holonomy [g_pos_1, b₁₂, g_pos_2⁻¹] * g_pos_1
       let K_pos_23 := g_pos_1⁻¹ * holonomy [g_pos_2, b₂₃, g_pos_3⁻¹] * g_pos_1
       let K_pos_31 := g_pos_1⁻¹ * holonomy [g_pos_3, b₃₁, g_pos_1⁻¹] * g_pos_1
       let K_neg_12 := g_neg_1⁻¹ * holonomy [g_neg_1, b₁₂, g_neg_2⁻¹] * g_neg_1
       let K_neg_23 := g_neg_1⁻¹ * holonomy [g_neg_2, b₂₃, g_neg_3⁻¹] * g_neg_1
       let K_neg_31 := g_neg_1⁻¹ * holonomy [g_neg_3, b₃₁, g_neg_1⁻¹] * g_neg_1
       let H_eq := holonomy [b₁₂, b₂₃, b₃₁]
       let L₁₂ := K_pos_12 * K_neg_12⁻¹
       K_pos_12 * K_pos_23 * K_pos_31 = H_eq ∧
       K_neg_12 * K_neg_23 * K_neg_31 = H_eq ∧
       (K_pos_12 * K_pos_23 * K_pos_31) * (K_neg_12 * K_neg_23 * K_neg_31)⁻¹ = 1 ∧
       L₁₂ = b₁₂ * (g_pos_2⁻¹ * g_pos_1) * (g_neg_1⁻¹ * g_neg_2) * b₁₂⁻¹ ∧
       (g_pos_1 = g_neg_1 ∧ g_pos_2 = g_neg_2 → L₁₂ = 1)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
    fun h₁₂ h₂₀ h₀₁ h₂₃ h₃₁ h₀₃ =>
      (qTetrahedron_hinge_frob_stokes_bound h₁₂ h₂₀ h₀₁ h₂₃ h₃₁ h₀₃).2,
    fun B T₁₃ T₁₀ T₂₃ T₂₀ T₀₃ c₁₃ c₁₀ c₂₃ c₂₀ ψ₁ ψ₂ ψ₃ =>
      qTetrahedron_hinge_fold_cost B T₁₃ T₁₀ T₂₃ T₂₀ T₀₃ c₁₃ c₁₀ c₂₃ c₂₀ ψ₁ ψ₂ ψ₃,
    fun K₁ K₂ K₃ => yekutieli_kite_ring_telescoping K₁ K₂ K₃,
    ?_,
    fun hg₁ hg₂ hg₃ hb₁₂ hb₂₃ hb₃₁ =>
      (kron_apex_frob_stokes_bound hg₁ hg₂ hg₃ hb₁₂ hb₂₃ hb₃₁).2.1,
    ?_, unitK4_hinge_anisotropy_tensor,
    fun hq hq1 _ => chiral_qTetrahedron_stiffening_closed_forms hq hq1, ?_,
    fun N _ hL hπ _ _ hπab _ hΔ => (four_regime_collision_classification N hL hπ hπab hΔ).2,
    fun N π ψ => RNetwork.pleat_dirichlet_pullback_eq N π ψ,
    fun N _ hπ => ⟨fun hN => N.pleat_connected hN hπ, fun hL => N.pleat_liouville hL hπ⟩,
    ?_,
    fun hWl hWr H τ hcyc => yekutieli_kite_folding_cost_tail_invariant hWl hWr H τ hcyc,
    kite_tail_series_resistance_cancels_in_stiffening_drop,
    fun hkcl c_eq i j => bipyramid_equatorial_kcl_equipotential_zero_abelian_current hkcl c_eq i j,
    ?_, ?_, ?_⟩
  · intro G _ U₁₂ U₂₀ U₀₁ U₂₃ U₃₁ U₀₃
    have h := qTetrahedron_hinge_yekutieli_stokes U₁₂ U₂₀ U₀₁ U₂₃ U₃₁ U₀₃
    exact ⟨h.1, h.2.1⟩
  · intro G _ g₁ g₂ g₃ b₁₂ b₂₃ b₃₁
    exact tetrahedron_yekutieli_kite_prod g₁ g₂ g₃ b₁₂ b₂₃ b₃₁
  · intro n K _ _ _ _ _ U₁₂ U₂₀ U₀₁ U₂₃ U₃₁ U₀₃ h₁₂ h₂₀ h₀₁ h₂₃ h₃₁ h₀₃ hne E_cm hE
    exact qTetrahedron_hinge_restitution_from_stokes h₁₂ h₂₀ h₀₁ h₂₃ h₃₁ h₀₃ hne hE
  · intro K _ _ _
    have hk := unitK4_hinge_pleat_conductance_jump (K := K)
    exact ⟨hk.1, hk.2.1, hk.2.2.1, hk.2.2.2.2.2.1, hk.2.2.2.2.2.2.1, hk.2.2.2.2.2.2.2.2.2⟩
  · intro V W _ _ _ _ _ K _ _ _ N π hL hπ a b hπab
    exact ⟨N.pleat_effRes_le hL hπ a b,
      N.pleating_increases_effective_conductance hL hπ hπab⟩
  · intro R A _ _ _ q qinv hq T hquad
    exact hecke_double_crossing_fold_rebound hq T hquad
  · intro K _ _ _ m E_thresh hpos hmono
    have hs := multifold_restitution_staircase E_thresh hpos hmono
    exact ⟨fun hij hE => (hs.1 hij hE).2.1, hs.2⟩
  · intro K _ _ _ q qinv hq hq1
    have hc := cayley_qTetrahedron_hinge_energy_closed_form hq hq1
    exact ⟨hc.2.1, hc.2.2⟩
  · intro G _ tail W₁ W₂ H₁ H₂
    exact ⟨(huygens_tail_pure_rebound_holonomy_one tail).1,
      (two_colliding_kites_relative_tail_alignment W₁ W₂ H₁ H₂).1,
      (two_colliding_kites_relative_tail_alignment W₁ W₂ H₁ H₂).2⟩
  · intro K _ _ _ q qinv hq hq_pos hq_ne
    have hb := bipyramid_conductance_and_pachner23_stiffening hq hq_pos hq_ne
      (fun _ _ => 0) (fun _ _ => rfl) (fun _ _ => le_rfl)
    rw [← hb.2.2.2.1]
    exact hb.2.2.2.2.2
  · intro R _ dinv h3
    have hd : MathlibExt.Electrical.degree
        (fun x y : Fin 4 => if x = y then (0 : R) else 1) 0 * dinv = 1 := by
      simp [MathlibExt.Electrical.degree, Finset.sum_erase_eq_sub, Fin.sum_univ_four]
      linear_combination h3
    refine ⟨hd, ?_, fun ψ hψ x => ?_⟩
    · intro i j hi hj hij
      simp only [starMesh, if_neg hi, if_neg (Ne.symm hj), if_neg hij]
      refine ⟨by ring, by linear_combination h3, fun w hw => ?_⟩
      have h4 : 4 * w = 1 := by linear_combination 3 * hw - (w - 1) * h3
      exact ⟨h4, by linear_combination 3 * h4⟩
    · -- Star–mesh at the level of potentials: eliminating `v₀` with `ψ v₀` its harmonic mean.
      set c : Fin 4 → Fin 4 → R := fun x y => if x = y then 0 else 1
      rw [← Finset.add_sum_erase Finset.univ _ (Finset.mem_univ (0 : Fin 4))]
      have e : ∀ y, starMesh c 0 dinv x y * (ψ x - ψ y)
          = c x y * (ψ x - ψ y) + c x 0 * dinv * (c 0 y * ψ x - c 0 y * ψ y) := by
        intro y; simp only [starMesh]; ring
      simp_rw [e, Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_sub_distrib,
        ← Finset.sum_mul]
      rw [show ∑ y ∈ Finset.univ.erase 0, c 0 y = MathlibExt.Electrical.degree c 0 from rfl, hψ]
      linear_combination (c x 0 * ψ x) * hd
  · intro K _ _ _
    have hk := unitK4_hinge_pleat_conductance_jump (K := K)
    exact ⟨hk.2.2.2.1, hk.2.2.2.2.1, hk.2.2.2.2.2.2.2.1, hk.2.2.2.2.2.2.2.2.1⟩
  · intro K _ _ _ S ΔE E_cm hS hE
    have hS1 : 0 < S - 1 := by linarith
    rw [div_mul_eq_mul_div, div_lt_iff₀ hS1, mul_sub, mul_one, mul_div_assoc']
    constructor
    · intro h
      have h' : 1 < S - S * ΔE / E_cm := h
      have : S * ΔE / E_cm < S - 1 := by linarith
      rw [div_lt_iff₀ hE] at this
      linarith
    · intro h
      show 1 < S - S * ΔE / E_cm
      have : S * ΔE / E_cm < S - 1 := by
        rw [div_lt_iff₀ hE]; linarith
      linarith
  · intro K _ _ _
    have hc := cayley_qTetrahedron_hinge_energy_closed_form (K := K) (q := 2) (qinv := 1 / 2)
      (by norm_num) (by norm_num)
    exact hc.1
  · intro K _ _ _ q qinv hq hq_pos hq_ne c_eq heq_symm heq_nn _
    have hb := bipyramid_conductance_and_pachner23_stiffening hq hq_pos hq_ne c_eq heq_symm heq_nn
    exact ⟨hb.1, hb.2.1, hb.2.2.1, hb.2.2.2.1⟩
  · intro R _ _ a q qinv
    have h := huygens_contact_origin_zero_and_amphichiral_offset_zero (R := R) 0 a q qinv
    exact ⟨h.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2.1, h.2.2.2.2.2.2⟩
  · intro G _ g_pos_1 g_pos_2 g_pos_3 g_neg_1 g_neg_2 g_neg_3 b₁₂ b₂₃ b₃₁
    exact bipyramid_yekutieli_holonomy_split g_pos_1 g_pos_2 g_pos_3 g_neg_1 g_neg_2 g_neg_3
      b₁₂ b₂₃ b₃₁

/-- **Hinge folding of a $q$-tetrahedron (`prop:qtetrahedron-hinge-fold-stokes`).** Yekutieli Stokes hinge relation, wing frustration identity, Frobenius Stokes floor, the Cayley closed form and its value at $q = 1$, and the folded $(1, 2, 2)$ conductances. -/
theorem qtetrahedron_hinge_fold_stokes_statement :
    (∀ {G : Type} [Group G] (U₁₂ U₂₀ U₀₁ U₂₃ U₃₁ U₀₃ : G),
       let H₁ := holonomy [U₁₂, U₂₀, U₀₁]
       let H₂ := holonomy [U₁₂, U₂₃, U₃₁]
       let K_L := holonomy [U₀₁⁻¹, U₀₃, U₃₁]
       let K_R := holonomy [U₂₀, U₀₃, U₂₃⁻¹]
       let K_R_v1 := U₁₂ * K_R * U₁₂⁻¹
       H₁ = K_R_v1 * H₂ * K_L⁻¹ ∧ H₁ * K_L = K_R_v1 * H₂) ∧
    (∀ {R M : Type} [CommRing R] [AddCommGroup M] [Module R M]
       (B : M →ₗ[R] M →ₗ[R] R) (T₁₃ T₁₀ T₂₃ T₂₀ T₀₃ : M ≃ₗ[R] M)
       (c₁₃ c₁₀ c₂₃ c₂₀ : R) (ψ₁ ψ₂ ψ₃ : M),
       let ψ₀ := T₀₃ ψ₃
       let K_L : M →ₗ[R] M := T₁₀.toLinearMap.comp (T₀₃.toLinearMap.comp T₁₃.symm.toLinearMap)
       let K_R : M →ₗ[R] M := T₂₀.toLinearMap.comp (T₀₃.toLinearMap.comp T₂₃.symm.toLinearMap)
       ((c₁₃ + c₁₀) *
         (c₁₃ * B (ψ₁ - T₁₃ ψ₃) (ψ₁ - T₁₃ ψ₃) + c₁₀ * B (ψ₁ - T₁₀ ψ₀) (ψ₁ - T₁₀ ψ₀)) =
         B ((c₁₃ + c₁₀) • ψ₁ - (c₁₃ • T₁₃ ψ₃ + c₁₀ • T₁₀ ψ₀))
           ((c₁₃ + c₁₀) • ψ₁ - (c₁₃ • T₁₃ ψ₃ + c₁₀ • T₁₀ ψ₀)) +
           c₁₃ * c₁₀ * B ((LinearMap.id (R := R) (M := M) - K_L) (T₁₃ ψ₃))
             ((LinearMap.id (R := R) (M := M) - K_L) (T₁₃ ψ₃))) ∧
       ((c₂₃ + c₂₀) *
         (c₂₃ * B (ψ₂ - T₂₃ ψ₃) (ψ₂ - T₂₃ ψ₃) + c₂₀ * B (ψ₂ - T₂₀ ψ₀) (ψ₂ - T₂₀ ψ₀)) =
         B ((c₂₃ + c₂₀) • ψ₂ - (c₂₃ • T₂₃ ψ₃ + c₂₀ • T₂₀ ψ₀))
           ((c₂₃ + c₂₀) • ψ₂ - (c₂₃ • T₂₃ ψ₃ + c₂₀ • T₂₀ ψ₀)) +
           c₂₃ * c₂₀ * B ((LinearMap.id (R := R) (M := M) - K_R) (T₂₃ ψ₃))
             ((LinearMap.id (R := R) (M := M) - K_R) (T₂₃ ψ₃)))) ∧
    (∀ {n K : Type} [Fintype n] [DecidableEq n]
       [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       {U₁₂ U₂₀ U₀₁ U₂₃ U₃₁ U₀₃ : Matrix n n K},
       IsOrthMatrix U₁₂ → IsOrthMatrix U₂₀ → IsOrthMatrix U₀₁ →
       IsOrthMatrix U₂₃ → IsOrthMatrix U₃₁ → IsOrthMatrix U₀₃ →
       (1 / 4 : K) * frobNormSq (1 - (U₁₂ * U₂₀ * U₀₁) * (U₁₂ * U₂₃ * U₃₁)ᵀ) ≤
           hingeFoldEnergy (U₀₁ᵀ * U₀₃ * U₃₁) (U₂₀ * U₀₃ * U₂₃ᵀ) ∧
         (U₁₂ * U₂₀ * U₀₁ ≠ U₁₂ * U₂₃ * U₃₁ →
           0 < hingeFoldEnergy (U₀₁ᵀ * U₀₃ * U₃₁) (U₂₀ * U₀₃ * U₂₃ᵀ))) ∧
    (∀ {K : Type} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {q qinv : K},
       q * qinv = 1 → 1 < q →
       let h := stepTwo q qinv
       let K_L := (cayleySO2 h)ᵀ * (1 : Matrix (Fin 2) (Fin 2) K) * cayleySO2 (-h)
       let K_R := cayleySO2 h * (1 : Matrix (Fin 2) (Fin 2) K) * (cayleySO2 (-h))ᵀ
       hingeFoldEnergy K_L K_R = 128 * h ^ 2 / (qIntSym q qinv 2) ^ 4 ∧
       0 < hingeFoldEnergy K_L K_R) ∧
    (∀ {K : Type} [Field K] [LinearOrder K] [IsStrictOrderedRing K],
       hingeFoldEnergy ((cayleySO2 (0 : K))ᵀ * 1 * cayleySO2 (-0))
         (cayleySO2 (0 : K) * 1 * (cayleySO2 (-0))ᵀ) = 0) ∧
    (∀ {K : Type} [Field K] [LinearOrder K] [IsStrictOrderedRing K],
       let K4 := unitK4Net (K := K)
       let F_fold := K4.pleat hingeFoldMap
       F_fold.c 0 1 = 1 ∧ F_fold.c 0 2 = 2 ∧ F_fold.c 1 2 = 2 ∧
       K4.effCond 1 3 = 2 ∧ F_fold.effCond 0 2 = 8 / 3 ∧
       K4.effCond 1 3 < F_fold.effCond 0 2) :=
  ⟨high_energy_impact_folding_rebound.{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}.1,
    high_energy_impact_folding_rebound.{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}.2.2.2.2.2.2.2.2.2.2.2.1,
    high_energy_impact_folding_rebound.{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}.2.2.2.2.2.2.2.2.2.2.1,
    high_energy_impact_folding_rebound.{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}.2.2.2.2.2.2.2.1,
    high_energy_impact_folding_rebound.{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    high_energy_impact_folding_rebound.{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}.2.2.2.1⟩

/-- **Kron apex folding (`prop:kron-apex-fold-stokes`).** Kite product, kite telescoping, star–mesh elimination of the apex of unit $K_4$, and the apex Stokes bound. -/
theorem kron_apex_fold_stokes_statement :
    (∀ {G : Type} [Group G] (g₁ g₂ g₃ b₁₂ b₂₃ b₃₁ : G),
       holonomy [g₁, b₁₂, g₂⁻¹] * holonomy [g₂, b₂₃, g₃⁻¹] * holonomy [g₃, b₃₁, g₁⁻¹] =
         g₁ * holonomy [b₁₂, b₂₃, b₃₁] * g₁⁻¹) ∧
    (∀ {A : Type} [Ring A] (K₁ K₂ K₃ : A),
       let u₁ := 1 - K₁
       let u₂ := 1 - K₂
       let u₃ := 1 - K₃
       1 - K₁ * K₂ * K₃ =
         u₁ + u₂ + u₃ - (u₁ * u₂ + u₁ * u₃ + u₂ * u₃) + u₁ * u₂ * u₃ ∧
       1 - K₁ * K₂ * K₃ = (1 - K₁) + K₁ * (1 - K₂) + K₁ * K₂ * (1 - K₃) ∧
       u₁ * u₂ - u₂ * u₁ = K₁ * K₂ - K₂ * K₁) ∧
    (∀ {R : Type} [CommRing R] {dinv : R}, 3 * dinv = 1 →
       let c : Fin 4 → Fin 4 → R := fun x y => if x = y then 0 else 1
       MathlibExt.Electrical.degree c 0 * dinv = 1 ∧
       (∀ i j : Fin 4, i ≠ 0 → j ≠ 0 → i ≠ j →
         c i 0 * c 0 j * dinv = dinv ∧
         3 * starMesh c 0 dinv i j = 4 ∧
         ∀ w : R, starMesh c 0 dinv i j * w = c i j * (c i 0 * c 0 j * dinv) →
           4 * w = 1 ∧ 4 * (3 * w) = 3) ∧
       (∀ ψ : Fin 4 → R, ψ 0 = dinv * ∑ y ∈ Finset.univ.erase 0, c 0 y * ψ y → ∀ x : Fin 4,
         ∑ y ∈ Finset.univ.erase 0, starMesh c 0 dinv x y * (ψ x - ψ y) =
           ∑ y, c x y * (ψ x - ψ y))) ∧
    (∀ {n K : Type} [Fintype n] [DecidableEq n]
       [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       {g₁ g₂ g₃ b₁₂ b₂₃ b₃₁ : Matrix n n K},
       IsOrthMatrix g₁ → IsOrthMatrix g₂ → IsOrthMatrix g₃ →
       IsOrthMatrix b₁₂ → IsOrthMatrix b₂₃ → IsOrthMatrix b₃₁ →
       let K₁₂ := g₁ * b₁₂ * g₂ᵀ
       let K₂₃ := g₂ * b₂₃ * g₃ᵀ
       let K₃₁ := g₃ * b₃₁ * g₁ᵀ
       let K_base := g₁ * (b₁₂ * b₂₃ * b₃₁) * g₁ᵀ
       (1 / 12 : K) * frobNormSq (1 - K_base) ≤ apexFoldEnergy K₁₂ K₂₃ K₃₁) :=
  ⟨high_energy_impact_folding_rebound.{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}.2.1,
    high_energy_impact_folding_rebound.{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}.2.2.2.2.2.2.2.2.2.2.2.2.1,
    high_energy_impact_folding_rebound.{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    high_energy_impact_folding_rebound.{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩

/-- **Kite tails, the amphichiral bipyramid and Pachner $2 \to 3$ stiffening (`prop:bipyramid-pachner-stiffening`).** -/
theorem bipyramid_pachner_stiffening_statement :
    (∀ {G : Type} [Group G] (tail : List G) (W₁ W₂ H₁ H₂ : G),
       holonomy (tail ++ (tail.map (·⁻¹)).reverse) = 1 ∧
       (W₁ * H₁ * W₁⁻¹) * (W₂ * H₂ * W₂⁻¹)
         = W₁ * (H₁ * ((W₁⁻¹ * W₂) * H₂ * (W₁⁻¹ * W₂)⁻¹)) * W₁⁻¹ ∧
       ((W₁ * H₁ * W₁⁻¹) * (W₂ * H₂ * W₂⁻¹) = 1 ↔
         (W₁⁻¹ * W₂) * H₂ * (W₁⁻¹ * W₂)⁻¹ = H₁⁻¹)) ∧
    (∀ {A M : Type} [Ring A] [StarRing A] {W : A},
       star W * W = 1 → W * star W = 1 → ∀ (H : A) (τ : A → M),
       (∀ a b : A, τ (a * b) = τ (b * a)) →
       τ (star (1 - W * H * star W) * (1 - W * H * star W)) = τ (star (1 - H) * (1 - H))) ∧
    (∀ {R : Type} [CommRing R] (R_tail R_unfold R_fold : R),
       (R_tail + R_unfold) - (R_tail + R_fold) = R_unfold - R_fold) ∧
    (∀ {R : Type} [CommRing R] {q qinv V_pos V_neg φ_eq : R},
       (q + qinv) * φ_eq = q * V_pos + qinv * V_neg →
       ∀ (c_eq : Fin 3 → Fin 3 → R) (i j : Fin 3),
       c_eq i j * (φ_eq - φ_eq) = 0 ∧
       q * (φ_eq - V_pos) + qinv * (φ_eq - V_neg) + ∑ k : Fin 3, c_eq i k * (φ_eq - φ_eq) = 0) ∧
    (∀ {K : Type} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       {q qinv : K} (hq : q * qinv = 1) (hq_pos : 0 < q) (hq_ne : q ≠ 1)
       (c_eq : Fin 3 → Fin 3 → K)
       (heq_symm : ∀ r s, c_eq r s = c_eq s r)
       (heq_nn : ∀ r s, 0 ≤ c_eq r s) (hqinv_pos : 0 < qinv),
       let two_q := qIntSym q qinv 2
       let N_bip := bipyramidNet q qinv 0 c_eq (le_of_lt hq_pos) (le_of_lt hqinv_pos)
         le_rfl heq_symm heq_nn
       let N_p23 := bipyramidNet q qinv 1 c_eq (le_of_lt hq_pos) (le_of_lt hqinv_pos)
         zero_le_one heq_symm heq_nn
       ((5 : ℤ) - 9 + 7 - 2 = 1 ∧ (5 : ℤ) - 10 + 9 - 3 = 1) ∧
       N_bip.effCond 0 1 = 3 / two_q ∧
       N_p23.effCond 0 1 = (3 + two_q) / two_q ∧
       N_p23.effCond 0 1 / N_bip.effCond 0 1 = 1 + two_q / 3) ∧
    (∀ {K : Type} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       {q qinv : K}, q * qinv = 1 → 0 < q → q ≠ 1 →
       (5 / 3 : K) < 1 + qIntSym q qinv 2 / 3) ∧
    (∀ {R : Type} [CommRing R] [Invertible (2 : R)] (a q qinv : R),
       offset (chiralitySwapLM (R := R)) (a, a) = 0 ∧
       ((q, qinv) - chiralitySwapLM (q, qinv)).1 = stepTwo q qinv ∧
       (q, qinv) + chiralitySwapLM (q, qinv) = (qIntSym q qinv 2, qIntSym q qinv 2) ∧
       offset (chiralitySwapLM (R := R)) ((q, qinv) + chiralitySwapLM (q, qinv)) = 0) ∧
    (∀ {G : Type} [Group G] (g_pos_1 g_pos_2 g_pos_3 g_neg_1 g_neg_2 g_neg_3 b₁₂ b₂₃ b₃₁ : G),
       let K_pos_12 := g_pos_1⁻¹ * holonomy [g_pos_1, b₁₂, g_pos_2⁻¹] * g_pos_1
       let K_pos_23 := g_pos_1⁻¹ * holonomy [g_pos_2, b₂₃, g_pos_3⁻¹] * g_pos_1
       let K_pos_31 := g_pos_1⁻¹ * holonomy [g_pos_3, b₃₁, g_pos_1⁻¹] * g_pos_1
       let K_neg_12 := g_neg_1⁻¹ * holonomy [g_neg_1, b₁₂, g_neg_2⁻¹] * g_neg_1
       let K_neg_23 := g_neg_1⁻¹ * holonomy [g_neg_2, b₂₃, g_neg_3⁻¹] * g_neg_1
       let K_neg_31 := g_neg_1⁻¹ * holonomy [g_neg_3, b₃₁, g_neg_1⁻¹] * g_neg_1
       let H_eq := holonomy [b₁₂, b₂₃, b₃₁]
       let L₁₂ := K_pos_12 * K_neg_12⁻¹
       K_pos_12 * K_pos_23 * K_pos_31 = H_eq ∧
       K_neg_12 * K_neg_23 * K_neg_31 = H_eq ∧
       (K_pos_12 * K_pos_23 * K_pos_31) * (K_neg_12 * K_neg_23 * K_neg_31)⁻¹ = 1 ∧
       L₁₂ = b₁₂ * (g_pos_2⁻¹ * g_pos_1) * (g_neg_1⁻¹ * g_neg_2) * b₁₂⁻¹ ∧
       (g_pos_1 = g_neg_1 ∧ g_pos_2 = g_neg_2 → L₁₂ = 1)) :=
  ⟨high_energy_impact_folding_rebound.{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}.2.2.2.2.2.2.2.2.1,
    high_energy_impact_folding_rebound.{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    high_energy_impact_folding_rebound.{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    high_energy_impact_folding_rebound.{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    high_energy_impact_folding_rebound.{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    high_energy_impact_folding_rebound.{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}.2.2.2.2.2.2.2.2.2.1,
    high_energy_impact_folding_rebound.{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    high_energy_impact_folding_rebound.{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2⟩

/-- **Pleating stiffening and fold-then-rebound (`prop:high-energy-impact-folding-rebound`).** Items 3 and 4: Dirichlet pullback, connectivity and Liouville property, resistance and conductance monotonicity, the unit-$K_4$ anisotropy, chiral $q$-tetrahedron stiffening, peak-force threshold, fold-then-rebound energy split, restitution from the Stokes floor, and the restitution staircase. -/
theorem pleating_stiffening_and_rebound_statement :
    (∀ {V W R : Type} [Fintype V] [Fintype W] [DecidableEq W] [CommRing R]
       (N : RNetwork V R) (π : V → W) (ψ : W → R),
       (∑ u : W, ψ u * (N.pleat π).lap ψ u) = ∑ x : V, ψ (π x) * N.lap (ψ ∘ π) x) ∧
    (∀ {V W : Type} [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W]
       {K : Type} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       (N : Network V K) {π : V → W}, Function.Surjective π →
       (N.Connected → (N.pleat π).Connected) ∧ (N.Liouville → (N.pleat π).Liouville)) ∧
    (∀ {V W : Type} [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W] [Nonempty V]
       {K : Type} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       (N : Network V K) {π : V → W},
       N.Liouville → Function.Surjective π →
       ∀ {a b : V}, π a ≠ π b →
         (N.pleat π).effRes (π a) (π b) ≤ N.effRes a b ∧
         N.effCond a b ≤ (N.pleat π).effCond (π a) (π b)) ∧
    (∀ {K : Type} [Field K] [LinearOrder K] [IsStrictOrderedRing K],
       let K4 := unitK4Net (K := K)
       let F_fold := K4.pleat hingeFoldMap
       K4.effRes 1 3 = 1 / 2 ∧ F_fold.effRes 0 2 = 3 / 8 ∧ F_fold.effCond 0 1 = 2 ∧
       4 * K4.effCond 1 3 = 3 * F_fold.effCond 0 2) ∧
    (∀ {K : Type} [Field K] [LinearOrder K] [IsStrictOrderedRing K],
       let K4 := unitK4Net (K := K)
       let K4_perp := K4.pleat shortHingeCrease
       let F_perp := K4_perp.pleat foldSpinePerp
       K4_perp.effCond 0 2 = 8 / 3 ∧
       F_perp.effCond 0 1 = 4 ∧
       2 * F_perp.effCond 0 1 = 3 * K4_perp.effCond 0 2 ∧
       F_perp.effCond 0 1 / K4_perp.effCond 0 2 = 3 / 2 ∧
       K4.effCond 1 2 = 2 ∧
       (K4.pleat hingeFoldMap).effCond 0 1 = 2) ∧
    (∀ {K : Type} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       {q qinv : K} (hq : q * qinv = 1) (hq1 : 1 < q) (hqinv_pos : 0 < qinv),
       let hq_pos := lt_trans zero_lt_one hq1
       let Q4 := chiralQTetNet q qinv (le_of_lt hq_pos) (le_of_lt hqinv_pos)
       let two_q := qIntSym q qinv 2
       let F_wing := Q4.pleat hingeFoldMap
       let Q4_perp := Q4.pleat shortHingeCrease
       let F_perp := Q4_perp.pleat foldSpinePerp
       F_wing.c 0 1 = 1 ∧
       F_wing.c 0 2 = two_q ∧
       F_wing.c 1 2 = two_q ∧
       F_wing.effCond 0 2 = two_q * (2 + two_q) / (1 + two_q) ∧
       Q4_perp.effCond 0 2 = two_q * (2 + two_q) / (1 + two_q) ∧
       F_perp.effCond 0 1 = 2 * two_q ∧
       F_perp.effCond 0 1 / Q4_perp.effCond 0 2 = 2 * (1 + two_q) / (2 + two_q) ∧
       (3 / 2 : K) < F_perp.effCond 0 1 / Q4_perp.effCond 0 2) ∧
    (∀ {K : Type} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {S ΔE E_cm : K},
       1 < S → 0 < E_cm →
       (1 < S * (1 - ΔE / E_cm) ↔ S / (S - 1) * ΔE < E_cm)) ∧
    (∀ {V W : Type} [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W] [Nonempty V]
       {K : Type} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       (N : Network V K) {π : V → W}, N.Liouville → Function.Surjective π →
       ∀ {a b : V}, π a ≠ π b → ∀ {ΔE_fold : K}, 0 < ΔE_fold →
       foldRestitutionSq ΔE_fold ΔE_fold = 0 ∧
       (∀ {E_cm : K}, ΔE_fold < E_cm →
         0 < foldRestitutionSq ΔE_fold E_cm ∧
         foldRestitutionSq ΔE_fold E_cm < 1 ∧
         reboundKinetic ΔE_fold E_cm + ΔE_fold = E_cm ∧
         N.effCond a b ≤ (N.pleat π).effCond (π a) (π b)) ∧
       (∀ (E_cm : K), generalOutgoingKinetic E_cm ΔE_fold (E_cm - ΔE_fold) = 0)) ∧
    (∀ {n K : Type} [Fintype n] [DecidableEq n]
       [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       {U₁₂ U₂₀ U₀₁ U₂₃ U₃₁ U₀₃ : Matrix n n K},
       IsOrthMatrix U₁₂ → IsOrthMatrix U₂₀ → IsOrthMatrix U₀₁ →
       IsOrthMatrix U₂₃ → IsOrthMatrix U₃₁ → IsOrthMatrix U₀₃ →
       U₁₂ * U₂₀ * U₀₁ ≠ U₁₂ * U₂₃ * U₃₁ →
       ∀ {E_cm : K},
         hingeFoldEnergy (U₀₁ᵀ * U₀₃ * U₃₁) (U₂₀ * U₀₃ * U₂₃ᵀ) < E_cm →
         let ΔE := hingeFoldEnergy (U₀₁ᵀ * U₀₃ * U₃₁) (U₂₀ * U₀₃ * U₂₃ᵀ)
         0 < ΔE ∧
         (1 / 4 : K) * frobNormSq (1 - (U₁₂ * U₂₀ * U₀₁) * (U₁₂ * U₂₃ * U₃₁)ᵀ) ≤ ΔE ∧
         foldRestitutionSq ΔE E_cm * E_cm = E_cm - ΔE ∧
         0 < foldRestitutionSq ΔE E_cm ∧
         foldRestitutionSq ΔE E_cm < 1) ∧
    (∀ {K : Type} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
       {m : ℕ} (E_thresh : Fin m → K),
       (∀ i, 0 < E_thresh i) → StrictMono E_thresh →
       (∀ {i j : Fin m} {E_cm : K}, i < j → E_thresh j < E_cm →
         1 - E_thresh j / E_cm < 1 - E_thresh i / E_cm) ∧
       (∀ (i : Fin m) {E_cm₁ E_cm₂ : K}, E_thresh i < E_cm₁ → E_cm₁ < E_cm₂ →
         1 - E_thresh i / E_cm₁ < 1 - E_thresh i / E_cm₂)) :=
  ⟨high_energy_impact_folding_rebound.{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    high_energy_impact_folding_rebound.{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    high_energy_impact_folding_rebound.{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}.2.2.2.2.1,
    high_energy_impact_folding_rebound.{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    high_energy_impact_folding_rebound.{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    high_energy_impact_folding_rebound.{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    high_energy_impact_folding_rebound.{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    high_energy_impact_folding_rebound.{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    high_energy_impact_folding_rebound.{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}.2.2.1,
    high_energy_impact_folding_rebound.{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}.2.2.2.2.2.2.1⟩

end QOU.QuantumNetworks

