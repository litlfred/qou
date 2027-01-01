import BraidKnotOctonion.BMWTensorSites

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The L-operators of a braiding commute with the braid group

For an operator `c'` on `V ⊗ V`, `V = K^N`, let `L_ab` be its matrix coefficients in one factor,
`c'(x ⊗ e_b) = Σ_a e_a ⊗ L_ab x` (`lOp`), and let
`L^{(n)}_ab = Σ L_{a k_1} ⊗ L_{k_1 k_2} ⊗ ⋯ ⊗ L_{k_{n-1} b}` on `V^{⊗n}` (`lPow`). If
`c'_12 c'_23 c_12 = c_23 c'_12 c'_23`, then every `L^{(n)}_ab` commutes with `c` on any two
neighbouring factors (`commute_lPow`). This holds for `c' = c` and `c' = c⁻¹` when `c` satisfies the
braid relation (`IsBraiding.intertwine_inv`).

For the vector `Ř` of `so(N)` or `sp(N)` the `L_ab` of `Ř` and `Ř⁻¹` are the images of the
generators of the quantised enveloping algebra in the presentation of Faddeev, Reshetikhin and
Takhtajan, and `L^{(n)}` is their iterated coproduct.

-- Ref: [faddeev-reshetikhin-takhtajan1988] "Quantization of Lie groups and Lie algebras"

## Base ring (§7c)

Any commutative ring.
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.BMWTensor

open TensorProduct HeckeTemperleyLieb.YangBaxterBraidAction PairExtension RMatrixBraid Equiv

universe u

variable {K : Type u} [CommRing K] {N : ℕ}

/-- `a`-th coordinate of the first factor. -/
noncomputable def coordL (W : Type u) [AddCommGroup W] [Module K W] (a : Fin N) :
    (Fin N → K) ⊗[K] W →ₗ[K] W :=
  (TensorProduct.lid K W).toLinearMap ∘ₗ TensorProduct.map (LinearMap.proj a) LinearMap.id

lemma coordL_tmul (W : Type u) [AddCommGroup W] [Module K W] (a : Fin N) (x : Fin N → K) (w : W) :
    coordL W a (x ⊗ₜ w) = x a • w := rfl

/-- The coefficients of `c` in one factor: `c (x ⊗ e_b) = Σ_a e_a ⊗ L_ab x`. -/
noncomputable def lOp (c : Module.End K ((Fin N → K) ⊗[K] (Fin N → K))) (a b : Fin N) :
    Module.End K (Fin N → K) :=
  coordL _ a ∘ₗ c ∘ₗ (TensorProduct.mk K (Fin N → K) (Fin N → K)).flip (e b)

lemma sum_coordL {W : Type u} [AddCommGroup W] [Module K W] (t : (Fin N → K) ⊗[K] W) :
    ∑ a, e a ⊗ₜ coordL W a t = t := by
  induction t using TensorProduct.induction_on with
  | zero => simp only [map_zero, tmul_zero, Finset.sum_const_zero]
  | add x y hx hy => simp only [map_add, tmul_add, Finset.sum_add_distrib, hx, hy]
  | tmul x w =>
    simp only [coordL_tmul, ← smul_tmul, ← sum_tmul]
    congr 1
    exact (Pi.basisFun K (Fin N)).sum_repr x

variable (c c' : Module.End K ((Fin N → K) ⊗[K] (Fin N → K)))

lemma sum_lOp (x : Fin N → K) (b : Fin N) : ∑ a, e a ⊗ₜ lOp c a b x = c (x ⊗ₜ e b) :=
  sum_coordL _

/-- `Σ_k L_ak ⊗ L_kb`. -/
noncomputable def lOp₂ (a b : Fin N) : Module.End K ((Fin N → K) ⊗[K] (Fin N → K)) :=
  ∑ k, TensorProduct.map (lOp c a k) (lOp c k b)

lemma leg_lOp₂ (t : (Fin N → K) ⊗[K] (Fin N → K)) (b : Fin N) :
    leg12 c (leg23 c (t ⊗ₜ e b)) =
      ∑ a, (TensorProduct.assoc K _ _ _).symm (e a ⊗ₜ lOp₂ c a b t) := by
  let f := leg12 c ∘ₗ leg23 c ∘ₗ (TensorProduct.mk K _ (Fin N → K)).flip (e b)
  let g := ∑ a, (TensorProduct.assoc K (Fin N → K) (Fin N → K) (Fin N → K)).symm.toLinearMap ∘ₗ
    TensorProduct.mk K (Fin N → K) _ (e a) ∘ₗ lOp₂ c a b
  have hg (t) : g t = ∑ a, (TensorProduct.assoc K _ _ _).symm (e a ⊗ₜ lOp₂ c a b t) :=
    LinearMap.sum_apply _ _ _
  rw [← hg]
  refine LinearMap.congr_fun (f := f) (g := g) (TensorProduct.ext' fun x y => ?_) t
  rw [hg]
  change leg12 c (leg23 c ((x ⊗ₜ y) ⊗ₜ e b)) = _
  rw [last_tmul, ← sum_lOp c y b, tmul_sum, map_sum, map_sum]
  simp only [assoc_symm_tmul, ext1_tmul]
  simp only [← sum_lOp c x, sum_tmul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [lOp₂, LinearMap.sum_apply, tmul_sum, map_sum]
  rfl

variable {c c'}

/-- **The RTT relation**: the coproduct of `L_ab` commutes with `c`. -/
theorem commute_lOp₂ (h : leg12 c' * leg23 c' * leg12 c = leg23 c * leg12 c' * leg23 c')
    (a b : Fin N) : Commute c (lOp₂ c' a b) := by
  refine LinearMap.ext fun t => ?_
  have h1 := LinearMap.congr_fun h (t ⊗ₜ e b)
  simp only [Module.End.mul_apply] at h1
  rw [ext1_tmul, leg_lOp₂, leg_lOp₂, map_sum] at h1
  have h2 (s : (Fin N → K) ⊗[K] (Fin N → K)) (a : Fin N) :
      leg23 c ((TensorProduct.assoc K _ _ _).symm (e a ⊗ₜ s)) =
        (TensorProduct.assoc K _ _ _).symm (e a ⊗ₜ c s) := by
    change (TensorProduct.assoc K _ _ _).symm (TensorProduct.map 1 c
      (TensorProduct.assoc K _ _ _ ((TensorProduct.assoc K _ _ _).symm (e a ⊗ₜ s)))) = _
    rw [LinearEquiv.apply_symm_apply]; rfl
  simp only [h2, ← map_sum] at h1
  have h3 := congrArg (coordL _ a) ((TensorProduct.assoc K _ _ _).symm.injective h1)
  simp only [map_sum, coordL_tmul, Pi.basisFun_apply, Pi.single_apply, ite_smul, one_smul,
    zero_smul, Finset.sum_ite_eq, Finset.mem_univ, if_true] at h3
  exact h3.symm

variable (c) in
/-- `Σ L_{a k_1} ⊗ L_{k_1 k_2} ⊗ ⋯ ⊗ L_{k_{n-1} b}` on `V^{⊗n}`. -/
noncomputable def lPow : (n : ℕ) → Fin N → Fin N → Module.End K (TPow K (Fin N → K) n)
  | 0, a, b => if a = b then 1 else 0
  | n + 1, a, b => ∑ k, TensorProduct.map (lPow n a k) (lOp c k b)

/-- **The iterated coproduct of `L_ab` commutes with `c` on neighbouring factors.** -/
theorem commute_lPow (h : leg12 c' * leg23 c' * leg12 c = leg23 c * leg12 c' * leg23 c') :
    ∀ (n : ℕ) (j : Fin (n + 1)) (a b : Fin N), Commute (strand c n j) (lPow c' (n + 2) a b) := by
  have top (n : ℕ) (a b : Fin N) : Commute (strand c n n) (lPow c' (n + 2) a b) := by
    let W := TPow K (Fin N → K) n
    let ψ := conjHom (TensorProduct.assoc K W (Fin N → K) (Fin N → K)).symm
    have e1 : lPow c' (n + 2) a b =
        ψ (∑ k, TensorProduct.map (lPow c' n a k) (lOp₂ c' k b)) := by
      refine TensorProduct.ext_threefold fun w x y => ?_
      have l : lPow c' (n + 2) a b ((w ⊗ₜ x) ⊗ₜ y) =
          ∑ l, (∑ k, lPow c' n a k w ⊗ₜ lOp c' k l x) ⊗ₜ lOp c' l b y := by
        refine (LinearMap.sum_apply _ _ _).trans (Finset.sum_congr rfl fun l _ => ?_)
        exact congrArg (· ⊗ₜ[K] lOp c' l b y) (LinearMap.sum_apply _ _ _)
      have r : ψ (∑ k, TensorProduct.map (lPow c' n a k) (lOp₂ c' k b)) ((w ⊗ₜ x) ⊗ₜ y) =
          (TensorProduct.assoc K W (Fin N → K) (Fin N → K)).symm
            (∑ k, lPow c' n a k w ⊗ₜ ∑ l, lOp c' k l x ⊗ₜ lOp c' l b y) := by
        refine congrArg (TensorProduct.assoc K W (Fin N → K) (Fin N → K)).symm
          ((LinearMap.sum_apply _ _ _).trans (Finset.sum_congr rfl fun k _ => ?_))
        exact congrArg (lPow c' n a k w ⊗ₜ[K] ·) (LinearMap.sum_apply _ _ _)
      refine l.trans (Eq.trans ?_ r.symm)
      simp only [sum_tmul, tmul_sum, map_sum, assoc_symm_tmul]
      exact Finset.sum_comm
    rw [strand_top, e1]
    refine (Commute.map (x := TensorProduct.map 1 c) ?_ ψ :)
    refine Commute.sum_right _ _ _ fun k _ => ?_
    change _ * _ = _ * _
    rw [← TensorProduct.map_mul, ← TensorProduct.map_mul, one_mul, mul_one,
      (commute_lOp₂ h k b).eq]
  intro n
  induction n with
  | zero => intro j a b; rw [Fin.fin_one_eq_zero j]; exact top 0 a b
  | succ n ih =>
    intro j a b
    refine Fin.lastCases ?_ (fun j => ?_) j
    · exact top (n + 1) a b
    · rw [Fin.coe_castSucc, strand_succ _ (Nat.lt_succ_iff.1 j.isLt)]
      have key (k : Fin N) : Commute (ext1 (Fin N → K) _ (strand c n j))
          (TensorProduct.map (lPow c' (n + 2) a k) (lOp c' k b)) := by
        change TensorProduct.map (strand c n j) 1 * _ = _ * TensorProduct.map (strand c n j) 1
        rw [← TensorProduct.map_mul, ← TensorProduct.map_mul, one_mul, mul_one, (ih j a k).eq]
      exact Commute.sum_right _ _ _ fun k _ => key k

/-- The hypothesis of `commute_lPow` for `c' = c⁻¹`. -/
theorem intertwine_inv (hc : IsBraiding c) (h1 : c * c' = 1) (h2 : c' * c = 1) :
    leg12 c' * leg23 c' * leg12 c = leg23 c * leg12 c' * leg23 c' := by
  have a1 : leg12 c * leg12 c' = 1 := by rw [← map_mul, h1, map_one]
  have a2 : leg12 c' * leg12 c = 1 := by rw [← map_mul, h2, map_one]
  have b1 : leg23 c * leg23 c' = 1 := by rw [← map_mul, h1, map_one]
  have b2 : leg23 c' * leg23 c = 1 := by rw [← map_mul, h2, map_one]
  have hc : leg12 c * leg23 c * leg12 c = leg23 c * leg12 c * leg23 c := hc
  generalize leg12 c = x at *
  generalize leg23 c = y at *
  generalize leg12 c' = x' at *
  generalize leg23 c' = y' at *
  calc x' * y' * x = x' * y' * (x * y * x) * (x' * y') := by
        rw [show x' * y' * (x * y * x) * (x' * y') = x' * y' * x * (y * (x * x') * y') by
          simp only [mul_assoc], a1, mul_one, b1, mul_one]
    _ = x' * (y' * y) * x * y * x' * y' := by rw [hc]; simp only [mul_assoc]
    _ = y * x' * y' := by rw [b2, mul_one, a2, one_mul]

end QOU.KohnoBCD.BMWTensor
