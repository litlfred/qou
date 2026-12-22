import BraidKnotOctonion.QuantumGLNotRootOfUnity
import BraidKnotOctonion.QuantumSl2SchurWeyl

/-!
# Quantum Schur–Weyl duality for `U_q(sl₂)`, for every `q` that is not a root of unity

`V = K²` over any field `K`, `q ≠ 0` not a root of unity, `n = m + 1` tensor factors.

* `adjoin_sl2GensEnd_eq_uqImage`: `E, F, K, K⁻¹` and `E, F` with all the Cartan elements
  generate the same algebra of operators on `V^{⊗n}`: the images of `U_q(sl₂)` and `U_q(gl₂)`
  coincide. The reason is that `K` separates the weights: on `V^{⊗n}` its eigenvalues
  `q^{2a−n}`, `0 ≤ a ≤ n`, are distinct, so every weight projector is a polynomial in `K`
  (`smul_weightEnd_mem_adjoin_kSl2`), and a Cartan element is a combination of those.
* `quantum_schur_weyl_duality_sl2`: the images of `U_q(sl₂)` and of `H_n(q)` are each other's
  commutants; the nonzero `M_λ` are simple `U_q(sl₂)`-modules, pairwise non-isomorphic; and
  `M_λ = 0` exactly when `λ` has more than two rows.

That `M_λ` has highest weight `λ₁ − λ₂` is `mult_spin` in `QuantumGLHighestWeight`.

## Base ring (§7c)

A field, inherited from `QuantumGLNotRootOfUnity`. The interpolation step is over a domain.

-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252.

LaTeX label: `lem:feynman-eigenbasis-decomposition`
-/

namespace QOU.SchurWeyl.QuantumGL

open QOU.SchurWeyl.JimboGL QOU.Mathlib
open QOU.SchurWeyl.QuantumGLRing (weightEnd cartanEnd sl2GensEnd uqGensCartan kSl2)

variable {K : Type*} [Field K] (q : K) (hq : q ≠ 0)
  (hq2 : GenericParameter.NotRootOfUnity q) (m : ℕ)

include hq hq2 in
/-- Every weight projector is a polynomial in `K`. -/
theorem weightEnd_mem_adjoin_kSl2 {n : ℕ} (μ : Fin 2 → ℕ) :
    (weightEnd μ : Module.End K (QuantumGLRing.Tensor K 2 n))
      ∈ Algebra.adjoin K {(cartanEnd (kSl2 q q⁻¹) : Module.End K (QuantumGLRing.Tensor K 2 n))} := by
  by_cases hμ : μ 0 + μ 1 = n
  · have hD := QuantumGLRing.lagrangeDen_ne_zero
      (GenericParameter.pow_left_injective hq hq2) n (μ 0)
    have h := Subalgebra.smul_mem _
      (QuantumGLRing.smul_weightEnd_mem_adjoin_kSl2 (mul_inv_cancel₀ hq) μ hμ)
      (QuantumGLRing.lagrangeDen q n (μ 0))⁻¹
    rwa [inv_smul_smul₀ hD] at h
  · have h0 : (weightEnd μ : Module.End K (QuantumGLRing.Tensor K 2 n)) = 0 := by
      refine LinearMap.ext fun v => funext fun a => ?_
      rw [QuantumGLRing.weightEnd_apply, if_neg fun h => hμ (by
        rw [← congrFun h 0, ← congrFun h 1]
        exact QuantumGLRing.content_zero_add_content_one a)]
      rfl
    rw [h0]; exact zero_mem _

include hq hq2 in
/-- **The images of `U_q(sl₂)` and `U_q(gl₂)` on `V^{⊗(m+1)}` coincide.** -/
theorem adjoin_sl2GensEnd_eq_uqImage :
    Algebra.adjoin K (sl2GensEnd q q⁻¹ m) = uqImage 2 q m := by
  have h01 : ((1 : Fin 2) : ℕ) = (0 : Fin 2) + 1 := rfl
  apply le_antisymm
  · refine Algebra.adjoin_mono ?_
    rintro X (rfl | rfl | rfl | rfl)
    · exact Or.inl ⟨0, 1, h01, Or.inl rfl⟩
    · exact Or.inl ⟨0, 1, h01, Or.inr rfl⟩
    · exact Or.inr ⟨_, rfl⟩
    · exact Or.inr ⟨_, rfl⟩
  · refine Algebra.adjoin_le ?_
    rintro X (⟨i, j, hij, h⟩ | ⟨c, rfl⟩)
    · obtain rfl : i = 0 := Fin.ext (by omega)
      obtain rfl : j = 1 := Fin.ext (by omega)
      rcases h with rfl | rfl
      · exact Algebra.subset_adjoin (Or.inl rfl)
      · exact Algebra.subset_adjoin (Or.inr (Or.inl rfl))
    · have hK : Algebra.adjoin K {(cartanEnd (kSl2 q q⁻¹) :
          Module.End K (QuantumGLRing.Tensor K 2 (m + 1)))}
          ≤ Algebra.adjoin K (sl2GensEnd q q⁻¹ m) :=
        Algebra.adjoin_mono (by rintro _ rfl; exact Or.inr (Or.inr (Or.inl rfl)))
      have hc := Finset.mul_sum (QuantumGLRing.weights 2 (m + 1))
        (fun μ => (weightEnd μ : Module.End K (QuantumGLRing.Tensor K 2 (m + 1)))) (cartanEnd c)
      rw [QuantumGLRing.sum_weightEnd_eq_one, mul_one] at hc
      rw [SetLike.mem_coe, hc]
      refine Subalgebra.sum_mem _ fun μ _ => ?_
      rw [QuantumGLRing.cartanEnd_mul_weightEnd]
      exact Subalgebra.smul_mem _ (hK (weightEnd_mem_adjoin_kSl2 q hq hq2 μ)) _

/-- **Quantum Schur–Weyl duality for `U_q(sl₂)`** on `V^{⊗(m+1)}`, `V = K²`, over any field, at
every `q ≠ 0` that is not a root of unity. With `isotypicDecomp` and `rho_isotypicDecomp`, the
first two clauses give `V^{⊗(m+1)} ≅ ⊕_λ M_λ ⊗ S_λ` over partitions with at most two rows. -/
-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252
theorem quantum_schur_weyl_duality_sl2 :
    (Algebra.adjoin K (sl2GensEnd q q⁻¹ m)
        = Subalgebra.centralizer K (Set.range (rho 2 q hq m)) ∧
      (rho 2 q hq m).range = Subalgebra.centralizer K
        (Algebra.adjoin K (sl2GensEnd q q⁻¹ m) : Set (Module.End K (TensorSpace K 2 m)))) ∧
    (∀ lam, mult 2 q hq hq2 m lam = ⊥ ↔ 2 < (partitionShape lam).colLen 0) ∧
    ∀ lam (x y : mult 2 q hq hq2 m lam), x ≠ 0 →
      ∃ u ∈ Algebra.adjoin K (sl2GensEnd q q⁻¹ m), u x = y ∧
        ∀ mu, mu ≠ lam → ∀ z ∈ mult 2 q hq hq2 m mu, u z = 0 := by
  rw [adjoin_sl2GensEnd_eq_uqImage q hq hq2 m]
  obtain ⟨h1, -, h3, h4, -⟩ := quantum_schur_weyl_duality (d := 2) q hq hq2 m
  exact ⟨h1, h3, h4⟩

end QOU.SchurWeyl.QuantumGL
