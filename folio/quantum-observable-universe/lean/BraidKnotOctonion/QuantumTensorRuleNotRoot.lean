import BraidKnotOctonion.QuantumWeightNotRootOfUnity
import MathlibExt.QuantumWeightQuotient

/-!
# The tensor product rule of `U_q(𝔰𝔩_{r+1})` for every `q` that is not a root of unity

Let `L` be a field of characteristic `0` and `q ∈ Lˣ` not a root of unity; `q` may be algebraic.
Let `V₁, V₂` be simple modules of highest weights `λ₁, λ₂`.

* `tensor_reducible_notRoot`: submodules of `V₁ ⊗ V₂` have complements, so `V₁ ⊗ V₂` is a direct sum
  of simple modules.
* `tensor_rule_notRoot`: the simple module `L_q(ν)` has the same multiplicity in `V₁ ⊗ V₂` as the
  simple `𝔰𝔩_{r+1}`-module of highest weight `ν` in the tensor product of the simple
  `𝔰𝔩_{r+1}`-modules of highest weights `λ₁, λ₂`.

*Proof.* `V₁` and `V₂` are submodules of tensor powers of the vector module (`exists_embedding`), and
the tensor product of the powers `a` and `b` is the power `a + b`, by coassociativity
(`exists_append`). So `V₁ ⊗ V₂` embeds in a tensor power, which is semisimple (`tens_reducible`). Its
weight multiplicities are the classical ones (`finrank_notRoot`), and in a semisimple module they
determine the multiplicities of the simple modules (`prim_eq_of_reducible`). ∎

`MathlibExt/QuantumTensorRule.lean` has this for a transcendental `q`.

-- Ref: [chari1994guide] Chari–Pressley, "A Guide to Quantum Groups", §10.1
-/

open TensorProduct

namespace QuantumWeight

namespace QWt

open QOU.SchurWeyl QOU.SchurWeyl.QuantumGL QOU.SchurWeyl.QuantumGLRing

section Append

variable {K : Type*} [Field K] {r : ℕ} (q : Kˣ)

lemma snoc_intertwines (n : ℕ) :
    Intertwines ((tens r q n).tensor (vec r q) cartanA_symm cartanA_diag cartanA_off)
      (tens r q (n + 1)) (snocEquiv K (r + 1) n).toLinearMap :=
  ⟨fun i x => (transport_E _ _ i x).symm, fun i x => (transport_F _ _ i x).symm,
    fun μ x => (transport_P _ _ μ x).symm⟩

lemma tens_zero_Kz (i : Fin r) (z : ℤ) (y : Tensor K (r + 1) 0) : (tens r q 0).Kz i z y = y := by
  funext a
  rw [tens_Kz, show content a = 0 from funext fun x => by simp [content], slWt_zero]
  simp

/-- The tensor product of the powers `a` and `b` embeds in the power `a + b`. -/
theorem exists_append (a b : ℕ) :
    ∃ f : Tensor K (r + 1) a ⊗[K] Tensor K (r + 1) b →ₗ[K] Tensor K (r + 1) (a + b),
      Intertwines ((tens r q a).tensor (tens r q b) cartanA_symm cartanA_diag cartanA_off)
        (tens r q (a + b)) f ∧ Function.Injective f := by
  induction b with
  | zero =>
    change ∃ f : Tensor K (r + 1) a ⊗[K] Tensor K (r + 1) 0 →ₗ[K] Tensor K (r + 1) a,
      Intertwines ((tens r q a).tensor (tens r q 0) cartanA_symm cartanA_diag cartanA_off)
        (tens r q a) f ∧ Function.Injective f
    let e : Tensor K (r + 1) a ⊗[K] Tensor K (r + 1) 0 ≃ₗ[K] Tensor K (r + 1) a :=
      (TensorProduct.congr (LinearEquiv.refl K _)
        (LinearEquiv.funUnique (Fin 0 → Fin (r + 1)) K K)).trans (TensorProduct.rid K _)
    have he : ∀ x y, e (x ⊗ₜ y) = y default • x := fun x y => by
      rw [LinearEquiv.trans_apply, TensorProduct.congr_tmul, TensorProduct.rid_tmul,
        LinearEquiv.funUnique_apply, LinearEquiv.refl_apply]
      exact congrArg (· • x) (congrArg y (Subsingleton.elim _ _))
    refine ⟨e.toLinearMap, intertwines_of_tmul _ _ _ (fun i x y => ?_) (fun i x y => ?_)
      fun ν κ x y hx hy => ?_, e.injective⟩
    · rw [tensor_E, tens_zero_Kz, show (tens r q 0).E i y = 0 from rfl, tmul_zero, add_zero,
        LinearEquiv.coe_coe, he, he]
      exact (map_smul ((tens r q a).E i) _ _).symm
    · rw [tensor_F, show (tens r q 0).F i y = 0 from rfl, tmul_zero, add_zero,
        LinearEquiv.coe_coe, he, he]
      exact (map_smul ((tens r q a).F i) _ _).symm
    · rw [LinearEquiv.coe_coe, he]
      by_cases hκ : κ = 0
      · rw [hκ, add_zero, map_smul, hx]
      · have h0 : y = 0 := by
          rw [← hy]
          change (if κ = 0 then (1 : Module.End K (Tensor K (r + 1) 0)) else 0) y = 0
          rw [if_neg hκ]; rfl
        rw [h0, Pi.zero_apply, zero_smul, map_zero]
  | succ b ih =>
    obtain ⟨f, hf, hi⟩ := ih
    have h1 := Intertwines.map cartanA_symm cartanA_diag cartanA_off (Intertwines.id (ρ := tens r q a))
      (snoc_intertwines (r := r) q b).symm
    have h2 := (intertwines_assoc (ρ := tens r q a) (σ := tens r q b) (τ := vec r q)
      cartanA_symm cartanA_diag cartanA_off).symm
    have h3 := Intertwines.map cartanA_symm cartanA_diag cartanA_off hf (Intertwines.id (ρ := vec r q))
    have h4 := snoc_intertwines (r := r) q (a + b)
    refine ⟨_, ((h1.comp h2).comp h3).comp h4, ?_⟩
    have i1 := map_injective (f := (LinearMap.id : Tensor K (r + 1) a →ₗ[K] _))
      (g := (snocEquiv K (r + 1) b).symm.toLinearMap) Function.injective_id
      (LinearEquiv.injective _)
    have i3 := map_injective (g := (LinearMap.id : (Fin (r + 1) → K) →ₗ[K] _)) hi
      Function.injective_id
    exact (snocEquiv K (r + 1) (a + b)).injective.comp (i3.comp ((TensorProduct.assoc K
      (Tensor K (r + 1) a) (Tensor K (r + 1) b) (Fin (r + 1) → K)).symm.injective.comp i1))

end Append

variable {r : ℕ} {L k : Type} [Field L] [Field k] {q : Lˣ}
  {V W : Type} [AddCommGroup V] [Module L V] [AddCommGroup W] [Module L W]
  {ρ : QWt q (cartanA r) (fun _ => 1) (Module.End L V)}
  {σ : QWt q (cartanA r) (fun _ => 1) (Module.End L W)}

lemma exists_nat_weight (hq : GenericParameter.NotRootOfUnity (q : L)) {lam : Fin r → ℤ} {v : V}
    (hv : ρ.IsHighest lam v) (hv0 : v ≠ 0) : ∃ lam' : Fin r → ℕ, lam = fun i => (lam' i : ℤ) := by
  have hdom := dominant_of_generic htA_pos cartanA_diag
    (fun i n hn => by rw [pow_one]; exact qIntZ_ne_zero_of_notRoot hq hn) hv.P_v hv.E_v hv0
  exact ⟨fun i => (lam i).toNat, funext fun i => (Int.toNat_of_nonneg (hdom i)).symm⟩

/-- A simple highest-weight module embeds in a tensor power of the vector module. -/
theorem exists_embedding (hq : GenericParameter.NotRootOfUnity (q : L)) {lam : Fin r → ℤ} {v : V}
    (hv : ρ.IsHighest lam v) (hv0 : v ≠ 0) (hs : ρ.IsSimple) :
    ∃ (m : ℕ) (f : V →ₗ[L] Tensor L (r + 1) (m + 1)),
      Intertwines ρ (tens r q (m + 1)) f ∧ Function.Injective f := by
  obtain ⟨lam, rfl⟩ := exists_nat_weight hq hv hv0
  obtain ⟨m, hm⟩ := prim_tens_pos q hq lam
  obtain ⟨x, hx, hx0⟩ := (Submodule.ne_bot_iff _).mp (ne_bot_of_finrank_pos hm)
  rw [mem_prim] at hx
  have hh := restrict_isHighest hx.1 hx.2
  have hh0 : (⟨x, Submodule.subset_span ⟨[], rfl⟩⟩ : Submodule.span L
      (Set.range ((tens r q (m + 1)).word x))) ≠ 0 := fun h => hx0 (congrArg Subtype.val h)
  obtain ⟨e, -⟩ := iso_of_simple htA_pos hv hh hv0 hh0 hs
    (((tens_reducible q hq m).restrict _).isSimple htA_pos hh)
  exact ⟨m, _, e.intertwines.comp (Stable.intertwines _),
    (Submodule.injective_subtype _).comp e.toEquiv.injective⟩

/-- **Complete reducibility of the tensor product of two simple modules.** -/
theorem tensor_reducible_notRoot (hq : GenericParameter.NotRootOfUnity (q : L))
    {lam₁ lam₂ : Fin r → ℤ} {v : V} {w : W} (hv : ρ.IsHighest lam₁ v) (hw : σ.IsHighest lam₂ w)
    (hv0 : v ≠ 0) (hw0 : w ≠ 0) (hρ : ρ.IsSimple) (hσ : σ.IsSimple) :
    (ρ.tensor σ cartanA_symm cartanA_diag cartanA_off).Reducible := by
  obtain ⟨m, f, hf, hfi⟩ := exists_embedding hq hv hv0 hρ
  obtain ⟨n, g, hg, hgi⟩ := exists_embedding hq hw hw0 hσ
  obtain ⟨h, hh, hhi⟩ := exists_append (r := r) q (m + 1) (n + 1)
  exact ((hf.map cartanA_symm cartanA_diag cartanA_off hg).comp hh).reducible
    (hhi.comp (map_injective hfi hgi)) (tens_reducible q hq (m + 1 + n))

/-- The simple modules at `q` and the highest-weight modules of `𝔰𝔩_{r+1}` have the same weight
multiplicities, as functions of the highest weight. -/
lemma exists_char_classical [CharZero L] [CharZero k]
    (hq : GenericParameter.NotRootOfUnity (q : L)) {f : (Fin r → ℤ) → (Fin r → ℤ) → ℕ}
    (hf : ∀ (ν : Fin r → ℤ) (M : Type) [AddCommGroup M] [Module L M]
      (τ : QWt q (cartanA r) (fun _ => 1) (Module.End L M)) (x : M), τ.IsHighest ν x → x ≠ 0 →
      τ.IsSimple → ∀ μ, Module.finrank L (LinearMap.range (τ.P μ)) = f ν μ)
    (κ : Fin r → ℤ) (N : Type) [AddCommGroup N] [Module k N]
    (τ : QWt (1 : kˣ) (cartanA r) (fun _ => 1) (Module.End k N)) (x : N) (hx : τ.IsHighest κ x)
    (hx0 : x ≠ 0) (_ : τ.IsSimple) (μ : Fin r → ℤ) :
    Module.finrank k (LinearMap.range (τ.P μ)) = f κ μ := by
  have hdom := dominant_of_generic htA_pos cartanA_diag
    (fun i n hn => by rw [pow_one, qIntZ_one]; exact_mod_cast hn) hx.P_v hx.E_v hx0
  obtain ⟨κ, rfl⟩ : ∃ κ' : Fin r → ℕ, κ = fun i => (κ' i : ℤ) :=
    ⟨fun i => (κ i).toNat, funext fun i => (Int.toNat_of_nonneg (hdom i)).symm⟩
  obtain ⟨M, _, _, _, τ', y, hy0, hy, hs⟩ := (classification_notRoot hq).1 κ
  rw [← hf _ M τ' y hy hy0 hs μ]
  exact (finrank_notRoot hq hy hy0 hs hx hx0 μ).symm

/-- **The tensor product rule at every `q` that is not a root of unity.** Let `V₁, V₂` be simple
modules of `U_q(𝔰𝔩_{r+1})` over `L`, and `N₁, N₂` highest-weight modules of `𝔰𝔩_{r+1}` over `k`,
with the same highest weights. For every `ν` the vectors of weight `ν` killed by all `E_i` have the
same dimension in `V₁ ⊗ V₂` as in `N₁ ⊗ N₂`: the simple module of highest weight `ν` has the same
multiplicity in both. -/
theorem tensor_rule_notRoot [CharZero L] [CharZero k]
    (hq : GenericParameter.NotRootOfUnity (q : L)) {N₁ N₂ : Type}
    [AddCommGroup N₁] [Module k N₁] [AddCommGroup N₂] [Module k N₂]
    {σ₁ : QWt (1 : kˣ) (cartanA r) (fun _ => 1) (Module.End k N₁)}
    {σ₂ : QWt (1 : kˣ) (cartanA r) (fun _ => 1) (Module.End k N₂)}
    {lam₁ lam₂ : Fin r → ℤ} {v : V} {w : W} {x₁ : N₁} {x₂ : N₂} (hv : ρ.IsHighest lam₁ v)
    (hw : σ.IsHighest lam₂ w) (hx₁ : σ₁.IsHighest lam₁ x₁) (hx₂ : σ₂.IsHighest lam₂ x₂)
    (hv0 : v ≠ 0) (hw0 : w ≠ 0) (hx₁0 : x₁ ≠ 0) (hx₂0 : x₂ ≠ 0) (hρ : ρ.IsSimple) (hσ : σ.IsSimple)
    (ν : Fin r → ℤ) :
    Module.finrank L ((ρ.tensor σ cartanA_symm cartanA_diag cartanA_off).prim ν)
      = Module.finrank k ((σ₁.tensor σ₂ cartanA_symm cartanA_diag cartanA_off).prim ν) := by
  haveI := hv.finiteDimensional htA_pos
  haveI := hw.finiteDimensional htA_pos
  haveI := hx₁.finiteDimensional htA_pos
  haveI := hx₂.finiteDimensional htA_pos
  obtain ⟨f, hf⟩ := exists_char (d := fun _ => 1) (htA_pos (n := r)) q
  refine prim_eq_of_reducible htA_pos hf (exists_char_classical hq hf)
    (tensor_reducible_notRoot hq hv hw hv0 hw0 hρ hσ)
    (fun N hN => exists_isCompl htA_pos (fun _ _ _ _ _ _ h => isSimple_typeA h) _ hN)
    (fun μ => ?_) ν
  rw [finrank_tensor ρ σ _ _ _ μ (S := ρ.S ∪ σ₁.S) Finset.subset_union_left,
    finrank_tensor σ₁ σ₂ _ _ _ μ (S := ρ.S ∪ σ₁.S) Finset.subset_union_right]
  exact Finset.sum_congr rfl fun κ _ => by
    rw [finrank_notRoot hq hv hv0 hρ hx₁ hx₁0, finrank_notRoot hq hw hw0 hσ hx₂ hx₂0]

end QWt

end QuantumWeight
