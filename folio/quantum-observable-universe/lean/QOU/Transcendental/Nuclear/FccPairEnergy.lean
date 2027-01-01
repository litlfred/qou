import QOU.Nuclear.FccPairGroundState
import QOU.Transcendental.Nuclear.FccLatticeGreen
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.CubicAndTetrahedral.TendstoGreenFcc
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.MFourierCoe
import QOU.Transcendental.MathlibExt.WatsonFCC.WatsonFCC

/-!
# The energy of one charge pair on the face-centred cubic lattice

`fccG` is twelve times the Fourier integral `LatticeGreen.green` with the twelve neighbours as steps:
the random-walk normalised Green function of the face-centred cubic lattice.

* `fccG_zero`: its value at the origin is Watson's constant `9 Γ(1/3)⁶ / (2^{14/3} π⁴)`.
* `fccG_nearest`: its value on a nearest neighbour is that constant minus one.
* `tendsto_fccG`: `|v| · fccG v → 3/(2π)` at infinity on the lattice, so the energy
  `(2π/3)(κ/a) · fccG v` of two charges at distance `a|v|` is Coulomb's `κ/r` far away.
* `exists_lt`: every separated pair of lattice sites has another pair of smaller energy, so two free
  charges on the lattice have no ground state.

No measured value enters. Beans qou-jzsq and qou-nkm8.

Archimedean step: T3 tendsto_fccG
-/

set_option autoImplicit false

namespace QOU.Transcendental.Nuclear.FccPairEnergy

open QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice QOU.Nuclear.FccOctahedralMoves
open MeasureTheory Filter Topology Real LatticeWalk LatticeWalk.Decay
open scoped Pointwise

/-- The random-walk normalised Green function of the face-centred cubic lattice. -/
noncomputable def fccG (v : Fin 3 → ℤ) : ℝ :=
  12 * LatticeGreen.green fccNearestNeighbors (fun _ => 1) v

/-- The Poisson equation at every site. -/
theorem poisson (v : Fin 3 → ℤ) :
    12 * fccG v - ∑ e ∈ fccNearestNeighbors, fccG (v + e) = if v = 0 then 12 else 0 := by
  have h := LatticeGreen.green_poisson (S := fccNearestNeighbors) (w := fun _ => 1) (by simp)
    (fun _ _ => zero_le_one) fccFrame_linearIndependent (fun i => ⟨fccFrame_mem i, one_pos⟩)
    (fun e he => ⟨fcc_neg e he, rfl⟩) v
  simp only [one_mul, Finset.sum_sub_distrib, Finset.sum_const, fccNearestNeighbors_card,
    nsmul_eq_mul] at h
  simp only [fccG, ← Finset.mul_sum]
  push_cast at h
  split_ifs at h ⊢ <;> linarith

theorem tendsto_zero : Tendsto fccG cofinite (𝓝 0) := by
  have h := (LatticeGreen.tendsto_green (S := fccNearestNeighbors) (w := fun _ => 1) (by simp)
    (fun _ _ => zero_le_one) fccFrame_linearIndependent
    (fun i => ⟨fccFrame_mem i, one_pos⟩)).const_mul 12
  rw [mul_zero] at h; exact h

theorem fccPos_injective : Function.Injective fccPos := fun m n h => by
  have h0 := congrFun h 0
  have h1 := congrFun h 1
  have h2 := congrFun h 2
  simp [fccPos] at h0 h1 h2
  ext i; fin_cases i <;> simp <;> omega

theorem exists_fccPos {v : Fin 3 → ℤ} (hv : v ∈ D3FccLattice) : ∃ n, fccPos n = v := by
  obtain ⟨k, hk⟩ : (2 : ℤ) ∣ v 0 + v 1 + v 2 := hv
  refine ⟨![k - v 0, k - v 1, k - v 2], ?_⟩
  ext i; fin_cases i <;> simp [fccPos] <;> omega

/-- In the basis of the lattice, the Green function is the one of the nearest-neighbour walk. -/
theorem fccG_fccPos (n : Fin 3 → ℤ) : fccG (fccPos n) = 12 * (fccWalk ℝ).green n := by
  have h : (fun n => LatticeGreen.green fccNearestNeighbors (fun _ => 1) (fccPos n))
      = (fccWalk ℝ).green := by
    refine ((fccWalk ℝ).eq_green_iff (by simp) _).2 ⟨fun x => ?_, ?_⟩
    · rw [fccWalk, Walk.sum_ofSteps]
      have h := LatticeGreen.green_poisson (S := fccNearestNeighbors) (w := fun _ => 1) (by simp)
        (fun _ _ => zero_le_one) fccFrame_linearIndependent
        (fun i => ⟨fccFrame_mem i, one_pos⟩) (fun e he => ⟨fcc_neg e he, rfl⟩) (fccPos x)
      have himg : fccNearestNeighbors = fccList.toFinset.image fccPos := by decide +kernel
      have hadd (y : Fin 3 → ℤ) : fccPos (x + y) = fccPos x + fccPos y := by
        ext i; fin_cases i <;> simp [fccPos] <;> ring
      have hz : fccPos x = 0 ↔ x = 0 :=
        ⟨fun h => fccPos_injective (h.trans (by decide)), fun h => by subst h; decide⟩
      simp only [hadd]
      conv at h => enter [1, 1]; rw [himg]
      rw [Finset.sum_image fccPos_injective.injOn] at h
      simpa only [one_mul, hz] using h
    · exact (LatticeGreen.tendsto_green (S := fccNearestNeighbors) (w := fun _ => 1) (by simp)
        (fun _ _ => zero_le_one) fccFrame_linearIndependent
        (fun i => ⟨fccFrame_mem i, one_pos⟩)).comp fccPos_injective.tendsto_cofinite
  rw [fccG, ← h]

/-- **Coulomb's law at large distance.** On the lattice `|v| · fccG v → 3/(2π)`. -/
theorem tendsto_fccG :
    Tendsto (fun n => √((fccPos n 0 : ℝ) ^ 2 + fccPos n 1 ^ 2 + fccPos n 2 ^ 2) * fccG (fccPos n))
      cofinite (𝓝 (3 / (2 * π))) := by
  have h := LatticeWalk.Decay.tendsto_green_fcc.const_mul 12
  rw [show 12 * (1 / (8 * π)) = 3 / (2 * π) by field_simp; norm_num] at h
  refine h.congr fun n => ?_
  rw [fccG_fccPos]; ring

/-- **Two free charges on the lattice have no ground state.** Every separated pair of lattice sites has
another separated pair with strictly smaller energy. -/
theorem exists_lt {v : Fin 3 → ℤ} (hv : v ∈ D3FccLattice) :
    ∃ v' ∈ D3FccLattice, v' ≠ 0 ∧ fccG v' < fccG v := by
  by_contra! h
  -- far away the Green function is positive
  have hpos : ∀ᶠ n in cofinite, 0 < fccG (fccPos n) := by
    filter_upwards [tendsto_fccG.eventually_const_lt (show 0 < 3 / (2 * π) by positivity)] with n hn
    by_contra hc
    exact absurd hn (not_lt.2 (mul_nonpos_of_nonneg_of_nonpos (sqrt_nonneg _) (not_lt.1 hc)))
  have hmem (n : Fin 3 → ℤ) : fccPos n ∈ D3FccLattice := by
    change (2 : ℤ) ∣ _
    exact ⟨n 0 + n 1 + n 2, by simp [fccPos]; ring⟩
  have hnn : ∀ e ∈ fccNearestNeighbors, e ∈ D3FccLattice := fccNearestNeighbors_subset_d3
  -- the origin is not lower than `v`, so `v` is a minimum over the whole lattice
  have hmin : ∀ u ∈ D3FccLattice, fccG v ≤ fccG u := by
    intro u hu
    rcases eq_or_ne u 0 with rfl | h0
    · have hp := poisson 0
      have hs : ∑ _e ∈ fccNearestNeighbors, fccG v ≤ ∑ e ∈ fccNearestNeighbors, fccG (0 + e) :=
        Finset.sum_le_sum fun e he => by
          rw [zero_add]; exact h e (hnn e he) (by revert e; decide)
      rw [Finset.sum_const, fccNearestNeighbors_card, nsmul_eq_mul] at hs
      rw [ite_eq_left rfl] at hp
      push_cast at hs; linarith
    · exact h u hu h0
  -- the minimum spreads along a line of neighbours
  have hline (k : ℕ) : v + k • ![1, 1, 0] ∈ D3FccLattice ∧ fccG (v + k • ![1, 1, 0]) = fccG v := by
    induction k with
    | zero => simpa using hv
    | succ k ih =>
      obtain ⟨hu, he⟩ := ih
      set u := v + k • ![1, 1, 0]
      have hp := poisson u
      have hm : (![1, 1, 0] : Fin 3 → ℤ) ∈ fccNearestNeighbors := by decide
      have hs : ∑ _e ∈ fccNearestNeighbors.erase ![1, 1, 0], fccG v
          ≤ ∑ e ∈ fccNearestNeighbors.erase ![1, 1, 0], fccG (u + e) :=
        Finset.sum_le_sum fun e he => hmin _ (add_mem hu (hnn e (Finset.mem_of_mem_erase he)))
      rw [Finset.sum_const, Finset.card_erase_of_mem hm, fccNearestNeighbors_card,
        show 12 - 1 = 11 from rfl, nsmul_eq_mul, Nat.cast_ofNat] at hs
      rw [← Finset.add_sum_erase _ _ hm, he] at hp
      have h1 : 0 ≤ (if u = 0 then (12 : ℝ) else 0) := by split_ifs <;> norm_num
      have h2 := hmin _ (add_mem hu (hnn _ hm))
      have h3 : v + (k + 1) • ![1, 1, 0] = u + ![1, 1, 0] := by rw [succ_nsmul, ← add_assoc]
      rw [h3]
      exact ⟨add_mem hu (hnn _ hm), le_antisymm (by linarith) h2⟩
  choose n hn using fun k => exists_fccPos (hline k).1
  have hinj : Function.Injective n := fun a b hab => by
    have h1 := congrFun ((hn a).symm.trans ((congrArg fccPos hab).trans (hn b))) 0
    simpa using h1
  have hval (k : ℕ) : fccG (fccPos (n k)) = fccG v := by rw [hn]; exact (hline k).2
  have hv0 : 0 < fccG v := by
    obtain ⟨k, hk⟩ := (hinj.tendsto_cofinite.eventually hpos).exists
    rwa [hval] at hk
  have hlim := (tendsto_zero.comp fccPos_injective.tendsto_cofinite).comp hinj.tendsto_cofinite
  obtain ⟨k, hk⟩ := (hlim.eventually_lt_const hv0).exists
  exact absurd hk (by simp [hval])

/-- The sum of the twelve characters is `12 λ`, with `λ` Watson's function. -/
theorem symbol_coe (k : Fin 3 → ℝ) :
    LatticeGreen.symbol fccNearestNeighbors (fun _ => 1) (fun i => (k i : UnitAddCircle))
      = 12 * (1 - MathlibExt.CitedLattice.fccLambda ((2 * π) • k)) := by
  have hre (e : Fin 3 → ℤ) : (UnitAddTorus.mFourier e fun i => (k i : UnitAddCircle)).re
      = cos (e 0 * (2 * π * k 0) + e 1 * (2 * π * k 1) + e 2 * (2 * π * k 2)) := by
    rw [LatticeGreenDecay.mFourier_coe, LatticeGreenDecay.chi, Complex.exp_ofReal_mul_I_re, LatticeGreenDecay.dot,
      Fin.sum_univ_three]
    congr 1; ring
  simp only [LatticeGreen.symbol, hre, one_mul, Finset.sum_sub_distrib, Finset.sum_const,
    fccNearestNeighbors_card, MathlibExt.CitedLattice.fccLambda, Pi.smul_apply, smul_eq_mul]
  generalize 2 * π * k 0 = a
  generalize 2 * π * k 1 = b
  generalize 2 * π * k 2 = c
  rw [fccNearestNeighbors]
  repeat rw [Finset.sum_insert (by decide)]
  rw [Finset.sum_singleton]
  simp [cos_add, ← sub_eq_add_neg, cos_sub]
  ring

/-- **The value at the origin is Watson's constant.** -/
theorem fccG_zero : fccG 0
    = 9 * Real.Gamma (1 / 3) ^ 6 / ((2 : ℝ) ^ ((14 : ℝ) / 3) * π ^ 4) := by
  have hW := MathlibExt.WatsonFCC.watsonFCC
  unfold MathlibExt.CitedLattice.WatsonFCC at hW
  rw [← hW, fccG, LatticeGreen.green]
  have hm := (LatticeGreen.integrable_green (S := fccNearestNeighbors) (w := fun _ => 1) (by simp)
    (fun _ _ => zero_le_one) fccFrame_linearIndependent
    (fun i => ⟨fccFrame_mem i, one_pos⟩) 0).aestronglyMeasurable
  have h := measurePreserving_pi
    (fun _ : Fin 3 => volume.restrict (Set.Ioc (-(1 / 2) : ℝ) (-(1 / 2) + 1)))
    (fun _ => (volume : Measure UnitAddCircle)) fun _ => UnitAddCircle.measurePreserving_mk (-(1 / 2))
  rw [← Measure.restrict_pi_pi] at h
  have h1 : ∫ x : UnitAddTorus (Fin 3), (UnitAddTorus.mFourier 0 x).re *
        (LatticeGreen.symbol fccNearestNeighbors (fun _ => 1) x)⁻¹
      = ∫ k in Set.pi Set.univ fun _ : Fin 3 => Set.Ioc (-(1 / 2) : ℝ) (-(1 / 2) + 1),
          (12 : ℝ)⁻¹ * (1 / (1 - MathlibExt.CitedLattice.fccLambda ((2 * π) • k))) := by
    change ∫ x, _ ∂(Measure.pi fun _ => volume) = _
    change AEStronglyMeasurable _ (Measure.pi fun _ => volume) at hm
    rw [← h.map_eq] at hm ⊢
    rw [integral_map h.measurable.aemeasurable hm]
    refine integral_congr_ae (ae_of_all _ fun k => ?_)
    have := symbol_coe k
    simp only [UnitAddTorus.mFourier_zero, ContinuousMap.one_apply, Complex.one_re, one_mul]
    rw [this, mul_inv, one_div]
  have h2 : (2 * π) • (Set.pi Set.univ fun _ : Fin 3 => Set.Ioc (-(1 / 2) : ℝ) (-(1 / 2) + 1))
      = Set.pi Set.univ fun _ : Fin 3 => Set.Ioc (-π) π := by
    have hp : 0 < 2 * π := by positivity
    ext x
    rw [Set.mem_smul_set_iff_inv_smul_mem₀ hp.ne']
    simp only [Set.mem_pi, Set.mem_univ, true_implies, Pi.smul_apply, smul_eq_mul, Set.mem_Ioc]
    refine forall_congr' fun i => ?_
    rw [inv_mul_eq_div, lt_div_iff₀ hp, div_le_iff₀ hp]
    constructor <;> rintro ⟨a, b⟩ <;> constructor <;> linarith
  rw [h1, integral_const_mul, Measure.setIntegral_comp_smul_of_pos volume
    (fun k => 1 / (1 - MathlibExt.CitedLattice.fccLambda k)) _ (by positivity : 0 < 2 * π), h2,
    volume_pi, setIntegral_congr_set Measure.univ_pi_Ioc_ae_eq_Icc]
  simp [Set.pi_univ_Icc]
  left; rw [← mul_inv, mul_comm π 2, inv_pow]

/-- **The pair energy is fixed by Watson's constant.** -/
theorem fccG_nearest : fccG ![1, 1, 0]
    = 9 * Real.Gamma (1 / 3) ^ 6 / ((2 : ℝ) ^ ((14 : ℝ) / 3) * π ^ 4) - 1 := by
  have h := (watson_cserti_harmonic_nn_identity _ _ FccLatticeGreen.fccLatticeGreen.fcc_oh_nn_symm
    FccLatticeGreen.fccLatticeGreen.fcc_origin_poisson
    FccLatticeGreen.fccLatticeGreen.watson_comb_four_norm).1
  rw [← fccG_zero]; simp only [fccG]; linarith

/-- **One charge pair on the face-centred cubic lattice.** The value of the normalised Green function at
the origin is Watson's constant and its value on a neighbour is one less; it falls off as
`3/(2π|v|)` on the lattice; and every separated pair has another separated pair with smaller energy. -/
theorem fcc_pair_energy :
    fccG 0 = 9 * Real.Gamma (1 / 3) ^ 6 / ((2 : ℝ) ^ ((14 : ℝ) / 3) * π ^ 4) ∧
    (∀ e ∈ fccNearestNeighbors, fccG e = fccG 0 - 1) ∧
    Tendsto (fun n => √((fccPos n 0 : ℝ) ^ 2 + fccPos n 1 ^ 2 + fccPos n 2 ^ 2) * fccG (fccPos n))
      cofinite (𝓝 (3 / (2 * π))) ∧
    ∀ v ∈ D3FccLattice, ∃ v' ∈ D3FccLattice, v' ≠ 0 ∧ fccG v' < fccG v := by
  refine ⟨fccG_zero, fun e he => ?_, tendsto_fccG, fun v hv => exists_lt hv⟩
  rw [fccG_zero, ← fccG_nearest]
  simp only [fccG]
  rw [FccLatticeGreen.fccLatticeGreen.fcc_oh_nn_symm e he]

end QOU.Transcendental.Nuclear.FccPairEnergy
