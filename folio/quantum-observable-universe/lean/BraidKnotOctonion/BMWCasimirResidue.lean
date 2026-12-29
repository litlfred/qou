import BraidKnotOctonion.BMWFormLie
import BraidKnotOctonion.BMWVectorStrands

/-!
# The Casimir on two factors is the residue `½ (P_ab - K_ab)`

For a spanning family `X_c` of the Lie algebra `formLie (d 1)` of a vector family, `so(N)` or
`sp(N)`, with trace-dual family `Y_c`, the Casimir `Σ_c X_c^{(a)} Y_c^{(b)}` on the factors `a ≠ b`
of `(K^N)^{⊗n}` is the residue `brauerRes` of the KZ connection (`casimir_site_eq_brauerRes`).

## Base ring (§7c)

Any commutative ring in which `2` is invertible.
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.BMWTensor

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

open TensorProduct HeckeTemperleyLieb.YangBaxterBraidAction PairExtension RMatrixBraid Equiv

universe u

variable {K : Type u} [CommRing K] {N : ℕ} {ε : ℤˣ} {d : Kˣ → Fin N → Kˣ}

/-- The Casimir `Σ_c X_c^{(a)} Y_c^{(b)}` on the factors `a`, `b`. -/
noncomputable def casimirAt {ι : Type*} [Fintype ι] (n : ℕ) (X Y : ι → Module.End K (Fin N → K))
    (a b : Fin n) : Module.End K (TPow K (Fin N → K) n) :=
  ∑ c, site n a (X c) * site n b (Y c)

theorem casimir_site_eq_brauerRes (h : IsVectorFamily ε d) {i2 : K} (h2 : 2 * i2 = 1)
    {ι : Type*} [Fintype ι] [DecidableEq ι] {X Y : ι → Module.End K (Fin N → K)}
    (hY : ∀ a, Y a ∈ formLie (d 1))
    (hspan : (formLie (d 1)).toSubmodule ≤ Submodule.span K (Set.range X))
    (hdual : ∀ a b, LinearMap.trace K _ (X a * Y b) = if a = b then 1 else 0) {n : ℕ}
    {A : Type*} [Ring A] [Algebra K A] (f : Module.End K (TPow K (Fin N → K) (n + 2)) →ₐ[K] A)
    {a b : Fin (n + 2)} (hab : a ≠ b) :
    f (casimirAt (n + 2) X Y a b) =
      brauerRes (permIn f) ((sgn K ε : K) • f (strand (capCup (cupT (d 1)) (capT (d 1))) n 0))
        i2 a b := by
  have e1 := permOp_pair n (pairPerm a b) X Y
  rw [pairPerm_zero hab, pairPerm_one, casimir_eq h.mul_self (h.rev 1) h2 hY hspan hdual] at e1
  obtain ⟨φ, hφ⟩ := exists_strandHom (K := K) (V := Fin N → K) n 0
  have e4 (p E : Module.End K ((Fin N → K) ⊗[K] (Fin N → K))) (c : K) :
      strand (i2 • (p - c • E)) n 0 = i2 • (strand p n 0 - c • strand E n 0) := by
    rw [← hφ, ← hφ, ← hφ]
    exact (map_smul φ i2 _).trans (congrArg (i2 • ·)
      ((map_sub φ p (c • E)).trans (congrArg (φ p - ·) (map_smul φ c E))))
  have e2 : permIn f (swap 0 1) =
      f (strand (TensorProduct.comm K (Fin N → K) (Fin N → K)).toLinearMap n 0) :=
    permIn_adjSwap f 0
  have e3 := P_conj_swap (P := permIn f) (pairPerm a b) 0 1
  rw [pairPerm_zero hab, pairPerm_one, e2] at e3
  rw [casimirAt, e1, e4, brauerRes, pairOp, if_neg hab, ← e3]
  simp only [map_mul, map_smul, map_sub, mul_smul_comm, smul_mul_assoc, mul_sub, sub_mul]
  rfl

end QOU.KohnoBCD.BMWTensor
