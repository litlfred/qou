import QOU.Transcendental.MathlibExt.LatticeGreen.Symbol
import QOU.Transcendental.MathlibExt.LatticeGreen.IntegrableInvSymbol
import QOU.Transcendental.MathlibExt.LatticeGreen.MeasurePreservingTorusHom
import MathlibExt.TorusEndomorphism

/-!
# The inverse of the symbol is integrable from dimension three on

If the steps contain the rows of a matrix `A` of nonzero determinant, the symbol is at least a
multiple of the standard one pulled back along `A`, and that map preserves the measure.

Step of `QOU.Transcendental.MathlibExt.LatticeGreen`; bean qou-pddf.

Archimedean step: T3 ae_symbol_pos_and_integrable
-/

set_option autoImplicit false

namespace LatticeGreen

open MeasureTheory UnitAddTorus Set Filter Topology

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The symbol is positive almost everywhere and its inverse is integrable, in dimension at least
three. -/
theorem ae_symbol_pos_and_integrable (hι : 3 ≤ Fintype.card ι) {S : Finset (ι → ℤ)}
    {w : (ι → ℤ) → ℝ} (hw : ∀ e ∈ S, 0 ≤ w e) {A : Matrix ι ι ℤ} (hA : A.det ≠ 0)
    (hAS : ∀ i, A i ∈ S ∧ 0 < w (A i)) :
    (∀ᵐ x : UnitAddTorus ι, 0 < symbol S w x) ∧
      MeasureTheory.Integrable fun x : UnitAddTorus ι => (symbol S w x)⁻¹ := by
  have re_le_one : ∀ (e : ι → ℤ) (x : UnitAddTorus ι), (mFourier e x).re ≤ 1 := fun e x =>
    (Complex.re_le_norm _).trans (((mFourier e).norm_coe_le_norm x).trans mFourier_norm.le)
  have hinj : Function.Injective A := fun i j h => by
    by_contra hne
    exact hA (Matrix.det_zero_of_row_eq hne h)
  haveI : Nonempty ι := Fintype.card_pos_iff.1 (by omega)
  obtain ⟨i₀, -, hmin⟩ := Finset.exists_min_image Finset.univ (fun i => w (A i))
    Finset.univ_nonempty
  set c := w (A i₀)
  have hc : 0 < c := (hAS i₀).2
  have hmp := measurePreserving_torusHom hA
  set T : UnitAddTorus ι → ℝ := fun u => ∑ i, (1 - (fourier 1 (u i)).re)
  have hTA : ∀ x i, fourier 1 (torusHom A x i) = mFourier (A i) x := fun x i => by
    have h := mFourier_torusHom A (Pi.single i 1) x
    rw [Matrix.single_one_vecMul] at h
    rw [show A i = A.row i from rfl, ← h]
    change _ = ∏ j, fourier ((Pi.single i 1 : ι → ℤ) j) (torusHom A x j)
    rw [Finset.prod_eq_single i (fun j _ hj => by simp [Pi.single_eq_of_ne hj]) (by simp)]
    simp
  have hle : ∀ x, c * T (torusHom A x) ≤ symbol S w x := fun x => by
    calc c * T (torusHom A x) = ∑ i, c * (1 - (mFourier (A i) x).re) := by
          simp only [T, hTA, Finset.mul_sum]
      _ ≤ ∑ i, w (A i) * (1 - (mFourier (A i) x).re) := by
          refine Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_right
            (hmin i (Finset.mem_univ i)) ?_
          linarith [re_le_one (A i) x]
      _ = ∑ e ∈ Finset.univ.image A, w e * (1 - (mFourier e x).re) :=
          (Finset.sum_image (f := fun e => w e * (1 - (mFourier e x).re))
            fun i _ j _ h => hinj h).symm
      _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg
          (Finset.image_subset_iff.2 fun i _ => (hAS i).1) fun e he _ =>
            mul_nonneg (hw e he) (by linarith [re_le_one e x])
  have hTpos : ∀ᵐ u : UnitAddTorus ι, 0 < T u := by
    have := (measurePreserving_eval (fun _ : ι => (volume : Measure UnitAddCircle)) i₀).quasiMeasurePreserving.ae
      ae_ne_zero
    filter_upwards [this] with u hu
    have hnn : ∀ i, 0 ≤ 1 - (fourier 1 (u i)).re := fun i =>
      (by positivity : (0 : ℝ) ≤ 8 * ‖u i‖ ^ 2).trans (norm_sq_le _)
    refine Finset.sum_pos' (fun i _ => hnn i) ⟨i₀, Finset.mem_univ _, ?_⟩
    have : 0 < ‖u i₀‖ := norm_pos_iff.2 hu
    exact (by positivity : (0 : ℝ) < 8 * ‖u i₀‖ ^ 2).trans_le (norm_sq_le _)
  have hTpos' := hmp.quasiMeasurePreserving.ae hTpos
  refine ⟨?_, ?_⟩
  · filter_upwards [hTpos'] with x hx
    exact (mul_pos hc hx).trans_le (hle x)
  · refine ((hmp.integrable_comp_of_integrable (integrable_inv_symbol hι)).const_mul c⁻¹).mono'
      ?_ ?_
    · refine Measurable.aestronglyMeasurable (Measurable.inv (Continuous.measurable ?_))
      unfold symbol; fun_prop
    · filter_upwards [hTpos'] with x hx
      have h0 := mul_pos hc hx
      rw [Real.norm_of_nonneg (inv_nonneg.2 (h0.le.trans (hle x)))]
      refine (inv_anti₀ h0 (hle x)).trans_eq ?_
      simp only [Function.comp, mul_inv, T]

end LatticeGreen
