import QOU.Transcendental.HyperbolicVolume.Ideal.IVolSymmetry
import QOU.Transcendental.HyperbolicVolume.Ideal.SumIVolFaces
import MathlibExt.CuspChains.PushHomologous
import Mathlib.Algebra.Group.Action.Sum

/-!
# The volume of a representation

A group `Γ` acts on a set `S` of cusps, `φ γ` is an element of `SL₂(ℂ)` for each `γ`, and `pt` sends each cusp to a
point of the sphere at infinity, such that `pt (γ c) = φ γ · pt c`. Nothing else is assumed: the image of `Γ` need not be
discrete, and `pt` need not be injective. For a cycle `z` modulo `Γ` of tetrahedra with vertices in `S`, the sum of the
signed volumes of the ideal tetrahedra on the points `pt` does not change when `z` is replaced by a homologous cycle, or
`pt` by another equivariant map. It is the volume of the representation on the class of `z`.

For the ideal triangulations of a cusped 3-manifold `M`, `S` is the set of ideal vertices of the universal cover, and
the cycles of all of them are homologous. So each of them computes the volume of the representation.

**Why.** The signed volume is alternating, invariant and a cocycle. For two maps `pt` and `pt'`, join the simplices on
the one to those on the other by a prism.

Archimedean step: T3 sum_iVol_eq_of_homologous
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics MathlibExt.OrbitChains MathlibExt.CuspChains

/-- **The volume of a representation** depends only on the homology class of the cycle, not on the ideal points. -/
theorem sum_iVol_eq_of_homologous {Γ S : Type} [Group Γ] [MulAction Γ S] {φ : Γ → SL2} {pt pt' : S → Option ℂ}
    (h : ∀ γ c, pt (γ • c) = smulB (φ γ) (pt c)) (h' : ∀ γ c, pt' (γ • c) = smulB (φ γ) (pt' c))
    {z z' : C ℝ S 4} (hz : d ℝ S 3 z ∈ rel ℝ Γ S 3) (hzz : z' - z ∈ bd ℝ Γ S 4) :
    (z'.sum fun s a => a * iVol (pt' ∘ s)) = z.sum fun s a => a * iVol (pt ∘ s) := by
  let L : ∀ {X : Type} (_ : X → Option ℂ), C ℝ X 4 →ₗ[ℝ] ℝ := fun p =>
    Finsupp.linearCombination ℝ fun s => iVol (p ∘ s)
  have hL1 : ∀ {X : Type} (p : X → Option ℂ) (s : Fin 4 → X), L p (Finsupp.single s 1) = iVol (p ∘ s) :=
    fun p s => by rw [Finsupp.linearCombination_single, one_smul]
  -- the signed volume vanishes on boundaries
  have key : ∀ {X : Type} [MulAction Γ X] (p : X → Option ℂ), (∀ γ c, p (γ • c) = smulB (φ γ) (p c)) →
      ∀ c ∈ bd ℝ Γ X 4, L p c = 0 := fun {X} _ p hp c hc => by
    refine (Submodule.mem_bot ℝ).1 (bd_le_comap (G := Γ) (L p) ⊥ (fun s hs => ?_) (fun s g => ?_) (fun s π => ?_)
      (fun s => ?_) hc)
    · rw [hL1, Submodule.mem_bot]
      exact (iVol_symmetry _).1 fun hi => hs hi.of_comp
    · have : p ∘ (g • s) = smulB (φ g) ∘ (p ∘ s) := funext fun i => hp g (s i)
      rw [hL1, hL1, this, (iVol_symmetry _).2.1, sub_self]
      exact Submodule.zero_mem _
    · rw [hL1, hL1, smul_eq_mul, Submodule.mem_bot, sub_eq_zero]
      exact (iVol_symmetry (p ∘ s)).2.2.1 π
    · rw [dS, map_sum, Submodule.mem_bot]
      simp only [map_smul, hL1, smul_eq_mul]
      exact sum_iVol_faces (p ∘ s)
  have e1 : L pt' z' = L pt' z := by
    rw [← sub_eq_zero, ← map_sub]; exact key pt' h' _ hzz
  -- both maps on two copies of `S`
  let q : S ⊕ S → Option ℂ := Sum.elim pt pt'
  have hq : ∀ (γ : Γ) c, q (γ • c) = smulB (φ γ) (q c) := by
    rintro γ (c | c)
    · exact h γ c
    · exact h' γ c
  have hp : ∀ f : S → S ⊕ S, L q (push ℝ f 4 z) = L (q ∘ f) z := fun f => by
    refine LinearMap.congr_fun (f := L q ∘ₗ push ℝ f 4) (chain_ext fun s => ?_) z
    rw [LinearMap.comp_apply, push_single, hL1, hL1]; rfl
  have hrel : d ℝ (S ⊕ S) 3 (push ℝ Sum.inl 4 z) ∈ rel ℝ Γ (S ⊕ S) 3 := by
    rw [← push_d]
    have : rel ℝ Γ S 3 ≤ (rel ℝ Γ (S ⊕ S) 3).comap (push ℝ Sum.inl 3) := by
      refine Submodule.span_le.2 ?_
      rintro _ ((⟨s, hs, rfl⟩ | ⟨s, g, rfl⟩) | ⟨s, π, rfl⟩)
      · rw [SetLike.mem_coe, Submodule.mem_comap, push_single]
        exact single_mem_rel fun hi => hs hi.of_comp
      · rw [SetLike.mem_coe, Submodule.mem_comap, map_sub, push_single, push_single]
        exact smul_mem_rel (Sum.inl ∘ s) g
      · rw [SetLike.mem_coe, Submodule.mem_comap, map_sub, map_smul, push_single, push_single]
        exact perm_mem_rel (Sum.inl ∘ s) π
    exact this hz
  have h1 := key q hq _ (push_sub_mem_bd (Γ := Γ) (r := Sum.elim Sum.inr Sum.inr)
    (by rintro g (c | c) <;> rfl) hrel)
  have h2 : push ℝ (Sum.elim Sum.inr Sum.inr : S ⊕ S → S ⊕ S) 4 (push ℝ Sum.inl 4 z) = push ℝ Sum.inr 4 z := by
    rw [push_push]; rfl
  rw [map_nsmul, map_sub, h2, hp, hp] at h1
  have e2 : L pt' z = L pt z := sub_eq_zero.1 ((eq_zero_or_eq_zero_of_smul_eq_zero h1).resolve_left (Nat.factorial_ne_zero _))
  exact e1.trans e2

end QOU.HyperbolicVolume
