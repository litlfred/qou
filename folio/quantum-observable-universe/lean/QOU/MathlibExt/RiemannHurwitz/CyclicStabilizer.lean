import QOU.MathlibExt.RiemannHurwitz.DoubleCover

/-!
# Stabilisers of points are cyclic

Let `k` be algebraically closed of characteristic zero and `ν` a point of the curve with function
field `E`. A finite group of automorphisms that fix `ν` is cyclic (`isCyclic_of_fixes`).

Proof. Let `π` have order 1 at `ν`. The value `χ(σ)` of `σ π / π` at `ν` defines a homomorphism to
`k`. If `χ(σ) = 1` and `σ` has order `n`, then `t = Σ_{i < n} σⁱ π` has order 1, because
`t / π` has the value `n`, and `σ t = t`. Then every `f` without a pole at `ν` is
`c₀ + c₁ t + ⋯ + c_{N-1} t^{N-1} + t^N f_N`, so `σ f - f` vanishes to every order `N`, and `σ = 1`.
So `χ` is injective, and a finite group with an injective homomorphism to a field is cyclic.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain MulAction

namespace RiemannRoch

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E] {ν : E → ℤ}

/-- The values of functions at a point. -/
def HasValues (k : Type*) {E : Type*} [CommRing k] [IsDomain k] [Field E] [Algebra k E]
    (ν : E → ℤ) : Prop :=
  ∀ f : E, Near ν 0 f → ∃ c : k, Near ν 1 (f - algebraMap k E c)

section fix

variable (h : IsNormVal ν) (hk : ∀ c : k, c ≠ 0 → ν (algebraMap k E c) = 0) (hv : HasValues k ν)
include h hk hv

theorem near_comp {σ : E ≃ₐ[k] E} (hσ : ∀ x, ν (σ x) = ν x) {n : ℤ} {f : E} (hf : Near ν n f) :
    Near ν n (σ f) :=
  hf.imp (fun e => by rw [e, map_zero]) fun e => by rwa [hσ]

/-- An automorphism that fixes a point and a function of order 1 there is the identity. -/
theorem eq_one_of_fixes_uniformizer {σ : E ≃ₐ[k] E} (hσ : ∀ x, ν (σ x) = ν x) {t : E}
    (ht0 : t ≠ 0) (ht : ν t = 1) (hσt : σ t = t) : σ = 1 := by
  have hinv : ν t⁻¹ = -1 := by rw [h.inv ht0, ht]
  have key : ∀ N : ℕ, ∀ f, Near ν 0 f → Near ν N (σ f - f) := by
    intro N
    induction N with
    | zero => exact fun f hf => Near.sub h (near_comp h hk hv hσ hf) hf
    | succ N ih =>
      intro f hf
      obtain ⟨c, hc⟩ := hv f hf
      have h1 : Near ν 0 (t⁻¹ * (f - algebraMap k E c)) := by
        have := Near.mul h (.inr hinv.ge : Near ν (-1) t⁻¹) hc
        simpa using this
      have h2 := Near.mul h (.inr ht.ge : Near ν 1 t) (ih _ h1)
      have e : t * (σ (t⁻¹ * (f - algebraMap k E c)) - t⁻¹ * (f - algebraMap k E c)) =
          σ f - f := by
        rw [map_mul, map_inv₀, hσt, map_sub, σ.commutes]
        linear_combination (σ f - f) * mul_inv_cancel₀ ht0
      rw [e] at h2
      rw [Nat.cast_succ, add_comm]
      exact h2
  have h0 : ∀ f, Near ν 0 f → σ f = f := fun f hf => by
    by_contra hne
    have := (key (ν (σ f - f) + 1).toNat f hf).resolve_left (sub_ne_zero.2 hne)
    omega
  ext f
  by_cases hf : f = 0
  · rw [hf, map_zero, map_zero]
  rcases le_total 0 (ν f) with h1 | h1
  · exact h0 f (.inr h1)
  · have h2 := h0 f⁻¹ (.inr (by rw [h.inv hf]; omega))
    rw [map_inv₀, inv_inj] at h2
    exact h2

variable [CharZero k] (H : Subgroup (E ≃ₐ[k] E)) [Finite H] (hH : ∀ σ ∈ H, ∀ x, ν (σ x) = ν x)
include hH

/-- **A finite group of automorphisms that fix a point is cyclic.** -/
theorem isCyclic_of_fixes : IsCyclic H := by
  obtain ⟨π, hπ, hπ1⟩ := h.surj
  have hinv : ν π⁻¹ = -1 := by rw [h.inv hπ, hπ1]
  have hex : ∀ σ : H, ∃ c : k, Near ν 1 (σ.1 π * π⁻¹ - algebraMap k E c) := fun σ => by
    refine hv _ ?_
    have := Near.mul h (.inr (by rw [hH σ.1 σ.2, hπ1]) : Near ν 1 (σ.1 π))
      (.inr hinv.ge : Near ν (-1) π⁻¹)
    simpa using this
  choose χ hχ using hex
  have hχ0 : ∀ σ : H, Near ν 0 (σ.1 π * π⁻¹) := fun σ => by
    have := Near.add h ((hχ σ).mono (by norm_num)) (Near.const h hk (χ σ))
    rwa [sub_add_cancel] at this
  have h1 : χ 1 = 1 := by
    refine Near.value_unique h hk (hχ 1) (.inl ?_)
    change π * π⁻¹ - _ = 0
    rw [mul_inv_cancel₀ hπ, map_one, sub_self]
  have hmul : ∀ σ τ : H, χ (σ * τ) = χ σ * χ τ := fun σ τ => by
    refine Near.value_unique h hk (hχ (σ * τ)) ?_
    have e : (σ * τ).1 π * π⁻¹ - algebraMap k E (χ σ * χ τ) =
        σ.1 (τ.1 π * π⁻¹ - algebraMap k E (χ τ)) * (σ.1 π * π⁻¹) +
          algebraMap k E (χ τ) * (σ.1 π * π⁻¹ - algebraMap k E (χ σ)) := by
      have : σ.1 π ≠ 0 := (_root_.map_ne_zero _).2 hπ
      rw [map_sub, map_mul σ.1, map_inv₀, σ.1.commutes, map_mul]
      change σ.1 (τ.1 π) * π⁻¹ - _ = _
      linear_combination (-(σ.1 (τ.1 π) * π⁻¹)) * mul_inv_cancel₀ this
    rw [e]
    refine Near.add h ?_ (Near.mul_left h (Near.const h hk _) (hχ σ))
    rw [mul_comm]
    exact Near.mul_left h (hχ0 σ) (near_comp h hk hv (hH σ.1 σ.2) (hχ τ))
  let f : H →* k := { toFun := χ, map_one' := h1, map_mul' := hmul }
  refine isCyclic_of_subgroup_isDomain f ((injective_iff_map_eq_one f).2 fun σ hσ => ?_)
  have hσ' : ∀ i : ℕ, χ (σ ^ i) = 1 := fun i => by
    have := map_pow f σ i
    rw [hσ, one_pow] at this
    exact this
  set n := orderOf σ with hn
  have hn0 : 0 < n := orderOf_pos σ
  set t := ∑ i ∈ Finset.range n, (σ ^ i).1 π with ht
  have htval : Near ν 1 (t * π⁻¹ - algebraMap k E (n : k)) := by
    have := Near.sum h (Finset.range n) _ fun i _ => hχ (σ ^ i)
    simp only [hσ', map_one, Finset.sum_sub_distrib, ← Finset.sum_mul, Finset.sum_const,
      Finset.card_range, nsmul_eq_mul, mul_one] at this
    rwa [map_natCast]
  obtain ⟨h2, h3⟩ := Near.ord_eq_zero h hk (Nat.cast_ne_zero.2 hn0.ne') htval
  have ht0 : t ≠ 0 := left_ne_zero_of_mul h2
  rw [h.mul _ _ ht0 (inv_ne_zero hπ), hinv] at h3
  refine Subtype.ext (eq_one_of_fixes_uniformizer h hk hv (hH σ.1 σ.2) ht0 (by omega) ?_)
  have e : ∀ i : ℕ, σ.1 ((σ ^ i).1 π) = (σ ^ (i + 1)).1 π := fun i => by
    rw [pow_succ']; rfl
  rw [ht, map_sum]
  simp only [e]
  have h4 := (Finset.sum_range_succ' (fun i => (σ ^ i).1 π) n).symm.trans
    (Finset.sum_range_succ (fun i => (σ ^ i).1 π) n)
  rw [hn, pow_orderOf_eq_one, pow_zero, ← hn] at h4
  exact add_right_cancel h4

end fix

/-- **Stabilisers are cyclic.** -/
theorem isCyclic_stabilizer [IsAlgClosed k] [CharZero k] [Algebra k[X] E]
    [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
    [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
    [Algebra.IsSeparable (RatFunc k) E] (H : Subgroup (E ≃ₐ[k] E)) [Finite H]
    (ν : curvePoints k E) : IsCyclic (stabilizer H ν) := by
  obtain ⟨P, hP⟩ := mem_curvePoints_iff.1 ν.2
  have hv : HasValues k ν.1 := fun f hf => by
    rw [hP] at hf ⊢
    exact exists_value P (placeDeg_eq_one (k := k) P) hf
  let S : Subgroup (E ≃ₐ[k] E) := (stabilizer H ν).map H.subtype
  haveI : Finite S := Finite.of_surjective _ ((H.subtype).subgroupMap_surjective (stabilizer H ν))
  haveI : IsCyclic S := isCyclic_of_fixes ν.2.1 ν.2.2.2 hv S fun σ hσ x => by
    obtain ⟨τ, hτ, rfl⟩ := hσ
    have := congrFun (congrArg Subtype.val (mem_stabilizer_iff.1 hτ)) (τ.1 x)
    change ν.1 (τ.1.symm (τ.1 x)) = _ at this
    rw [τ.1.symm_apply_apply] at this
    exact this.symm
  exact isCyclic_of_injective ((H.subtype).subgroupMap (stabilizer H ν))
    fun a b h => Subtype.ext (Subtype.ext (congrArg (fun σ : S => σ.1) h))

end RiemannRoch
