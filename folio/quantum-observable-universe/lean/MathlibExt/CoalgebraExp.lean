import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Flat.Basic
import MathlibExt.ColorBialgebra
import MathlibExt.MilnorMoore

/-!
# Exponentials that are maps of coalgebras

* `Convolution.exp_add`: the convolution exponential of a sum of two commuting maps.
* `Convolution.exp_comp`: the exponential commutes with composition with a map of coalgebras.
* `Coalgebra.injective_of_primitive`: a map of coalgebras that is injective on the primitive
  elements is injective, if the source is connected.
* `IsColorBialgebra.comul_exp`: from a graded cocommutative coalgebra to a graded cocommutative
  bialgebra, the exponential of a map with primitive values is a map of coalgebras.
* `IsColorBialgebra.bijective_of_logId`: let `f : C → D` be a map of connected coalgebras, `H` a
  bialgebra and `φ : C ≃ H` an isomorphism of coalgebras. If the logarithm of the identity of `H`
  extends along `f` to a map `D → H` with primitive values that is injective on the primitive
  elements of `D`, then `f` is bijective.
-/

open Finset TensorProduct Coalgebra

namespace Convolution

open TruncExpLog

section Add

variable {k C A : Type*} [CommRing k] [Algebra ℚ k] [AddCommGroup C] [Module k C] [Coalgebra k C]
  [Ring A] [Algebra k A] {F : ℕ → Submodule k C}

theorem _root_.TruncExpLog.choose_mul_dpOne (i j : ℕ) :
    ((i + j).choose i : k) * dpOne k (i + j) = dpOne k i * dpOne k j := by
  have h := congrArg (Nat.cast (R := k)) (Nat.add_choose_mul_factorial_mul_factorial i j)
  push_cast at h
  have h1 := factorial_mul_dpOne (k := k) i
  have h2 := factorial_mul_dpOne (k := k) j
  have h3 := factorial_mul_dpOne (k := k) (i + j)
  rw [Nat.choose_symm_add]
  linear_combination dpOne k i * dpOne k j * h3 + dpOne k (i + j) * dpOne k i * dpOne k j * h -
    ((i + j).choose j : k) * dpOne k (i + j) * (j.factorial * dpOne k j * h1 + h2)

theorem _root_.TruncExpLog.dpOne_smul_add_pow {R : Type*} [Ring R] [Algebra k R] {a b : R}
    (hab : Commute a b) (n : ℕ) : dpOne k n • (a + b) ^ n =
      ∑ p ∈ antidiagonal n, (dpOne k p.1 • a ^ p.1) * (dpOne k p.2 • b ^ p.2) := by
  rw [hab.add_pow', smul_sum]
  refine sum_congr rfl fun p hp => ?_
  obtain rfl := mem_antidiagonal.1 hp
  rw [smul_mul_smul_comm, ← choose_mul_dpOne, mul_comm, mul_smul, Nat.cast_smul_eq_nsmul]

/-- The exponential turns sums of commuting maps into products. -/
theorem exp_add (hF : IsCoalgebraFiltration F) {a b : Convolution k C A} (ha : a ∈ vanish F 1)
    (hb : b ∈ vanish F 1) (hab : Commute a b) :
    exp hF (a + b) (add_mem ha hb) = exp hF a ha * exp hF b hb := by
  refine eq_of_vanish hF fun M => ?_
  have h1 := exp_sub_mem hF (add_mem ha hb) (le_refl M)
  have h2 := sum_mul_sum_sub_mem hF (fun n => dpOne k n • a ^ n) (fun n => dpOne k n • b ^ n)
    (fun n => Submodule.smul_mem _ _ (pow_mem_vanish hF ha n))
    (fun n => Submodule.smul_mem _ _ (pow_mem_vanish hF hb n)) M
  have e : expSum k M (a + b) = ∑ n ∈ range M, ∑ p ∈ antidiagonal n,
      (dpOne k p.1 • a ^ p.1) * (dpOne k p.2 • b ^ p.2) :=
    sum_congr rfl fun n _ => dpOne_smul_add_pow hab n
  have h3 := mul_mem_vanish_left hF (exp_sub_mem hF ha (le_refl M)) (exp hF b hb)
  have h4 := mul_mem_vanish_right hF (exp_sub_mem hF hb (Nat.le_succ M)) (expSum k M a)
  have := sub_mem (sub_mem (add_mem h1 (e ▸ h2)) h3) h4
  convert this using 1
  rw [e]
  simp only [expSum]
  noncomm_ring

end Add

section Comp

variable {k C D A : Type*} [CommRing k] [AddCommGroup C] [Module k C] [Coalgebra k C]
  [AddCommGroup D] [Module k D] [Coalgebra k D] [Ring A] [Algebra k A]

/-- Composition with a map of coalgebras is a ring map. -/
def precomp (f : C →ₗc[k] D) : Convolution k D A →ₐ[k] Convolution k C A where
  toFun y := of (lin y ∘ₗ f.toLinearMap)
  map_zero' := rfl
  map_add' _ _ := rfl
  map_one' := by
    ext x
    exact congrArg (algebraMap k A) (LinearMap.congr_fun f.counit_comp x)
  map_mul' y z := by
    ext x
    have : mulMap (lin y ∘ₗ f.toLinearMap) (lin z ∘ₗ f.toLinearMap) =
        mulMap (lin y) (lin z) ∘ₗ TensorProduct.map f.toLinearMap f.toLinearMap := by
      ext a b; rfl
    refine ((LinearMap.congr_fun this (comul x)).trans ?_).symm
    exact congrArg (mulMap (lin y) (lin z)) (LinearMap.congr_fun f.map_comp_comul x)
  commutes' r := by
    ext x
    rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one]
    exact congrArg (fun t => r • algebraMap k A t) (LinearMap.congr_fun f.counit_comp x)

@[simp] theorem precomp_apply (f : C →ₗc[k] D) (y : Convolution k D A) (x : C) :
    precomp f y x = y (f x) := rfl

variable {F : ℕ → Submodule k C} {G : ℕ → Submodule k D}

theorem precomp_mem (f : C →ₗc[k] D) (hf : ∀ n, ∀ x ∈ F n, f x ∈ G n) {y : Convolution k D A}
    {m : ℕ} (hy : y ∈ vanish G m) : precomp f y ∈ vanish F m :=
  fun n hn x hx => hy n hn (f x) (hf n x hx)

/-- The exponential commutes with composition with a map of coalgebras. -/
theorem precomp_exp [Algebra ℚ k] (hF : IsCoalgebraFiltration F) (hG : IsCoalgebraFiltration G)
    (f : C →ₗc[k] D) (hf : ∀ n, ∀ x ∈ F n, f x ∈ G n) {y : Convolution k D A}
    (hy : y ∈ vanish G 1) :
    precomp f (exp hG y hy) = exp hF (precomp f y) (precomp_mem f hf hy) := by
  refine eq_of_vanish hF fun N => ?_
  have h1 := precomp_mem f hf (exp_sub_mem hG hy (le_refl N))
  have h2 := exp_sub_mem hF (precomp_mem f hf hy) (le_refl N)
  have e : precomp f (expSum k N y) = expSum k N (precomp f y) := by simp [expSum, map_sum]
  rw [map_sub, e] at h1
  convert sub_mem h1 h2 using 1
  abel

end Comp

end Convolution

namespace Coalgebra

open Convolution

section Primitive

variable {k C D : Type*} [CommRing k] [AddCommGroup C] [Module k C] [Coalgebra k C]
  [AddCommGroup D] [Module k D] [Coalgebra k D]

variable (k) in
/-- `x` is primitive with respect to the element `e`: `Δ x = x ⊗ e + e ⊗ x`. -/
def IsPrimitive (e x : C) : Prop := comul (R := k) x = x ⊗ₜ e + e ⊗ₜ x

theorem IsPrimitive.counit_eq_zero {e x : C} (he : counit (R := k) e = 1) (h : IsPrimitive k e x) :
    counit (R := k) x = 0 := by
  have h1 := Coalgebra.rTensor_counit_comul (R := k) x
  rw [IsPrimitive] at h
  rw [h, map_add, LinearMap.rTensor_tmul, LinearMap.rTensor_tmul, he] at h1
  have h2 : (counit (R := k) x) ⊗ₜ[k] e = 0 := by simpa using h1
  have h3 := congrArg (fun t => counit (R := k) (TensorProduct.lid k C t)) h2
  simpa [he] using h3

/-- A map of coalgebras that is injective on the primitive elements is injective. The source has a
filtration that starts with the span of the group-like element `e`.

The terms of the filtration and the target are flat, so that the tensor square of the map is still
injective on the terms of the filtration. Over a field every module is flat. -/
theorem injective_of_primitive [Module.Flat k D] {F : ℕ → Submodule k C}
    (hflat : ∀ n, Module.Flat k (F n)) (hF : IsCoalgebraFiltration F) {e : C}
    (he' : counit (R := k) e = 1) (hF0 : F 0 = Submodule.span k {e}) (f : C →ₗc[k] D)
    (hf : ∀ x, IsPrimitive k e x → f x = 0 → x = 0) : Function.Injective f := by
  have heF : ∀ n, e ∈ F n := fun n =>
    hF.mono (Nat.zero_le n) (hF0 ▸ Submodule.mem_span_singleton_self e)
  have hε : ∀ x, counit (R := k) (f x) = counit (R := k) x := fun x =>
    LinearMap.congr_fun f.counit_comp x
  suffices H : ∀ n, ∀ x ∈ F n, f x = 0 → x = 0 by
    rw [injective_iff_map_eq_zero]
    intro x hx
    obtain ⟨n, hn⟩ := hF.exhaustive x
    exact H n x hn hx
  intro n
  induction n with
  | zero =>
    intro x hx hfx
    rw [hF0] at hx
    obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.1 hx
    have := hε (c • e)
    rw [hfx, map_zero, map_smul, he', smul_eq_mul, mul_one] at this
    rw [← this, zero_smul]
  | succ n ih =>
    intro x hx hfx
    let ι := TensorProduct.map (F n).subtype (F n).subtype
    have hεx : counit (R := k) x = 0 := by rw [← hε, hfx, map_zero]
    -- the components of the comultiplication
    have h1 : comul (R := k) x ∈ LinearMap.range ι ⊔ (LinearMap.range (TensorProduct.mk k C C e) ⊔
        LinearMap.range ((TensorProduct.mk k C C).flip e)) := by
      refine tensorDegree_le (fun i j hij a ha b hb => ?_) (hF.comul_mem (n + 1) x hx)
      rcases Nat.eq_zero_or_pos i with rfl | hi
      · rw [hF0] at ha
        obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.1 ha
        exact Submodule.mem_sup_right (Submodule.mem_sup_left ⟨c • b, by simp [smul_tmul]⟩)
      rcases Nat.eq_zero_or_pos j with rfl | hj
      · rw [hF0] at hb
        obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.1 hb
        exact Submodule.mem_sup_right (Submodule.mem_sup_right ⟨c • a, by simp⟩)
      · exact Submodule.mem_sup_left
          ⟨⟨a, hF.mono (by omega) ha⟩ ⊗ₜ ⟨b, hF.mono (by omega) hb⟩, rfl⟩
    obtain ⟨_, ⟨t, rfl⟩, _, h2, h3⟩ := Submodule.mem_sup.1 h1
    obtain ⟨_, ⟨a, rfl⟩, _, ⟨b, rfl⟩, rfl⟩ := Submodule.mem_sup.1 h2
    -- both outer components are `x`, up to `F n`
    let L : C ⊗[k] C →ₗ[k] C := (TensorProduct.lid k C).toLinearMap ∘ₗ (counit (R := k)).rTensor C
    let R : C ⊗[k] C →ₗ[k] C := (TensorProduct.rid k C).toLinearMap ∘ₗ (counit (R := k)).lTensor C
    have hL : L (comul x) = x := by simp [L]
    have hR : R (comul x) = x := by simp [R]
    have hLt : L (ι t) ∈ F n := by
      have : ∀ t, L (ι t) ∈ F n := fun t => by
        induction t with
        | zero => rw [map_zero, map_zero]; exact zero_mem _
        | add s t hs ht => rw [map_add, map_add]; exact add_mem hs ht
        | tmul a b => simpa [L, ι] using (F n).smul_mem _ b.2
      exact this t
    have hRt : R (ι t) ∈ F n := by
      have : ∀ t, R (ι t) ∈ F n := fun t => by
        induction t with
        | zero => rw [map_zero, map_zero]; exact zero_mem _
        | add s t hs ht => rw [map_add, map_add]; exact add_mem hs ht
        | tmul a b => simpa [R, ι] using (F n).smul_mem _ a.2
      exact this t
    have ha : a = x - L (ι t) - counit (R := k) b • e := by
      have := hL
      rw [← h3, map_add, map_add] at this
      have e1 : L (TensorProduct.mk k C C e a) = a := by simp [L, he']
      have e2 : L ((TensorProduct.mk k C C).flip e b) = counit (R := k) b • e := by simp [L]
      rw [e1, e2] at this
      rw [← this]; abel
    have hb : b = x - R (ι t) - counit (R := k) a • e := by
      have := hR
      rw [← h3, map_add, map_add] at this
      have e1 : R (TensorProduct.mk k C C e a) = counit (R := k) a • e := by simp [R]
      have e2 : R ((TensorProduct.mk k C C).flip e b) = b := by simp [R, he']
      rw [e1, e2] at this
      rw [← this]; abel
    obtain ⟨u, hu⟩ : ∃ u, comul (R := k) x - (x ⊗ₜ e + e ⊗ₜ x) = ι u := by
      refine ⟨t - (⟨e, heF n⟩ ⊗ₜ ⟨_, add_mem hLt ((F n).smul_mem (counit (R := k) b) (heF n))⟩ +
        ⟨_, add_mem hRt ((F n).smul_mem (counit (R := k) a) (heF n))⟩ ⊗ₜ ⟨e, heF n⟩), ?_⟩
      rw [map_sub, map_add]
      change _ = ι t - (e ⊗ₜ (L (ι t) + counit (R := k) b • e) +
        (R (ι t) + counit (R := k) a • e) ⊗ₜ e)
      have ha' : L (ι t) + counit (R := k) b • e = x - a := by rw [ha]; abel
      have hb' : R (ι t) + counit (R := k) a • e = x - b := by rw [hb]; abel
      rw [ha', hb', ← h3]
      change ι t + (e ⊗ₜ a + b ⊗ₜ e) - _ = _
      rw [tmul_sub, sub_tmul]; abel
    -- the map is injective on the tensor square of `F n`
    have hinj : Function.Injective (f.toLinearMap ∘ₗ (F n).subtype) := by
      rw [injective_iff_map_eq_zero]
      exact fun y hy => Subtype.ext (ih y y.2 hy)
    have hu0 : TensorProduct.map (f.toLinearMap ∘ₗ (F n).subtype) (f.toLinearMap ∘ₗ (F n).subtype)
        u = 0 := by
      rw [TensorProduct.map_comp, LinearMap.comp_apply]
      change TensorProduct.map f.toLinearMap f.toLinearMap (ι u) = 0
      rw [← hu, map_sub, map_add, TensorProduct.map_tmul, TensorProduct.map_tmul]
      have e1 : TensorProduct.map f.toLinearMap f.toLinearMap (comul (R := k) x) =
          comul (R := k) (f x) := LinearMap.congr_fun f.map_comp_comul x
      have e2 : f.toLinearMap x = 0 := hfx
      rw [e1, hfx, e2, map_zero, zero_tmul, tmul_zero, add_zero, sub_zero]
    have hu1 : u = 0 := by
      have := hflat n
      rw [← LinearMap.lTensor_comp_rTensor, LinearMap.comp_apply] at hu0
      exact (injective_iff_map_eq_zero _).1 (Module.Flat.rTensor_preserves_injective_linearMap _ hinj) _
        ((injective_iff_map_eq_zero _).1 (Module.Flat.lTensor_preserves_injective_linearMap _ hinj) _ hu0)
    refine hf x ?_ hfx
    rw [IsPrimitive, ← sub_eq_zero, hu, hu1, map_zero]

end Primitive

end Coalgebra

namespace IsColorBialgebra

open Convolution TruncExpLog

section Exp

variable {k ι C D H B : Type*} [CommRing k] [Algebra ℚ k] [AddCommMonoid ι] [DecidableEq ι]
  [Ring H] [Algebra k H] [Coalgebra k H] [Ring B] [Algebra k B] {χ : ι → ι → k}
  {𝒜 : ι → Submodule k H} [GradedAlgebra 𝒜] {T : H ⊗[k] H →ₗ[k] B}
  [AddCommGroup C] [Module k C] [Coalgebra k C] [AddCommGroup D] [Module k D] [Coalgebra k D]
  (h : IsColorBialgebra χ 𝒜 T) {G : ℕ → Submodule k D} (hG : IsCoalgebraFiltration G)
  {𝒟 : ι → Submodule k D} (hsup : ⨆ i, 𝒟 i = ⊤) {β : D ⊗[k] D →ₗ[k] D ⊗[k] D}
  (hβ : ∀ i j, ∀ a ∈ 𝒟 i, ∀ b ∈ 𝒟 j, β (a ⊗ₜ b) = χ i j • (b ⊗ₜ a))
  (hβ' : ∀ x, β (comul x) = comul (R := k) x)

omit [Algebra ℚ k] [AddCommMonoid ι] [DecidableEq ι] [Coalgebra k D] in
theorem _root_.TensorProduct.ext_of_iSup {M : Type*} [AddCommGroup M] [Module k M]
    (hsup : ⨆ i, 𝒟 i = ⊤) {f g : D ⊗[k] D →ₗ[k] M}
    (hfg : ∀ i j, ∀ a ∈ 𝒟 i, ∀ b ∈ 𝒟 j, f (a ⊗ₜ b) = g (a ⊗ₜ b)) : f = g := by
  refine TensorProduct.ext' fun a b => ?_
  have ha : a ∈ ⨆ i, 𝒟 i := hsup ▸ Submodule.mem_top
  have hb : b ∈ ⨆ i, 𝒟 i := hsup ▸ Submodule.mem_top
  refine Submodule.iSup_induction 𝒟 (motive := fun a => f (a ⊗ₜ b) = g (a ⊗ₜ b)) ha
    (fun i a ha => ?_) (by beta_reduce; rw [zero_tmul, map_zero, map_zero])
    fun x y hx hy => by beta_reduce at *; rw [add_tmul, map_add, map_add, hx, hy]
  exact Submodule.iSup_induction 𝒟 (motive := fun b => f (a ⊗ₜ b) = g (a ⊗ₜ b)) hb
    (fun j b hb => hfg i j a ha b hb) (by beta_reduce; rw [tmul_zero, map_zero, map_zero])
    fun x y hx hy => by beta_reduce at *; rw [tmul_add, map_add, map_add, hx, hy]

include h hsup hβ hβ'

omit [Algebra ℚ k] in
/-- For a map `y` of degree zero, the maps `x ↦ y x ⊗ 1` and `x ↦ 1 ⊗ y x` commute. -/
theorem commute_inl_inr {y : Convolution k D H} (hy : ∀ i, ∀ x ∈ 𝒟 i, y x ∈ 𝒜 i) :
    Commute (postcomp h.inl y) (postcomp h.inr y) := by
  have e : mulMap (lin (postcomp h.inr y)) (lin (postcomp h.inl y)) =
      mulMap (lin (postcomp h.inl y)) (lin (postcomp h.inr y)) ∘ₗ β := by
    refine TensorProduct.ext_of_iSup hsup fun i j a ha b hb => ?_
    rw [LinearMap.comp_apply, hβ i j a ha b hb, map_smul]
    change h.inr (y a) * h.inl (y b) = χ i j • (h.inl (y b) * h.inr (y a))
    rw [h.inr_mul_inl (hy i a ha) (hy j b hb), h.inl_mul_inr]
  ext x
  rw [Convolution.mul_apply, Convolution.mul_apply, e, LinearMap.comp_apply, hβ']

/-- The exponential of a map of degree zero with primitive values respects comultiplication. -/
theorem comul_exp {y : Convolution k D H} (hy : ∀ i, ∀ x ∈ 𝒟 i, y x ∈ 𝒜 i)
    (hy' : y ∈ vanish G 1) (hp : ∀ x, y x ∈ primitive k H) (x : D) :
    comul (R := k) (exp hG y hy' x) =
      TensorProduct.map (lin (exp hG y hy')) (lin (exp hG y hy')) (comul x) := by
  have e₁ : postcomp h.comulHom y = postcomp h.inl y + postcomp h.inr y := by
    ext x
    exact h.mem_primitive_iff.1 (hp x)
  have e₂ : postcomp h.comulHom (exp hG y hy') =
      postcomp h.inl (exp hG y hy') * postcomp h.inr (exp hG y hy') := by
    rw [postcomp_exp, postcomp_exp, postcomp_exp, ← exp_add hG _ _
      (h.commute_inl_inr hsup hβ hβ' hy)]
    congr 1
  apply h.injective
  have e₃ : mulMap (lin (postcomp h.inl (exp hG y hy'))) (lin (postcomp h.inr (exp hG y hy'))) =
      T ∘ₗ TensorProduct.map (lin (exp hG y hy')) (lin (exp hG y hy')) := by
    ext a b; exact h.inl_mul_inr _ _
  have := DFunLike.congr_fun e₂ x
  rw [Convolution.mul_apply, e₃] at this
  exact this

omit [Algebra ℚ k] [DecidableEq ι] [GradedAlgebra 𝒜] hsup hβ hβ' in
/-- The counit, as a map of algebras. -/
noncomputable def counitHom : H →ₐ[k] k := AlgHom.ofLinearMap counit h.counit_one h.counit_mul

omit [DecidableEq ι] [GradedAlgebra 𝒜] hsup hβ hβ' in
theorem counit_exp {y : Convolution k D H} (hy' : y ∈ vanish G 1)
    (hp : ∀ x, y x ∈ primitive k H) (x : D) :
    counit (R := k) (exp hG y hy' x) = counit (R := k) x := by
  have e₁ : postcomp h.counitHom y = 0 := by
    ext x
    exact h.counit_primitive (hp x)
  have e₂ : postcomp h.counitHom (exp hG y hy') = 1 := by
    have e₃ : exp hG (0 : Convolution k D k) (zero_mem _) = 1 := by
      ext x
      refine (series_apply hG _ _ x 1 fun n hn => ?_).trans ?_
      · obtain ⟨n, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
        rw [pow_succ, mul_zero, smul_zero]; rfl
      · rw [sum_range_one, pow_zero, dpOne_zero, one_smul]
    rw [postcomp_exp, ← e₃]
    congr 1
  exact DFunLike.congr_fun e₂ x

/-- The exponential of a map of degree zero with primitive values, as a map of coalgebras. -/
noncomputable def expHom {y : Convolution k D H} (hy : ∀ i, ∀ x ∈ 𝒟 i, y x ∈ 𝒜 i)
    (hy' : y ∈ vanish G 1) (hp : ∀ x, y x ∈ primitive k H) : D →ₗc[k] H where
  toLinearMap := lin (exp hG y hy')
  counit_comp := LinearMap.ext (h.counit_exp hG hy' hp)
  map_comp_comul := LinearMap.ext fun x => (h.comul_exp hG hsup hβ hβ' hy hy' hp x).symm

end Exp

end IsColorBialgebra

namespace Convolution

open TruncExpLog

variable {k D A : Type*} [CommRing k] [Algebra ℚ k] [AddCommGroup D] [Module k D] [Coalgebra k D]
  [Ring A] [Algebra k A] {G : ℕ → Submodule k D} (hG : IsCoalgebraFiltration G) {e : D}
  (he : comul (R := k) e = e ⊗ₜ e) (he' : counit (R := k) e = 1)

include he he' in
/-- On the primitive elements, the exponential of `y` is `y`. -/
theorem exp_apply_isPrimitive {y : Convolution k D A} (hy' : y ∈ vanish G 1) (hy : y e = 0) {x : D}
    (hx : IsPrimitive k e x) : exp hG y hy' x = y x := by
  have h1 : ∀ n, (y ^ (n + 1)) e = 0 := fun n => by
    rw [pow_succ, Convolution.mul_apply, he]
    change _ * y e = 0
    rw [hy, mul_zero]
  have h2 : ∀ n, (y ^ (n + 2)) x = 0 := fun n => by
    rw [pow_succ, Convolution.mul_apply, hx, map_add]
    change (y ^ (n + 1)) x * y e + (y ^ (n + 1)) e * y x = 0
    rw [hy, h1, mul_zero, zero_mul, add_zero]
  refine (series_apply hG _ _ x 2 fun n hn => ?_).trans ?_
  · obtain ⟨n, rfl⟩ : ∃ m, n = m + 2 := ⟨n - 2, by omega⟩
    rw [smul_apply, h2, smul_zero]
  · rw [sum_range_succ, sum_range_one, smul_apply, smul_apply, pow_zero, pow_one, one_apply,
      hx.counit_eq_zero he']; simp

end Convolution

namespace IsColorBialgebra

open Convolution

section Bijective

variable {k ι C D H B : Type*} [CommRing k] [Algebra ℚ k] [AddCommMonoid ι]
  [DecidableEq ι] [Ring H] [Algebra k H] [Coalgebra k H] [Ring B] [Algebra k B] {χ : ι → ι → k}
  {𝒜 : ι → Submodule k H} [GradedAlgebra 𝒜] {T : H ⊗[k] H →ₗ[k] B}
  [AddCommGroup C] [Module k C] [Coalgebra k C] [AddCommGroup D] [Module k D] [Coalgebra k D]
  (h : IsColorBialgebra χ 𝒜 T)
  {F : ℕ → Submodule k H} (hF : IsCoalgebraFiltration F) (hF0 : F 0 ≤ Submodule.span k {(1 : H)})
  {K : ℕ → Submodule k C} (hK : IsCoalgebraFiltration K)
  {G : ℕ → Submodule k D} (hG : IsCoalgebraFiltration G) {e : D}
  (he : comul (R := k) e = e ⊗ₜ e) (he' : counit (R := k) e = 1) (hG0 : G 0 = Submodule.span k {e})
  {𝒟 : ι → Submodule k D} (hsup : ⨆ i, 𝒟 i = ⊤) {β : D ⊗[k] D →ₗ[k] D ⊗[k] D}
  (hβ : ∀ i j, ∀ a ∈ 𝒟 i, ∀ b ∈ 𝒟 j, β (a ⊗ₜ b) = χ i j • (b ⊗ₜ a))
  (hβ' : ∀ x, β (comul x) = comul (R := k) x)

variable [Module.Flat k H] (hflat : ∀ n, Module.Flat k (G n))

include h hF hF0 hK hG he he' hG0 hsup hβ hβ' hflat in
/-- Let `f : C → D` be a map of connected coalgebras and `φ : C ≃ H` an isomorphism of coalgebras
to a bialgebra. If the logarithm of the identity of `H` extends along `f` to a map `y : D → H` with
primitive values that is injective on the primitive elements of `D`, then `f` is bijective. The
modules `H` and `G n` are flat.

The exponential of `y` is a map of coalgebras `D → H`. It is injective, since it is injective on
the primitive elements, and its composition with `f` is `φ`. -/
theorem bijective_of_logId (φ : C ≃ₗc[k] H) (hφ : ∀ n, ∀ x ∈ K n, φ x ∈ F n) (f : C →ₗc[k] D)
    (hf : ∀ n, ∀ x ∈ K n, f x ∈ G n) (y : D →ₗ[k] H) (hy : ∀ i, ∀ x ∈ 𝒟 i, y x ∈ 𝒜 i)
    (hy0 : y e = 0) (hp : ∀ x, y x ∈ primitive k H)
    (hyf : ∀ x, y (f x) = h.logId hF hF0 (φ x))
    (hinj : ∀ x, IsPrimitive k e x → y x = 0 → x = 0) : Function.Bijective f := by
  have hy' : (of y : Convolution k D H) ∈ vanish G 1 := fun n hn x hx => by
    obtain rfl : n = 0 := by omega
    rw [hG0] at hx
    obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.1 hx
    change y (c • e) = 0
    rw [map_smul, hy0, smul_zero]
  let g : D →ₗc[k] H := h.expHom hG hsup hβ hβ' (y := of y) hy hy' hp
  have hg : Function.Injective g := injective_of_primitive hflat hG he' hG0 g fun x hx hgx =>
    hinj x hx ((exp_apply_isPrimitive hG he he' hy' hy0 hx).symm.trans hgx)
  have hgf : ∀ x, g (f x) = φ x := fun x => by
    have e₁ : precomp f (exp hG (of y) hy') =
        precomp (φ : C →ₗc[k] H) (exp hF (h.logId hF hF0) (h.logId_mem hF hF0)) := by
      rw [precomp_exp hK hG f hf, precomp_exp hK hF (φ : C →ₗc[k] H) hφ]
      congr 1
      ext x
      exact hyf x
    rw [h.exp_logId] at e₁
    exact DFunLike.congr_fun e₁ x
  constructor
  · intro a b hab
    exact EquivLike.injective φ (by rw [← hgf, ← hgf, hab])
  · intro d
    refine ⟨φ.symm (g d), hg ?_⟩
    rw [hgf]
    exact CoalgEquiv.apply_symm_apply φ _

end Bijective

end IsColorBialgebra
