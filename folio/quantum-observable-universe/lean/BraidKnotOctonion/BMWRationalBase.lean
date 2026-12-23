import BraidKnotOctonion.BMWVectorGenerators
import BraidKnotOctonion.BMWTraceDual
import Mathlib.Algebra.Algebra.Rat

/-!
# Operators on tensor powers defined over a subring

Let `σ : K → L` be a homomorphism of commutative rings. An operator on `(K^N)^{⊗n}` gives one on
`(L^N)^{⊗n}` with the same matrix, up to `σ` (`liftEnd`). This is a ring homomorphism, it carries
strand operators to strand operators (`liftEnd_strand`), traces to traces (`tr_liftEnd`) and matrix
coefficients to matrix coefficients (`coeffEnd_liftEnd`).
-/

namespace QOU.KohnoBCD.BMWTensor

open TensorProduct HeckeTemperleyLieb.YangBaxterBraidAction PairExtension RMatrixBraid

universe u v

variable {K : Type u} {L : Type v} [CommRing K] [CommRing L] (σ : K →+* L) (N : ℕ)

/-- `V^{⊗n} → V'^{⊗n}` for `V = K^N`, `V' = L^N`. -/
noncomputable abbrev incl (n : ℕ) : TPow K (Fin N → K) n →ₛₗ[σ] TPow L (Fin N → L) n :=
  baseMap (vecMap σ N) n

variable {σ N}

/-- Two operators that agree on the image of `incl` are equal. -/
lemma ext_incl {n : ℕ} {x y : Module.End L (TPow L (Fin N → L) n)}
    (h : ∀ u, x (incl σ N n u) = y (incl σ N n u)) : x = y :=
  (powBasis L N n).ext fun i => by rw [← baseMap_powBasis σ]; exact h _

variable (σ) in
/-- An operator over `K`, as an operator over `L`. -/
noncomputable def liftFun {n : ℕ} (a : Module.End K (TPow K (Fin N → K) n)) :
    Module.End L (TPow L (Fin N → L) n) :=
  (powBasis L N n).constr L fun i => incl σ N n (a (powBasis K N n i))

lemma liftFun_incl {n : ℕ} (a : Module.End K (TPow K (Fin N → K) n)) (u) :
    liftFun σ a (incl σ N n u) = incl σ N n (a u) := by
  conv_lhs => rw [← (powBasis K N n).sum_repr u]
  conv_rhs => rw [← (powBasis K N n).sum_repr u]
  simp only [map_sum, map_smulₛₗ, RingHom.id_apply]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [incl, baseMap_powBasis, liftFun, Module.Basis.constr_basis]

lemma eq_liftFun {n : ℕ} {a : Module.End K (TPow K (Fin N → K) n)}
    {x : Module.End L (TPow L (Fin N → L) n)}
    (h : ∀ u, x (incl σ N n u) = incl σ N n (a u)) : x = liftFun σ a :=
  ext_incl fun u => by rw [h, liftFun_incl]

variable (σ N) in
/-- `End_K ((K^N)^{⊗n}) → End_L ((L^N)^{⊗n})`. -/
noncomputable def liftEnd (n : ℕ) :
    Module.End K (TPow K (Fin N → K) n) →+* Module.End L (TPow L (Fin N → L) n) where
  toFun := liftFun σ
  map_one' := (eq_liftFun (σ := σ) (x := 1) (a := 1) fun _ => rfl).symm
  map_mul' a b := (eq_liftFun fun u => by
    rw [Module.End.mul_apply, liftFun_incl, liftFun_incl]; rfl).symm
  map_zero' := (eq_liftFun fun u => (map_zero (incl σ N n)).symm).symm
  map_add' a b := (eq_liftFun fun u => by
    rw [LinearMap.add_apply, liftFun_incl, liftFun_incl, LinearMap.add_apply, map_add]).symm

lemma liftEnd_incl {n : ℕ} (a : Module.End K (TPow K (Fin N → K) n)) (u) :
    liftEnd σ N n a (incl σ N n u) = incl σ N n (a u) := liftFun_incl a u

lemma eq_liftEnd {n : ℕ} {a : Module.End K (TPow K (Fin N → K) n)}
    {x : Module.End L (TPow L (Fin N → L) n)}
    (h : ∀ u, x (incl σ N n u) = incl σ N n (a u)) : x = liftEnd σ N n a := eq_liftFun h

/-- Strand operators are carried to strand operators. -/
theorem liftEnd_strand {c : Module.End K ((Fin N → K) ⊗[K] (Fin N → K))}
    {c' : Module.End L ((Fin N → L) ⊗[L] (Fin N → L))}
    (h : ∀ p, c' (TensorProduct.map (vecMap σ N) (vecMap σ N) p) =
      TensorProduct.map (vecMap σ N) (vecMap σ N) (c p)) (n i : ℕ) :
    liftEnd σ N (n + 2) (strand c n i) = strand c' n i :=
  (eq_liftEnd fun u => strand_baseMap h n i u).symm

/-- An operator that does not act on the last factor. -/
theorem liftEnd_ext1 {n : ℕ} (a : Module.End K (TPow K (Fin N → K) n)) :
    liftEnd σ N (n + 1) (ext1 (Fin N → K) (TPow K (Fin N → K) n) a) =
      ext1 (Fin N → L) (TPow L (Fin N → L) n) (liftEnd σ N n a) :=
  (eq_liftEnd (σ := σ) (N := N) (n := n + 1)
    (a := ext1 (Fin N → K) (TPow K (Fin N → K) n) a) fun u => ext1_map (V := Fin N → K) (V' := Fin N → L) (j := vecMap σ N)
    (W := TPow K (Fin N → K) n) (W' := TPow L (Fin N → L) n) (incl σ N n) (liftEnd_incl a) u).symm

theorem repr_liftEnd {n : ℕ} (a : Module.End K (TPow K (Fin N → K) n)) (i l : Idx N n) :
    (powBasis L N n).repr (liftEnd σ N n a (powBasis L N n i)) l =
      σ ((powBasis K N n).repr (a (powBasis K N n i)) l) := by
  rw [← baseMap_powBasis σ, ← repr_baseMap]; exact congrArg (fun y => (powBasis L N n).repr y l)
    (liftEnd_incl a _)

theorem tr_liftEnd {n : ℕ} (a : Module.End K (TPow K (Fin N → K) n)) :
    TraceDual.tr (powBasis L N n) (liftEnd σ N n a) = σ (TraceDual.tr (powBasis K N n) a) := by
  rw [TraceDual.tr_apply, TraceDual.tr_apply, map_sum]
  exact Finset.sum_congr rfl fun i _ => repr_liftEnd a i i

variable (K N) in
/-- The matrix coefficient of an operator. -/
noncomputable def coeffEnd (n : ℕ) (i l : Idx N n) :
    Module.End K (TPow K (Fin N → K) n) →ₗ[K] K :=
  (powBasis K N n).coord l ∘ₗ LinearMap.applyₗ (powBasis K N n i)

theorem coeffEnd_liftEnd {n : ℕ} (a : Module.End K (TPow K (Fin N → K) n)) (i l : Idx N n) :
    coeffEnd L N n i l (liftEnd σ N n a) = σ (coeffEnd K N n i l a) := repr_liftEnd a i l

end QOU.KohnoBCD.BMWTensor
