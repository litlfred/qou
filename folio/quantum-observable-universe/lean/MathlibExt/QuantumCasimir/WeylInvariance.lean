import MathlibExt.QuantumCasimir.AllTypes

/-!
# Weyl-group invariance of weight multiplicities, and the whole theorem

* `finrank_reflection`: in a finitely generated weight module over a commutative ring in which the quantum integers are units, the weights `μ` and `s_i μ = μ − μ_i α_i` have the same
  multiplicity.
* `finType_G2`: the Cartan matrix of type `G₂` is of finite type.
* `quantum_weight_multiplicities`: classification, complete reducibility, classical weight multiplicities,
  Weyl-group invariance and the tensor product rule, in one statement.

*Proof of the first.* Let `μ_i = k ≥ 0`. `F_i^k` maps the weight space of `μ` to that of `s_i μ`, and is injective by
`sl2_cancel`. For `μ_i = −k` the same holds for `E_i^k`. As `s_i s_i μ = μ`, the two dimensions are equal. ∎

-- Ref: [chari1994guide] Chari–Pressley, "A Guide to Quantum Groups", §10.1
-/

universe u

namespace QuantumWeight

namespace QWt

variable {I : Type} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ}

/-- `s_i μ = μ − μ_i α_i`. -/
def reflect (a : I → I → ℤ) (i : I) (μ : I → ℤ) : I → ℤ := μ - μ i • root a i

omit [DecidableEq I] [Fintype I] in
lemma reflect_reflect (ha : ∀ i, a i i = 2) (i : I) (μ : I → ℤ) :
    reflect a i (reflect a i μ) = μ := by
  funext j
  simp only [reflect, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, root, ha]
  ring

section

variable {R : Type u} [CommRing R] [Nontrivial R] {q : Rˣ} {M : Type*} [AddCommGroup M] [Module R M]
  [Module.Finite R M] (ρ : QWt q a d (Module.End R M)) {ht : (I → ℤ) →+ ℤ}
  (hht : ∀ i, 0 < ht (root a i)) (ha : ∀ i, a i i = 2)
  (hU : ∀ i (m : ℤ), m ≠ 0 → IsUnit (qIntZ (q ^ d i) m : R))
include hht ha hU

lemma finrank_le_reflection (i : I) (μ : I → ℤ) :
    Module.finrank R (LinearMap.range (ρ.P μ))
      ≤ Module.finrank R (LinearMap.range (ρ.P (reflect a i μ))) := by
  obtain ⟨N, hN⟩ := ρ.toPre.exists_bound hht
  have hw : WordForm.wd R (List.replicate N i) ∈ WordForm.Len R I N := by
    simpa using WordForm.wd_len (A := R) (List.replicate N i)
  have hF : ρ.F i ^ N = 0 := by
    have h := (hN N le_rfl _ hw).1
    rwa [QPre.fw_wd, List.map_replicate, List.prod_replicate] at h
  have hE : ρ.E i ^ N = 0 := by
    have h := (hN N le_rfl _ hw).2
    rwa [QPre.ew_wd, List.reverse_replicate, List.map_replicate, List.prod_replicate] at h
  let H : ℤ → M → Prop := fun m z => ∃ ν, ρ.P ν z = z ∧ ν i = m
  have he : ∀ m z, H m z → H (m + 2) (ρ.E i z) := by
    rintro m z ⟨ν, hz, rfl⟩
    refine ⟨ν + root a i, ?_, by simp [root, ha]⟩
    rw [← Module.End.mul_apply, ← ρ.E_P, Module.End.mul_apply, hz]
  have hf : ∀ m z, H m z → H (m - 2) (ρ.F i z) := by
    rintro m z ⟨ν, hz, rfl⟩
    refine ⟨ν - root a i, ?_, by simp [root, ha]⟩
    rw [← Module.End.mul_apply, ← ρ.F_P, Module.End.mul_apply, hz]
  have hef : ∀ m z, H m z → ρ.E i (ρ.F i z) = ρ.F i (ρ.E i z) + qIntZ (q ^ d i) m • z := by
    rintro m z ⟨ν, hz, rfl⟩
    have h1 := LinearMap.congr_fun (ρ.EF i i ν) z
    rw [if_pos rfl, Module.End.mul_apply, LinearMap.smul_apply, hz, LinearMap.sub_apply,
      sub_eq_iff_eq_add, add_comm] at h1
    exact h1
  have hU' : ∀ m : ℤ, m ≠ 0 → IsUnit (qIntZ (q ^ d i) m : R) := hU i
  haveI : Module.Finite R (LinearMap.range (ρ.P (reflect a i μ))) := Module.Finite.range _
  -- a power of `F_i` or `E_i` is injective on the weight space, and changes `μ` to `s_i μ`
  suffices h : ∃ S : Module.End R M, S * ρ.P μ = ρ.P (reflect a i μ) * S ∧
      ∀ z, ρ.P μ z = z → S z = 0 → z = 0 by
    obtain ⟨S, h1, h2⟩ := h
    have h3 : ∀ z ∈ LinearMap.range (ρ.P μ), S z ∈ LinearMap.range (ρ.P (reflect a i μ)) := by
      intro z hz
      rw [mem_range_P] at hz ⊢
      rw [← Module.End.mul_apply, ← h1, Module.End.mul_apply, hz]
    refine LinearMap.finrank_le_finrank_of_injective (f := S.restrict h3) ?_
    rw [injective_iff_map_eq_zero]
    intro z hz
    exact Subtype.ext (h2 z ((mem_range_P ρ).mp z.2) (congrArg Subtype.val hz))
  rcases le_total 0 (μ i) with h0 | h0
  · obtain ⟨k, hk⟩ := Int.eq_ofNat_of_zero_le h0
    refine ⟨ρ.F i ^ k, ?_, fun z hz h1 => ?_⟩
    · rw [reflect, hk, natCast_zsmul]; exact ρ.toPre.pow_F_P i μ k
    · exact sl2_cancel (H := H) hU' he hf hef (j := N) (le_refl (k : ℤ)) ⟨μ, hz, hk⟩ h1 (by rw [hE]; rfl)
  · obtain ⟨k, hk⟩ := Int.eq_ofNat_of_zero_le (neg_nonneg.mpr h0)
    have hk' : μ i = -(k : ℤ) := by rw [← hk, neg_neg]
    refine ⟨ρ.E i ^ k, ?_, fun z hz h1 => ?_⟩
    · rw [reflect, hk', neg_smul, sub_neg_eq_add, natCast_zsmul]; exact ρ.toPre.pow_E_P i μ k
    · exact sl2_cancel' (H := H) hU' he hf hef (j := N) (k := k) (m := -(k : ℤ)) (by rw [neg_neg])
        ⟨μ, hz, hk'⟩ h1 (by rw [hF]; rfl)

/-- **Weyl-group invariance of the weight multiplicities.** -/
theorem finrank_reflection (i : I) (μ : I → ℤ) :
    Module.finrank R (LinearMap.range (ρ.P (reflect a i μ)))
      = Module.finrank R (LinearMap.range (ρ.P μ)) := by
  refine le_antisymm ?_ (finrank_le_reflection ρ hht ha hU i μ)
  have h := finrank_le_reflection ρ hht ha hU i (reflect a i μ)
  rwa [reflect_reflect ha] at h

end

end QWt

/-- Type `G₂`, with `a₁₂ = −1`, `a₂₁ = −3` and `d = (3, 1)`, is of finite type. -/
lemma finType_G2 : FinType (I := Fin 2) (fun i j => if i = j then 2 else if i = 0 then -1 else -3)
    (fun i => if i = 0 then 3 else 1) where
  diag i := by simp
  pos_d i := by fin_cases i <;> simp
  symm i j := by fin_cases i <;> fin_cases j <;> simp
  pos n hn := by
    have h : n 0 ≠ 0 ∨ n 1 ≠ 0 := by
      by_contra hc
      push_neg at hc
      exact hn (funext fun i => by fin_cases i <;> simp [hc.1, hc.2])
    simp only [Fin.sum_univ_two]
    norm_num
    rcases h with h | h
    · nlinarith [sq_nonneg (3 * n 0 - 2 * n 1), sq_nonneg (n 1), mul_self_pos.mpr h]
    · nlinarith [sq_nonneg (2 * n 0 - n 1), sq_nonneg (n 0), mul_self_pos.mpr h]

/-- **Highest-weight modules of `U_q(𝔤)` have the weight multiplicities of `𝔤`.** Let `a` be a Cartan matrix of
finite type with symmetrising integers `d`, `L` and `k` fields of characteristic `0`, and `q ∈ Lˣ` not a root of
unity.
1. For every dominant `λ` there is a finite-dimensional simple module of highest weight `λ`.
2. Two highest-weight modules with the same highest weight are isomorphic.
3. Every nonzero simple module is a highest-weight module for exactly one dominant `λ`.
4. Every finite-dimensional module is completely reducible.
5. A highest-weight module over `L` has the weight multiplicities of the `𝔤`-module over `k` with the same highest
   weight.
6. They are invariant under the simple reflections.
7. In `V₁ ⊗ V₂` the simple modules have the same multiplicities as for `𝔤`. -/
theorem quantum_weight_multiplicities {I : Type} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ}
    (h : FinType a d) (hoff : ∀ i j, i ≠ j → a i j ≤ 0) {L k : Type u} [Field L] [CharZero L] [Field k]
    [CharZero k] {q : Lˣ} (hq : ∀ n : ℕ, 0 < n → (q : L) ^ n ≠ 1) :
    (∀ lam : I → ℕ, ∃ (V : Type u) (_ : AddCommGroup V) (_ : Module L V) (_ : FiniteDimensional L V)
      (ρ : QWt q a d (Module.End L V)) (v : V),
      v ≠ 0 ∧ ρ.IsHighest (fun i => (lam i : ℤ)) v ∧ ρ.IsSimple) ∧
    (∀ (V W : Type u) [AddCommGroup V] [Module L V] [AddCommGroup W] [Module L W] (lam : I → ℤ)
      (ρ : QWt q a d (Module.End L V)) (σ : QWt q a d (Module.End L W)) (v : V) (w : W),
      ρ.IsHighest lam v → σ.IsHighest lam w → v ≠ 0 → w ≠ 0 → ∃ e : ρ.Iso σ, e.toEquiv v = w) ∧
    (∀ (V : Type u) [AddCommGroup V] [Module L V] [Nontrivial V] (ρ : QWt q a d (Module.End L V)),
      ρ.IsSimple → ∃! lam : I → ℕ, ∃ v, v ≠ 0 ∧ ρ.IsHighest (fun i => (lam i : ℤ)) v) ∧
    (∀ (V : Type u) [AddCommGroup V] [Module L V] [FiniteDimensional L V]
      (ρ : QWt q a d (Module.End L V)), ρ.Reducible) ∧
    (∀ (V N : Type u) [AddCommGroup V] [Module L V] [AddCommGroup N] [Module k N] (lam : I → ℤ)
      (ρ : QWt q a d (Module.End L V)) (σ : QWt (1 : kˣ) a d (Module.End k N)) (v : V) (w : N),
      ρ.IsHighest lam v → v ≠ 0 → σ.IsHighest lam w → w ≠ 0 → ∀ μ,
      Module.finrank L (LinearMap.range (ρ.P μ)) = Module.finrank k (LinearMap.range (σ.P μ))) ∧
    (∀ (V : Type u) [AddCommGroup V] [Module L V] [FiniteDimensional L V]
      (ρ : QWt q a d (Module.End L V)) (i : I) (μ : I → ℤ),
      Module.finrank L (LinearMap.range (ρ.P (QWt.reflect a i μ)))
        = Module.finrank L (LinearMap.range (ρ.P μ))) ∧
    (∀ (V₁ V₂ N₁ N₂ : Type u) [AddCommGroup V₁] [Module L V₁] [AddCommGroup V₂] [Module L V₂]
      [AddCommGroup N₁] [Module k N₁] [AddCommGroup N₂] [Module k N₂] (lam₁ lam₂ : I → ℤ)
      (ρ₁ : QWt q a d (Module.End L V₁)) (ρ₂ : QWt q a d (Module.End L V₂))
      (σ₁ : QWt (1 : kˣ) a d (Module.End k N₁)) (σ₂ : QWt (1 : kˣ) a d (Module.End k N₂))
      (v₁ : V₁) (v₂ : V₂) (w₁ : N₁) (w₂ : N₂), ρ₁.IsHighest lam₁ v₁ → ρ₂.IsHighest lam₂ v₂ →
      σ₁.IsHighest lam₁ w₁ → σ₂.IsHighest lam₂ w₂ → v₁ ≠ 0 → v₂ ≠ 0 → w₁ ≠ 0 → w₂ ≠ 0 → ∀ ν,
      Module.finrank L ((ρ₁.tensorOf ρ₂ h.symm (QWt.tensorSerre_all h hoff (Or.inr hq) ρ₁ ρ₂)).prim ν)
        = Module.finrank k ((σ₁.tensorOf σ₂ h.symm (QWt.tensorSerre_one σ₁ σ₂)).prim ν)) := by
  have hr : QWt.Regular q := Or.inr hq
  obtain ⟨ht, hht⟩ := h.exists_ht
  refine ⟨(QWt.classification_all h hoff hr).1, ?_, fun V _ _ _ => (QWt.classification_all h hoff hr).2 V, ?_,
    ?_, ?_, ?_⟩
  · intro V W _ _ _ _ lam ρ σ v w hv hw hv0 hw0
    exact QWt.iso_all h hr hv hw hv0 hw0
  · intro V _ _ _ ρ
    exact QWt.reducible_all h hr ρ
  · intro V N _ _ _ _ lam ρ σ v w hv hv0 hw hw0 μ
    exact QWt.finrank_all h hoff hr hv hv0 hw hw0 μ
  · intro V _ _ _ ρ i μ
    exact QWt.finrank_reflection ρ hht h.diag (fun i _ hm => (QWt.qIntZ_ne_zero_all h hr i hm).isUnit) i μ
  · intro V₁ V₂ N₁ N₂ _ _ _ _ _ _ _ _ lam₁ lam₂ ρ₁ ρ₂ σ₁ σ₂ v₁ v₂ w₁ w₂ hv₁ hv₂ hw₁ hw₂ h1 h2 h3 h4 ν
    exact QWt.tensor_rule_all h hoff hr hv₁ hv₂ hw₁ hw₂ h1 h2 h3 h4 ν

end QuantumWeight
