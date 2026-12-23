import QOU.Observations.StaticLatticeReduction
import QOU.Transcendental.MathlibExt.LatticeGreenDecay
import QOU.Transcendental.MathlibExt.LatticeGreen

/-!
# The Coulomb potential of a charge at rest on the four-dimensional star lattice

The lattice in four dimensions has the ten steps `± p₀, …, ± p₄` with `∑ pₐ = 0`.  A charge at rest in
the direction `p₀` has a static field.  By `StaticLatticeReduction` that field is the Green function of
the eight projected steps, the body-centred cubic neighbours `(±1, ±1, ±1)` of space.

`static_star_coulomb`: there is a function `g` on the projected lattice such that `g ∘ restCoord` solves
the four-dimensional equation with a unit source on the line of `p₀`, and with `x` the position in space,

`| g(v) − 1/(4π|x|) | ≤ C |v|⁻³`.

So the Coulomb form `1/r` is a theorem for a massless field with nearest-neighbour energy and a linearly
coupled charge at rest.  Those three properties, and the choice of rest direction, are the hypotheses.

Bean qou-okca.  No measured value enters.

Archimedean step: T3 static_star_coulomb
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.StaticStarGreen

open QOU.Observations.StaticLatticeReduction LatticeGreenDecay Real Finset

/-- The four projected steps in the basis `p₁, p₂, p₃`. -/
def step : Fin 4 → Fin 3 → ℤ := ![![1, 0, 0], ![0, 1, 0], ![0, 0, 1], ![-1, -1, -1]]

/-- The eight projected steps. -/
def steps : Finset (Fin 3 → ℤ) := univ.image step ∪ univ.image fun a => -step a

/-- The position in space of the lattice point with coordinates `v`. -/
def position (v : Fin 3 → ℤ) (b : Fin 3) : ℤ := ∑ i : Fin 3, v i * corner i.castSucc b

theorem sum_steps {M : Type*} [AddCommMonoid M] (f : (Fin 3 → ℤ) → M) :
    ∑ e ∈ steps, f e = ∑ a, (f (step a) + f (-step a)) := by
  rw [steps, sum_union (by decide), sum_image (by decide), sum_image (by decide), sum_add_distrib]

/-- The map `T` of `green_asymptotic`: `k ↦ (k₀ + k₁, k₀ + k₂, −k₁ − k₂)`. -/
def mapT : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ) where
  toFun k := ![k 0 + k 1, k 0 + k 2, -k 1 - k 2]
  map_add' k l := by ext i; fin_cases i <;> simp <;> ring
  map_smul' c k := by ext i; fin_cases i <;> simp <;> ring

/-- Its inverse transpose: half the position in space. -/
noncomputable def mapU : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ) where
  toFun v := ![(v 0 + v 1 - v 2) / 2, (v 0 - v 1 + v 2) / 2, (v 0 - v 1 - v 2) / 2]
  map_add' k l := by ext i; fin_cases i <;> simp <;> ring
  map_smul' c k := by ext i; fin_cases i <;> simp <;> ring

theorem det_mapT : LinearMap.det mapT = 2 := by
  rw [← LinearMap.det_toMatrix', Matrix.det_fin_three]
  simp [LinearMap.toMatrix'_apply, mapT]
  norm_num

theorem sq_mapU (v : Fin 3 → ℤ) :
    LatticeGreenDecay.sq (mapU fun i => (v i : ℝ)) = (∑ b, (position v b : ℝ) ^ 2) / 4 := by
  simp [LatticeGreenDecay.sq, mapU, position, corner, Fin.sum_univ_three]
  ring

/-- **The Coulomb potential of a charge at rest.** -/
theorem static_star_coulomb :
    ∃ g : (Fin 3 → ℤ) → ℝ,
      (∀ x : Fin 4 → ℤ,
        ∑ a, (((g ∘ restCoord) x - (g ∘ restCoord) (x + starStep a))
            + ((g ∘ restCoord) x - (g ∘ restCoord) (x + -starStep a)))
          = if restCoord x = 0 then 1 else 0) ∧
      ∃ C, 0 < C ∧ ∀ v : Fin 3 → ℤ, v ≠ 0 →
        |g v - 1 / (4 * π * √(∑ b, (position v b : ℝ) ^ 2))|
          ≤ C * (∑ i, (v i : ℝ) ^ 2) ^ (-(3 / 2) : ℝ) := by
  have hι : 3 ≤ Fintype.card (Fin 3) := by simp
  have hS : ∀ e ∈ steps, -e ∈ steps ∧ (fun _ => (1 : ℝ)) (-e) = (fun _ => (1 : ℝ)) e := fun e he =>
    ⟨by revert e; decide, rfl⟩
  have ha : LinearIndependent ℤ fun i : Fin 3 => step i.castSucc := by
    have : (fun i : Fin 3 => step i.castSucc) = fun i => Pi.basisFun ℤ (Fin 3) i := by
      funext i; fin_cases i <;> (funext j; fin_cases j <;> simp [step])
    rw [this]; exact (Pi.basisFun ℤ (Fin 3)).linearIndependent
  have haS : ∀ i : Fin 3, step i.castSucc ∈ steps ∧ 0 < (fun _ => (1 : ℝ)) (step i.castSucc) :=
    fun i => ⟨by revert i; decide, one_pos⟩
  have hgen : AddSubgroup.closure {e : Fin 3 → ℤ | e ∈ steps ∧ 0 < (fun _ => (1 : ℝ)) e} = ⊤ := by
    refine eq_top_iff.2 fun v _ => ?_
    have e : v = ∑ i : Fin 3, v i • step i.castSucc := by
      funext j; fin_cases j <;> simp [step, Fin.sum_univ_three]
    rw [e]
    exact AddSubgroup.sum_mem _ fun i _ => AddSubgroup.zsmul_mem _
      (AddSubgroup.subset_closure (show step i.castSucc ∈
        {e : Fin 3 → ℤ | e ∈ steps ∧ 0 < (fun _ => (1 : ℝ)) e} from haS i)) _
  have hT : ∀ k l : Fin 3 → ℝ, ∑ e ∈ steps, (fun _ => (1 : ℝ)) e * (dot e k * dot e l)
      = 2 * ∑ j, mapT k j * mapT l j := fun k l => by
    rw [sum_steps]
    simp [dot, step, mapT, Fin.sum_univ_four, Fin.sum_univ_three]
    ring
  have hU : ∀ v k : Fin 3 → ℝ, ∑ j, mapU v j * mapT k j = ∑ j, v j * k j := fun v k => by
    simp [mapU, mapT, Fin.sum_univ_three]
    ring
  have hdet : LinearMap.det mapT ≠ 0 := by rw [det_mapT]; norm_num
  refine ⟨LatticeGreen.green steps fun _ => 1, fun x => ?_, ?_⟩
  · have h := LatticeGreen.green_poisson hι (fun _ _ => zero_le_one) ha haS hS (restCoord x)
    rw [sum_steps] at h
    rw [← h, Fin.sum_univ_succ (n := 4)]
    have h0 : restCoord (starStep 0) = 0 := by decide
    have hs : ∀ a : Fin 4, restCoord (starStep a.succ) = step a := by decide
    simp [h0, hs]
  · obtain ⟨C, hC, h⟩ := green_asymptotic hι (fun _ _ => zero_le_one) hS ha haS hgen hdet hT hU
    refine ⟨C, hC, fun v hv => ?_⟩
    have := h v hv
    simp only [Fintype.card_fin] at this
    push_cast at this
    have hx : 0 ≤ ∑ b, (position v b : ℝ) ^ 2 := sum_nonneg fun _ _ => sq_nonneg _
    have e1 : (3 / 2 - 1 : ℝ) = 1 / 2 := by norm_num
    have e2 : (1 - 3 / 2 : ℝ) = -(1 / 2) := by norm_num
    have e3 : π ^ (3 / 2 : ℝ) = π * √π := by
      rw [show (3 / 2 : ℝ) = 1 + 1 / 2 by norm_num, rpow_add pi_pos, rpow_one, sqrt_eq_rpow]
    have e4 : √(4 : ℝ) = 2 := by rw [show (4 : ℝ) = 2 ^ 2 by norm_num]; exact sqrt_sq (by norm_num)
    have e5 : Gamma (1 / 2) / (4 * (π * √π) * |(2 : ℝ)|)
        * ((∑ b, (position v b : ℝ) ^ 2) / 4) ^ (-(1 / 2) : ℝ)
        = 1 / (4 * π * √(∑ b, (position v b : ℝ) ^ 2)) := by
      rw [rpow_neg (by positivity), ← sqrt_eq_rpow, sqrt_div hx, e4, Gamma_one_half_eq,
        abs_of_pos (by norm_num : (0 : ℝ) < 2)]
      have := sqrt_pos.2 pi_pos
      field_simp
    rw [e1, e2, e3, det_mapT, sq_mapU, e5] at this
    exact this

end QOU.Transcendental.Observations.StaticStarGreen
