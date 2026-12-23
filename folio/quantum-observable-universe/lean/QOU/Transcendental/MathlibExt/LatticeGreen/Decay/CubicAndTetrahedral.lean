import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GreenEquation
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Determinant

/-!
# The Green functions of the cubic and tetrahedral lattices

The nearest-neighbour walk on `ℤ^d` and on the face-centred cubic lattice, and the bundled statement
`lattice_green_decay`.
-/

set_option autoImplicit false

open MeasureTheory Real Filter Topology Set

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The walk with weight one on each vector of a finite set of steps. -/
noncomputable def Walk.ofSteps (S : Finset (ι → ℤ)) (hneg : ∀ y ∈ S, -y ∈ S)
    (hgen : AddSubgroup.closure (S : Set (ι → ℤ)) = ⊤) : Walk ι where
  w := Finsupp.onFinset S (fun y => if y ∈ S then 1 else 0) (by simp)
  nonneg y := by simp only [Finsupp.onFinset_apply]; split_ifs <;> norm_num
  symm y := by
    have : -y ∈ S ↔ y ∈ S := ⟨fun h => by simpa using hneg _ h, hneg y⟩
    simp only [Finsupp.onFinset_apply, this]
  gen := by
    convert hgen
    ext y; simp

omit [DecidableEq ι] in
theorem Walk.sum_ofSteps (S : Finset (ι → ℤ)) (hneg hgen) (f : (ι → ℤ) → ℝ) :
    ∑ y ∈ (Walk.ofSteps S hneg hgen).w.support, (Walk.ofSteps S hneg hgen).w y * f y =
      ∑ y ∈ S, f y := by
  have : (Walk.ofSteps S hneg hgen).w.support = S := by
    ext y; simp [Walk.ofSteps]
  rw [this]
  refine Finset.sum_congr rfl fun y hy => ?_
  simp [Walk.ofSteps, hy]

/-! ### The cubic lattice in every dimension -/

/-- The steps `± e_i`. -/
def cubicSteps (ι : Type*) [Fintype ι] [DecidableEq ι] : Finset (ι → ℤ) :=
  (Finset.univ ×ˢ {(1 : ℤ), -1}).image fun p => Pi.single p.1 p.2

theorem sum_cubicSteps (f : (ι → ℤ) → ℝ) : ∑ y ∈ cubicSteps ι, f y =
    ∑ i, (f (Pi.single i 1) + f (Pi.single i (-1))) := by
  rw [cubicSteps, Finset.sum_image, Finset.sum_product]
  · exact Finset.sum_congr rfl fun i _ => by simp
  · rintro ⟨i, a⟩ ha ⟨j, b⟩ hb h
    have ha' : a ≠ 0 := by
      have : a = 1 ∨ a = -1 := by simpa using ha
      rcases this with rfl | rfl <;> decide
    have h1 := congrFun h i
    simp only [Pi.single_eq_same] at h1
    by_cases hij : i = j
    · subst hij; simpa using h1
    · rw [Pi.single_eq_of_ne hij] at h1; exact absurd h1 ha'

/-- The nearest-neighbour walk on `ℤ^d`. -/
noncomputable def cubicWalk (ι : Type*) [Fintype ι] [DecidableEq ι] : Walk ι :=
  Walk.ofSteps (cubicSteps ι)
    (fun y hy => by
      simp only [cubicSteps, Finset.mem_image, Finset.mem_product, Finset.mem_univ, true_and,
        Prod.exists] at hy ⊢
      obtain ⟨i, a, ha, rfl⟩ := hy
      refine ⟨i, -a, ?_, by rw [Pi.single_neg]⟩
      simp only [Finset.mem_insert, Finset.mem_singleton] at ha ⊢
      omega)
    (by
      refine (AddSubgroup.eq_top_iff' _).2 fun y => ?_
      rw [← Finset.univ_sum_single y]
      refine AddSubgroup.sum_mem _ fun i _ => ?_
      have : (Pi.single i (y i) : ι → ℤ) = y i • Pi.single i 1 := by
        rw [← Pi.single_smul]; simp
      rw [this]
      refine AddSubgroup.zsmul_mem _ (AddSubgroup.subset_closure ?_) _
      simp only [cubicSteps, Finset.coe_image, mem_image]
      exact ⟨(i, 1), by simp, rfl⟩)

theorem quad_cubicWalk (θ : ι → ℝ) : (cubicWalk ι).quad θ = 2 * sq θ := by
  rw [Walk.quad, cubicWalk, Walk.sum_ofSteps, sum_cubicSteps, sq, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Pi.single_neg, Walk.dot_neg, Walk.dot_single]; ring

/-- **The Green function of `ℤ^d`:** `|x|^(d-2) G(x) → Γ(d/2 - 1) / (4 π^(d/2))` for `d ≥ 3`. -/
theorem tendsto_green_cubic (hd : 3 ≤ Fintype.card ι) :
    Tendsto (fun x => √(sq (toReal x)) ^ (Fintype.card ι - 2) * (cubicWalk ι).green x) cofinite
      (𝓝 (Gamma ((Fintype.card ι : ℝ) / 2 - 1) / (4 * π ^ ((Fintype.card ι : ℝ) / 2)))) := by
  have := Walk.tendsto_green_iso hd two_pos (quad_cubicWalk (ι := ι))
  rwa [show (2 * 2 : ℝ) = 4 by norm_num] at this

/-! ### The tetrahedral (face-centred cubic) lattice -/

/-- The twelve steps of the face-centred cubic lattice in the basis `(0,1,1), (1,0,1), (1,1,0)`:
`± b_i` and `b_i - b_j`. -/
def fccList : List (Fin 3 → ℤ) :=
  [![1, 0, 0], ![-1, 0, 0], ![0, 1, 0], ![0, -1, 0], ![0, 0, 1], ![0, 0, -1],
    ![1, -1, 0], ![-1, 1, 0], ![1, 0, -1], ![-1, 0, 1], ![0, 1, -1], ![0, -1, 1]]

/-- The position of a lattice vector in Euclidean coordinates. -/
def fccPos (n : Fin 3 → ℤ) : Fin 3 → ℤ := ![n 1 + n 2, n 0 + n 2, n 0 + n 1]

/-- The steps are the twelve vectors `(±1, ±1, 0)` and permutations: the vectors of length `√2`
with entries in `{-1, 0, 1}`. -/
theorem fccPos_steps : (fccList.map fccPos).toFinset =
    (Fintype.piFinset fun _ : Fin 3 => ({-1, 0, 1} : Finset ℤ)).filter
      fun v => v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 = 2 := by
  decide +kernel

/-- The nearest-neighbour walk on the face-centred cubic lattice. -/
noncomputable def fccWalk : Walk (Fin 3) :=
  Walk.ofSteps fccList.toFinset (by decide)
    (by
      refine (AddSubgroup.eq_top_iff' _).2 fun y => ?_
      rw [← Finset.univ_sum_single y]
      refine AddSubgroup.sum_mem _ fun i _ => ?_
      have : (Pi.single i (y i) : Fin 3 → ℤ) = y i • Pi.single i 1 := by
        rw [← Pi.single_smul]; simp
      rw [this]
      refine AddSubgroup.zsmul_mem _ (AddSubgroup.subset_closure ?_) _
      have : ∀ i : Fin 3, (Pi.single i 1 : Fin 3 → ℤ) ∈ fccList.toFinset := by decide
      exact this i)

/-- The wave vector belonging to the angles `θ`. -/
noncomputable def fccA : (Fin 3 → ℝ) ≃ₗ[ℝ] (Fin 3 → ℝ) where
  toFun θ := ![√8 * ((θ 1 + θ 2 - θ 0) / 2), √8 * ((θ 0 + θ 2 - θ 1) / 2),
    √8 * ((θ 0 + θ 1 - θ 2) / 2)]
  invFun k := ![(√8)⁻¹ * (k 1 + k 2), (√8)⁻¹ * (k 0 + k 2), (√8)⁻¹ * (k 0 + k 1)]
  map_add' u v := by ext i; fin_cases i <;> simp <;> ring
  map_smul' c u := by ext i; fin_cases i <;> simp <;> ring
  left_inv θ := by
    have h : √8 ≠ 0 := by positivity
    ext i; fin_cases i <;> simp <;> field_simp <;> ring
  right_inv θ := by
    have h : √8 ≠ 0 := by positivity
    ext i; fin_cases i <;> simp <;> field_simp <;> ring

theorem quad_fccWalk (θ : Fin 3 → ℝ) : fccWalk.quad θ = sq (fccA θ) := by
  have h8 : √8 ^ 2 = 8 := sq_sqrt (by norm_num)
  rw [Walk.quad, fccWalk, Walk.sum_ofSteps, List.sum_toFinset _ (by decide)]
  simp [fccList, dot, Fin.sum_univ_three, sq, fccA, mul_pow, h8]
  ring

/-- The frame of the face-centred cubic walk: the position divided by `√8`. -/
noncomputable def fccFrame : fccWalk.Frame where
  A := fccA
  B := Walk.dualEquiv fccA
  quad_eq := quad_fccWalk
  pair_eq := Walk.pair_dualEquiv fccA

theorem rad_fccFrame (n : Fin 3 → ℤ) :
    √8 * fccFrame.rad n = √((fccPos n 0 : ℝ) ^ 2 + fccPos n 1 ^ 2 + fccPos n 2 ^ 2) := by
  have hB (i) : fccFrame.B (toReal n) i = (√8)⁻¹ * fccPos n i := by
    change pair (toReal n) (fccA.symm (Pi.single i 1)) = _
    fin_cases i <;> simp [pair, fccA, toReal, fccPos, Fin.sum_univ_three] <;> ring
  rw [Walk.Frame.rad, ← sqrt_mul (by norm_num), sq, Fin.sum_univ_three]
  simp only [hB, mul_pow, inv_pow, sq_sqrt (show (0 : ℝ) ≤ 8 by norm_num)]
  congr 1; ring

theorem det_fccA : LinearMap.det (fccA : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ)) = 4 * √8 := by
  have h8 : √8 ^ 3 = 8 * √8 := by rw [pow_succ, sq_sqrt (by norm_num)]
  rw [← LinearMap.det_toMatrix', (LinearMap.toMatrix' _).det_fin_three]
  simp [LinearMap.toMatrix'_apply, fccA]
  linear_combination h8 / 2

/-- **The Green function of the tetrahedral lattice** decays like `1 / (8 π |X|)`, where `X` is the
position in Euclidean coordinates (nearest-neighbour distance `√2`). -/
theorem tendsto_green_fcc : Tendsto
    (fun n => √((fccPos n 0 : ℝ) ^ 2 + fccPos n 1 ^ 2 + fccPos n 2 ^ 2) * fccWalk.green n)
    cofinite (𝓝 (1 / (8 * π))) := by
  have h := (fccFrame.tendsto_green (by simp)).const_mul √8
  have hdet : LinearMap.det ((fccFrame.A : (Fin 3 → ℝ) ≃ₗ[ℝ] (Fin 3 → ℝ)) :
      (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ)) = 4 * √8 := det_fccA
  rw [hdet, abs_of_pos (by positivity)] at h
  convert h using 1
  · funext n; rw [← rad_fccFrame]; simp [mul_assoc]
  · congr 1
    rw [Fintype.card_fin, show ((3 : ℕ) : ℝ) / 2 - 1 = 1 / 2 by norm_num, Gamma_one_half_eq,
      show ((3 : ℕ) : ℝ) / 2 = 1 + 1 / 2 by norm_num, rpow_add pi_pos, rpow_one, ← sqrt_eq_rpow]
    have h1 : √8 ≠ 0 := by positivity
    have h2 : √π ≠ 0 := by positivity
    field_simp; norm_num

/-- **Decay of lattice Green functions.** In dimension `d ≥ 3`, for a finite-range symmetric walk
whose steps generate `ℤ^d`:

1. `green` is the only solution of the Green equation that tends to zero at infinity;
2. there are coordinates in which the quadratic form is the sum of squares, and in all of them
   `|x|^(d-2) G(x)` tends to `Γ(d/2 - 1) / (2 π^(d/2) |det A|)`;
3. if the form is `c |θ|²`, then `|x|^(d-2) G(x) → Γ(d/2 - 1) / (2 c π^(d/2))` for the Euclidean
   length, in particular with `c = 2` for the nearest-neighbour walk on `ℤ^d`;
4. on the face-centred cubic lattice `|X| G → 1 / (8 π)`. -/
theorem lattice_green_decay :
    (∀ (W : Walk ι), 3 ≤ Fintype.card ι →
      (∀ f : (ι → ℤ) → ℝ, f = W.green ↔
        (∀ x, ∑ y ∈ W.w.support, W.w y * (f x - f (x + y)) = if x = 0 then 1 else 0) ∧
          Tendsto f cofinite (𝓝 0)) ∧
      Nonempty W.Frame ∧
      (∀ F : W.Frame, Tendsto (fun x => F.rad x ^ (Fintype.card ι - 2) * W.green x) cofinite
        (𝓝 (Gamma ((Fintype.card ι : ℝ) / 2 - 1) / (2 * π ^ ((Fintype.card ι : ℝ) / 2) *
          |LinearMap.det (F.A : (ι → ℝ) →ₗ[ℝ] (ι → ℝ))|)))) ∧
      ∀ c > 0, (∀ θ, W.quad θ = c * sq θ) →
        Tendsto (fun x => √(sq (toReal x)) ^ (Fintype.card ι - 2) * W.green x) cofinite
          (𝓝 (Gamma ((Fintype.card ι : ℝ) / 2 - 1) /
            (2 * c * π ^ ((Fintype.card ι : ℝ) / 2))))) ∧
    (∀ θ, (cubicWalk ι).quad θ = 2 * sq θ) ∧
    Tendsto (fun n => √((fccPos n 0 : ℝ) ^ 2 + fccPos n 1 ^ 2 + fccPos n 2 ^ 2) *
      fccWalk.green n) cofinite (𝓝 (1 / (8 * π))) :=
  ⟨fun W hd => ⟨W.eq_green_iff hd, W.exists_frame, fun F => F.tendsto_green hd,
    fun _ hc h => Walk.tendsto_green_iso hd hc h⟩, quad_cubicWalk, tendsto_green_fcc⟩

end LatticeWalk.Decay
