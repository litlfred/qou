/-
Copyright (c) 2027 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.LiftingDescent.OqSU2FRTCoend

/-!
# Intertwiners are closed under composition and linear combination; the Kauffman braiding

`Intertwines D M` asks the matrix `M` to intertwine the matrices of a family `D`. This file shows
that the matrices a given `M` intertwines are closed under identities, composition and `R`-linear
combination (`IntertwinesMat.id`, `.comp`, `.add`, `.smul`). So a morphism built from the cup and
the cap by these operations imposes no relation on the coend beyond those of the cup and the cap.

In particular every `M` that intertwines the cup and the cap of the fundamental representation
intertwines `s • id + t • (cup ∘ cap)` on `V ⊗ V` for all scalars `s, t`
(`intertwines_kauffman`), and adding such a morphism to the cup and the cap leaves the
intertwining matrices unchanged (`intertwines_kauffmanData_iff`). That the braiding of the
fundamental representation has this form (with these cup and cap, `s = q` and `t = -q⁻¹` up to an
overall scalar) is not formalised here.
-/

set_option autoImplicit false

open Coproduct

namespace QOU.Audit.KauffmanCoend

variable {R : Type*} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]
variable {A : Type*} [Semiring A] [Algebra R A]

/-- `M` intertwines one matrix `F` from the `a`-th to the `b`-th tensor power. -/
def IntertwinesMat (M : Matrix n n A) (a b : ℕ) (F : (Fin b → n) → (Fin a → n) → R) : Prop :=
  ∀ (w : Fin b → n) (w' : Fin a → n),
    ∑ v, F w v • tpow M a v w' = ∑ v, F v w' • tpow M b w v

namespace IntertwinesMat

variable {M : Matrix n n A}

theorem id (a : ℕ) : IntertwinesMat M a a fun w v => if w = v then (1 : R) else 0 :=
  fun w w' => by
    simp only [ite_smul, one_smul, zero_smul, Finset.sum_ite_eq, Finset.sum_ite_eq',
      Finset.mem_univ, if_true]

theorem add {a b : ℕ} {F G : (Fin b → n) → (Fin a → n) → R} (hF : IntertwinesMat M a b F)
    (hG : IntertwinesMat M a b G) : IntertwinesMat M a b (F + G) := fun w w' => by
  simp only [Pi.add_apply, add_smul, Finset.sum_add_distrib, hF w w', hG w w']

theorem smul {a b : ℕ} {F : (Fin b → n) → (Fin a → n) → R} (r : R) (hF : IntertwinesMat M a b F) :
    IntertwinesMat M a b (r • F) := fun w w' => by
  simp only [Pi.smul_apply, smul_eq_mul, mul_smul, ← Finset.smul_sum, hF w w']

/-- The composite `G ∘ F` of two intertwined matrices is intertwined. -/
theorem comp {a b c : ℕ} {F : (Fin b → n) → (Fin a → n) → R} {G : (Fin c → n) → (Fin b → n) → R}
    (hF : IntertwinesMat M a b F) (hG : IntertwinesMat M b c G) :
    IntertwinesMat M a c fun z v => ∑ y, G z y * F y v := fun w w' => by
  calc ∑ v, (∑ y, G w y * F y v) • tpow M a v w'
      = ∑ y, G w y • ∑ v, F y v • tpow M a v w' := by
        simp only [Finset.sum_smul, Finset.smul_sum, mul_smul]
        rw [Finset.sum_comm]
    _ = ∑ y, G w y • ∑ x, F x w' • tpow M b y x :=
        Finset.sum_congr rfl fun y _ => by rw [hF y w']
    _ = ∑ x, F x w' • ∑ y, G w y • tpow M b y x := by
        simp only [Finset.smul_sum, smul_smul]
        rw [Finset.sum_comm]
        simp only [mul_comm]
    _ = ∑ x, F x w' • ∑ z, G z x • tpow M c w z :=
        Finset.sum_congr rfl fun x _ => by rw [hG w x]
    _ = ∑ z, (∑ y, G z y * F y w') • tpow M c w z := by
        simp only [Finset.sum_smul, Finset.smul_sum, smul_smul]
        rw [Finset.sum_comm]
        simp only [mul_comm]

end IntertwinesMat

omit [DecidableEq n] in
theorem Intertwines.mat {D : IntertwinerData R n} {M : Matrix n n A} (h : Intertwines D M)
    (f : D.ι) : IntertwinesMat M (D.src f) (D.tgt f) (D.mat f) := h f

variable (q : Rˣ)

/-- The matrix of `cup ∘ cap : V ⊗ V → 𝟙 → V ⊗ V`. -/
def cupCap : (Fin 2 → Fin 2) → (Fin 2 → Fin 2) → R := fun w v =>
  ∑ _y : Fin 0 → Fin 2, qForm q (w 0) (w 1) * qForm q (v 0) (v 1)

/-- The Kauffman form `s • id + t • (cup ∘ cap)` on `V ⊗ V`. -/
def kauffman (s t : R) : (Fin 2 → Fin 2) → (Fin 2 → Fin 2) → R :=
  s • (fun w v => if w = v then 1 else 0) + t • cupCap q

/-- **The Kauffman braiding imposes nothing new.** A matrix that intertwines the cup and the cap
intertwines `s • id + t • (cup ∘ cap)` for all `s, t`. -/
theorem intertwines_kauffman {M : Matrix (Fin 2) (Fin 2) A} (h : Intertwines (fundData q) M)
    (s t : R) : IntertwinesMat M 2 2 (kauffman q s t) :=
  ((IntertwinesMat.id (R := R) 2).smul s).add
    (((Intertwines.mat h Duality.cap).comp (Intertwines.mat h Duality.cup)).smul t)

/-- The cup, the cap and a Kauffman braiding, as one family. -/
def kauffmanData (s t : R) : IntertwinerData.{0} R (Fin 2) where
  ι := Option Duality
  src f := match f with
    | none => 2
    | some g => (fundData q).src g
  tgt f := match f with
    | none => 2
    | some g => (fundData q).tgt g
  mat f := match f with
    | none => kauffman q s t
    | some g => (fundData q).mat g

/-- Adding the braiding leaves the intertwining matrices unchanged. -/
theorem intertwines_kauffmanData_iff (s t : R) (M : Matrix (Fin 2) (Fin 2) A) :
    Intertwines (kauffmanData q s t) M ↔ Intertwines (fundData q) M := by
  constructor
  · intro h g
    exact h (some g)
  · intro h f
    cases f with
    | none => exact intertwines_kauffman q h s t
    | some g => exact h g

end QOU.Audit.KauffmanCoend
