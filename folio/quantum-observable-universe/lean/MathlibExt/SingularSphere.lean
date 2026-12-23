import QOU.Transcendental.MathlibExt.SingularSuspension
import QOU.Transcendental.MathlibExt.SphereLinePoints

/-!
# Homology of spheres

For a real inner product space `E` of dimension `n + 1`, any point `x₀` of its unit sphere `S`, and
any commutative ring `k`: `H_n(S, x₀; k) ≅ k` (`sphere_top`) and `H_i(S, x₀; k) = 0` for `i ≠ n`
(`sphere_ne`) (Hatcher, *Algebraic Topology*, Cor. 2.14).

**Why.** Choose a pole `v ⊥ x₀` (`exists_pole`). Suspension
(`MathlibExt.SingularSphere.suspStep`) gives `H_{i+1}(S, x₀) ≅ H_i(S', y₀)` for the unit sphere
`S'` of `(ℝ ∙ v)ᗮ`, of one dimension less, and `H_0(S, x₀) = 0`; induction ends at the two-point
sphere of a line (`relH_twoPoint`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SingularSphere

open Set Metric CategoryTheory CategoryTheory.Limits MathlibExt.SingularSubdivision
  MathlibExt.SmallSingularChains MathlibExt.MayerVietorisChains MathlibExt.RelativeChains
  MathlibExt.SingularAffine MathlibExt.ChainNaturality MathlibExt.SingularNaturality
  MathlibExt.TripleChains MathlibExt.SingularPairs MathlibExt.SingularLebesgue

variable (k : Type) [CommRing k]

section zero

variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (v x₀ : sphere (0 : E) 1)
  (h1 : x₀ ≠ v) (h2 : x₀ ≠ -v)

include h1 h2 in
/-- `H_0(S, x₀) = 0` for a sphere with two poles `±v` other than `x₀`. -/
theorem relH_zero : IsZero (relH k (sphere (0 : E) 1) x₀ 0) := by
  let U : Set (sphere (0 : E) 1) := {v}ᶜ
  let V : Set (sphere (0 : E) 1) := {-v}ᶜ
  refine suspension_zero (inS {x₀}) (inS U) (inS V) (fun σ ⟨_, h⟩ =>
    ⟨⟨(), h.trans (singleton_subset_iff.2 h1)⟩, ⟨(), h.trans (singleton_subset_iff.2 h2)⟩⟩)
    (fun σ => ?_) (isZero_rel_contractible k (U := U) (x₀ := x₀) h1)
    (isZero_rel_contractible k (U := V) (x₀ := x₀) h2)
  obtain ⟨r, hr⟩ := exists_leb (caps_nhds v) σ
  refine ⟨r, fun a w hw => ?_⟩
  obtain ⟨b, hb⟩ := hr a w hw
  cases b
  · exact Or.inr ⟨(), hb⟩
  · exact Or.inl ⟨(), hb⟩

end zero

section induction

open Module

/-- A unit vector orthogonal to `x₀` gives poles other than `±x₀`. -/
theorem exists_pole {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] {n : ℕ} (hE : finrank ℝ E = n + 2) (x₀ : sphere (0 : E) 1) :
    ∃ v : sphere (0 : E) 1, x₀ ≠ v ∧ x₀ ≠ -v := by
  haveI : Fact (finrank ℝ E = (n + 1) + 1) := ⟨hE⟩
  have hx : (x₀ : E) ≠ 0 := ne_zero_of_mem_unit_sphere x₀
  have hr : finrank ℝ (ℝ ∙ (x₀ : E))ᗮ = n + 1 := Submodule.finrank_orthogonal_span_singleton hx
  obtain ⟨w, hw⟩ := (Module.finrank_pos_iff_exists_ne_zero (R := ℝ)).1 (by rw [hr]; omega)
  have hw0 : (w : E) ≠ 0 := fun h => hw (Subtype.ext h)
  have hin : inner ℝ (x₀ : E) (w : E) = 0 :=
    (Submodule.mem_orthogonal_singleton_iff_inner_right).1 w.2
  let v : sphere (0 : E) 1 := ⟨‖(w : E)‖⁻¹ • (w : E), by
    simp [norm_smul, norm_ne_zero_iff.2 hw0]⟩
  have hv : inner ℝ (x₀ : E) (v : E) = 0 := by
    simp [v, inner_smul_right, hin]
  have h11 : inner ℝ (x₀ : E) (x₀ : E) = 1 := by
    rw [real_inner_self_eq_norm_sq, norm_eq_of_mem_sphere x₀]; norm_num
  refine ⟨v, fun h => ?_, fun h => ?_⟩
  · rw [← h] at hv; rw [hv] at h11; norm_num at h11
  · have : (v : E) = -(x₀ : E) := by rw [h]; simp
    rw [this, inner_neg_right, h11] at hv; norm_num at hv

theorem two_points {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (hE : finrank ℝ E = 1) (x₀ : sphere (0 : E) 1) (x : sphere (0 : E) 1) : x = x₀ ∨ x = -x₀ := by
  have hx : (x₀ : E) ≠ 0 := ne_zero_of_mem_unit_sphere x₀
  obtain ⟨c, hc⟩ := (finrank_eq_one_iff_of_nonzero' (K := ℝ) (x₀ : E) hx).1 hE x
  have hn : |c| = 1 := by
    have := congrArg norm hc
    rw [norm_smul, norm_eq_of_mem_sphere x₀, norm_eq_of_mem_sphere x, mul_one,
      Real.norm_eq_abs] at this
    exact this
  rcases abs_eq (zero_le_one' ℝ) |>.1 hn with h | h
  · left; refine Subtype.ext ?_; rw [← hc, h, one_smul]
  · right; refine Subtype.ext ?_; rw [← hc, h, neg_one_smul]; rfl

theorem inner_self_one {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x₀ : sphere (0 : E) 1) : inner ℝ (x₀ : E) (x₀ : E) = 1 := by
  rw [real_inner_self_eq_norm_sq, norm_eq_of_mem_sphere x₀]; norm_num

/-- **Homology of spheres.** For a real inner product space `E` of dimension `n + 1` and any point
`x₀` of its unit sphere, `H_i(Sⁿ, x₀) = 0` for `i < n` and `H_{j+n}(Sⁿ, x₀) ≅ H_j(pt)`, with
coefficients in any commutative ring. -/
theorem sphere_homology (n : ℕ) : ∀ (E : Type) [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E], finrank ℝ E = n + 1 → ∀ x₀ : sphere (0 : E) 1,
    (∀ i < n, IsZero (relH k (sphere (0 : E) 1) x₀ i)) ∧
      ∀ j, Nonempty (relH k (sphere (0 : E) 1) x₀ (j + n) ≅
        (fullCpx k (singular PUnit.{1})).homology j) := by
  induction n with
  | zero =>
    intro E _ _ _ hE x₀
    refine ⟨fun i hi => absurd hi (Nat.not_lt_zero i), fun j => ⟨?_⟩⟩
    have h11 := inner_self_one x₀
    have hs : ∀ x : sphere (0 : E) 1, x = x₀ ∨ x = -x₀ := two_points hE x₀
    obtain ⟨o0, o1⟩ := line_points_open x₀ hs h11
    exact relH_twoPoint k (SphereCharts.neg_ne x₀).symm hs o0 o1 j
  | succ n ih =>
    intro E _ _ _ hE x₀
    obtain ⟨v, h1, h2⟩ := exists_pole hE x₀
    haveI : Fact (finrank ℝ E = (n + 1) + 1) := ⟨hE⟩
    have hW : finrank ℝ (ℝ ∙ (v : E))ᗮ = n + 1 :=
      Submodule.finrank_orthogonal_span_singleton (ne_zero_of_mem_unit_sphere v)
    obtain ⟨ihz, ihj⟩ := ih (ℝ ∙ (v : E))ᗮ hW (y₀ v x₀ h1 h2)
    refine ⟨fun i hi => ?_, fun j => ?_⟩
    · rcases i with _ | i
      · exact relH_zero k v x₀ h1 h2
      · exact IsZero.of_iso (ihz i (by omega)) (suspStep k v x₀ h1 h2 i)
    · obtain ⟨e⟩ := ihj j
      exact ⟨suspStep k v x₀ h1 h2 (j + n) ≪≫ e⟩

/-- `H_n(Sⁿ, x₀) ≅ k`. -/
theorem sphere_top {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    {n : ℕ} (hE : finrank ℝ E = n + 1) (x₀ : sphere (0 : E) 1) :
    Nonempty (relH k (sphere (0 : E) 1) x₀ n ≅ ModuleCat.of k k) := by
  obtain ⟨e⟩ := (sphere_homology k n E hE x₀).2 0
  obtain ⟨e'⟩ := point_homology_zero k
  rw [zero_add] at e
  exact ⟨e ≪≫ e'⟩

/-- `H_i(Sⁿ, x₀) = 0` for `i ≠ n`. -/
theorem sphere_ne {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    {n : ℕ} (hE : finrank ℝ E = n + 1) (x₀ : sphere (0 : E) 1) {i : ℕ} (hi : i ≠ n) :
    IsZero (relH k (sphere (0 : E) 1) x₀ i) := by
  rcases lt_or_gt_of_ne hi with h | h
  · exact (sphere_homology k n E hE x₀).1 i h
  · obtain ⟨j, rfl⟩ : ∃ j, i = (j + 1) + n := ⟨i - n - 1, by omega⟩
    obtain ⟨e⟩ := (sphere_homology k n E hE x₀).2 (j + 1)
    exact IsZero.of_iso (point_homology_pos k (j + 1) (by omega)) e

end induction

end MathlibExt.SingularSphere
