import BraidKnotOctonion.BMWTensorInclusion
import BraidKnotOctonion.BMWVectorFamily

/-!
# Vector families on more strands

What the comparison with the KZ monodromy uses of a family `IsVectorFamily ε d` at `s = 1`, read in
an algebra `A` through a homomorphism `f` of `End ((K^N)^{⊗(n+2)})`.

* `IsVectorFamily.isBrauer`: the permutations of the factors and `ε K_{01}` satisfy the relations of
  the Brauer algebra, so they give KZ residues.
* `exists_incl_perm`: the inclusion of the operators on the first factors carries permutations to
  permutations.
* `cups_capCup_ne_zero`: `K_{01} K_{23} ⋯ ≠ 0`.
-/

set_option autoImplicit false

namespace QOU.KohnoBCD

/-- The relations are carried along homomorphisms. -/
lemma IsBMWRep.map {K A B : Type*} [CommRing K] [Ring A] [Algebra K A] [Ring B] [Algebra K B]
    {m : ℕ} {z r r' δ : K} {t e : Fin m → A} (h : IsBMWRep m z r r' δ t e) (f : A →ₐ[K] B) :
    IsBMWRep m z r r' δ (fun i => f (t i)) fun i => f (e i) := by
  have hf {x y : A} (hxy : x = y) : f x = f y := congrArg f hxy
  constructor
  case tt_far => intro i j hij; simpa only [map_mul] using hf (h.tt_far i j hij)
  case te_far => intro i j hij; simpa only [map_mul] using hf (h.te_far i j hij)
  case et_far => intro i j hij; simpa only [map_mul] using hf (h.et_far i j hij)
  case ee_far => intro i j hij; simpa only [map_mul] using hf (h.ee_far i j hij)
  case braid => intro i j hij; simpa only [map_mul] using hf (h.braid i j hij)
  case skein =>
    intro i
    simpa only [map_mul, map_sub, map_add, map_one, map_smul] using hf (h.skein i)
  case te => intro i; simpa only [map_mul, map_smul] using hf (h.te i)
  case et => intro i; simpa only [map_mul, map_smul] using hf (h.et i)
  case ee => intro i; simpa only [map_mul, map_smul] using hf (h.ee i)
  case eee => intro i j hij; simpa only [map_mul] using hf (h.eee i j hij)
  case eee' => intro i j hij; simpa only [map_mul] using hf (h.eee' i j hij)
  case tte => intro i j hij; simpa only [map_mul] using hf (h.tte i j hij)
  case tte' => intro i j hij; simpa only [map_mul] using hf (h.tte' i j hij)
  case ett => intro i j hij; simpa only [map_mul] using hf (h.ett i j hij)
  case ett' => intro i j hij; simpa only [map_mul] using hf (h.ett' i j hij)
  case ete => intro i j hij; simpa only [map_mul, map_smul] using hf (h.ete i j hij)
  case ete' => intro i j hij; simpa only [map_mul, map_smul] using hf (h.ete' i j hij)

/-- **The contraction of neighbouring strands** is the generator `e_j`. -/
theorem IsBMWRep.pairOp_adj {K A : Type*} [CommRing K] [Ring A] [Algebra K A] {n : ℕ} {ε δ : K}
    {t e : Fin (n + 1) → A} (hε : ε * ε = 1) (h : IsBMWRep (n + 1) 0 ε ε δ t e)
    {P : Equiv.Perm (Fin (n + 2)) →* A} (hP : ∀ j, P (KZHolonomy.adjSwap j) = t j)
    (j : Fin (n + 1)) : pairOp P (ε • e 0) j.castSucc j.succ = ε • e j := by
  have hB := IsBrauer.of_bmw hε h hP
  obtain ⟨j, hj⟩ := j
  induction j with
  | zero => exact hB.pairOp_zero_one
  | succ j ih =>
    have hj' : j < n + 1 := by omega
    let i : Fin (n + 1) := ⟨j, hj'⟩
    let i' : Fin (n + 1) := ⟨j + 1, hj⟩
    have a := hB.conj_pairOp (KZHolonomy.adjSwap i * KZHolonomy.adjSwap i') i.castSucc i.succ
    have e1 : (KZHolonomy.adjSwap i * KZHolonomy.adjSwap i') i.castSucc = i'.castSucc := by
      rw [Equiv.Perm.mul_apply, KZHolonomy.adjSwap, KZHolonomy.adjSwap,
        Equiv.swap_apply_of_ne_of_ne (a := i'.castSucc), Equiv.swap_apply_left]
      · rfl
      all_goals (simp only [ne_eq, Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ, i, i']; omega)
    have e2 : (KZHolonomy.adjSwap i * KZHolonomy.adjSwap i') i.succ = i'.succ := by
      rw [Equiv.Perm.mul_apply, KZHolonomy.adjSwap, KZHolonomy.adjSwap,
        show i.succ = i'.castSucc from rfl, Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne]
      all_goals (simp only [ne_eq, Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ, i, i']; omega)
    rw [e1, e2, ih hj', map_mul, hP, hP] at a
    have c : t i * t i' * (ε • e i) = (ε • e i') * (t i * t i') := by
      rw [mul_smul_comm, smul_mul_assoc, h.tte i i' rfl, ← mul_assoc, h.ett' i i' rfl]
    have p : t i * t i' * P (KZHolonomy.adjSwap i * KZHolonomy.adjSwap i')⁻¹ = 1 := by
      rw [← hP, ← hP, ← map_mul, ← map_mul, mul_inv_cancel, map_one]
    rw [← a, show (⟨j, hj'⟩ : Fin (n + 1)) = i from rfl, c, mul_assoc, p, mul_one]

namespace BMWTensor

open TensorProduct HeckeTemperleyLieb.YangBaxterBraidAction PairExtension RMatrixBraid Equiv
open KZHolonomy

universe u

variable {K : Type u} [CommRing K] {N : ℕ}

/-- The permutations of the factors, in an algebra `A`. -/
noncomputable abbrev permIn {A : Type*} [Ring A] [Algebra K A] {n : ℕ}
    (f : Module.End K (TPow K (Fin N → K) n) →ₐ[K] A) : Perm (Fin n) →* A :=
  (MonoidHomClass.toMonoidHom f).comp (permOp n)

lemma permIn_adjSwap {A : Type*} [Ring A] [Algebra K A] {n : ℕ}
    (f : Module.End K (TPow K (Fin N → K) (n + 2)) →ₐ[K] A) (j : Fin (n + 1)) :
    permIn f (adjSwap j) =
      f (strand (TensorProduct.comm K (Fin N → K) (Fin N → K)).toLinearMap n j) :=
  congrArg f (permOp_adjSwap n j)

lemma sgn_mul_sgn_mul (ε : ℤˣ) (x : K) : (sgn K ε : K) * ((sgn K ε : K) * x) = x := by
  rw [← mul_assoc, ← Units.val_mul, sgn_mul_self, Units.val_one, one_mul]

/-- **At `s = 1` a family gives KZ residues.** -/
theorem IsVectorFamily.isBrauer {ε : ℤˣ} {d : Kˣ → Fin N → Kˣ} (h : IsVectorFamily ε d) {n : ℕ}
    {A : Type*} [Ring A] [Algebra K A] (f : Module.End K (TPow K (Fin N → K) (n + 2)) →ₐ[K] A) :
    IsBrauer (permIn f) ((sgn K ε : K) • f (strand (capCup (cupT (d 1)) (capT (d 1))) n 0))
      (sgn K ε : K) (N : K) := by
  have a := IsBrauer.of_bmw (P := permIn f) (by rw [← Units.val_mul, sgn_mul_self, Units.val_one])
    ((h.isBMWRep_one n).map f) (permIn_adjSwap f)
  rwa [sgn_mul_sgn_mul] at a

/-- **Operators on the first factors**, with permutations. -/
theorem exists_incl_perm {n m : ℕ} (h : n ≤ m) :
    ∃ f : Module.End K (TPow K (Fin (N + 1) → K) (n + 2)) →ₐ[K]
        Module.End K (TPow K (Fin (N + 1) → K) (m + 2)),
      Function.Injective f ∧
      (∀ (c : Module.End K ((Fin (N + 1) → K) ⊗[K] (Fin (N + 1) → K))) (i : ℕ), i ≤ n →
        f (strand c n i) = strand c m i) ∧
      ∀ π, f (permOp (n + 2) π) =
        permOp (m + 2) (extPerm (Nat.succ_le_succ (Nat.succ_le_succ h)) π) := by
  obtain ⟨f, hf, hs⟩ := exists_incl (K := K) (V := Fin (N + 1) → K) (LinearMap.proj 0) (v := 1)
    rfl h
  refine ⟨f, hf, hs, fun π => ?_⟩
  refine DFunLike.congr_fun (monoidHom_ext_adjSwap
    (P := (MonoidHomClass.toMonoidHom f).comp (permOp (n + 2)))
    (Q := (permOp (m + 2)).comp (extPerm (Nat.succ_le_succ (Nat.succ_le_succ h)))) fun j => ?_) π
  refine (congrArg f (permOp_adjSwap n j)).trans ((hs _ _ (Nat.lt_succ_iff.1 j.isLt)).trans ?_)
  rw [MonoidHom.comp_apply, extPerm_adjSwap (Nat.succ_le_succ h), permOp_adjSwap]
  rfl

/-- **The contractions of disjoint pairs of factors have a nonzero product.** -/
theorem cups_capCup_ne_zero [Nontrivial K] (d : Fin (N + 1) → Kˣ) {n k : ℕ} (hk : 2 * k ≤ n) :
    cups (fun i : Fin (n + 1) => strand (capCup (cupT d) (capT d)) n i) k ≠ 0 := by
  refine cups_strand_ne_zero (LinearMap.proj 0) (v := 1) rfl
    ((tf (stdForm K (N + 1)) (stdForm K (N + 1))).flip (e (Fin.rev 0) ⊗ₜ e 0)) (x := e 0)
    (y := e (Fin.rev 0)) ?_ hk
  change tf (stdForm K (N + 1)) (stdForm K (N + 1)) (capCup (cupT d) (capT d)
    (e 0 ⊗ₜ e (Fin.rev 0))) (e (Fin.rev 0) ⊗ₜ e 0) = 1
  rw [capCup_apply, if_pos ⟨rfl, rfl⟩, mul_inv_cancel, Units.val_one]

end BMWTensor

end QOU.KohnoBCD
