import BraidKnotOctonion.MixedTensor.Surjective

/-!
# The modules of highest-weight vectors are simple and pairwise not isomorphic

`K` is a field and `q ≠ 0` is not a root of unity. For a staircase `γ ∈ stairs d m n` let `M_γ` be the space of highest-weight
vectors of weight `γ` in the mixed tensor space, a module over the two-sided Hecke algebra (`TwoHecke.onHw`).

* `TwoHecke.onHw_joint_surjective`: every family of endomorphisms of the spaces `M_γ` is given by one element of the algebra.
* `TwoHecke.hw_ne_bot`: `M_γ ≠ 0`.
* `TwoHecke.onHw_simple`: `M_γ` is simple.
* `TwoHecke.onHw_disjoint`: a homomorphism `M_γ → M_γ'` is `0` for `γ ≠ γ'`.

So the characters `χ_γ` of `Frobenius` are the characters of pairwise not isomorphic absolutely simple modules, for every `r ≥ 1`.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MixedTensor

open Finset QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.QuantumGL GenericParameter

namespace TwoHecke

variable {K : Type*} [Field K] {d m n : ℕ} (q : Kˣ)

variable (m n) in
/-- The action on the highest-weight vectors of weight `γ`. -/
noncomputable def onHw (γ : Fin d → ℤ) :
    TwoHecke (q ^ 2) d m n →ₐ[K] Module.End K (hw (mixed (d := d) (q : K) ((q⁻¹ : Kˣ) : K) m n) (wtOf n γ)) :=
  (hwEnd _ _).comp (act d q m n)

theorem chi_eq (γ : Fin d → ℤ) (a : TwoHecke (q ^ 2) d m n) : chi q m n γ a = LinearMap.trace K _ (onHw m n q γ a) := rfl

variable [NeZero d] (hgen : NotRootOfUnity (q : K))

include hgen

/-- **Joint density.** -/
theorem onHw_joint_surjective (F : ∀ γ : Fin d → ℤ, Module.End K (hw (mixed (d := d) (q : K) ((q⁻¹ : Kˣ) : K) m n) (wtOf n γ))) :
    ∃ a : TwoHecke (q ^ 2) d m n, ∀ γ ∈ stairs d m n, onHw m n q γ a = F γ := by
  obtain ⟨q, hq, rfl⟩ : ∃ q₀, ∃ h : q₀ ≠ 0, q = Units.mk0 q₀ h := ⟨q, q.ne_zero, (Units.mk0_val _ _).symm⟩
  have e := mixedSummand (d := d) (mul_inv_cancel₀ hq) (qfac_inv hq hgen) m n
  have hg : ∀ μ : Fin d → ℕ, wtOf n (fun x => (μ x : ℤ) - n) = μ := fun μ => funext fun x => by simp only [wtOf]; omega
  obtain ⟨T, hT⟩ := exists_hwEnd_eq hq hgen e fun μ => (hg μ) ▸ F (fun x => (μ x : ℤ) - n)
  obtain ⟨a, rfl⟩ := act_surjective (d := d) (Units.mk0 q hq) hgen m n T
  refine ⟨a, fun γ hγ => ?_⟩
  refine (hT (wtOf n γ)).trans ?_
  have h1 : (fun x => (wtOf n γ x : ℤ) - n) = γ := funext fun x => by
    have := neg_le_of_mem_stairs hγ x
    simp only [wtOf]; omega
  have h2 : ∀ (γ' : Fin d → ℤ) (h : γ' = γ) (h' : wtOf n γ' = wtOf n γ), h' ▸ F γ' = F γ := fun γ' h h' => by subst h; rfl
  exact h2 _ h1 _

/-- **The module `M_γ` is not `0`.** -/
theorem hw_ne_bot {γ : Fin d → ℤ} (hγ : γ ∈ stairs d m n) :
    hw (mixed (d := d) (q : K) ((q⁻¹ : Kˣ) : K) m n) (wtOf n γ) ≠ ⊥ := by
  obtain ⟨q, hq, rfl⟩ : ∃ q₀, ∃ h : q₀ ≠ 0, q = Units.mk0 q₀ h := ⟨q, q.ne_zero, (Units.mk0_val _ _).symm⟩
  obtain ⟨h1, h2, h3⟩ := mem_stairs.1 hγ
  have h4 : ((∑ x, (γ x).toNat : ℕ) : ℤ) = ∑ x, max (γ x) 0 := by
    rw [Nat.cast_sum]; exact sum_congr rfl fun x _ => Int.toNat_eq_max _
  have h5 : ((∑ x, (γ x).toNat : ℕ) : ℤ) - ((∑ x, (-γ x).toNat : ℕ) : ℤ) = ∑ x, γ x := by
    rw [Nat.cast_sum, Nat.cast_sum, ← sum_sub_distrib]; exact sum_congr rfl fun x _ => by omega
  obtain ⟨s, hs⟩ : ∃ s, m = ∑ x, (γ x).toNat + s := ⟨m - ∑ x, (γ x).toNat, by omega⟩
  have hs' : n = ∑ x, (-γ x).toNat + s := by omega
  subst hs hs'
  obtain ⟨v, hv, hv0⟩ := hw_mixed_ne_bot (mul_inv_cancel₀ hq) (notRootOfUnity_iff_genericUnits.1 hgen)
    (α := fun x => (γ x).toNat) (β := fun x => (-γ x).toNat)
    (fun i j hij => Int.toNat_le_toNat (h1 (Fin.le_def.2 (by omega)))) (fun i j hij => Int.toNat_le_toNat
      (neg_le_neg (h1 (Fin.le_def.2 (by omega))))) rfl rfl s
  have h6 : (fun x => (γ x).toNat + (∑ x, (-γ x).toNat - (-γ x).toNat) + s) = wtOf (∑ x, (-γ x).toNat + s) γ := funext fun x => by
    have h7 : (-γ x).toNat ≤ ∑ x, (-γ x).toNat := single_le_sum (f := fun x => (-γ x).toNat) (fun _ _ => Nat.zero_le _) (mem_univ x)
    simp only [wtOf]; omega
  rw [h6] at hv
  exact fun h => hv0 ((Submodule.mem_bot K).1 (h.le hv))

/-- **The module `M_γ` is simple.** -/
theorem onHw_simple {γ : Fin d → ℤ} (hγ : γ ∈ stairs d m n)
    (P : Submodule K (hw (mixed (d := d) (q : K) ((q⁻¹ : Kˣ) : K) m n) (wtOf n γ)))
    (hP : ∀ a, ∀ v ∈ P, onHw m n q γ a v ∈ P) : P = ⊥ ∨ P = ⊤ := by
  refine or_iff_not_imp_left.2 fun h => eq_top_iff.2 fun w _ => ?_
  obtain ⟨v, hv, hv0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot h
  obtain ⟨p, hp⟩ := Function.ne_iff.1 (fun h => hv0 (Subtype.ext h) : (v : (Fin m → Fin d) × (Fin n → Fin d) → K) ≠ 0)
  obtain ⟨a, ha⟩ := onHw_joint_surjective (m := m) (n := n) q hgen
    (Pi.single γ (((v : (Fin m → Fin d) × (Fin n → Fin d) → K) p)⁻¹ • (LinearMap.proj p ∘ₗ Submodule.subtype _).smulRight w))
  have h1 := hP a v hv
  rw [ha γ hγ, Pi.single_eq_same] at h1
  change ((v : (Fin m → Fin d) × (Fin n → Fin d) → K) p)⁻¹ • (v : (Fin m → Fin d) × (Fin n → Fin d) → K) p • w ∈ P at h1
  rwa [smul_smul, inv_mul_cancel₀ hp, one_smul] at h1

/-- **Homomorphisms between the modules of different staircases are `0`.** -/
theorem onHw_disjoint {γ γ' : Fin d → ℤ} (hγ : γ ∈ stairs d m n) (hγ' : γ' ∈ stairs d m n) (hne : γ ≠ γ')
    (f : hw (mixed (d := d) (q : K) ((q⁻¹ : Kˣ) : K) m n) (wtOf n γ) →ₗ[K]
      hw (mixed (d := d) (q : K) ((q⁻¹ : Kˣ) : K) m n) (wtOf n γ'))
    (hf : ∀ a v, f (onHw m n q γ a v) = onHw m n q γ' a (f v)) : f = 0 := by
  obtain ⟨a, ha⟩ := onHw_joint_surjective (m := m) (n := n) q hgen (Pi.single γ 1)
  refine LinearMap.ext fun v => ?_
  have h1 := hf a v
  rwa [ha γ hγ, ha γ' hγ', Pi.single_eq_same, Pi.single_eq_of_ne hne.symm] at h1

end TwoHecke

end QOU.SchurWeyl.MixedTensor
