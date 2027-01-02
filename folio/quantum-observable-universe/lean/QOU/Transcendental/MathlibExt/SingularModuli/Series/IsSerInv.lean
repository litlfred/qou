import QOU.Transcendental.MathlibExt.SingularModuli.Series.CoeffUnique

/-!
# Power series with coefficients in a ring: `IsSer.inv`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `IsSer.inv`
-/

set_option autoImplicit false
open Filter Topology Finset

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ} {f g : ℂ → ℂ}

theorem IsSer.inv (hf : IsSer A f) (h0 : (f 0)⁻¹ ∈ A) (hz : ∀ z, ‖z‖ < 1 → f z ≠ 0) :
    IsSer A fun z => (f z)⁻¹ := by
  have hd : DifferentiableOn ℂ (fun z => (f z)⁻¹) (Metric.ball 0 1) :=
    hf.differentiableOn.inv fun z h => hz z (by simpa using h)
  let b : ℕ → ℂ := fun n => (n.factorial : ℂ)⁻¹ * iteratedDeriv n (fun z => (f z)⁻¹) 0
  have hb : ∀ z : ℂ, ‖z‖ < 1 → HasSum (fun n => b n * z ^ n) (f z)⁻¹ := fun z h => by
    have := Complex.hasSum_taylorSeries_on_ball (r := 1) hd (z := z) (by simpa using h)
    refine this.congr_fun fun n => ?_
    simp only [b, sub_zero, smul_eq_mul]; ring
  obtain ⟨a, ha, h⟩ := hf
  have ha0 := coeff_zero (h 0 (by simp))
  have h1 : (fun n => ∑ p ∈ antidiagonal n, a p.1 * b p.2) = fun n => if n = 0 then 1 else 0 := by
    refine coeff_unique (f := fun _ => 1) (fun z hz' => ?_) fun z _ => ?_
    · have := hasSum_mul (h z hz') (hb z hz')
      rwa [mul_inv_cancel₀ (hz z hz')] at this
    · simpa only [pow_zero, mul_one] using hasSum_ite 0 1 z
  refine ⟨b, fun n => ?_, hb⟩
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    have h2 := congrFun h1 n
    have h3 : (∑ p ∈ antidiagonal n, a p.1 * b p.2) =
        a 0 * b n + ∑ p ∈ (antidiagonal n).erase (0, n), a p.1 * b p.2 :=
      (Finset.add_sum_erase _ (fun p => a p.1 * b p.2)
        (mem_antidiagonal.2 (zero_add n) : (0, n) ∈ antidiagonal n)).symm
    have h4 : b n = (f 0)⁻¹ * ((if n = 0 then 1 else 0) -
        ∑ p ∈ (antidiagonal n).erase (0, n), a p.1 * b p.2) := by
      rw [← h2, h3, add_sub_cancel_right, ha0, ← mul_assoc,
        inv_mul_cancel₀ (ha0 ▸ hz 0 (by simp)), one_mul]
    rw [h4]
    refine A.mul_mem h0 (A.sub_mem ?_ (A.sum_mem fun p hp => A.mul_mem (ha _) (ih _ ?_)))
    · split
      · exact A.one_mem
      · exact A.zero_mem
    · obtain ⟨hp, hp'⟩ := Finset.mem_erase.1 hp
      have := mem_antidiagonal.1 hp'
      rcases Nat.eq_zero_or_pos p.1 with h | h
      · exact (hp (Prod.ext h (by omega))).elim
      · omega

end

end MathlibExt.SingularModuli
