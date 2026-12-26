import QOU.Transcendental.QCalculus.ExtendedBloch.DerivZeroOfExp

/-!
# The lifted five-term relation is the most general lift: `combo_deriv`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

theorem combo_deriv {k : Fin 5 → ℤ}
    (h : ∀ x y, FTplus x y → exp (combo k x y) = 1) {x y : ℂ} (hxy : FTplus x y) :
    k 0 * ((1 - x) * (x - y)) - k 2 * (x * (x - y)) + k 4 * (y * (1 - x)) = 0 ∧
      k 1 * ((1 - y) * (x - y)) - k 3 * (y * (x - y)) - k 4 * (y * (1 - y)) = 0 := by
  obtain ⟨hx, hx1, hy, hy1, hs⟩ := hxy.1.ne
  have hd : ∀ i, five x y i ∈ rogersDomain := fun i => ⟨Or.inr (hxy.2 i).ne', Or.inl (hxy.2 i).ne'⟩
  have sx : x ∈ slitPlane := (hd 0).1
  have sy : y ∈ slitPlane := (hd 1).1
  have sx1 : 1 - x ∈ slitPlane := one_sub_mem_slitPlane_iff.mpr (hd 0).2
  have sy1 : 1 - y ∈ slitPlane := one_sub_mem_slitPlane_iff.mpr (hd 1).2
  have sq : 1 - y / x ∈ slitPlane := one_sub_mem_slitPlane_iff.mpr (hd 2).2
  have h2 : 1 - y / x = (x - y) / x := (one_sub_five hxy.1).1
  have ev := ftplus_eventually hxy
  constructor
  · have hinv : HasDerivAt (fun w : ℂ => 1 - y / w) (y / x ^ 2) x := by
      have := ((hasDerivAt_inv hx).const_mul y).const_sub 1
      refine (this.congr_deriv ?_).congr_of_eventuallyEq (Eventually.of_forall fun w => ?_)
      · field_simp
      · simp only [div_eq_mul_inv]
    have hD := ((((hasDerivAt_log sx).const_mul (k 0 : ℂ)).add_const ((k 1 : ℂ) * log y)).add
      ((((hasDerivAt_id x).const_sub 1).clog sx1).const_mul (k 2 : ℂ))).add_const
        ((k 3 : ℂ) * log (1 - y)) |>.add ((hinv.clog sq).const_mul (k 4 : ℂ))
    have hc : Tendsto (fun w : ℂ => (w, y)) (𝓝 x) (𝓝 (x, y)) :=
      (continuous_id.prodMk continuous_const).tendsto x
    have h0 := deriv_zero_of_exp (f := fun w => combo k w y) hD
      ((hc.eventually ev).mono fun w hw => h _ _ hw)
    simp only [id] at h0
    rw [h2] at h0
    field_simp at h0
    linear_combination h0
  · have hinv : HasDerivAt (fun w : ℂ => 1 - w / x) (-(1 / x)) y :=
      ((hasDerivAt_id y).div_const x).const_sub 1
    have hD := ((((hasDerivAt_log sy).const_mul (k 1 : ℂ)).const_add ((k 0 : ℂ) * log x)).add_const
      ((k 2 : ℂ) * log (1 - x))).add
      ((((hasDerivAt_id y).const_sub 1).clog sy1).const_mul (k 3 : ℂ)) |>.add
        ((hinv.clog sq).const_mul (k 4 : ℂ))
    have hc : Tendsto (fun w : ℂ => (x, w)) (𝓝 y) (𝓝 (x, y)) :=
      (continuous_const.prodMk continuous_id).tendsto y
    have h0 := deriv_zero_of_exp (f := fun w => combo k x w) hD
      ((hc.eventually ev).mono fun w hw => h _ _ hw)
    simp only [id] at h0
    rw [h2] at h0
    field_simp at h0
    linear_combination h0

end ExtendedBloch
