import MathlibExt.QuantumWeightCounting
import Mathlib.LinearAlgebra.TensorProduct.Associator

/-!
# Maps of weight modules and their tensor products

A linear map `f : M → N` between weight modules intertwines them (`Intertwines`) if it commutes with
all `E_i`, `F_i` and `P_μ`.

* `Intertwines.reducible`: if `f` is injective and submodules of `N` have complements, then so do
  submodules of `M`.
* `Intertwines.map`: `f ⊗ g` intertwines the tensor products.
* `intertwines_assoc`: `(M ⊗ N) ⊗ Q → M ⊗ (N ⊗ Q)` intertwines, because the coproduct is
  coassociative and `Δ(K_i) = K_i ⊗ K_i` (`Kz_tmul`).
* `prim_eq_of_reducible`: the weight multiplicities of a module in which submodules have complements
  determine the number of its highest-weight vectors of each weight, by the weight multiplicities of
  the simple modules.

-- Ref: [chari1994guide] Chari–Pressley, "A Guide to Quantum Groups", §10.1
-/

universe u

open TensorProduct

namespace QuantumWeight

namespace QWt

variable {I : Type*} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ}

section Ring

variable {A : Type*} [CommRing A] {q : Aˣ}
  {M N M' N' Q : Type*} [AddCommGroup M] [Module A M] [AddCommGroup N] [Module A N]
  [AddCommGroup M'] [Module A M'] [AddCommGroup N'] [Module A N'] [AddCommGroup Q] [Module A Q]
  {ρ : QWt q a d (Module.End A M)} {σ : QWt q a d (Module.End A N)}
  {ρ' : QWt q a d (Module.End A M')} {σ' : QWt q a d (Module.End A N')}
  {τ : QWt q a d (Module.End A Q)}

/-- `f` commutes with the action. -/
structure Intertwines (ρ : QWt q a d (Module.End A M)) (σ : QWt q a d (Module.End A N))
    (f : M →ₗ[A] N) : Prop where
  E : ∀ i x, f (ρ.E i x) = σ.E i (f x)
  F : ∀ i x, f (ρ.F i x) = σ.F i (f x)
  P : ∀ μ x, f (ρ.P μ x) = σ.P μ (f x)

lemma Iso.intertwines (e : ρ.Iso σ) : Intertwines ρ σ e.toEquiv.toLinearMap := ⟨e.E, e.F, e.P⟩

lemma Stable.intertwines {L : Submodule A M} (hL : ρ.Stable L) :
    Intertwines (ρ.restrict hL) ρ L.subtype :=
  ⟨fun _ _ => rfl, fun _ _ => rfl, fun _ _ => rfl⟩

lemma Intertwines.comp {f : M →ₗ[A] N} {g : N →ₗ[A] Q} (hf : Intertwines ρ σ f)
    (hg : Intertwines σ τ g) : Intertwines ρ τ (g ∘ₗ f) :=
  ⟨fun i x => (congrArg g (hf.E i x)).trans (hg.E i _),
    fun i x => (congrArg g (hf.F i x)).trans (hg.F i _),
    fun i x => (congrArg g (hf.P i x)).trans (hg.P i _)⟩

lemma Intertwines.symm {e : M ≃ₗ[A] N} (h : Intertwines ρ σ e.toLinearMap) :
    Intertwines σ ρ e.symm.toLinearMap := by
  have key : ∀ (S : Module.End A M) (T : Module.End A N), (∀ x, e (S x) = T (e x)) →
      ∀ y, e.symm (T y) = S (e.symm y) := fun S T h y => by
    rw [LinearEquiv.symm_apply_eq, h, LinearEquiv.apply_symm_apply]
  exact ⟨fun i => key _ _ (h.E i), fun i => key _ _ (h.F i), fun i => key _ _ (h.P i)⟩

/-- Every vector is a sum of weight vectors. -/
lemma weight_induction (ρ : QWt q a d (Module.End A M)) {p : M → Prop} (h0 : p 0)
    (hadd : ∀ x y, p x → p y → p (x + y)) (hP : ∀ ν x, ρ.P ν x = x → p x) (x : M) : p x := by
  have h1 := LinearMap.congr_fun ρ.P_sum x
  rw [LinearMap.sum_apply, Module.End.one_apply] at h1
  rw [← h1]
  exact Finset.sum_induction _ p hadd h0 fun ν _ => hP ν _ (by
    rw [← Module.End.mul_apply, ρ.P_mul, if_pos rfl])

lemma Kz_weight (ρ : QWt q a d (Module.End A M)) (i : I) (z : ℤ) {ν : I → ℤ} {x : M}
    (hx : ρ.P ν x = x) : ρ.Kz i z x = (((q ^ d i) ^ (z * ν i) : Aˣ) : A) • x := by
  have h := LinearMap.congr_fun (ρ.Kz_P i z ν) x
  rwa [Module.End.mul_apply, LinearMap.smul_apply, hx] at h

lemma Intertwines.Kz {f : M →ₗ[A] N} (hf : Intertwines ρ σ f) (i : I) (z : ℤ) (x : M) :
    f (ρ.Kz i z x) = σ.Kz i z (f x) := by
  induction x using weight_induction (ρ := ρ) with
  | h0 => simp
  | hadd x y hx hy => rw [map_add, map_add, map_add, map_add, hx, hy]
  | hP ν x hx => rw [ρ.Kz_weight i z hx, map_smul, σ.Kz_weight i z (ν := ν) (by rw [← hf.P, hx])]

section Tensor

variable (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) (hd : ∀ i, a i i = 2)
  (hl : ∀ i j, i ≠ j → a i j = 0 ∨ a i j = -1)

lemma tensor_E (i : I) (x : M) (y : N) : (ρ.tensor σ hs hd hl).E i (x ⊗ₜ y)
    = ρ.E i x ⊗ₜ σ.Kz i 1 y + x ⊗ₜ σ.E i y := rfl

lemma tensor_F (i : I) (x : M) (y : N) : (ρ.tensor σ hs hd hl).F i (x ⊗ₜ y)
    = ρ.F i x ⊗ₜ y + ρ.Kz i (-1) x ⊗ₜ σ.F i y := rfl

lemma tensor_P (μ : I → ℤ) {ν κ : I → ℤ} {x : M} {y : N} (hx : ρ.P ν x = x) (hy : σ.P κ y = y) :
    (ρ.tensor σ hs hd hl).P μ (x ⊗ₜ y) = if μ = ν + κ then x ⊗ₜ y else 0 := by
  have h := congrArg (fun T => Module.endTensorEndAlgHom (R := A) (S := A) (A := A) T (x ⊗ₜ[A] y))
    (tP_mul' ρ σ μ ν κ)
  simp only [map_mul] at h
  have h1 : Module.endTensorEndAlgHom (R := A) (S := A) (A := A) (ρ.P ν ⊗ₜ[A] σ.P κ) (x ⊗ₜ[A] y)
      = x ⊗ₜ y := by
    change ρ.P ν x ⊗ₜ[A] σ.P κ y = _
    rw [hx, hy]
  rw [Module.End.mul_apply, h1] at h
  refine Eq.trans h ?_
  split_ifs with h2
  · exact h1
  · rw [map_zero]; rfl

lemma tensor_P_self {ν κ : I → ℤ} {x : M} {y : N} (hx : ρ.P ν x = x) (hy : σ.P κ y = y) :
    (ρ.tensor σ hs hd hl).P (ν + κ) (x ⊗ₜ y) = x ⊗ₜ y := by
  rw [tensor_P hs hd hl _ hx hy, if_pos rfl]

/-- `Δ(K_i) = K_i ⊗ K_i`. -/
lemma Kz_tmul (i : I) (z : ℤ) (x : M) (y : N) :
    (ρ.tensor σ hs hd hl).Kz i z (x ⊗ₜ y) = ρ.Kz i z x ⊗ₜ σ.Kz i z y := by
  induction x using weight_induction (ρ := ρ) with
  | h0 => simp
  | hadd x x' h h' => rw [add_tmul, map_add, map_add, add_tmul, h, h']
  | hP ν x hx =>
    induction y using weight_induction (ρ := σ) with
    | h0 => simp
    | hadd y y' h h' => rw [tmul_add, map_add, map_add, tmul_add, h, h']
    | hP κ y hy =>
      rw [Kz_weight _ i z (tensor_P_self hs hd hl hx hy), ρ.Kz_weight i z hx, σ.Kz_weight i z hy,
        ← smul_tmul', tmul_smul, smul_smul, ← Units.val_mul, ← zpow_add, Pi.add_apply, mul_add]

/-- A map out of a tensor product commutes with `P` if it does on tensors of weight vectors. -/
lemma intertwines_of_tmul {f : M ⊗[A] N →ₗ[A] Q}
    (hE : ∀ i x y, f ((ρ.tensor σ hs hd hl).E i (x ⊗ₜ y)) = τ.E i (f (x ⊗ₜ y)))
    (hF : ∀ i x y, f ((ρ.tensor σ hs hd hl).F i (x ⊗ₜ y)) = τ.F i (f (x ⊗ₜ y)))
    (hP : ∀ ν κ x y, ρ.P ν x = x → σ.P κ y = y → τ.P (ν + κ) (f (x ⊗ₜ y)) = f (x ⊗ₜ y)) :
    Intertwines (ρ.tensor σ hs hd hl) τ f := by
  have key : ∀ (S : Module.End A (M ⊗[A] N)) (T : Module.End A Q),
      (∀ x y, f (S (x ⊗ₜ y)) = T (f (x ⊗ₜ y))) → ∀ t, f (S t) = T (f t) := fun S T h t =>
    LinearMap.congr_fun (TensorProduct.ext' h : f ∘ₗ S = T ∘ₗ f) t
  refine ⟨fun i => key _ _ (hE i), fun i => key _ _ (hF i), fun μ => key _ _ fun x y => ?_⟩
  induction x using weight_induction (ρ := ρ) with
  | h0 => simp
  | hadd x x' h h' => rw [add_tmul, map_add, map_add, map_add, map_add, h, h']
  | hP ν x hx =>
    induction y using weight_induction (ρ := σ) with
    | h0 => simp
    | hadd y y' h h' => rw [tmul_add, map_add, map_add, map_add, map_add, h, h']
    | hP κ y hy =>
      rw [tensor_P hs hd hl μ hx hy, ← hP ν κ x y hx hy, ← Module.End.mul_apply, τ.P_mul]
      split_ifs with h
      · rw [h, hP ν κ x y hx hy]
      · rw [map_zero]; rfl

/-- `f ⊗ g` intertwines. -/
lemma Intertwines.map {f : M →ₗ[A] M'} {g : N →ₗ[A] N'} (hf : Intertwines ρ ρ' f)
    (hg : Intertwines σ σ' g) : Intertwines (ρ.tensor σ hs hd hl) (ρ'.tensor σ' hs hd hl)
      (TensorProduct.map f g) := by
  refine intertwines_of_tmul hs hd hl (fun i x y => ?_) (fun i x y => ?_) fun ν κ x y hx hy => ?_
  · rw [tensor_E, map_add, map_tmul, map_tmul, map_tmul, tensor_E, hf.E, hg.E, hg.Kz]
  · rw [tensor_F, map_add, map_tmul, map_tmul, map_tmul, tensor_F, hf.F, hg.F, hf.Kz]
  · rw [map_tmul]
    exact tensor_P_self hs hd hl (by rw [← hf.P, hx]) (by rw [← hg.P, hy])

/-- **The coproduct is coassociative.** -/
lemma intertwines_assoc : Intertwines ((ρ.tensor σ hs hd hl).tensor τ hs hd hl)
    (ρ.tensor (σ.tensor τ hs hd hl) hs hd hl) (TensorProduct.assoc A M N Q).toLinearMap := by
  have key : ∀ (S : Module.End A ((M ⊗[A] N) ⊗[A] Q)) (T : Module.End A (M ⊗[A] (N ⊗[A] Q))),
      (∀ x y z, TensorProduct.assoc A M N Q (S (x ⊗ₜ y ⊗ₜ z)) = T (x ⊗ₜ (y ⊗ₜ z))) →
      ∀ t, TensorProduct.assoc A M N Q (S t) = T (TensorProduct.assoc A M N Q t) := fun S T h t =>
    LinearMap.congr_fun (TensorProduct.ext_threefold h :
      (TensorProduct.assoc A M N Q).toLinearMap ∘ₗ S
        = T ∘ₗ (TensorProduct.assoc A M N Q).toLinearMap) t
  refine ⟨fun i => key _ _ fun x y z => ?_, fun i => key _ _ fun x y z => ?_,
    fun μ => key _ _ fun x y z => ?_⟩
  · rw [tensor_E, tensor_E, tensor_E, tensor_E, Kz_tmul, add_tmul, map_add, map_add, tmul_add,
      assoc_tmul, assoc_tmul, assoc_tmul, add_assoc]
  · rw [tensor_F, tensor_F, tensor_F, tensor_F, Kz_tmul, add_tmul, map_add, map_add, tmul_add,
      assoc_tmul, assoc_tmul, assoc_tmul, add_assoc]
  · induction x using weight_induction (ρ := ρ) with
    | h0 => simp
    | hadd x x' h h' => simp only [add_tmul, map_add, h, h']
    | hP ν x hx =>
      induction y using weight_induction (ρ := σ) with
      | h0 => simp
      | hadd y y' h h' => simp only [add_tmul, tmul_add, map_add, h, h']
      | hP κ y hy =>
        induction z using weight_induction (ρ := τ) with
        | h0 => simp
        | hadd z z' h h' => simp only [tmul_add, map_add, h, h']
        | hP η z hz =>
          rw [tensor_P hs hd hl μ (tensor_P_self hs hd hl hx hy) hz,
            tensor_P hs hd hl μ hx (tensor_P_self hs hd hl hy hz), add_assoc]
          split_ifs
          · rfl
          · rw [map_zero]

end Tensor

end Ring

section Field

variable {K : Type u} [Field K] {q : Kˣ}

/-- A module that embeds in a completely reducible module is completely reducible. -/
lemma Intertwines.reducible {A : Type*} [CommRing A] {q : Aˣ} {M N : Type*} [AddCommGroup M]
    [Module A M] [AddCommGroup N] [Module A N] {ρ : QWt q a d (Module.End A M)}
    {σ : QWt q a d (Module.End A N)} {f : M →ₗ[A] N} (hf : Intertwines ρ σ f)
    (hi : Function.Injective f) (h : σ.Reducible) : ρ.Reducible := by
  intro L hL
  obtain ⟨C, hC, hc⟩ := h (L.map f) (by
    refine ⟨?_, ?_, ?_⟩ <;> rintro i _ ⟨y, hy, rfl⟩
    · exact ⟨_, hL.E i y hy, hf.E i y⟩
    · exact ⟨_, hL.F i y hy, hf.F i y⟩
    · exact ⟨_, hL.P i y hy, hf.P i y⟩)
  refine ⟨C.comap f, ⟨fun i y hy => ?_, fun i y hy => ?_, fun i y hy => ?_⟩, ?_, ?_⟩
  · rw [Submodule.mem_comap, hf.E]; exact hC.E i _ hy
  · rw [Submodule.mem_comap, hf.F]; exact hC.F i _ hy
  · rw [Submodule.mem_comap, hf.P]; exact hC.P i _ hy
  · rw [disjoint_iff, eq_bot_iff]
    rintro y ⟨h1, h2⟩
    have h3 : f y ∈ L.map f ⊓ C := ⟨⟨y, h1, rfl⟩, h2⟩
    rw [hc.inf_eq_bot, Submodule.mem_bot] at h3
    exact (Submodule.mem_bot A).mpr (hi (h3.trans (map_zero f).symm))
  · rw [codisjoint_iff, eq_top_iff]
    intro y _
    obtain ⟨_, ⟨l, hl, rfl⟩, c, hcC, h3⟩ := Submodule.mem_sup.mp
      (hc.sup_eq_top ▸ Submodule.mem_top (x := f y))
    refine Submodule.mem_sup.mpr ⟨l, hl, y - l, ?_, add_sub_cancel l y⟩
    rw [Submodule.mem_comap, map_sub, ← h3, add_sub_cancel_left]
    exact hcC

/-- `f ⊗ g` is injective if `f` and `g` are, over a field. -/
lemma map_injective {M N M' N' : Type*} [AddCommGroup M] [Module K M] [AddCommGroup N] [Module K N]
    [AddCommGroup M'] [Module K M'] [AddCommGroup N'] [Module K N'] {f : M →ₗ[K] M'}
    {g : N →ₗ[K] N'} (hf : Function.Injective f) (hg : Function.Injective g) :
    Function.Injective (TensorProduct.map f g) := by
  obtain ⟨f', hf'⟩ := f.exists_leftInverse_of_injective (LinearMap.ker_eq_bot.mpr hf)
  obtain ⟨g', hg'⟩ := g.exists_leftInverse_of_injective (LinearMap.ker_eq_bot.mpr hg)
  refine Function.LeftInverse.injective (g := TensorProduct.map f' g') fun t => ?_
  rw [← LinearMap.comp_apply, ← TensorProduct.map_comp, hf', hg', TensorProduct.map_id,
    LinearMap.id_apply]

omit [DecidableEq I] in
/-- A number `n ν` for each weight in a finite set is determined by the sums `∑_ν n ν · f ν μ`, if
`f` is triangular for the height. -/
lemma eq_of_sum_eq {ht : (I → ℤ) →+ ℤ} {T : Finset (I → ℤ)} {f : (I → ℤ) → (I → ℤ) → ℕ}
    {m n : (I → ℤ) → ℕ} (h1 : ∀ ν, m ν ≠ 0 ∨ n ν ≠ 0 → f ν ν = 1)
    (h2 : ∀ ν, m ν ≠ 0 ∨ n ν ≠ 0 → ∀ μ, ν ≠ μ → f ν μ ≠ 0 → ht μ < ht ν)
    (h : ∀ μ, ∑ ν ∈ T, m ν * f ν μ = ∑ ν ∈ T, n ν * f ν μ) : ∀ μ ∈ T, m μ = n μ := by
  by_contra hne
  push_neg at hne
  have hne' : (T.filter fun μ => m μ ≠ n μ).Nonempty :=
    hne.imp fun μ hμ => Finset.mem_filter.mpr hμ
  obtain ⟨μ, hμ, hmax⟩ := Finset.exists_max_image _ ht hne'
  rw [Finset.mem_filter] at hμ
  have h3 : ∑ ν ∈ T.erase μ, m ν * f ν μ = ∑ ν ∈ T.erase μ, n ν * f ν μ := by
    refine Finset.sum_congr rfl fun ν hν => ?_
    rw [Finset.mem_erase] at hν
    by_cases hf : f ν μ = 0
    · rw [hf, mul_zero, mul_zero]
    · by_contra h5
      have h4 := h2 ν (by by_contra h; push_neg at h; exact h5 (by rw [h.1, h.2])) μ hν.1 hf
      have h6 := hmax ν (Finset.mem_filter.mpr ⟨hν.2, fun h => h5 (by rw [h])⟩)
      omega
  have h4 := h μ
  rw [← Finset.add_sum_erase T _ hμ.1, ← Finset.add_sum_erase T (fun ν => n ν * f ν μ) hμ.1, h3,
    h1 μ (by by_contra h; push_neg at h; exact hμ.2 (h.1.trans h.2.symm))] at h4
  omega

/-- In a highest-weight module the highest weight has multiplicity one, and the other weights are
lower. -/
lemma finrank_highest {ht : (I → ℤ) →+ ℤ} (hht : ∀ i, 0 < ht (root a i)) {M : Type*}
    [AddCommGroup M] [Module K M] {ρ : QWt q a d (Module.End K M)} {lam : I → ℤ} {v : M}
    (hv : ρ.IsHighest lam v) (hv0 : v ≠ 0) :
    Module.finrank K (LinearMap.range (ρ.P lam)) = 1 ∧
      ∀ μ, lam ≠ μ → Module.finrank K (LinearMap.range (ρ.P μ)) ≠ 0 → ht μ < ht lam := by
  constructor
  · have h1 : LinearMap.range (ρ.P lam) = Submodule.span K {v} := by
      refine le_antisymm (fun x hx => ?_) ?_
      · obtain ⟨c, rfl⟩ := smul_of_highest hht hv ((mem_range_P ρ).mp hx)
        exact Submodule.smul_mem _ c (Submodule.mem_span_singleton_self v)
      · rw [Submodule.span_singleton_le_iff_mem, mem_range_P]; exact hv.P_v
    rw [h1, finrank_span_singleton hv0]
  · intro μ hμ h
    obtain ⟨x, hx, hx0⟩ := (Submodule.ne_bot_iff _).mp fun h1 : LinearMap.range (ρ.P μ) = ⊥ =>
      h (by rw [h1, finrank_bot])
    obtain ⟨l, hl⟩ := exists_word hv ((mem_range_P ρ).mp hx) hx0
    have h2 := ht_wtOf (lam := lam) hht l
    rw [← hl] at h2
    have h3 : l ≠ [] := fun h3 => hμ (by rw [hl, h3]; rfl)
    have := List.length_pos_iff.mpr h3
    omega

/-- **The number of highest-weight vectors is determined by the weight multiplicities**, for modules
over two fields in which submodules have complements, if simple modules with the same highest weight
have the same weight multiplicities `f`. -/
theorem prim_eq_of_reducible {k : Type u} [Field k] {p : kˣ} {ht : (I → ℤ) →+ ℤ}
    (hht : ∀ i, 0 < ht (root a i)) {f : (I → ℤ) → (I → ℤ) → ℕ}
    (hf : ∀ (ν : I → ℤ) (L : Type u) [AddCommGroup L] [Module K L] (τ : QWt q a d (Module.End K L))
      (x : L), τ.IsHighest ν x → x ≠ 0 → τ.IsSimple →
      ∀ μ, Module.finrank K (LinearMap.range (τ.P μ)) = f ν μ)
    (hf' : ∀ (ν : I → ℤ) (L : Type u) [AddCommGroup L] [Module k L] (τ : QWt p a d (Module.End k L))
      (x : L), τ.IsHighest ν x → x ≠ 0 → τ.IsSimple →
      ∀ μ, Module.finrank k (LinearMap.range (τ.P μ)) = f ν μ)
    {M N : Type u} [AddCommGroup M] [Module K M] [FiniteDimensional K M] [AddCommGroup N]
    [Module k N] [FiniteDimensional k N] {ρ : QWt q a d (Module.End K M)}
    {σ : QWt p a d (Module.End k N)} (hρ : ρ.Reducible) (hσ : σ.Reducible)
    (h : ∀ μ, Module.finrank K (LinearMap.range (ρ.P μ))
      = Module.finrank k (LinearMap.range (σ.P μ))) (ν : I → ℤ) :
    Module.finrank K (ρ.prim ν) = Module.finrank k (σ.prim ν) := by
  set T := ρ.S ∪ σ.S
  have e1 := finrank_P_eq_sum hht hf _ ρ rfl hρ (T := T) Finset.subset_union_left
  have e2 := finrank_P_eq_sum hht hf' _ σ rfl hσ (T := T) Finset.subset_union_right
  have key : ∀ ν, Module.finrank K (ρ.prim ν) ≠ 0 ∨ Module.finrank k (σ.prim ν) ≠ 0 →
      f ν ν = 1 ∧ ∀ μ, ν ≠ μ → f ν μ ≠ 0 → ht μ < ht ν := by
    rintro ν (h0 | h0)
    · obtain ⟨x, hx, hx0⟩ := (Submodule.ne_bot_iff _).mp fun h1 : ρ.prim ν = ⊥ =>
        h0 (by rw [h1, finrank_bot])
      rw [mem_prim] at hx
      have hh := restrict_isHighest hx.1 hx.2
      have hh0 : (⟨x, Submodule.subset_span ⟨[], rfl⟩⟩ : Submodule.span K (Set.range (ρ.word x)))
        ≠ 0 := fun h => hx0 (congrArg Subtype.val h)
      have h1 := finrank_highest hht hh hh0
      simpa only [hf ν _ _ _ hh hh0 ((hρ.restrict _).isSimple hht hh)] using h1
    · obtain ⟨x, hx, hx0⟩ := (Submodule.ne_bot_iff _).mp fun h1 : σ.prim ν = ⊥ =>
        h0 (by rw [h1, finrank_bot])
      rw [mem_prim] at hx
      have hh := restrict_isHighest hx.1 hx.2
      have hh0 : (⟨x, Submodule.subset_span ⟨[], rfl⟩⟩ : Submodule.span k (Set.range (σ.word x)))
        ≠ 0 := fun h => hx0 (congrArg Subtype.val h)
      have h1 := finrank_highest hht hh hh0
      simpa only [hf' ν _ _ _ hh hh0 ((hσ.restrict _).isSimple hht hh)] using h1
  by_cases hν : ν ∈ T
  · exact eq_of_sum_eq (fun ν h => (key ν h).1) (fun ν h => (key ν h).2)
      (fun μ => by rw [← e1 μ, ← e2 μ, h μ]) ν hν
  · rw [Finset.mem_union, not_or] at hν
    have h1 : ρ.prim ν = ⊥ := by
      rw [prim, ρ.P_eq_zero hν.1, LinearMap.range_zero, bot_inf_eq]
    have h2 : σ.prim ν = ⊥ := by
      rw [prim, σ.P_eq_zero hν.2, LinearMap.range_zero, bot_inf_eq]
    rw [h1, h2, finrank_bot, finrank_bot]

end Field

end QWt

end QuantumWeight
