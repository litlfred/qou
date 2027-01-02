import MathlibExt.QuantumWeightInvariant
import Mathlib.LinearAlgebra.TensorProduct.RightExactness
import Mathlib.RingTheory.Artinian.Module

/-!
# Extensions of the trivial module split, by tensor products

Let `K` be a field in which `[m]_{q_i} ≠ 0` for `m ≠ 0`. A simple weight module that is a
highest-weight module is called `Irr`. Suppose that

* `H1`: the tensor product of two `Irr` modules is completely reducible;
* `H2`: for every `Irr` module `S` that has a simple root as a weight there are an `Irr` module `N`
  and a nonzero map of weight modules `π : N ⊗ S → N`;
* `H3`: for every `Irr` module `N` there is an `Irr` module `D` such that `N ⊗ D` and `D ⊗ N` have a
  nonzero invariant vector.

**Theorem** (`exists_split_vector`). Let `E` be a weight module with a stable submodule `S` that is
`Irr`, and `e` a vector of weight `0` with `E = S + K e` and `E_i e, F_i e ∈ S`. Then there is
`s ∈ S` with `E_i (e − s) = 0` for all `i`.

*Proof.* If all `E_i e = 0`, take `s = 0`. Otherwise `S` has a simple root as a weight, and `H2`
gives `π`. Let `Y` be the quotient of `N ⊗ E` by `ker π ⊆ N ⊗ S`. It contains
`(N ⊗ S)/ker π ≅ N`, and `Y/N ≅ N ⊗ (E/S) ≅ N`. Let `n₀` be a highest-weight vector of `N`, of
weight `ν`. The image `y` of `n₀ ⊗ e` has weight `ν`, and `E_i y` is a vector of weight `ν + α_i` of
the submodule `N`, so it is `0`. So `y` generates a second copy `Y₀` of `N` in `Y`, and
`Y = N ⊕ Y₀`: a module has no nontrivial extension by itself, for reasons of weight. Take `D` from
`H3`, with an invariant vector `c ∈ D ⊗ N`. The map `x ↦ c ⊗ x` followed by
`D ⊗ N ⊗ E → D ⊗ Y` is a map of weight modules `j : E → D ⊗ Y`, and `D ⊗ Y` is completely reducible
by `H1`. The coefficients of `c` in `N` are all of `N`, and `π ≠ 0`, so `j` is not `0` on `S`. If
`j` is injective, `E` is completely reducible, and `S` has a complement. If not, `ker j` is a
complement of `S`. ∎

The proof uses no R-matrix and no central element.
-/

universe u

open TensorProduct

namespace QuantumWeight

namespace QWt

variable {I : Type*} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ}
  {K : Type u} [Field K] {q : Kˣ}

/-- Simple highest-weight modules. -/
def Irr {M : Type*} [AddCommGroup M] [Module K M] (ρ : QWt q a d (Module.End K M)) : Prop :=
  ρ.IsSimple ∧ ∃ lam v, v ≠ 0 ∧ ρ.IsHighest lam v

section Aux

variable {ht : (I → ℤ) →+ ℤ} (hht : ∀ i, 0 < ht (root a i))
include hht

/-- In a simple module every vector killed by all `E_i` has the highest weight. -/
lemma prim_weight_eq {M : Type*} [AddCommGroup M] [Module K M] {ρ : QWt q a d (Module.End K M)}
    (hs : ρ.IsSimple) {ν κ : I → ℤ} {v x : M} (hv : ρ.IsHighest ν v) (hv0 : v ≠ 0)
    (hx : ρ.P κ x = x) (hE : ∀ i, ρ.E i x = 0) (hx0 : x ≠ 0) : κ = ν := by
  by_contra h
  have h1 := finrank_prim_highest hht hv hv0 hs κ
  haveI := hv.finiteDimensional hht
  rw [if_neg h, Submodule.finrank_eq_zero] at h1
  exact hx0 ((Submodule.mem_bot K).mp (h1 ▸ (mem_prim ρ).mpr ⟨hx, hE⟩))

/-- A highest-weight module has no vectors of weight `ν + α_i`. -/
lemma eq_zero_of_above {M : Type*} [AddCommGroup M] [Module K M] {ρ : QWt q a d (Module.End K M)}
    {ν : I → ℤ} {v x : M} (hv : ρ.IsHighest ν v) (i : I) (hx : ρ.P (ν + root a i) x = x) :
    x = 0 := by
  by_contra hx0
  obtain ⟨l, hl⟩ := exists_word hv hx hx0
  have h1 := ht_wtOf (lam := ν) hht l
  rw [← hl, map_add] at h1
  have := hht i
  omega

end Aux

lemma range_map_sup {A : Type*} [CommRing A] {D M N Y : Type*} [AddCommGroup D] [Module A D]
    [AddCommGroup M] [Module A M] [AddCommGroup N] [Module A N] [AddCommGroup Y] [Module A Y]
    {f : M →ₗ[A] Y} {g : N →ₗ[A] Y} (h : LinearMap.range f ⊔ LinearMap.range g = ⊤) :
    LinearMap.range (TensorProduct.map (LinearMap.id : D →ₗ[A] D) f)
      ⊔ LinearMap.range (TensorProduct.map (LinearMap.id : D →ₗ[A] D) g) = ⊤ := by
  refine eq_top_iff.mpr fun t _ => ?_
  induction t using TensorProduct.induction_on with
  | zero => exact Submodule.zero_mem _
  | add x y hx hy => exact Submodule.add_mem _ (hx trivial) (hy trivial)
  | tmul x y =>
    obtain ⟨_, ⟨m, rfl⟩, _, ⟨n, rfl⟩, rfl⟩ := Submodule.mem_sup.mp (h ▸ Submodule.mem_top (x := y))
    rw [tmul_add]
    exact Submodule.add_mem_sup ⟨x ⊗ₜ m, rfl⟩ ⟨x ⊗ₜ n, rfl⟩

section Images

variable {A : Type*} [CommRing A] {q : Aˣ} {M N : Type*} [AddCommGroup M] [Module A M]
  [AddCommGroup N] [Module A N] {ρ : QWt q a d (Module.End A M)} {σ : QWt q a d (Module.End A N)}

/-- The image of a highest-weight module. -/
lemma IsHighest.map {f : M →ₗ[A] N} (hf : Intertwines ρ σ f) (hs : Function.Surjective f)
    {lam : I → ℤ} {v : M} (hv : ρ.IsHighest lam v) : σ.IsHighest lam (f v) where
  P_v := by rw [← hf.P, hv.P_v]
  E_v i := by rw [← hf.E, hv.E_v, map_zero]
  span := by
    have h : ∀ l, σ.word (f v) l = f (ρ.word v l) := fun l => by
      induction l with
      | nil => rfl
      | cons i l ih => rw [word, word, ih, hf.F]
    rw [show Set.range (σ.word (f v)) = f '' Set.range (ρ.word v) by
      rw [← Set.range_comp]; exact congrArg Set.range (funext h), ← Submodule.map_span, hv.span,
      Submodule.map_top, LinearMap.range_eq_top.mpr hs]

lemma IsSimple.map {f : M →ₗ[A] N} (hf : Intertwines ρ σ f) (hs : Function.Surjective f)
    (h : ρ.IsSimple) : σ.IsSimple := by
  intro L hL
  rcases h _ (hf.stable_comap hL) with h1 | h1
  · refine Or.inl (eq_bot_iff.mpr fun y hy => ?_)
    obtain ⟨x, rfl⟩ := hs y
    have h2 : x ∈ L.comap f := hy
    rw [h1, Submodule.mem_bot] at h2
    rw [h2, map_zero]; exact Submodule.zero_mem _
  · refine Or.inr (eq_top_iff.mpr fun y _ => ?_)
    obtain ⟨x, rfl⟩ := hs y
    have h2 : x ∈ L.comap f := h1 ▸ Submodule.mem_top
    exact h2

end Images

lemma Irr.map {M N : Type*} [AddCommGroup M] [Module K M] [AddCommGroup N] [Module K N]
    {ρ : QWt q a d (Module.End K M)} {σ : QWt q a d (Module.End K N)} {f : M →ₗ[K] N}
    (hf : Intertwines ρ σ f) (hb : Function.Bijective f) (h : ρ.Irr) : σ.Irr := by
  obtain ⟨h1, lam, v, hv0, hv⟩ := h
  exact ⟨h1.map hf hb.2, lam, f v, fun h => hv0 (hb.1 (h.trans (map_zero f).symm)),
    hv.map hf hb.2⟩

/-- Restriction of a map to stable submodules. -/
lemma Intertwines.restrict {M N : Type*} [AddCommGroup M] [Module K M] [AddCommGroup N] [Module K N]
    {ρ : QWt q a d (Module.End K M)} {σ : QWt q a d (Module.End K N)} {f : M →ₗ[K] N}
    (hf : Intertwines ρ σ f) {L : Submodule K M} (hL : ρ.Stable L) {L' : Submodule K N}
    (hL' : σ.Stable L') (h : ∀ x ∈ L, f x ∈ L') :
    Intertwines (ρ.restrict hL) (σ.restrict hL') (f.restrict h) :=
  ⟨fun i x => Subtype.ext (hf.E i x), fun i x => Subtype.ext (hf.F i x),
    fun i x => Subtype.ext (hf.P i x)⟩

section Main

variable {ht : (I → ℤ) →+ ℤ} (hht : ∀ i, 0 < ht (root a i))
  (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) (hd : ∀ i, a i i = 2)
  (hl : ∀ i j, i ≠ j → a i j = 0 ∨ a i j = -1)
  (H1 : ∀ {M N : Type u} [AddCommGroup M] [Module K M] [AddCommGroup N] [Module K N]
    {ρ : QWt q a d (Module.End K M)} {σ : QWt q a d (Module.End K N)}, ρ.Irr → σ.Irr →
    (ρ.tensor σ hs hd hl).Reducible)
  (H2 : ∀ {S : Type u} [AddCommGroup S] [Module K S] {τ : QWt q a d (Module.End K S)}, τ.Irr →
    (∃ i x, x ≠ 0 ∧ τ.P (root a i) x = x) →
    ∃ (N : Type u) (_ : AddCommGroup N) (_ : Module K N) (σ : QWt q a d (Module.End K N))
      (π : N ⊗[K] S →ₗ[K] N), σ.Irr ∧ Intertwines (σ.tensor τ hs hd hl) σ π ∧ π ≠ 0)
  (H3 : ∀ {N : Type u} [AddCommGroup N] [Module K N] {σ : QWt q a d (Module.End K N)}, σ.Irr →
    ∃ (D : Type u) (_ : AddCommGroup D) (_ : Module K D) (δ : QWt q a d (Module.End K D)),
      δ.Irr ∧ (∃ c, c ≠ 0 ∧ (σ.tensor δ hs hd hl).Invt c) ∧
        ∃ c, c ≠ 0 ∧ (δ.tensor σ hs hd hl).Invt c)
include hht H1 H2 H3

/-- **Extensions of the trivial module by a simple module split.** -/
theorem exists_split_vector {E : Type u} [AddCommGroup E] [Module K E]
    {ρ : QWt q a d (Module.End K E)} {S : Submodule K E} (hS : ρ.Stable S)
    (hI : (ρ.restrict hS).Irr) {e : E} (he : ρ.P 0 e = e) (hE : ∀ i, ρ.E i e ∈ S)
    (hF : ∀ i, ρ.F i e ∈ S) (hsp : ∀ x, ∃ k : K, x - k • e ∈ S) :
    ∃ s ∈ S, ∀ i, ρ.E i (e - s) = 0 := by
  by_cases h0 : ∀ i, ρ.E i e = 0
  · exact ⟨0, S.zero_mem, fun i => by rw [sub_zero, h0]⟩
  by_cases heS : e ∈ S
  · exact ⟨e, heS, fun i => by rw [sub_self, map_zero]⟩
  push_neg at h0
  obtain ⟨i₀, hi₀⟩ := h0
  obtain ⟨N, _, _, σ, π, hN, hπ, hπ0⟩ := H2 hI ⟨i₀, ⟨ρ.E i₀ e, hE i₀⟩, fun h =>
    hi₀ (congrArg Subtype.val h), Subtype.ext (by
      change ρ.P (root a i₀) (ρ.E i₀ e) = ρ.E i₀ e
      have h := LinearMap.congr_fun (ρ.E_P i₀ 0) e
      rw [Module.End.mul_apply, Module.End.mul_apply, he, zero_add] at h
      exact h.symm)⟩
  obtain ⟨hNs, ν, n₀, hn0, hn⟩ := hN
  -- the functional with kernel `S`
  obtain ⟨ε, hεe, hεS⟩ : ∃ ε : E →ₗ[K] K, ε e = 1 ∧ ∀ s ∈ S, ε s = 0 := by
    obtain ⟨f, hf, hfS⟩ := Submodule.exists_dual_map_eq_bot_of_notMem heS inferInstance
    refine ⟨(f e)⁻¹ • f, inv_mul_cancel₀ hf, fun s hs => ?_⟩
    have : f s ∈ S.map f := ⟨s, hs, rfl⟩
    rw [hfS, Submodule.mem_bot] at this
    rw [LinearMap.smul_apply, this, smul_zero]
  have hdec : ∀ x, x - ε x • e ∈ S := fun x => by
    obtain ⟨k, hk⟩ := hsp x
    have h := hεS _ hk
    rw [map_sub, map_smul, hεe, smul_eq_mul, mul_one, sub_eq_zero] at h
    rwa [h]
  have hstab : ∀ T : Module.End K E, (∀ s ∈ S, T s ∈ S) → ∀ x, ε (T x) = ε x * ε (T e) := by
    intro T hT x
    have h := hεS _ (hT _ (hdec x))
    rw [map_sub, map_sub, map_smul, map_smul, sub_eq_zero] at h
    rw [h, smul_eq_mul]
  have hεE : ∀ i x, ε (ρ.E i x) = 0 := fun i x => by
    rw [hstab _ (hS.E i), hεS _ (hE i), mul_zero]
  have hεF : ∀ i x, ε (ρ.F i x) = 0 := fun i x => by
    rw [hstab _ (hS.F i), hεS _ (hF i), mul_zero]
  have hεK : ∀ i z x, ε (ρ.Kz i z x) = ε x := fun i z x => by
    rw [hstab _ fun s h => hS.Kz i z h, ρ.Kz_weight i z he, Pi.zero_apply, mul_zero, zpow_zero,
      Units.val_one, one_smul, hεe, mul_one]
  have hεP : ∀ κ x, ρ.P κ x = x → κ ≠ 0 → ε x = 0 := fun κ x hx hκ => by
    have h1 : ρ.P κ e = 0 := by
      rw [← he, ← Module.End.mul_apply, ρ.P_mul, if_neg hκ]; rfl
    rw [← hx, hstab _ (hS.P κ), h1, map_zero, mul_zero]
  -- `N ⊗ E → N`
  let u : N ⊗[K] E →ₗ[K] N := (TensorProduct.rid K N).toLinearMap ∘ₗ ε.lTensor N
  have hu : ∀ n x, u (n ⊗ₜ x) = ε x • n := fun n x => by
    change TensorProduct.rid K N (ε.lTensor N (n ⊗ₜ x)) = _
    rw [LinearMap.lTensor_tmul, TensorProduct.rid_tmul]
  have hui : Intertwines (σ.tensor ρ hs hd hl) σ u := by
    refine intertwines_of_tmul hs hd hl (fun i n x => ?_) (fun i n x => ?_) fun ν κ n x hn hx => ?_
    · rw [tensor_E, map_add, hu, hu, hu, hεK, hεE, zero_smul, add_zero, map_smul]
    · rw [tensor_F, map_add, hu, hu, hu, hεF, zero_smul, add_zero, map_smul]
    · rw [hu, map_smul]
      by_cases hκ : κ = 0
      · rw [hκ, add_zero, hn]
      · rw [hεP κ x hx hκ, zero_smul, zero_smul]
  let J : N ⊗[K] S →ₗ[K] N ⊗[K] E := TensorProduct.map LinearMap.id S.subtype
  have hJ : Intertwines (σ.tensor (ρ.restrict hS) hs hd hl) (σ.tensor ρ hs hd hl) J :=
    Intertwines.map hs hd hl Intertwines.id hS.intertwines
  have hJi : Function.Injective J :=
    map_injective (f := (LinearMap.id : N →ₗ[K] N)) Function.injective_id S.injective_subtype
  have huJ : ∀ t, u (J t) = 0 := fun t => by
    induction t using TensorProduct.induction_on with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
    | tmul n s =>
      change u (n ⊗ₜ (s : E)) = 0
      rw [hu, hεS _ s.2, zero_smul]
  have hdecN : ∀ t : N ⊗[K] E, ∃ t' n, t = J t' + n ⊗ₜ e := fun t => by
    induction t using TensorProduct.induction_on with
    | zero => exact ⟨0, 0, by simp⟩
    | add x y hx hy =>
      obtain ⟨t₁, n₁, rfl⟩ := hx
      obtain ⟨t₂, n₂, rfl⟩ := hy
      exact ⟨t₁ + t₂, n₁ + n₂, by rw [map_add, add_tmul]; abel⟩
    | tmul n x =>
      refine ⟨n ⊗ₜ ⟨_, hdec x⟩, ε x • n, ?_⟩
      change _ = n ⊗ₜ (x - ε x • e) + _
      rw [tmul_sub, tmul_smul, smul_tmul', sub_add_cancel]
  -- the quotient `Y`
  have hπs : Function.Surjective π := by
    rw [← LinearMap.range_eq_top]
    have h1 := hπ.stable_map (L := ⊤)
      ⟨fun _ _ _ => trivial, fun _ _ _ => trivial, fun _ _ _ => trivial⟩
    rw [Submodule.map_top] at h1
    exact (hNs _ h1).resolve_left fun h => hπ0 (LinearMap.range_eq_bot.mp h)
  have hZ := hJ.stable_map hπ.stable_ker
  set Z := (LinearMap.ker π).map J
  have hmk := quot_intertwines hZ
  set υ := (σ.tensor ρ hs hd hl).quot hZ
  obtain ⟨α, hα, hαπ⟩ := hπ.exists_factor hπs (hJ.comp hmk) fun t ht => by
    rw [LinearMap.mem_ker, LinearMap.comp_apply, ← LinearMap.mem_ker, Submodule.ker_mkQ]
    exact ⟨t, ht, rfl⟩
  have hαi : Function.Injective α := by
    refine (injective_iff_map_eq_zero α).mpr fun n h => ?_
    obtain ⟨t, rfl⟩ := hπs n
    rw [hαπ, LinearMap.comp_apply, ← LinearMap.mem_ker, Submodule.ker_mkQ] at h
    obtain ⟨t', ht', h1⟩ := h
    rw [← hJi h1]; exact ht'
  obtain ⟨p, hp, hpu⟩ := hmk.exists_factor Z.mkQ_surjective hui fun t ht => by
    rw [Submodule.ker_mkQ] at ht
    obtain ⟨t', -, rfl⟩ := ht
    exact huJ t'
  have hker : ∀ y, p y = 0 → y ∈ LinearMap.range α := fun y hy => by
    obtain ⟨t, rfl⟩ := Z.mkQ_surjective y
    obtain ⟨t', n, rfl⟩ := hdecN t
    rw [hpu, map_add, huJ, zero_add, hu, hεe, one_smul] at hy
    exact ⟨π t', by rw [hαπ, hy, zero_tmul, add_zero]; rfl⟩
  -- the second copy of `N`
  set y₀ := Z.mkQ (n₀ ⊗ₜ e) with hy₀
  have hpy : p y₀ = n₀ := by rw [hpu, hu, hεe, one_smul]
  have hy0 : y₀ ≠ 0 := fun h => hn0 (by rw [← hpy, h, map_zero])
  have hyP : υ.P ν y₀ = y₀ := by
    have h := tensor_P_self hs hd hl hn.P_v he
    rw [add_zero] at h
    rw [hy₀, ← hmk.P, h]
  have hyE : ∀ i, υ.E i y₀ = 0 := fun i => by
    have h1 : υ.E i y₀ = α (π (n₀ ⊗ₜ ⟨ρ.E i e, hE i⟩)) := by
      rw [hαπ, hy₀, ← hmk.E, tensor_E, hn.E_v, zero_tmul, zero_add]; rfl
    have h2 : υ.P (ν + root a i) (υ.E i y₀) = υ.E i y₀ := by
      have h := LinearMap.congr_fun (υ.E_P i ν) y₀
      rw [Module.End.mul_apply, Module.End.mul_apply, hyP] at h
      exact h.symm
    rw [h1, ← hα.P] at h2
    rw [h1, eq_zero_of_above hht hn i (hαi h2), map_zero]
  have hY₀ := stable_span υ hyP hyE
  have hh := restrict_isHighest hyP hyE
  set Y₀ := Submodule.span K (Set.range (υ.word y₀))
  have hyY : y₀ ∈ Y₀ := Submodule.subset_span ⟨[], rfl⟩
  have hh0 : (⟨y₀, hyY⟩ : Y₀) ≠ 0 := fun h => hy0 (congrArg Subtype.val h)
  have hY₀I : (υ.restrict hY₀).Irr := by
    refine ⟨fun L hL => ?_, ν, _, hh0, hh⟩
    by_cases hLb : L = ⊥
    · exact Or.inl hLb
    obtain ⟨κ, w, hwL, hw0, hwP, hwE⟩ := exists_primitive hht hL hLb
    have hw0' : (w : N ⊗[K] E ⧸ Z) ≠ 0 := fun h => hw0 (Subtype.ext h)
    have hwP' : υ.P κ w = w := congrArg Subtype.val hwP
    have hwE' : ∀ i, υ.E i w = 0 := fun i => congrArg Subtype.val (hwE i)
    have hκ : κ = ν := by
      by_cases hpw : p w = 0
      · obtain ⟨n, hn'⟩ := hker _ hpw
        refine prim_weight_eq hht hNs hn hn0 (x := n) (hαi ?_) (fun i => hαi ?_) fun h => hw0' ?_
        · rw [hα.P, hn', hwP']
        · rw [hα.E, hn', hwE', map_zero]
        · rw [← hn', h, map_zero]
      · exact prim_weight_eq hht hNs hn hn0 (by rw [← hp.P, hwP'])
          (fun i => by rw [← hp.E, hwE', map_zero]) hpw
    subst hκ
    obtain ⟨k, hk⟩ := smul_of_highest hht hh hwP
    have hk0 : k ≠ 0 := by rintro rfl; exact hw0 (by rw [hk, zero_smul])
    refine Or.inr (eq_top_of_generator hh hL ?_)
    have : (⟨y₀, hyY⟩ : Y₀) = k⁻¹ • w := by rw [hk, smul_smul, inv_mul_cancel₀ hk0, one_smul]
    rw [this]; exact L.smul_mem _ hwL
  have htop : LinearMap.range α ⊔ LinearMap.range Y₀.subtype = ⊤ := by
    rw [Submodule.range_subtype]
    have h1 : υ.Stable (LinearMap.range α) := by
      have h1 := hα.stable_map (L := ⊤)
        ⟨fun _ _ _ => trivial, fun _ _ _ => trivial, fun _ _ _ => trivial⟩
      rwa [Submodule.map_top] at h1
    have h2 := (hNs _ (hp.stable_map (h1.sup hY₀))).resolve_left fun h => hn0
      ((Submodule.mem_bot K).mp (h ▸ ⟨y₀, Submodule.mem_sup_right hyY, hpy⟩))
    refine eq_top_iff.mpr fun y _ => ?_
    obtain ⟨r, hr, hry⟩ := h2 ▸ Submodule.mem_top (x := p y)
    have h3 := Submodule.mem_sup_left (T := Y₀) (hker (y - r) (by rw [map_sub, hry, sub_self]))
    rw [← sub_add_cancel y r]
    exact Submodule.add_mem _ h3 hr
  -- the map `E → D ⊗ Y`
  obtain ⟨D, _, _, δ, hD, -, c, hc0, hc⟩ := H3 (σ := σ) ⟨hNs, ν, n₀, hn0, hn⟩
  have hDY : (δ.tensor υ hs hd hl).Reducible :=
    reducible_of_two (Intertwines.map hs hd hl Intertwines.id hα)
      (Intertwines.map hs hd hl Intertwines.id hY₀.intertwines)
      (H1 hD ⟨hNs, ν, n₀, hn0, hn⟩) (H1 hD hY₀I) (range_map_sup htop)
  have hj := ((tmul_intertwines (τ := ρ) hs hd hl hc).comp (intertwines_assoc hs hd hl)).comp
    (Intertwines.map hs hd hl (Intertwines.id (ρ := δ)) hmk)
  set j := TensorProduct.map (LinearMap.id : D →ₗ[K] D) Z.mkQ ∘ₗ
    (TensorProduct.assoc K D N E).toLinearMap ∘ₗ TensorProduct.mk K (D ⊗[K] N) E c with hjdef
  have hjc : ∀ x φ, coefR (j x) φ = Z.mkQ (coefR c φ ⊗ₜ x) := fun x φ => by
    change TensorProduct.lid K _ (φ.rTensor _ (TensorProduct.map (LinearMap.id : D →ₗ[K] D) Z.mkQ
      (TensorProduct.assoc K D N E (c ⊗ₜ x)))) = _
    rw [coefR_apply]
    clear hjdef hj hc hc0
    induction c using TensorProduct.induction_on with
    | zero => simp
    | tmul y n =>
      rw [assoc_tmul, map_tmul, LinearMap.rTensor_tmul, LinearMap.rTensor_tmul, lid_tmul, lid_tmul,
        ← smul_tmul', map_smul]; rfl
    | add y z hy hz => simp only [add_tmul, map_add] at hy hz ⊢; rw [hy, hz]
  have hjS : ¬ S ≤ LinearMap.ker j := fun h => hπ0 <| by
    refine TensorProduct.ext' fun n s => ?_
    obtain ⟨φ, rfl⟩ := (range_coefR hs hd hl hc hc0 hNs) ▸ Submodule.mem_top (x := n)
    have h1 := hjc s φ
    rw [LinearMap.mem_ker.mp (h s.2)] at h1
    refine hαi ?_
    rw [hαπ, LinearMap.zero_apply, map_zero]
    refine Eq.trans h1.symm ?_
    rw [coefR_apply, map_zero, map_zero]
  have hSX := (le_or_disjoint hS hj.stable_ker hI.1).resolve_left hjS
  by_cases hX : LinearMap.ker j = ⊥
  · obtain ⟨C, hC, hcompl⟩ := hj.reducible (LinearMap.ker_eq_bot.mp hX) hDY S hS
    obtain ⟨s, hsS, x, hx, hsx⟩ := Submodule.mem_sup.mp
      (hcompl.sup_eq_top ▸ Submodule.mem_top (x := e))
    refine ⟨s, hsS, fun i => ?_⟩
    have h1 : ρ.E i (e - s) ∈ S ⊓ C := by
      refine ⟨by rw [map_sub]; exact S.sub_mem (hE i) (hS.E i s hsS), ?_⟩
      rw [← hsx, add_sub_cancel_left]; exact hC.E i x hx
    rwa [hcompl.inf_eq_bot, Submodule.mem_bot] at h1
  · obtain ⟨x, hx, hx0⟩ := (Submodule.ne_bot_iff _).mp hX
    have hk0 : ε x ≠ 0 := fun h => hx0 <| by
      have h1 := hdec x
      rw [h, zero_smul, sub_zero] at h1
      exact (Submodule.mem_bot K).mp (hSX ▸ ⟨h1, hx⟩)
    refine ⟨-((ε x)⁻¹ • (x - ε x • e)), S.neg_mem (S.smul_mem _ (hdec x)), fun i => ?_⟩
    have h1 : e - -((ε x)⁻¹ • (x - ε x • e)) = (ε x)⁻¹ • x := by
      rw [smul_sub, smul_smul, inv_mul_cancel₀ hk0, one_smul]; abel
    have h2 : ρ.E i x ∈ S ⊓ LinearMap.ker j := by
      refine ⟨?_, hj.stable_ker.E i x hx⟩
      have h3 := hdec (ρ.E i x)
      rwa [hεE, zero_smul, sub_zero] at h3
    rw [hSX, Submodule.mem_bot] at h2
    rw [h1, map_smul, h2, smul_zero]

/-- `exists_split_vector` in any module that contains `S` and `e`. -/
theorem exists_split_vector' {E : Type u} [AddCommGroup E] [Module K E]
    {ρ : QWt q a d (Module.End K E)} {S : Submodule K E} (hS : ρ.Stable S)
    (hI : (ρ.restrict hS).Irr) {e : E} (he : ρ.P 0 e = e) (hE : ∀ i, ρ.E i e ∈ S)
    (hF : ∀ i, ρ.F i e ∈ S) : ∃ s ∈ S, ∀ i, ρ.E i (e - s) = 0 := by
  have hst : ρ.Stable (S ⊔ Submodule.span K {e}) := by
    have key : ∀ T : Module.End K E, (∀ s ∈ S, T s ∈ S) → T e ∈ S ⊔ Submodule.span K {e} →
        ∀ x ∈ S ⊔ Submodule.span K {e}, T x ∈ S ⊔ Submodule.span K {e} := by
      intro T hT he x hx
      obtain ⟨s, hs, y, hy, rfl⟩ := Submodule.mem_sup.mp hx
      obtain ⟨k, rfl⟩ := Submodule.mem_span_singleton.mp hy
      rw [map_add, map_smul]
      exact Submodule.add_mem _ (Submodule.mem_sup_left (hT s hs)) (Submodule.smul_mem _ _ he)
    refine ⟨fun i => key _ (hS.E i) (Submodule.mem_sup_left (hE i)),
      fun i => key _ (hS.F i) (Submodule.mem_sup_left (hF i)), fun μ => key _ (hS.P μ) ?_⟩
    rw [← he, ← Module.End.mul_apply, ρ.P_mul]
    split_ifs with h
    · rw [h, he]; exact Submodule.mem_sup_right (Submodule.mem_span_singleton_self e)
    · exact Submodule.zero_mem _
  set E₁ := S ⊔ Submodule.span K {e}
  have hSE : S ≤ E₁ := le_sup_left
  have heE : e ∈ E₁ := Submodule.mem_sup_right (Submodule.mem_span_singleton_self e)
  have hS₁ := hst.comap hS
  have hinc : Intertwines (ρ.restrict hS) (ρ.restrict hst) (Submodule.inclusion hSE) :=
    ⟨fun _ _ => rfl, fun _ _ => rfl, fun _ _ => rfl⟩
  have hI₁ : ((ρ.restrict hst).restrict hS₁).Irr := by
    refine hI.map (f := (Submodule.inclusion hSE).codRestrict _ fun x => x.2)
      ⟨fun _ _ => rfl, fun _ _ => rfl, fun _ _ => rfl⟩ ⟨fun x y h => ?_, fun y => ?_⟩
    · exact Subtype.ext (congrArg (fun z : S.comap E₁.subtype => ((z : E₁) : E)) h)
    · exact ⟨⟨_, y.2⟩, rfl⟩
  obtain ⟨s, hs', h⟩ := exists_split_vector hht hs hd hl H1 H2 H3 hS₁ hI₁ (e := ⟨e, heE⟩)
    (Subtype.ext he) hE hF fun x => by
      obtain ⟨s, hs, y, hy, hx⟩ := Submodule.mem_sup.mp x.2
      obtain ⟨k, rfl⟩ := Submodule.mem_span_singleton.mp hy
      exact ⟨k, by
        change (x : E) - k • e ∈ S
        rw [← hx, add_sub_cancel_right]; exact hs⟩
  exact ⟨s, hs', fun i => congrArg Subtype.val (h i)⟩

variable (hgen : ∀ (i : I) (m : ℤ), m ≠ 0 → qIntZ (q ^ d i) m ≠ 0)
include hgen

/-- **Extensions of the trivial module by a completely reducible module split.** -/
theorem exists_split_vector_reducible {E : Type u} [AddCommGroup E] [Module K E]
    [FiniteDimensional K E] {ρ : QWt q a d (Module.End K E)} {R : Submodule K E} (hR : ρ.Stable R)
    (hRr : (ρ.restrict hR).Reducible) {e : E} (he : ρ.P 0 e = e) (hE : ∀ i, ρ.E i e ∈ R)
    (hF : ∀ i, ρ.F i e ∈ R) : ∃ r ∈ R, ρ.Invt (e - r) := by
  obtain ⟨C, ⟨hC, hCR, r, hr, hr0, hrE, hrF⟩, hmin⟩ := (wellFounded_lt (α := Submodule K E)).has_min
    {C | ρ.Stable C ∧ C ≤ R ∧ ∃ r ∈ R, ρ.P 0 r = r ∧ (∀ i, ρ.E i (e - r) ∈ C) ∧
      ∀ i, ρ.F i (e - r) ∈ C}
    ⟨R, hR, le_rfl, 0, R.zero_mem, map_zero _, fun i => by rw [sub_zero]; exact hE i,
      fun i => by rw [sub_zero]; exact hF i⟩
  have he' : ρ.P 0 (e - r) = e - r := by rw [map_sub, he, hr0]
  by_cases hC0 : C = ⊥
  · subst hC0
    exact ⟨r, hr, he', fun i => (Submodule.mem_bot K).mp (hrE i),
      fun i => (Submodule.mem_bot K).mp (hrF i)⟩
  exfalso
  have hred : ∀ {L : Submodule K E} (hL : ρ.Stable L), L ≤ R → (ρ.restrict hL).Reducible :=
    fun hL h => Intertwines.reducible (f := Submodule.inclusion h)
      ⟨fun _ _ => rfl, fun _ _ => rfl, fun _ _ => rfl⟩ (Submodule.inclusion_injective h) hRr
  obtain ⟨κ, w, hwC, hw0, hw, hwE⟩ := exists_primitive hht hC hC0
  have hS := stable_span ρ hw hwE
  have hh := restrict_isHighest hw hwE
  set S := Submodule.span K (Set.range (ρ.word w))
  have hwS : w ∈ S := Submodule.subset_span ⟨[], rfl⟩
  have hSC : S ≤ C := by
    rw [Submodule.span_le]
    rintro _ ⟨l, rfl⟩
    induction l with
    | nil => exact hwC
    | cons i l ih => exact hC.F i _ ih
  have hSI : (ρ.restrict hS).Irr :=
    ⟨(hred hS (hSC.trans hCR)).isSimple hht hh, κ, _, fun h => hw0 (congrArg Subtype.val h), hh⟩
  obtain ⟨C₀, hC₀, hc⟩ := hred hC hCR _ (hC.comap hS)
  have hC' := Stable.map_subtype hC hC₀
  set C' := C₀.map C.subtype
  have hC'C : C' ≤ C := Submodule.map_subtype_le _ _
  have hdisj : ∀ x ∈ S, x ∈ C' → x = 0 := by
    rintro _ hx ⟨y, hy, rfl⟩
    have h : y ∈ S.comap C.subtype ⊓ C₀ := ⟨hx, hy⟩
    rw [hc.inf_eq_bot, Submodule.mem_bot] at h
    rw [h]; rfl
  have hsum : ∀ x ∈ C, ∃ s ∈ S, x - s ∈ C' := fun x hx => by
    obtain ⟨s, hs, y, hy, h⟩ := Submodule.mem_sup.mp
      (hc.sup_eq_top ▸ Submodule.mem_top (x := (⟨x, hx⟩ : C)))
    refine ⟨s, hs, y, hy, ?_⟩
    have h1 : (s : E) + y = x := congrArg Subtype.val h
    rw [← h1, add_sub_cancel_left]; rfl
  have hmk := quot_intertwines hC'
  have hS' := hmk.stable_map hS
  have hSI' : ((ρ.quot hC').restrict hS').Irr := by
    refine hSI.map (hmk.restrict hS hS' fun x hx => ⟨x, hx, rfl⟩) ⟨?_, ?_⟩
    · refine (injective_iff_map_eq_zero _).mpr fun x hx => Subtype.ext (hdisj _ x.2 ?_)
      exact (Submodule.Quotient.mk_eq_zero C').mp (congrArg Subtype.val hx)
    · rintro ⟨_, x, hx, rfl⟩
      exact ⟨⟨x, hx⟩, rfl⟩
  have hmem : ∀ x ∈ C, C'.mkQ x ∈ S.map C'.mkQ := fun x hx => by
    obtain ⟨s, hs, h⟩ := hsum x hx
    exact ⟨s, hs, ((Submodule.Quotient.eq C').mpr h).symm⟩
  obtain ⟨_, ⟨s, hsS, rfl⟩, hsE⟩ := exists_split_vector' hht hs hd hl H1 H2 H3 hS' hSI'
    (e := C'.mkQ (e - r)) (by rw [← hmk.P, he'])
    (fun i => by rw [← hmk.E]; exact hmem _ (hrE i)) fun i => by
      rw [← hmk.F]; exact hmem _ (hrF i)
  have hinv : (ρ.quot hC').Invt (C'.mkQ (e - r - ρ.P 0 s)) := by
    have hP : ρ.P 0 (e - r - ρ.P 0 s) = e - r - ρ.P 0 s := by
      rw [map_sub, he', ← Module.End.mul_apply, ρ.P_mul, if_pos rfl]
    refine invt_of_prim hht hd (fun i m hm => (hgen i m hm).isUnit) (by rw [← hmk.P, hP]) fun i => ?_
    have h1 : e - r - ρ.P 0 s = ρ.P 0 (e - r - s) := by rw [map_sub, he']
    have h2 := LinearMap.congr_fun ((ρ.quot hC').E_P i 0) (C'.mkQ (e - r - s))
    rw [Module.End.mul_apply, Module.End.mul_apply] at h2
    rw [h1, hmk.P, h2, map_sub, hsE, map_zero]
  refine hmin C' ⟨hC', hC'C.trans hCR, r + ρ.P 0 s,
    R.add_mem hr (hCR (hSC (hS.P 0 s hsS))), ?_, fun i => ?_, fun i => ?_⟩ ?_
  · rw [map_add, hr0, ← Module.End.mul_apply, ρ.P_mul, if_pos rfl]
  · rw [← sub_sub, ← Submodule.Quotient.mk_eq_zero, ← Submodule.mkQ_apply, hmk.E, hinv.E]
  · rw [← sub_sub, ← Submodule.Quotient.mk_eq_zero, ← Submodule.mkQ_apply, hmk.F, hinv.F]
  · exact lt_of_le_of_ne hC'C fun h => hw0 (hdisj w hwS (h ▸ hwC))

/-- A highest-weight module cannot be an extension of one simple module by another. -/
lemma false_of_length_two {V : Type u} [AddCommGroup V] [Module K V]
    {ρ : QWt q a d (Module.End K V)} {lam : I → ℤ} {v : V} (hv : ρ.IsHighest lam v)
    {S : Submodule K V} (hS : ρ.Stable S) (hSI : (ρ.restrict hS).Irr) (hvS : v ∉ S)
    (hQI : (ρ.quot hS).Irr) : False := by
  haveI := hv.finiteDimensional hht
  obtain ⟨D, _, _, δ, hD, ⟨c, hc0, hc⟩, -⟩ := H3 hQI
  haveI : FiniteDimensional K D := by
    obtain ⟨-, _, _, -, h⟩ := hD
    exact h.finiteDimensional hht
  have hq := quot_intertwines hS
  have hg := Intertwines.map hs hd hl hq (Intertwines.id (ρ := δ))
  set g := TensorProduct.map S.mkQ (LinearMap.id : D →ₗ[K] D)
  have hgs : Function.Surjective g := TensorProduct.map_surjective S.mkQ_surjective
    Function.surjective_id
  have hker : ∀ t, g t = 0 → ∃ t', TensorProduct.map S.subtype (LinearMap.id : D →ₗ[K] D) t' = t :=
    fun t ht => (rTensor_exact D (LinearMap.exact_subtype_mkQ S) S.mkQ_surjective t).mp ht
  have hk := Intertwines.map hs hd hl hS.intertwines (Intertwines.id (ρ := δ))
  have hR := hg.stable_ker
  have hRr : ((ρ.tensor δ hs hd hl).restrict hR).Reducible := by
    have h0 : ∀ t, TensorProduct.map S.subtype (LinearMap.id : D →ₗ[K] D) t ∈ LinearMap.ker g :=
      fun t => (rTensor_exact D (LinearMap.exact_subtype_mkQ S) S.mkQ_surjective _).mpr ⟨t, rfl⟩
    refine Intertwines.reducible_of_surjective
      (f := (TensorProduct.map S.subtype (LinearMap.id : D →ₗ[K] D)).codRestrict _ h0)
      ⟨fun i t => Subtype.ext (hk.E i t), fun i t => Subtype.ext (hk.F i t),
        fun i t => Subtype.ext (hk.P i t)⟩ ?_ (H1 hSI hD)
    rintro ⟨t, ht⟩
    obtain ⟨t', rfl⟩ := hker t ht
    exact ⟨t', rfl⟩
  obtain ⟨t, ht⟩ := hgs c
  have hge : g ((ρ.tensor δ hs hd hl).P 0 t) = c := by rw [hg.P, ht, hc.P]
  obtain ⟨r, hr, hω⟩ := exists_split_vector_reducible hht hs hd hl H1 H2 H3 hgen hR hRr
    (e := (ρ.tensor δ hs hd hl).P 0 t) (by rw [← Module.End.mul_apply, QWt.P_mul, if_pos rfl])
    (fun i => by rw [LinearMap.mem_ker, hg.E, hge, hc.E])
    (fun i => by rw [LinearMap.mem_ker, hg.F, hge, hc.F])
  set ω := (ρ.tensor δ hs hd hl).P 0 t - r
  have hgω : S.mkQ.rTensor D ω = c := by
    change g ω = c
    rw [map_sub, hge, LinearMap.mem_ker.mp hr, sub_zero]
  have hB := stable_coefL hs hd hl hω
  obtain ⟨φ, hφ⟩ := (range_coefL hs hd hl hc hc0 hQI.1) ▸ Submodule.mem_top (x := S.mkQ v)
  have hb : ρ.P lam (coefL ω φ) ∈ LinearMap.range (coefL ω) := hB.P lam _ ⟨φ, rfl⟩
  obtain ⟨k, hk'⟩ := smul_of_highest hht hv (x := ρ.P lam (coefL ω φ)) (by
    rw [← Module.End.mul_apply, ρ.P_mul, if_pos rfl])
  have hqb : S.mkQ (ρ.P lam (coefL ω φ)) = S.mkQ v := by
    rw [hq.P, coefL_map, hgω, hφ, ← hq.P, hv.P_v]
  have hk0 : k ≠ 0 := by
    rintro rfl
    rw [hk', zero_smul, map_zero] at hqb
    exact hvS ((Submodule.Quotient.mk_eq_zero S).mp hqb.symm)
  have hBt : LinearMap.range (coefL ω) = ⊤ := by
    refine eq_top_of_generator hv hB ?_
    have : v = k⁻¹ • ρ.P lam (coefL ω φ) := by rw [hk', smul_smul, inv_mul_cancel₀ hk0, one_smul]
    rw [this]; exact Submodule.smul_mem _ _ hb
  have h1 := LinearMap.finrank_range_le (coefL ω)
  have h2 := LinearMap.finrank_range_le (coefR c)
  rw [hBt, finrank_top, Subspace.dual_finrank_eq] at h1
  rw [range_coefR hs hd hl hc hc0 hD.1, finrank_top, Subspace.dual_finrank_eq] at h2
  have h3 := S.finrank_quotient_add_finrank
  have h4 : 0 < Module.finrank K S := by
    obtain ⟨-, _, x, hx, -⟩ := hSI
    haveI : Nontrivial S := ⟨x, 0, hx⟩
    exact Module.finrank_pos
  omega

/-- **Highest-weight modules are simple.** -/
theorem isSimple_of_inputs {V : Type u} [AddCommGroup V] [Module K V]
    {ρ : QWt q a d (Module.End K V)} {lam : I → ℤ} {v : V} (hv : ρ.IsHighest lam v) :
    ρ.IsSimple := by
  haveI := hv.finiteDimensional hht
  have htop : ∀ {L : Submodule K V}, ρ.Stable L → v ∈ L → L = ⊤ := fun hL h =>
    eq_top_of_generator hv hL h
  have hbot : ρ.Stable (⊥ : Submodule K V) := by
    refine ⟨fun i x hx => ?_, fun i x hx => ?_, fun i x hx => ?_⟩ <;>
      rw [Submodule.mem_bot] at hx ⊢ <;> rw [hx, map_zero]
  by_cases hv0 : v = 0
  · intro L _
    have h : (⊥ : Submodule K V) = ⊤ := htop hbot (hv0 ▸ Submodule.zero_mem _)
    exact Or.inl (eq_bot_iff.mpr (h ▸ le_top))
  obtain ⟨R, ⟨hR, hvR⟩, hmax⟩ := (wellFounded_gt (α := Submodule K V)).has_min
    {L | ρ.Stable L ∧ v ∉ L} ⟨⊥, hbot, fun h => hv0 ((Submodule.mem_bot K).mp h)⟩
  have hmax' : ∀ {L : Submodule K V}, ρ.Stable L → R ≤ L → L = R ∨ L = ⊤ := fun {L} hL h => by
    by_cases hvL : v ∈ L
    · exact Or.inr (htop hL hvL)
    · exact Or.inl (by_contra fun hne => hmax L ⟨hL, hvL⟩ (lt_of_le_of_ne h (Ne.symm hne)))
  by_cases hR0 : R = ⊥
  · intro L hL
    exact (hmax' hL (hR0 ▸ bot_le)).imp (fun h => h.trans hR0) id
  exfalso
  obtain ⟨R', ⟨hR', hlt⟩, hmaxR⟩ := (wellFounded_gt (α := Submodule K V)).has_min
    {L | ρ.Stable L ∧ L < R} ⟨⊥, hbot, bot_lt_iff_ne_bot.mpr hR0⟩
  have hmk := quot_intertwines hR'
  have hS := hmk.stable_map hR
  have hvhw := hv.map hmk R'.mkQ_surjective
  have hmemR : ∀ x, R'.mkQ x ∈ R.map R'.mkQ → x ∈ R := by
    rintro x ⟨y, hy, h⟩
    have h1 := (Submodule.Quotient.eq R').mp h
    have : x = y - (y - x) := by abel
    rw [this]; exact R.sub_mem hy (hlt.le h1)
  have hvS : R'.mkQ v ∉ R.map R'.mkQ := fun h => hvR (hmemR v h)
  have hSs : ((ρ.quot hR').restrict hS).IsSimple := by
    intro L hL
    have hL₁ := hmk.stable_comap (Stable.map_subtype hS hL)
    set L₁ := (L.map (R.map R'.mkQ).subtype).comap R'.mkQ
    have hle : R' ≤ L₁ := fun x hx => ⟨0, L.zero_mem, by
      rw [map_zero]; exact ((Submodule.Quotient.mk_eq_zero R').mpr hx).symm⟩
    have hle' : L₁ ≤ R := by
      rintro x ⟨y, -, hy⟩
      exact hmemR x (hy ▸ y.2)
    rcases eq_or_lt_of_le hle' with h | h
    · refine Or.inr (eq_top_iff.mpr fun y _ => ?_)
      obtain ⟨x, hx, hxy⟩ := y.2
      obtain ⟨z, hz, hzx⟩ : x ∈ L₁ := h ▸ hx
      rwa [← Subtype.ext (hzx.trans hxy)]
    · have h1 : L₁ = R' := by_contra fun hne =>
        hmaxR L₁ ⟨hL₁, h⟩ (lt_of_le_of_ne hle (Ne.symm hne))
      refine Or.inl (eq_bot_iff.mpr fun y hy => ?_)
      obtain ⟨x, -, hxy⟩ := y.2
      have h2 : x ∈ L₁ := ⟨y, hy, hxy.symm⟩
      rw [h1] at h2
      refine (Submodule.mem_bot K).mpr (Subtype.ext (hxy.symm.trans ?_))
      exact (Submodule.Quotient.mk_eq_zero R').mpr h2
  have hS0 : R.map R'.mkQ ≠ ⊥ := fun h => hlt.not_ge fun x hx =>
    (Submodule.Quotient.mk_eq_zero R').mp ((Submodule.mem_bot K).mp (h ▸ ⟨x, hx, rfl⟩))
  have hSI : ((ρ.quot hR').restrict hS).Irr := by
    refine ⟨hSs, ?_⟩
    obtain ⟨κ, w, hwS, hw0, hw, hwE⟩ := exists_primitive hht hS hS0
    have hw' : ((ρ.quot hR').restrict hS).P κ ⟨w, hwS⟩ = ⟨w, hwS⟩ := Subtype.ext hw
    have hwE' : ∀ i, ((ρ.quot hR').restrict hS).E i ⟨w, hwS⟩ = 0 := fun i => Subtype.ext (hwE i)
    refine ⟨κ, ⟨w, hwS⟩, fun h => hw0 (congrArg Subtype.val h), hw', hwE', ?_⟩
    refine (hSs _ (stable_span _ hw' hwE')).resolve_left fun h => ?_
    have h1 : (⟨w, hwS⟩ : R.map R'.mkQ) ∈ Submodule.span K
      (Set.range (((ρ.quot hR').restrict hS).word ⟨w, hwS⟩)) := Submodule.subset_span ⟨[], rfl⟩
    rw [h, Submodule.mem_bot] at h1
    exact hw0 (congrArg Subtype.val h1)
  have hq := quot_intertwines hS
  refine false_of_length_two hht hs hd hl H1 H2 H3 hgen hvhw hS hSI hvS
    ⟨fun L hL => ?_, lam, (R.map R'.mkQ).mkQ (R'.mkQ v),
      fun h => hvS ((Submodule.Quotient.mk_eq_zero _).mp h),
      hvhw.map hq (Submodule.mkQ_surjective _)⟩
  have hL₁ := hmk.stable_comap (hq.stable_comap hL)
  rcases hmax' hL₁ fun x hx => by
      change (R.map R'.mkQ).mkQ (R'.mkQ x) ∈ L
      have h0 : (R.map R'.mkQ).mkQ (R'.mkQ x) = 0 :=
        (Submodule.Quotient.mk_eq_zero _).mpr (Submodule.mem_map_of_mem hx)
      rw [h0]
      exact L.zero_mem with h | h
  · refine Or.inl (eq_bot_iff.mpr fun y hy => ?_)
    obtain ⟨z, rfl⟩ := Submodule.mkQ_surjective _ y
    obtain ⟨x, rfl⟩ := R'.mkQ_surjective z
    have h1 : x ∈ R := h ▸ hy
    exact (Submodule.mem_bot K).mpr ((Submodule.Quotient.mk_eq_zero _).mpr ⟨x, h1, rfl⟩)
  · refine Or.inr (eq_top_iff.mpr fun y _ => ?_)
    obtain ⟨z, rfl⟩ := Submodule.mkQ_surjective _ y
    obtain ⟨x, rfl⟩ := R'.mkQ_surjective z
    have h1 : x ∈ (L.comap (R.map R'.mkQ).mkQ).comap R'.mkQ := h ▸ Submodule.mem_top
    exact h1

end Main

end QWt

end QuantumWeight
