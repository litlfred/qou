import QOU.Transcendental.MathlibExt.CutoffGrowth.ExistsNormIteratedFDerivProdBumpLe

/-!
# The growth of a cutoff function

Bounds for the derivatives of sums, products and compositions of families of functions, uniform up
to powers of a weight `H ≥ 1`, and their application to the cutoff function that a bump function
gives.

* `SmoothForms.exists_norm_iteratedFDeriv_comp_le`: compositions.
* `SmoothForms.exists_norm_iteratedFDeriv_prod_bump_le`: products of bump functions.
* `SmoothForms.Cutoff.growth_ofBump`: the cutoff function.

Archimedean step: T3 `SmoothForms.Cutoff.growth_ofBump`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace
open scoped Topology ContDiff

variable {X Γ E : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Opens E}
  {A : SmoothAction Γ U} {a : X → E → E} {o : E} {H : X → ℝ}

namespace Cutoff

/-- **The growth of the cutoff function of a bump function.**  If only finitely many translates of
`f` are not zero near a point `a(x)(o)`, with derivatives that grow by one factor for each order,
and their sum is bounded below there, then the same holds for the cutoff function. -/
theorem growth_ofBump {f : E → ℝ} (hf : ContDiffOn ℝ ∞ f U) (h₀ : ∀ x, 0 ≤ f x)
    (hl : ∀ x ∈ U, ∃ V ∈ 𝓝 x, {g : Γ | ∃ y ∈ V, y ∈ U ∧ f (A.act g⁻¹ y) ≠ 0}.Finite)
    (hpos : ∀ x ∈ U, ∃ g, f (A.act g x) ≠ 0) (hH : ∀ x, 1 ≤ H x)
    (ha : ∀ x, ContDiffAt ℝ ∞ (a x) o) (haU : ∀ x, a x o ∈ U) (T : Finset Γ)
    (hT : ∀ x, ∀ᶠ y in 𝓝 (a x o), ∀ g ∉ T, f (A.act g⁻¹ y) = 0)
    (hfT : ∀ g ∈ T, ∀ j, ∃ C, 0 ≤ C ∧ ∀ x,
      ‖iteratedFDeriv ℝ j (fun y => f (A.act g⁻¹ (a x y))) o‖ ≤ C * H x ^ j)
    {δ : ℝ} (hδ : 0 < δ) (hδf : ∀ x, δ ≤ A.translateSum f (a x o)) :
    (∀ x, ∀ᶠ y in 𝓝 (a x o), ∀ g ∉ T, (ofBump hf h₀ hl hpos).χ (A.act g⁻¹ y) = 0) ∧
      ∀ g ∈ T, ∀ j, ∃ C, 0 ≤ C ∧ ∀ x,
        ‖iteratedFDeriv ℝ j (fun y => (ofBump hf h₀ hl hpos).χ (A.act g⁻¹ (a x y))) o‖ ≤
          C * H x ^ j := by
  have hf' (g : Γ) (x : X) : ContDiffAt ℝ ∞ (fun y => f (A.act g⁻¹ (a x y))) o :=
    ((hf.comp (A.contDiffOn g⁻¹) (A.mapsTo g⁻¹)).contDiffAt
      (U.isOpen.mem_nhds (haU x))).comp o (ha x)
  let F : X → E → ℝ := fun x y => ∑ g ∈ T, f (A.act g⁻¹ (a x y))
  have hF (x : X) : ContDiffAt ℝ ∞ (F x) o := ContDiffAt.sum fun g _ => hf' g x
  have hF' : ∀ j, ∃ C, 0 ≤ C ∧ ∀ x, ‖iteratedFDeriv ℝ j (F x) o‖ ≤ C * H x ^ j :=
    exists_norm_iteratedFDeriv_sum_le T (fun g _ => hf' g) hfT
  have hsum {y : E} (hy : ∀ g ∉ T, f (A.act g⁻¹ y) = 0) :
      A.translateSum f y = ∑ g ∈ T, f (A.act g⁻¹ y) :=
    finsum_eq_sum_of_support_subset _ fun g hg => by
      by_contra h
      exact hg (hy g h)
  have hev (x : X) : ∀ᶠ y in 𝓝 o, a x y ∈ U ∧ ∀ g ∉ T, f (A.act g⁻¹ (a x y)) = 0 :=
    (ha x).continuousAt.eventually
      ((U.isOpen.eventually_mem (haU x)).and (hT x))
  have hFo (x : X) : δ ≤ F x o := (hδf x).trans_eq (hsum (hev x).self_of_nhds.2)
  refine ⟨fun x => (hT x).mono fun y hy g hg => ?_, fun g hg j => ?_⟩
  · change f (A.act g⁻¹ y) / _ = 0
    rw [hy g hg, zero_div]
  · obtain ⟨M, hM, hFM⟩ := hF' 0
    have hinv := exists_norm_iteratedFDeriv_comp_le_of_isCompact (g := fun r : ℝ => r⁻¹) hH hF
      (O := Ioi 0) (K := Icc δ M) isOpen_Ioi (contDiffOn_id.inv fun r hr => (mem_Ioi.1 hr).ne')
      isCompact_Icc (fun r hr => hδ.trans_le hr.1) (fun x => ⟨hFo x, ?_⟩)
      fun j => (hF' (j + 1)).imp fun _ h => h.2
    · obtain ⟨C, hC, h⟩ := exists_norm_iteratedFDeriv_smul_le hH (hf' g)
        (fun x => (hF x).inv (hδ.trans_le (hFo x)).ne') (hfT g hg) hinv j
      refine ⟨C, hC, fun x => ?_⟩
      refine Eq.trans_le (congrArg norm (Filter.EventuallyEq.eq_of_nhds
        (Filter.EventuallyEq.iteratedFDeriv ℝ ?_ j))) (h x)
      filter_upwards [hev x] with y hy
      change f (A.act g⁻¹ (a x y)) / A.translateSum f (A.act g⁻¹ (a x y)) = _
      rw [SetAction.translateSum_act g⁻¹ hy.1, hsum hy.2, div_eq_mul_inv]
      rfl
    · have h := hFM x
      rw [norm_iteratedFDeriv_zero, pow_zero, mul_one] at h
      exact (le_abs_self _).trans h

end Cutoff

end MathlibExt.SmoothForms
