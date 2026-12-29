import QOU.Transcendental.SolovayKitaev.TangentSpace
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Topology.Algebra.Order.Archimedean
import Mathlib.Topology.Algebra.Star.Unitary
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete

/-!
# A rotation of infinite order generates a dense set of rotations

For `J` skew with `J ^ 3 = -J`, the unitaries `R φ = 1 + sin φ J + (1 - cos φ) J ^ 2` form a
one-parameter group. The angles `φ` with `R φ` in a closed subgroup form a closed subgroup of the
real line that contains `2 π`. Such a subgroup is cyclic or everything, and it is not cyclic if it
contains an angle `θ` for which `R θ` has infinite order.

Archimedean step: T3 `mem_tangentSpace_of_rotation`
-/

namespace QOU.InformationTheory

/-- A closed subgroup that contains a rotation of infinite order, with generator `J`, has `J` as a
tangent direction. -/
theorem mem_tangentSpace_of_rotation {𝓡 : Type*} [NormedRing 𝓡] [NormedAlgebra ℝ 𝓡] [StarRing 𝓡]
    [CStarRing 𝓡] [StarModule ℝ 𝓡] [Nontrivial 𝓡] {K : Subgroup (unitary 𝓡)}
    (hK : IsClosed (K : Set (unitary 𝓡))) {J : 𝓡} (hJ : star J = -J) (hJ3 : J * J * J = -J)
    {θ : ℝ} {g : unitary 𝓡} (hg : g ∈ K)
    (hgθ : (g : 𝓡) = 1 + Real.sin θ • J + (1 - Real.cos θ) • (J * J))
    (hinf : ∀ n : ℕ, 0 < n → g ^ n ≠ 1) : J ∈ tangentSpace K := by
  have hJ4 : J * J * (J * J) = -(J * J) := by rw [← mul_assoc, hJ3, neg_mul]
  have hJ3' : J * (J * J) = -J := by rw [← mul_assoc, hJ3]
  let E : ℝ → 𝓡 := fun φ => 1 + Real.sin φ • J + (1 - Real.cos φ) • (J * J)
  have hE : ∀ φ ψ, E (φ + ψ) = E φ * E ψ := by
    intro φ ψ
    simp only [E, Real.sin_add, Real.cos_add, mul_add, add_mul, mul_one, one_mul, smul_mul_smul_comm,
      hJ3, hJ3', hJ4]
    module
  have hE0 : E 0 = 1 := by simp [E]
  have hstar : ∀ φ, star (E φ) = E (-φ) := by
    intro φ
    simp only [E, star_add, star_one, star_smul, star_mul, hJ, star_trivial, Real.sin_neg,
      Real.cos_neg, neg_mul_neg]
    module
  have hun : ∀ φ, E φ ∈ unitary 𝓡 := fun φ => by
    rw [Unitary.mem_iff, hstar, ← hE, ← hE]; simp [hE0]
  let F : ℝ → unitary 𝓡 := fun φ => ⟨E φ, hun φ⟩
  have hF : ∀ φ ψ, F (φ + ψ) = F φ * F ψ := fun φ ψ => Subtype.ext (hE φ ψ)
  have hF0 : F 0 = 1 := Subtype.ext hE0
  have hFc : Continuous F := by
    refine Continuous.subtype_mk ?_ _
    fun_prop
  let S : AddSubgroup ℝ :=
    { carrier := {φ | F φ ∈ K}
      zero_mem' := by change F 0 ∈ K; rw [hF0]; exact K.one_mem
      add_mem' := fun {a b} ha hb => by change F (a + b) ∈ K; rw [hF]; exact K.mul_mem ha hb
      neg_mem' := fun {a} ha => by
        change F (-a) ∈ K
        have : F (-a) = (F a)⁻¹ := eq_inv_of_mul_eq_one_left (by rw [← hF, neg_add_cancel, hF0])
        rw [this]; exact K.inv_mem ha }
  have hSθ : θ ∈ S := by
    change F θ ∈ K
    have : F θ = g := Subtype.ext hgθ.symm
    rw [this]; exact hg
  have hFπ : F (2 * Real.pi) = 1 := Subtype.ext (by simp [F, E])
  have hSπ : 2 * Real.pi ∈ S := by change F _ ∈ K; rw [hFπ]; exact K.one_mem
  have hFn : ∀ (n : ℤ) (φ : ℝ), F (n • φ) = F φ ^ n := by
    intro n φ
    let f : Multiplicative ℝ →* unitary 𝓡 :=
      { toFun := fun φ => F φ.toAdd, map_one' := hF0, map_mul' := fun a b => hF _ _ }
    exact map_zpow f (Multiplicative.ofAdd φ) n
  have hall : ∀ φ, F φ ∈ K := by
    rcases AddSubgroup.dense_or_isCyclic S with hd | hcyc
    · intro φ
      have hcl : IsClosed (S : Set ℝ) := hK.preimage hFc
      have : φ ∈ closure (S : Set ℝ) := hd φ
      rwa [hcl.closure_eq] at this
    · exfalso
      obtain ⟨⟨a, _haS⟩, hga⟩ := hcyc.exists_generator
      obtain ⟨m, hm⟩ := AddSubgroup.mem_zmultiples_iff.1 (hga ⟨_, hSθ⟩)
      obtain ⟨n, hn⟩ := AddSubgroup.mem_zmultiples_iff.1 (hga ⟨_, hSπ⟩)
      replace hm : m • a = θ := by simpa using congrArg Subtype.val hm
      replace hn : n • a = 2 * Real.pi := by simpa using congrArg Subtype.val hn
      have hn0 : n ≠ 0 := by
        rintro rfl
        rw [zero_smul] at hn
        have := Real.pi_pos; linarith
      have h1 : g ^ n = 1 := by
        have h2 : F θ = g := Subtype.ext hgθ.symm
        rw [← h2, ← hFn, ← hm, smul_comm, hn, hFn, hFπ, one_zpow]
      have h3 : g ^ n.natAbs = 1 := by
        rcases Int.natAbs_eq n with h | h
        · rw [h, zpow_natCast] at h1; exact h1
        · rw [h, zpow_neg, zpow_natCast, inv_eq_one] at h1; exact h1
      exact hinf _ (Int.natAbs_pos.2 hn0) h3
  refine ⟨2 * ‖J‖ + ‖J * J‖, by positivity, fun t => ⟨F t, hall t, ?_⟩⟩
  have e : ((F t : unitary 𝓡) : 𝓡) - 1 - t • J = (Real.sin t - t) • J + (1 - Real.cos t) • (J * J) := by
    change E t - 1 - t • J = _
    simp only [E]; module
  have hcos : |1 - Real.cos t| ≤ t ^ 2 := by
    rw [abs_of_nonneg (by linarith [Real.cos_le_one t])]
    nlinarith [Real.one_sub_sq_div_two_le_cos (x := t), sq_nonneg t]
  have hsin' : ∀ y : ℝ, 0 ≤ y → |Real.sin y - y| ≤ 2 * y ^ 2 := by
    intro y hy
    rcases hy.eq_or_lt with rfl | hy
    · simp
    · have h1 := Real.sin_lt hy
      rw [abs_of_nonpos (by linarith)]
      rcases le_or_gt y 1 with h | h
      · have := Real.sin_gt_sub_cube hy
        nlinarith [sq_nonneg y, mul_nonneg (sq_nonneg y) (sub_nonneg.2 h)]
      · nlinarith [Real.neg_one_le_sin y]
  have hsin : |Real.sin t - t| ≤ 2 * t ^ 2 := by
    rcases le_total 0 t with h | h
    · exact hsin' t h
    · have := hsin' (-t) (by linarith)
      rw [Real.sin_neg, neg_sq, ← abs_neg] at this
      convert this using 2; ring
  rw [e]
  calc _ ≤ 2 * t ^ 2 * ‖J‖ + t ^ 2 * ‖J * J‖ := by
        refine (norm_add_le _ _).trans (add_le_add ?_ ?_) <;> rw [norm_smul, Real.norm_eq_abs] <;>
          gcongr
    _ = _ := by ring

end QOU.InformationTheory
