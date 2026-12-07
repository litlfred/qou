/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.ThreeDimTetrahedralVsOneDimChainSaturation

/-!
# Content-Block Formalisation: `prop:tetrahedral-simplicial-network-saturation`

Packages the five items of `prop:tetrahedral-simplicial-network-saturation` from
`QOU.Nuclear.ThreeDimTetrahedralVsOneDimChainSaturation` over `ℕ`, `ℤ`, `[CommRing R]` and
`[Field K] [LinearOrder K] [IsStrictOrderedRing K]` (`0 sorry`, `0` custom axioms, `0` `ℝ`/`ℂ`
imports, `0 [Coev]`). The library states the field clauses over a commutative ring with
`Ring.inverse` and cleared denominators; here they are read back over a field, where
`Ring.inverse = (·)⁻¹`. The rational window on `q` in item 4 is a hypothesis of the clause, not a
measured input.
-/

set_option autoImplicit false

namespace QOU.QuantumNetworks

open QOU.Nuclear.ThreeDimTetrahedralVsOneDimChainSaturation

/-- **1D sorted-chain saturation no-go, FCC unit-cube `q`-tetrahedral hinges & Wigner `SU(4)`
coloring, 3D simplicial volume/surface/symmetry/Coulomb laws, Sherman–Morrison ceiling, and
equatorial belt folding (`prop:tetrahedral-simplicial-network-saturation`).** -/
theorem tetrahedral_simplicial_network_saturation :
    -- Item 1: sorted chain.
    ((∀ {Z N : ℕ}, 1 ≤ Z → 1 ≤ N →
        chainNpn Z N = 1 ∧
        chainNpp Z + chainNnn N + chainNpn Z N = chainEdges (Z + N) ∧
        chainEdges (Z + N) + 1 - (Z + N) = chainCycleRank ∧ chainCycleRank = 0 ∧
        chainTwoFacets = 0 ∧ chainThreeTetrahedra = 0) ∧
      (∀ {R : Type} [CommRing R] (b_like B2 : R) {A Z1 Z2 : ℕ},
        Z1 ≤ A → Z2 ≤ A →
        chain1DBinding b_like B2 Z1 (A - Z1) = chain1DBinding b_like B2 Z2 (A - Z2)) ∧
      (∀ {K : Type} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
         {Z N : ℕ} {B2 b_like B_tree B_sat ε : K},
        1 ≤ Z → 1 ≤ N →
        0 ≤ b_like → b_like ≤ B2 → 0 < B2 →
        B_tree ≤ (((Z + N : ℕ) : K) - 1) * B2 →
        (19 / 5 : K) * B2 ≤ B_sat →
        0 < ε → ε⁻¹ < ((Z + N : ℕ) : K) →
        (chainNpn Z N : K) / ((Z + N : ℕ) : K) < ε ∧
        B_tree / ((Z + N : ℕ) : K) < B2 ∧
        (68 / 100 : K) < (B_sat - B_tree / ((Z + N : ℕ) : K)) / B_sat)) ∧
    -- Item 2: K₄, polytetrahedral stacks, FCC unit-cube tetrahedra.
    ((alphaTetCounts = (4, 6, 4, 1, 3, 4) ∧ (4 : ℤ) - 6 + 4 - 1 = 1) ∧
      (∀ {T : ℕ}, 1 ≤ T →
        polytetStackE T = 3 * polytetStackV T - 6 ∧
        polytetStackE T + 1 - polytetStackV T = polytetStackBeta1 T ∧
        polytetStackBeta1 T = 2 * T + 1 ∧
        2 * polytetStackFInt T + polytetStackFBdry T = 4 * T) ∧
      ((unitCubeFccTet 0 0 0).length = 4 ∧
        ((unitCubeFccTet 0 0 0).flatMap fun p =>
          ((unitCubeFccTet 0 0 0).filter fun q => decide (p ≠ q)).map
            fun q => distSqZ3 p q).all (· == 2) = true ∧
        ((unitCubeFccTet 0 0 0).map fccWignerColor).Nodup ∧
        ((unitCubeFccTet 0 0 0).filter fun p => decide (p ∈ unitCubeFccTet 0 0 (-1))) =
          [(0, 0, 0), (1, 1, 0)] ∧
        (let nbrs := fccOriginBall.filter fun p => decide (p ≠ (0, 0, 0))
         nbrs.length = 12 ∧
         ¬ ∃ a ∈ nbrs, ∃ b ∈ nbrs, ∃ c ∈ nbrs, ∃ d ∈ nbrs,
           distSqZ3 a b = 2 ∧ distSqZ3 a c = 2 ∧ distSqZ3 a d = 2 ∧
           distSqZ3 b c = 2 ∧ distSqZ3 b d = 2 ∧ distSqZ3 c d = 2))) ∧
    -- Item 3: volume, surface, symmetry and Coulomb laws.
    ((∀ {K : Type} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
         {w1 w2 w3 E_eff F_eff T_eff A ρ : K},
        0 < A → 0 < w1 → 0 ≤ w2 → 0 ≤ w3 →
        E_eff ≤ 3 * A → F_eff ≤ 4 * A → T_eff ≤ A →
        (6 / 5 : K) ≤ ρ →
        simplicialStrongBinding w1 w2 w3 E_eff F_eff T_eff / A ≤ 3 * w1 + 4 * w2 + w3 ∧
        simplicialStrongBinding w1 (ρ * w1) (ρ ^ 2 * w1) 6 4 1 / 4 =
          (6 + 4 * ρ + ρ ^ 2) / 4 * w1 ∧
        (153 / 50 : K) * w1 ≤ simplicialStrongBinding w1 (ρ * w1) (ρ ^ 2 * w1) 6 4 1 / 4 ∧
        4 * ((3 / 4 : K) * w1) <
          simplicialStrongBinding w1 (ρ * w1) (ρ ^ 2 * w1) 6 4 1 / 4) ∧
      (∀ {R : Type} [CommRing R] (rad : R),
        4 * (10 * rad ^ 3 + 15 * rad ^ 2 + 11 * rad + 3) -
            2 * (20 * rad ^ 3 + 12 * rad ^ 2 + 4 * rad) =
          12 * (3 * rad ^ 2 + 3 * rad + 1) ∧
        2 * ((rad + 1) * (rad + 2) * (rad + 3)) - 2 * (rad * (rad + 1) * (rad + 2)) =
          6 * ((rad + 1) * (rad + 2))) ∧
      (∀ Z N : ℕ, Int.natAbs ((N : ℤ) - (Z : ℤ)) ≤ (Z + N) - 4 * min (Z / 2) (N / 2)) ∧
      (∀ {R : Type} [CommRing R] (Z N : R), (Z + N) ^ 2 - 4 * Z * N = (N - Z) ^ 2) ∧
      (∀ {K : Type} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
         {m : ℕ}, 1 ≤ m → ∀ (w : Fin m → K),
         (∀ p, 0 < w p ∧ w p < 1) → 0 < ∑ p, w p ∧ ∑ p, w p < (m : K)) ∧
      (∀ {K : Type} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
         {a_V c_sym c_C A Z : K},
         0 < A → 0 < c_sym → 0 < c_C →
         let Z_star := 2 * c_sym / (4 * c_sym + c_C) * A
         let B_iso := fun z : K => a_V * A - c_sym * (A - 2 * z) ^ 2 - c_C * z ^ 2
         0 < Z_star ∧ Z_star < A / 2 ∧ (Z ≠ Z_star → B_iso Z < B_iso Z_star))) ∧
    -- Item 4: Sherman–Morrison ceiling and q-tetrahedral enclosures.
    ((∀ {K : Type} [Field K] {A : ℕ} (α β : K) (μ : Fin A → K),
        β ≠ 0 → (∀ m, 1 + β * μ m ≠ 0) →
        (∑ m : Fin A, α * μ m / (1 + β * μ m)) =
          α / β * ((A : K) - ∑ m : Fin A, 1 / (1 + β * μ m))) ∧
      (∀ {K : Type} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
         {A : ℕ} (hA : 1 ≤ A) (α β : K) (μ : Fin A → K),
         0 < α → 0 < β → μ ⟨0, hA⟩ = 0 → (∀ m, 0 ≤ μ m) →
         (∑ m : Fin A, α * μ m / (1 + β * μ m)) / (A : K) < α / β) ∧
      (∀ {K : Type} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {q ρ : K},
         (110997 / 100000 : K) ≤ q → q ≤ (110998 / 100000 : K) →
         0 ≤ ρ → ρ ^ 2 = kenyonRhoSq q →
         kenyonRhoSq q = 1 + (q ^ 2 + (q⁻¹) ^ 2)⁻¹ ∧
         (6 / 5 : K) < ρ ∧
         (1 / 10 : K) < turaevViroHinge q ∧ turaevViroHinge q < (11 / 100 : K))) ∧
    -- Item 5: equatorial belt folding and the post-closure `Q_α` kink.
    ((([0, 1, 2, 3, 4, 5, 6].map localTetrahedralClosure) = [2, 8, 20, 40, 70, 112, 168] ∧
        ([0, 1, 2, 3, 4, 5, 6].map beltMajorShellCap) = [2, 6, 12, 8, 22, 32, 44] ∧
        ([0, 1, 2, 3, 4, 5, 6].map beltMagicClosure) = [2, 8, 20, 28, 50, 82, 126] ∧
        (∀ K : ℕ, 3 ≤ K →
          beltMagicClosure K = localTetrahedralClosure (K - 1) + equatorialBeltLen K)) ∧
      (∀ {N v : ℕ}, 3 ≤ N → 1 ≤ v → v < equatorialBeltLen N →
        8 ≤ equatorialBeltLen N ∧
        equatorialBeltLen N + 1 - equatorialBeltLen N = 1 ∧
        (v - 1) + 1 - v = 0 ∧
        6 ≤ equatorialBeltLen N - 2) ∧
      (∀ {R : Type} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
         (B : ℕ → ℕ → R) (β_p β_n : ℕ → R) {Z_star N_star : ℕ} {ΔB_p ΔB_n : R},
        2 ≤ Z_star → 2 ≤ N_star →
        0 < ΔB_p → 0 < ΔB_n →
        β_p Z_star = ΔB_p → β_n N_star = ΔB_n →
        β_p (Z_star + 2) = 0 → β_n (N_star + 2) = 0 →
        β_p (Z_star - 2) = 0 → β_n (N_star - 2) = 0 →
        β_p 2 = 0 → β_n 2 = 0 →
        let B_tot := withBeltBonus B β_p β_n
        qAlphaOf B_tot (Z_star + 2) (N_star + 2) - qAlphaOf B (Z_star + 2) (N_star + 2) =
          ΔB_p + ΔB_n ∧
        0 < qAlphaOf B_tot (Z_star + 2) (N_star + 2) - qAlphaOf B (Z_star + 2) (N_star + 2) ∧
        qAlphaOf B_tot Z_star N_star - qAlphaOf B Z_star N_star = -(ΔB_p + ΔB_n) ∧
        (qAlphaOf B_tot (Z_star + 2) (N_star + 2) - qAlphaOf B_tot Z_star N_star) -
          (qAlphaOf B (Z_star + 2) (N_star + 2) - qAlphaOf B Z_star N_star) =
          2 * (ΔB_p + ΔB_n))) := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨⟨alphaTetrahedron_simplicial_counts.1,
      alphaTetrahedron_simplicial_counts.2.1⟩, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_, ?_, ?_⟩,
      ⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩
  -- Item 1
  · intro Z N hZ hN
    have hc := oneDimSortedChain_linear_deficit.{0}.1 hZ hN
    exact ⟨hc.1, hc.2.1, hc.2.2.1, rfl, hc.2.2.2.1, hc.2.2.2.2⟩
  · intro R _ b_like B2 A Z1 Z2 h1 h2
    exact oneDimSortedChain_linear_deficit.{0}.2.1 b_like B2 h1 h2
  · intro K _ _ _ Z N B2 b_like B_tree B_sat ε hZ hN hbl0 hblB hB2 hBtree hBsat hε hAε
    have hApos : (0 : K) < ((Z + N : ℕ) : K) := by
      have : 1 ≤ Z + N := by omega
      exact_mod_cast (show 0 < Z + N by omega)
    have hBsat' : 19 * B2 ≤ 5 * B_sat := by linarith
    have ho := oneDimSortedChain_linear_deficit.{0}.2.2 (K := K) hZ hN (ne_of_gt hApos).isUnit
      hbl0 hblB hB2 hBtree hBsat' hε (ne_of_gt hε).isUnit
      (by rwa [Ring.inverse_eq_inv'])
    simp only [Ring.inverse_eq_inv'] at ho
    have hBs : 0 < B_sat := by linarith
    refine ⟨by rw [div_eq_mul_inv]; exact ho.2.1, by rw [div_eq_mul_inv]; exact ho.2.2.2.1, ?_⟩
    rw [lt_div_iff₀ hBs, div_eq_mul_inv B_tree]
    linarith [ho.2.2.2.2.2]
  -- Item 2
  · intro T hT
    have h := polytetrahedralStack_counts hT
    exact ⟨h.1, h.2.1, by simp [polytetStackBeta1], h.2.2.2.1⟩
  · have h := fccUnitCubeHinge_combinatorics
    exact ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.2⟩
  -- Item 3
  · intro K _ _ _ w1 w2 w3 E_eff F_eff T_eff A ρ hA hw1 hw2 hw3 hE hF hT hρ
    have hs := threeDimTetrahedralCluster_saturation.{0}.1 (K := K) hA (ne_of_gt hA).isUnit
      hw1 hw2 hw3 hE hF hT (by linarith)
    simp only [Ring.inverse_eq_inv'] at hs
    refine ⟨?_, ?_, ?_, ?_⟩
    · rw [div_eq_mul_inv]; simpa [simplicialBulkRate] using hs.1
    · simp only [simplicialStrongBinding]; ring
    · linarith [hs.2.1]
    · linarith [hs.2.2]
  · intro R _ rad
    have h := (threeDimTetrahedralCluster_saturation.{0}.2.1 (R := R) 0 0 0 0 0 0 0 rad).2
    exact h
  · exact threeDimTetrahedralCluster_saturation.{0}.2.2.1.1
  · intro R _ Z N; ring
  · intro K _ _ _ m hm w hw
    exact threeDimTetrahedralCluster_saturation.{0}.2.2.2.1 hm w (fun p => ⟨(hw p).1, (hw p).2.le⟩)
      ⟨⟨0, hm⟩, (hw _).2⟩
  · intro K _ _ _ a_V c_sym c_C A Z hA hs hC
    have hu : (0 : K) < 4 * c_sym + c_C := by linarith
    have h := threeDimTetrahedralCluster_saturation.{0}.2.2.2.2 (a_V := a_V) (Z := Z) hA hs hC
      (ne_of_gt hu).isUnit
    simp only [Ring.inverse_eq_inv'] at h
    simp only [div_eq_mul_inv] at *
    refine ⟨h.1, by linarith [h.2.1], h.2.2⟩
  -- Item 4
  · intro K _ A α β μ hβ hμ
    have h := shermanMorrisonSpectralCushion_and_qtet_enclosures.{0}.1 α β μ hβ.isUnit
      (fun m => (hμ m).isUnit)
    simp only [Ring.inverse_eq_inv'] at h
    simpa only [div_eq_mul_inv, one_mul] using h
  · intro K _ _ _ A hA α β μ hα hβ hμ0 hμ
    have hAp : (0 : K) < (A : K) := by exact_mod_cast hA
    have h := shermanMorrisonSpectralCushion_and_qtet_enclosures.{0}.2.1 hA α β μ hα hβ hμ0 hμ
      (ne_of_gt hAp).isUnit (ne_of_gt hβ).isUnit
      (fun m => (ne_of_gt (by have := hμ m; positivity : (0 : K) < 1 + β * μ m)).isUnit)
    simp only [Ring.inverse_eq_inv'] at h
    simpa only [div_eq_mul_inv] using h
  · intro K _ _ _ q ρ hlo hhi hρ0 hρsq
    have hq : (0 : K) < q := by linarith
    have hqi : (0 : K) < q⁻¹ := inv_pos.mpr hq
    have h3 : (0 : K) < qThree q := by
      simp only [qThree, Ring.inverse_eq_inv']; positivity
    have h4 : (0 : K) < qFour q := by
      simp only [qFour, Ring.inverse_eq_inv']; positivity
    have h := shermanMorrisonSpectralCushion_and_qtet_enclosures.{0}.2.2 (by linarith)
      (by linarith) (ne_of_gt hq).isUnit (ne_of_gt h3).isUnit (ne_of_gt h4).isUnit hρ0 hρsq
    simp only [Ring.inverse_eq_inv'] at h
    refine ⟨h.1, by linarith [h.2.2.1], by linarith [h.2.2.2.1], by linarith [h.2.2.2.2]⟩
  -- Item 5
  · exact beltFolding_magic_closures_and_alpha_kink.{0}.1
  · exact beltFolding_magic_closures_and_alpha_kink.{0}.2.1
  · intro R _ _ _ B β_p β_n Z_star N_star ΔB_p ΔB_n hZ hN hp hn hbpZ hbnN hbpZ2 hbnN2
      hbpZm hbnNm hbp2 hbn2
    exact beltFolding_magic_closures_and_alpha_kink.{0}.2.2.1 B β_p β_n hZ hN hp hn
      hbpZ hbnN hbpZ2 hbnN2 hbpZm hbnNm hbp2 hbn2

end QOU.QuantumNetworks

