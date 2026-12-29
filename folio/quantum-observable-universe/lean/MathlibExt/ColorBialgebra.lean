import Mathlib.RingTheory.GradedAlgebra.Basic
import MathlibExt.ConvolutionAlgebra

/-!
# Cocommutative bialgebras with a commutation factor

`IsColorBialgebra χ 𝒜 T` describes a graded cocommutative bialgebra for a sign rule `χ`. The constant
rule `1` gives ordinary bialgebras and `(-1) ^ (i * j)` gives graded ones.

* `IsColorBialgebra.bracket_mem`: `u v - χ i j • v u` is primitive when `u` and `v` are.
* `IsColorBialgebra.logId_mem_primitive`: the convolution logarithm of the identity has primitive
  values.
* `IsColorBialgebra.der_mul`: composition with left multiplication by a primitive element is a
  derivation of the convolution algebra, twisted by the sign rule.
-/

open Finset TensorProduct

/-- The primitive elements of a coalgebra with a distinguished element `1`: those `x` with
`Δ x = x ⊗ 1 + 1 ⊗ x`. -/
def Coalgebra.primitive (k H : Type*) [CommRing k] [Ring H] [Algebra k H] [Coalgebra k H] :
    Submodule k H :=
  LinearMap.ker ((Coalgebra.comul (R := k) (A := H)) -
    ((TensorProduct.mk k H H).flip 1 + TensorProduct.mk k H H 1))

theorem Coalgebra.mem_primitive {k H : Type*} [CommRing k] [Ring H] [Algebra k H] [Coalgebra k H]
    {x : H} : x ∈ primitive k H ↔ comul (R := k) x = x ⊗ₜ 1 + 1 ⊗ₜ x := by
  rw [primitive, LinearMap.mem_ker, LinearMap.sub_apply, sub_eq_zero]; rfl

/-- A commutation factor on `ι` with values in `k`: a bimultiplicative `χ` with
`χ i j * χ j i = 1`. The constant `1` gives ordinary commutation, and `(-1) ^ (i * j)` the sign
rule of graded algebra. -/
structure IsCommutationFactor {k ι : Type*} [CommRing k] [AddCommMonoid ι] (χ : ι → ι → k) :
    Prop where
  add_right : ∀ i j l, χ i (j + l) = χ i j * χ i l
  symm : ∀ i j, χ i j * χ j i = 1

/-- `H` is a graded algebra and coalgebra whose comultiplication is an algebra map to `H ⊗ H`, with
the product twisted by the commutation factor `χ`, and which is cocommutative up to `χ`.

The twisted algebra `H ⊗ H` is given by an injective linear map `T` to an algebra `B`. For `χ = 1`
one takes `B = H ⊗ H`, and for the sign rule the graded tensor product. -/
structure IsColorBialgebra {k ι H B : Type*} [CommRing k] [AddCommMonoid ι] [Ring H] [Algebra k H]
    [Coalgebra k H] [Ring B] [Algebra k B] (χ : ι → ι → k) (𝒜 : ι → Submodule k H)
    (T : H ⊗[k] H →ₗ[k] B) : Prop where
  factor : IsCommutationFactor χ
  injective : Function.Injective T
  tmul_one : T (1 ⊗ₜ 1) = 1
  tmul_mul : ∀ i j, ∀ b ∈ 𝒜 i, ∀ c ∈ 𝒜 j, ∀ a d,
    T (a ⊗ₜ b) * T (c ⊗ₜ d) = χ i j • T ((a * c) ⊗ₜ (b * d))
  comul_one : Coalgebra.comul (R := k) (1 : H) = 1 ⊗ₜ 1
  comul_mul : ∀ x y : H, T (Coalgebra.comul (x * y)) = T (Coalgebra.comul x) * T (Coalgebra.comul y)
  counit_one : Coalgebra.counit (R := k) (1 : H) = 1
  counit_mul : ∀ x y : H, Coalgebra.counit (R := k) (x * y) =
    Coalgebra.counit x * Coalgebra.counit y
  counit_eq_zero : ∀ i, i ≠ 0 → ∀ x ∈ 𝒜 i, Coalgebra.counit (R := k) x = 0
  comul_mem : ∀ i, ∀ x ∈ 𝒜 i, Coalgebra.comul (R := k) x ∈ Convolution.tensorDegree 𝒜 i
  cocomm : ∀ β : H ⊗[k] H →ₗ[k] H ⊗[k] H,
    (∀ i j, ∀ a ∈ 𝒜 i, ∀ b ∈ 𝒜 j, β (a ⊗ₜ b) = χ i j • (b ⊗ₜ a)) →
      ∀ x, β (Coalgebra.comul x) = Coalgebra.comul x

namespace IsCommutationFactor

variable {k ι : Type*} [CommRing k] [AddCommMonoid ι] {χ : ι → ι → k} (h : IsCommutationFactor χ)
include h

theorem zero_right (i : ι) : χ i 0 = 1 := by
  have h1 := h.add_right i 0 0
  rw [add_zero] at h1
  have h2 := h.symm i 0
  calc χ i 0 = (χ i 0 * χ 0 i) * χ i 0 := by rw [h2, one_mul]
    _ = (χ i 0 * χ i 0) * χ 0 i := by ring
    _ = 1 := by rw [← h1, h2]

theorem zero_left (i : ι) : χ 0 i = 1 := by
  have := h.symm i 0
  rwa [h.zero_right, one_mul] at this

end IsCommutationFactor

namespace IsColorBialgebra

open Coalgebra Convolution TruncExpLog

variable {k ι H B : Type*} [CommRing k] [AddCommMonoid ι] [DecidableEq ι] [Ring H]
  [Algebra k H] [Coalgebra k H] [Ring B] [Algebra k B] {χ : ι → ι → k} {𝒜 : ι → Submodule k H}
  [GradedAlgebra 𝒜] {T : H ⊗[k] H →ₗ[k] B}

section Twist

variable (χ 𝒜)

/-- Multiplication by `χ i j` on the elements of degree `j`. -/
noncomputable def twist (i : ι) : H →ₗ[k] H :=
  (DirectSum.toModule k ι H fun j => χ i j • (𝒜 j).subtype) ∘ₗ
    (DirectSum.decomposeLinearEquiv 𝒜).toLinearMap

variable {𝒜}

omit [Coalgebra k H] in
theorem twist_apply (i : ι) {j : ι} {a : H} (ha : a ∈ 𝒜 j) : twist χ 𝒜 i a = χ i j • a := by
  rw [twist, LinearMap.comp_apply, LinearEquiv.coe_coe, DirectSum.decomposeLinearEquiv_apply,
    DirectSum.decompose_of_mem 𝒜 ha, ← DirectSum.lof_eq_of k, DirectSum.toModule_lof]
  rfl

variable (𝒜)

/-- The braiding `a ⊗ b ↦ χ i j • b ⊗ a`. -/
noncomputable def braid : H ⊗[k] H →ₗ[k] H ⊗[k] H :=
  TensorProduct.lift ((DirectSum.toModule k ι (H →ₗ[k] H ⊗[k] H) fun i =>
    (LinearMap.lcomp k _ (twist χ 𝒜 i)) ∘ₗ ((TensorProduct.mk k H H).flip) ∘ₗ (𝒜 i).subtype) ∘ₗ
    (DirectSum.decomposeLinearEquiv 𝒜).toLinearMap)

variable {𝒜}

omit [Coalgebra k H] in
theorem braid_tmul {i j : ι} {a b : H} (ha : a ∈ 𝒜 i) (hb : b ∈ 𝒜 j) :
    braid χ 𝒜 (a ⊗ₜ b) = χ i j • (b ⊗ₜ a) := by
  rw [braid, TensorProduct.lift.tmul, LinearMap.comp_apply, LinearEquiv.coe_coe,
    DirectSum.decomposeLinearEquiv_apply,
    DirectSum.decompose_of_mem 𝒜 ha, ← DirectSum.lof_eq_of k, DirectSum.toModule_lof]
  simp [twist_apply χ i hb, smul_tmul']

variable {χ}

omit [Coalgebra k H] in
/-- To prove a linear statement for all of `H`, it is enough to treat homogeneous elements. -/
theorem hom_ext {M : Type*} [AddCommGroup M] [Module k M] {f g : H →ₗ[k] M}
    (h : ∀ i, ∀ a ∈ 𝒜 i, f a = g a) (x : H) : f x = g x := by
  induction x using DirectSum.Decomposition.inductionOn 𝒜 with
  | zero => rw [map_zero, map_zero]
  | homogeneous a => exact h _ _ a.2
  | add x y hx hy => rw [map_add, map_add, hx, hy]

omit [Coalgebra k H] in
theorem top_le_of_homogeneous {S : Submodule k (H ⊗[k] H)}
    (h : ∀ i j, ∀ a ∈ 𝒜 i, ∀ b ∈ 𝒜 j, a ⊗ₜ[k] b ∈ S) (t : H ⊗[k] H) : t ∈ S := by
  induction t with
  | add x y hx hy => exact add_mem hx hy
  | tmul a b =>
    induction a using DirectSum.Decomposition.inductionOn 𝒜 with
    | zero => rw [zero_tmul]; exact zero_mem _
    | add x y hx hy => rw [add_tmul]; exact add_mem hx hy
    | homogeneous a =>
      induction b using DirectSum.Decomposition.inductionOn 𝒜 with
      | zero => rw [tmul_zero]; exact zero_mem _
      | add x y hx hy => rw [tmul_add]; exact add_mem hx hy
      | homogeneous b => exact h _ _ _ a.2 _ b.2

omit [Coalgebra k H] in
theorem tensor_ext {M : Type*} [AddCommGroup M] [Module k M] {f g : H ⊗[k] H →ₗ[k] M}
    (h : ∀ i j, ∀ a ∈ 𝒜 i, ∀ b ∈ 𝒜 j, f (a ⊗ₜ b) = g (a ⊗ₜ b)) (t : H ⊗[k] H) : f t = g t := by
  have := top_le_of_homogeneous (𝒜 := 𝒜) (S := LinearMap.ker (f - g))
    (fun i j a ha b hb => by simp [h i j a ha b hb]) t
  simpa [sub_eq_zero] using this

end Twist

variable (h : IsColorBialgebra χ 𝒜 T)
include h

theorem braid_comul (x : H) : braid χ 𝒜 (comul x) = comul (R := k) x :=
  h.cocomm _ (fun _ _ _ ha _ hb => braid_tmul χ ha hb) x

omit [Coalgebra k H] [Ring B] [Algebra k B] h in
variable (𝒜) in
theorem one_mem' : (1 : H) ∈ 𝒜 0 := SetLike.GradedOne.one_mem

/-- The product `T (a ⊗ b) * T (c ⊗ d)` when `b` or `c` is `1`. -/
theorem map_mul_one_left (a c d : H) : T (a ⊗ₜ 1) * T (c ⊗ₜ d) = T ((a * c) ⊗ₜ d) := by
  refine hom_ext (𝒜 := 𝒜) (f := LinearMap.mulLeft k (T (a ⊗ₜ 1)) ∘ₗ T ∘ₗ (TensorProduct.mk k H H).flip d)
    (g := T ∘ₗ (TensorProduct.mk k H H).flip d ∘ₗ LinearMap.mulLeft k a) (fun j c hc => ?_) c
  have := h.tmul_mul 0 j 1 (one_mem' 𝒜) c hc a d
  rw [h.factor.zero_left, one_smul, one_mul] at this
  exact this

theorem map_mul_one_right (a b d : H) : T (a ⊗ₜ b) * T (1 ⊗ₜ d) = T (a ⊗ₜ (b * d)) := by
  refine hom_ext (𝒜 := 𝒜) (f := LinearMap.mulRight k (T (1 ⊗ₜ d)) ∘ₗ T ∘ₗ TensorProduct.mk k H H a)
    (g := T ∘ₗ TensorProduct.mk k H H a ∘ₗ LinearMap.mulRight k d) (fun j b hb => ?_) b
  have := h.tmul_mul j 0 b hb 1 (one_mem' 𝒜) a d
  rw [h.factor.zero_right, one_smul, mul_one] at this
  exact this

/-- The two inclusions of `H`, and the comultiplication, as algebra maps. -/
noncomputable def inl : H →ₐ[k] B := AlgHom.ofLinearMap (T ∘ₗ (TensorProduct.mk k H H).flip 1) h.tmul_one
  fun x y => (h.map_mul_one_left x y 1).symm

noncomputable def inr : H →ₐ[k] B := AlgHom.ofLinearMap (T ∘ₗ TensorProduct.mk k H H 1) h.tmul_one
  fun x y => (h.map_mul_one_right 1 x y).symm

noncomputable def comulHom : H →ₐ[k] B := AlgHom.ofLinearMap (T ∘ₗ comul)
  (by rw [LinearMap.comp_apply, h.comul_one, h.tmul_one]) h.comul_mul

theorem inl_apply (x : H) : h.inl x = T (x ⊗ₜ 1) := rfl
theorem inr_apply (x : H) : h.inr x = T (1 ⊗ₜ x) := rfl
omit [DecidableEq ι] [GradedAlgebra 𝒜] in
theorem comulHom_apply (x : H) : h.comulHom x = T (comul x) := rfl

theorem mem_primitive_iff {x : H} : x ∈ primitive k H ↔ h.comulHom x = h.inl x + h.inr x := by
  rw [mem_primitive, comulHom_apply, inl_apply, inr_apply, ← map_add]
  exact h.injective.eq_iff.symm

theorem inl_mul_inr (a b : H) : h.inl a * h.inr b = T (a ⊗ₜ b) := by
  rw [inl_apply, inr_apply, h.map_mul_one_left, mul_one]

theorem inr_mul_inl {i j : ι} {a b : H} (ha : a ∈ 𝒜 i) (hb : b ∈ 𝒜 j) :
    h.inr a * h.inl b = χ i j • T (b ⊗ₜ a) := by
  rw [inl_apply, inr_apply, h.tmul_mul i j a ha b hb, one_mul, mul_one]

/-- The identity map, in the convolution algebra. -/
def _root_.Convolution.ident : Convolution k H H := of LinearMap.id

theorem inl_mul_inr_conv : postcomp h.inl ident * postcomp h.inr ident =
    postcomp h.comulHom (ident (k := k) (H := H)) := by
  ext x
  rw [mul_apply]
  have : mulMap (lin (postcomp h.inl ident)) (lin (postcomp h.inr ident)) = T := by
    ext a b; exact h.inl_mul_inr a b
  rw [this]; rfl

theorem inr_mul_inl_conv : postcomp h.inr ident * postcomp h.inl ident =
    postcomp h.comulHom (ident (k := k) (H := H)) := by
  ext x
  rw [mul_apply]
  have : ∀ t, mulMap (lin (postcomp h.inr ident)) (lin (postcomp h.inl ident)) t =
      (T ∘ₗ braid χ 𝒜) t := by
    refine tensor_ext (𝒜 := 𝒜) fun i j a ha b hb => ?_
    rw [LinearMap.comp_apply, braid_tmul χ ha hb, map_smul]
    exact h.inr_mul_inl ha hb
  rw [this, LinearMap.comp_apply, h.braid_comul]; rfl

/-- The bracket of homogeneous primitive elements is primitive. -/
theorem bracket_mem {i j : ι} {u v : H} (hu : u ∈ 𝒜 i) (hv : v ∈ 𝒜 j) (hu' : u ∈ primitive k H)
    (hv' : v ∈ primitive k H) : u * v - χ i j • (v * u) ∈ primitive k H := by
  rw [h.mem_primitive_iff] at *
  have e1 := h.inr_mul_inl hu hv
  have e2 := h.inr_mul_inl hv hu
  rw [← h.inl_mul_inr] at e1 e2
  have e3 : χ i j • (h.inr v * h.inl u) = h.inl u * h.inr v := by
    rw [e2, smul_smul, h.factor.symm, one_smul]
  rw [map_sub, map_smul, map_mul, map_mul, hu', hv', map_sub, map_sub, map_smul, map_smul,
    map_mul, map_mul, map_mul, map_mul]
  simp only [add_mul, mul_add, smul_add]
  rw [e1, e3]
  abel

omit [DecidableEq ι] [GradedAlgebra 𝒜] in
theorem counit_primitive {x : H} (hx : x ∈ primitive k H) : counit (R := k) x = 0 := by
  have h1 := Coalgebra.rTensor_counit_comul (R := k) x
  rw [mem_primitive.1 hx, map_add, LinearMap.rTensor_tmul, LinearMap.rTensor_tmul, h.counit_one]
    at h1
  have h2 : (counit (R := k) x) ⊗ₜ[k] (1 : H) = 0 := by simpa using h1
  have h3 := congrArg (fun t => counit (R := k) (TensorProduct.lid k H t)) h2
  simpa [h.counit_one] using h3

end IsColorBialgebra

open Finset TensorProduct

namespace IsColorBialgebra

open Coalgebra Convolution TruncExpLog

variable {k ι H B A : Type*} [CommRing k] [AddCommMonoid ι] [DecidableEq ι] [Ring H]
  [Algebra k H] [Coalgebra k H] [Ring B] [Algebra k B] {χ : ι → ι → k} {𝒜 : ι → Submodule k H}
  [GradedAlgebra 𝒜] {T : H ⊗[k] H →ₗ[k] B} [Ring A] [Algebra k A]

section Structure

variable (h : IsColorBialgebra χ 𝒜 T)
include h

theorem comul_twist (i : ι) (x : H) : comul (R := k) (twist χ 𝒜 i x) =
    TensorProduct.map (twist χ 𝒜 i) (twist χ 𝒜 i) (comul x) := by
  refine hom_ext (𝒜 := 𝒜) (f := comul ∘ₗ twist χ 𝒜 i)
    (g := TensorProduct.map (twist χ 𝒜 i) (twist χ 𝒜 i) ∘ₗ comul) (fun n x hx => ?_) x
  rw [LinearMap.comp_apply, LinearMap.comp_apply, twist_apply χ i hx, map_smul]
  have : tensorDegree 𝒜 n ≤ LinearMap.ker
      (χ i n • LinearMap.id - TensorProduct.map (twist χ 𝒜 i) (twist χ 𝒜 i)) := by
    refine tensorDegree_le fun p r hpr a ha b hb => ?_
    subst hpr
    simp [twist_apply χ i ha, twist_apply χ i hb, h.factor.add_right, smul_tmul', tmul_smul,
      smul_smul, mul_comm]
  have := this (h.comul_mem n x hx)
  simpa [sub_eq_zero] using this

theorem counit_twist (i : ι) (x : H) : counit (R := k) (twist χ 𝒜 i x) = counit x := by
  refine hom_ext (𝒜 := 𝒜) (f := counit ∘ₗ twist χ 𝒜 i) (g := counit) (fun n x hx => ?_) x
  rw [LinearMap.comp_apply, twist_apply χ i hx, map_smul]
  by_cases hn : n = 0
  · rw [hn, h.factor.zero_right, one_smul]
  · rw [h.counit_eq_zero n hn x hx, smul_zero]

/-- Composition with the twist is a ring endomorphism of the convolution algebra. -/
noncomputable def sig (i : ι) : Convolution k H A →+* Convolution k H A where
  toFun f := of (lin f ∘ₗ twist χ 𝒜 i)
  map_zero' := rfl
  map_add' _ _ := rfl
  map_one' := by ext x; exact congrArg _ (h.counit_twist i x)
  map_mul' f g := by
    ext x
    change mulMap (lin f) (lin g) (comul (twist χ 𝒜 i x)) = _
    rw [h.comul_twist, mul_apply, ← LinearMap.comp_apply]
    congr 1
    ext a b; rfl

theorem sig_apply (i : ι) (f : Convolution k H A) (x : H) : h.sig i f x = f (twist χ 𝒜 i x) := rfl

omit h [DecidableEq ι] [GradedAlgebra 𝒜] [AddCommMonoid ι] in
/-- Composition with left multiplication by `l`. -/
def der (l : H) : Convolution k H A →ₗ[k] Convolution k H A :=
  LinearMap.lcomp k A (LinearMap.mulLeft k l)

omit h in
theorem der_apply (l : H) (f : Convolution k H A) (x : H) : der l f x = f (l * x) := rfl

theorem comul_mul_primitive {i : ι} {l : H} (hl : l ∈ 𝒜 i) (hl' : l ∈ primitive k H) (x : H) :
    comul (R := k) (l * x) = TensorProduct.map (LinearMap.mulLeft k l) LinearMap.id (comul x) +
      TensorProduct.map (twist χ 𝒜 i) (LinearMap.mulLeft k l) (comul x) := by
  apply h.injective
  rw [h.comul_mul, mem_primitive.1 hl', map_add, map_add]
  refine tensor_ext (𝒜 := 𝒜) (f := LinearMap.mulLeft k (T (l ⊗ₜ 1) + T (1 ⊗ₜ l)) ∘ₗ T)
    (g := T ∘ₗ TensorProduct.map (LinearMap.mulLeft k l) LinearMap.id +
      T ∘ₗ TensorProduct.map (twist χ 𝒜 i) (LinearMap.mulLeft k l)) (fun p r a ha b hb => ?_) _
  rw [LinearMap.comp_apply, LinearMap.mulLeft_apply, add_mul, h.map_mul_one_left, h.tmul_mul i p l hl a ha]
  simp only [one_mul, LinearMap.add_apply, LinearMap.comp_apply, map_tmul, LinearMap.mulLeft_apply,
    LinearMap.id_apply, twist_apply χ i ha, ← smul_tmul', map_smul]

theorem der_mul {i : ι} {l : H} (hl : l ∈ 𝒜 i) (hl' : l ∈ primitive k H)
    (f g : Convolution k H A) : der l (f * g) = der l f * g + h.sig i f * der l g := by
  ext x
  have e1 : mulMap (lin (der l f)) (lin g) =
      mulMap (lin f) (lin g) ∘ₗ TensorProduct.map (LinearMap.mulLeft k l) LinearMap.id := by
    ext a b; rfl
  have e2 : mulMap (lin (h.sig i f)) (lin (der l g)) =
      mulMap (lin f) (lin g) ∘ₗ TensorProduct.map (twist χ 𝒜 i) (LinearMap.mulLeft k l) := by
    ext a b; rfl
  rw [der_apply, mul_apply, h.comul_mul_primitive hl hl', map_add, Convolution.add_apply, mul_apply, mul_apply,
    e1, e2]
  rfl

omit [DecidableEq ι] [GradedAlgebra 𝒜] in
theorem der_one {l : H} (hl' : l ∈ primitive k H) : der l (1 : Convolution k H A) = 0 := by
  ext x
  rw [der_apply, one_apply, h.counit_mul, h.counit_primitive hl', zero_mul, map_zero, Convolution.zero_apply]

variable {F : ℕ → Submodule k H} (hF : IsCoalgebraFiltration F)
  (hF0 : F 0 ≤ Submodule.span k {(1 : H)})

omit h [DecidableEq ι] [GradedAlgebra 𝒜] [AddCommMonoid ι] [Coalgebra k H] in
include hF0 in
theorem mem_vanish_one {f : Convolution k H A} (hf : f 1 = 0) : f ∈ vanish F 1 := by
  intro n hn x hx
  obtain rfl : n = 0 := by omega
  obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.1 (hF0 hx)
  rw [map_smul, hf, smul_zero]

/-- The identity minus the unit. -/
def _root_.Convolution.aug : Convolution k H H := ident - 1

omit [DecidableEq ι] [GradedAlgebra 𝒜] in
theorem aug_one : (aug : Convolution k H H) 1 = 0 := by
  change (1 : H) - algebraMap k H (counit 1) = 0
  rw [h.counit_one, map_one, sub_self]

theorem sig_one (i : ι) (f : Convolution k H A) : h.sig i f 1 = f 1 := by
  rw [sig_apply, twist_apply χ i (one_mem' 𝒜), h.factor.zero_right, one_smul]

omit [DecidableEq ι] [GradedAlgebra 𝒜] in
include hF0 in
theorem aug_mem : aug ∈ vanish (A := H) F 1 := mem_vanish_one hF0 h.aug_one

include hF0 in
theorem sig_mem (i : ι) {f : Convolution k H A} (hf : f 1 = 0) : h.sig i f ∈ vanish F 1 :=
  mem_vanish_one hF0 (by rw [h.sig_one, hf])

/-- `f` raises the degree by `a`. -/
def _root_.Convolution.HasDegree (𝒜 : ι → Submodule k H) (a : ι) (f : Convolution k H H) : Prop :=
  ∀ j, ∀ x ∈ 𝒜 j, f x ∈ 𝒜 (a + j)

theorem hasDegree_one : HasDegree 𝒜 0 (1 : Convolution k H H) := by
  intro j x hx
  rw [one_apply]
  by_cases hj : j = 0
  · subst hj; rw [add_zero]; exact SetLike.algebraMap_mem_graded 𝒜 _
  · rw [h.counit_eq_zero j hj x hx, _root_.map_zero]; exact zero_mem _

theorem hasDegree_mul {a b : ι} {f g : Convolution k H H} (hf : HasDegree 𝒜 a f)
    (hg : HasDegree 𝒜 b g) : HasDegree 𝒜 (a + b) (f * g) := by
  intro j x hx
  have : tensorDegree 𝒜 j ≤ (𝒜 (a + b + j)).comap (mulMap (lin f) (lin g)) := by
    refine tensorDegree_le fun p r hpr u hu v hv => ?_
    rw [Submodule.mem_comap, mulMap_tmul]
    have := SetLike.mul_mem_graded (hf p u hu) (hg r v hv)
    rwa [show a + p + (b + r) = a + b + j by rw [← hpr]; abel] at this
  exact this (h.comul_mem j x hx)

theorem hasDegree_pow {f : Convolution k H H} (hf : HasDegree 𝒜 0 f) (n : ℕ) :
    HasDegree 𝒜 0 (f ^ n) := by
  induction n with
  | zero => rw [pow_zero]; exact h.hasDegree_one
  | succ n ih => rw [pow_succ]; simpa using h.hasDegree_mul ih hf

theorem hasDegree_aug : HasDegree 𝒜 0 (aug (k := k)) := fun j x hx => by
  have := sub_mem (h.hasDegree_one j x hx) (show x ∈ 𝒜 (0 + j) by rwa [zero_add])
  rw [← neg_mem_iff] at this
  convert this using 1
  rw [aug, Convolution.sub_apply, neg_sub]; rfl

end Structure

variable [Algebra ℚ k] (h : IsColorBialgebra χ 𝒜 T) {F : ℕ → Submodule k H}
  (hF : IsCoalgebraFiltration F) (hF0 : F 0 ≤ Submodule.span k {(1 : H)})
include h

/-- The logarithm of the identity: the projection of `H` to its primitive elements. -/
noncomputable def logId : Convolution k H H := log hF aug (h.aug_mem hF0)

omit [DecidableEq ι] [GradedAlgebra 𝒜] in
theorem logId_mem : h.logId hF hF0 ∈ vanish F 1 := log_mem hF _

omit [DecidableEq ι] [GradedAlgebra 𝒜] in
theorem exp_logId : exp hF (h.logId hF hF0) (h.logId_mem hF hF0) = ident :=
  (exp_log hF _).trans (by rw [aug]; abel)

theorem logId_mem_primitive (x : H) : h.logId hF hF0 x ∈ primitive k H := by
  rw [h.mem_primitive_iff, ← postcomp_apply, ← postcomp_apply, ← postcomp_apply, ← Convolution.add_apply]
  congr 1
  simp only [logId, postcomp_log]
  have e : ∀ φ : H →ₐ[k] B, postcomp φ (aug (k := k)) = postcomp φ ident - 1 := fun φ => by
    rw [aug, map_sub, map_one]
  refine log_mul hF _ _ _ ?_ ?_
  · rw [e, e]
    refine Commute.sub_left (Commute.sub_right ?_ (Commute.one_right _)) (Commute.one_left _)
    exact h.inl_mul_inr_conv.trans h.inr_mul_inl_conv.symm
  · rw [e, e, e, add_sub_cancel, add_sub_cancel, add_sub_cancel, h.inl_mul_inr_conv]

theorem hasDegree_logId : HasDegree 𝒜 0 (h.logId hF hF0) := by
  intro j x hx
  obtain ⟨n, hn⟩ := hF.exhaustive x
  have := log_sub_mem hF (h.aug_mem hF0) n n (Nat.lt_succ_self n) x hn
  rw [Convolution.sub_apply, sub_eq_zero] at this
  rw [logId, this, logSum, Convolution.sum_apply]
  exact sum_mem fun m _ => Submodule.smul_mem _ _ (h.hasDegree_pow h.hasDegree_aug _ j x hx)

end IsColorBialgebra
