/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Tactic
import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.RingQuot
import MathlibExt.GAlgebraNoetherian

/-!
# Quantum `n × n` matrices are Noetherian

`O_q(Mₙ)` is the `R`-algebra on `x i j` (`i j : Fin n`) with the FRT relations: for `i < k`,
`j < l`,

* `x i j * x i l = q • x i l * x i j` (same row),
* `x i j * x k j = q • x k j * x i j` (same column),
* `x i l * x k j = x k j * x i l`,
* `x i j * x k l = x k l * x i j + (q − q⁻¹) • x i l * x k j`,

for a unit `q` of a commutative ring `R`.

* `isGRel`: in the row-major order of the generators and the lexicographic monomial order,
  `O_q(Mₙ)` is a G-algebra: the only correction term, `(q − q⁻¹) x i l x k j`, lies below
  `x i j x k l` because it misses the generator `x i j`, which comes first.
* `isNoetherianRing`: over a Noetherian `R`, `O_q(Mₙ)` is **left Noetherian**
  (`GAlgebra.isNoetherianRing`).
* `isNoetherianRing_op`: it is **right Noetherian**, through the anti-automorphism
  `x i j ↦ x (rev j) (rev i)` (`flip`).
* `QuantumSL`: `O_q(SLₙ)`, the quotient by `det_q = 1`, is left and right Noetherian.

This is the classical theorem that `O_q(Mₙ)` is an iterated Ore extension of `R`
(Artin–Schelter–Tate, *Quantum deformations of GLₙ*, CPAM 44 (1991); Goodearl–Warfield,
*An introduction to noncommutative Noetherian rings*, 2nd ed., Ch. 2), proved here from the
G-algebra presentation alone; the PBW theorem is not needed.
-/

set_option autoImplicit false

namespace QuantumMatrix

open Finsupp

variable {R : Type*} [CommRing R] (n : ℕ) (q : Rˣ)

/-- `q − q⁻¹`. -/
abbrev kap : R := (q : R) - ((q⁻¹ : Rˣ) : R)

/-- The FRT relations of `O_q(Mₙ)` on generators `ι (i, j)`. -/
inductive Rel : FreeAlgebra R (Fin n × Fin n) → FreeAlgebra R (Fin n × Fin n) → Prop
  | row (i j l : Fin n) (h : j < l) : Rel (FreeAlgebra.ι R (i, j) * FreeAlgebra.ι R (i, l))
      ((q : R) • (FreeAlgebra.ι R (i, l) * FreeAlgebra.ι R (i, j)))
  | col (i k j : Fin n) (h : i < k) : Rel (FreeAlgebra.ι R (i, j) * FreeAlgebra.ι R (k, j))
      ((q : R) • (FreeAlgebra.ι R (k, j) * FreeAlgebra.ι R (i, j)))
  | anti (i k j l : Fin n) (h₁ : i < k) (h₂ : j < l) :
      Rel (FreeAlgebra.ι R (i, l) * FreeAlgebra.ι R (k, j))
        (FreeAlgebra.ι R (k, j) * FreeAlgebra.ι R (i, l))
  | diag (i k j l : Fin n) (h₁ : i < k) (h₂ : j < l) :
      Rel (FreeAlgebra.ι R (i, j) * FreeAlgebra.ι R (k, l))
        (FreeAlgebra.ι R (k, l) * FreeAlgebra.ι R (i, j) +
          kap q • (FreeAlgebra.ι R (i, l) * FreeAlgebra.ι R (k, j)))

/-- **Quantum `n × n` matrices** `O_q(Mₙ)`. -/
abbrev OqM : Type _ := RingQuot (Rel n q)

variable {n}

/-- The generator `x i j`. -/
noncomputable def x (i j : Fin n) : OqM n q := RingQuot.mkAlgHom R (Rel n q) (FreeAlgebra.ι R (i, j))

theorem rel_row (i j l : Fin n) (h : j < l) : x q i j * x q i l = (q : R) • (x q i l * x q i j) := by
  simp only [x, ← map_mul, ← map_smul, RingQuot.mkAlgHom_rel R (Rel.row i j l h)]

theorem rel_col (i k j : Fin n) (h : i < k) : x q i j * x q k j = (q : R) • (x q k j * x q i j) := by
  simp only [x, ← map_mul, ← map_smul, RingQuot.mkAlgHom_rel R (Rel.col i k j h)]

theorem rel_anti (i k j l : Fin n) (h₁ : i < k) (h₂ : j < l) :
    x q i l * x q k j = x q k j * x q i l := by
  simp only [x, ← map_mul, RingQuot.mkAlgHom_rel R (Rel.anti (q := q) i k j l h₁ h₂)]

theorem rel_diag (i k j l : Fin n) (h₁ : i < k) (h₂ : j < l) :
    x q i j * x q k l = x q k l * x q i j + kap q • (x q i l * x q k j) := by
  simp only [x, ← map_mul, ← map_smul, ← map_add, RingQuot.mkAlgHom_rel R (Rel.diag i k j l h₁ h₂)]

/-- `q⁻¹`-commutation, the form the G-algebra condition uses. -/
theorem swap_of {a b : OqM n q} (h : a * b = (q : R) • (b * a)) :
    b * a = ((q⁻¹ : Rˣ) : R) • (a * b) := by
  rw [h, smul_smul, Units.inv_mul, one_smul]

/-! ## The G-algebra structure -/

/-- Row-major numbering of the generators. -/
abbrev e : Fin n × Fin n ≃ Fin (n * n) := finProdFinEquiv

/-- The generators in row-major order. -/
noncomputable def gen (t : Fin (n * n)) : OqM n q := x q (e.symm t).1 (e.symm t).2

theorem gen_e (i j : Fin n) : gen q (e (i, j)) = x q i j := by simp [gen]

theorem e_val (i j : Fin n) : (e (i, j) : ℕ) = j + n * i := by simp [finProdFinEquiv]

theorem e_lt_of_row {i k : Fin n} (j l : Fin n) (h : i < k) : e (i, j) < e (k, l) := by
  rw [Fin.lt_iff_val_lt_val, e_val, e_val]
  have h1 := Nat.mul_le_mul_left n (Nat.succ_le_of_lt (Fin.lt_iff_val_lt_val.mp h))
  rw [Nat.mul_succ] at h1
  have := j.isLt; omega

theorem e_lt_of_col (i : Fin n) {j l : Fin n} (h : j < l) : e (i, j) < e (i, l) := by
  rw [Fin.lt_iff_val_lt_val, e_val, e_val]
  have := Fin.lt_iff_val_lt_val.mp h; omega

theorem e_order {i j k l : Fin n} (h : e (i, j) < e (k, l)) : i < k ∨ (i = k ∧ j < l) := by
  rcases lt_trichotomy i k with hik | hik | hik
  · exact Or.inl hik
  · subst hik
    refine Or.inr ⟨rfl, ?_⟩
    rw [Fin.lt_iff_val_lt_val, e_val, e_val] at h
    exact Fin.lt_iff_val_lt_val.mpr (by omega)
  · exact absurd h (not_lt.mpr (e_lt_of_row l j hik).le)

theorem lex_pair_lt {N : ℕ} {a b t t' : Fin N} (ha : t < a) (hb : t < b) (ht : t < t') :
    (MonomialOrder.lex).toSyn (single a 1 + single b 1) <
      (MonomialOrder.lex).toSyn (single t 1 + single t' 1) := by
  rw [MonomialOrder.lex_lt_iff, Finsupp.Lex.lt_iff]
  refine ⟨t, fun j hj => ?_, ?_⟩
  · simp [(lt_trans hj ha).ne', (lt_trans hj hb).ne', hj.ne',
      (lt_trans hj ht).ne']
  · simp [ha.ne', hb.ne', ht.ne']

/-- **`O_q(Mₙ)` is a G-algebra** for the lexicographic order on row-major exponents. -/
theorem isGRel : GAlgebra.IsGRel (R := R) (gen (n := n) q) (MonomialOrder.lex) := by
  intro t t' htt'
  obtain ⟨⟨i, j⟩, rfl⟩ := e.surjective t
  obtain ⟨⟨k, l⟩, rfl⟩ := e.surjective t'
  simp only [gen_e]
  rcases e_order htt' with hik | ⟨rfl, hjl⟩
  · rcases lt_trichotomy j l with hjl | rfl | hlj
    · -- the diagonal relation: the correction is `- κ • x i l * x k j`
      refine ⟨1, ?_⟩
      rw [rel_diag q i k j l hik hjl, Units.val_one, one_smul,
        show x q k l * x q i j - (x q k l * x q i j + kap q • (x q i l * x q k j)) =
          (-kap q) • (x q i l * x q k j) by rw [sub_add_cancel_left]; exact (neg_smul (kap q) (x q i l * x q k j)).symm,
        ← gen_e, ← gen_e q k j, ← GAlgebra.mono_pair (gen q) (e_lt_of_row l j hik)]
      refine Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, ?_, rfl⟩)
      exact lex_pair_lt (e_lt_of_col i hjl) (e_lt_of_row j j hik) htt'
    · refine ⟨q⁻¹, ?_⟩
      rw [swap_of q (rel_col q i k j hik), sub_self]
      exact zero_mem _
    · refine ⟨1, ?_⟩
      rw [rel_anti q i k l j hik hlj, Units.val_one, one_smul, sub_self]
      exact zero_mem _
  · refine ⟨q⁻¹, ?_⟩
    rw [swap_of q (rel_row q i j l hjl), sub_self]
    exact zero_mem _

theorem adjoin_gen : Algebra.adjoin R (Set.range (gen (n := n) q)) = ⊤ := by
  suffices h : ∀ f, RingQuot.mkAlgHom R (Rel n q) f ∈ Algebra.adjoin R (Set.range (gen q)) by
    refine eq_top_iff.mpr fun z _ => ?_
    obtain ⟨f, rfl⟩ := RingQuot.mkAlgHom_surjective R (Rel n q) z
    exact h f
  intro f
  induction f using FreeAlgebra.induction with
  | grade0 r => rw [AlgHom.commutes]; exact Subalgebra.algebraMap_mem _ r
  | grade1 p =>
    obtain ⟨i, j⟩ := p
    exact Algebra.subset_adjoin ⟨e (i, j), gen_e q i j⟩
  | mul a b ha hb => rw [map_mul]; exact Subalgebra.mul_mem _ ha hb
  | add a b ha hb => rw [map_add]; exact Subalgebra.add_mem _ ha hb

/-- **`O_q(Mₙ)` is left Noetherian** over any Noetherian commutative ring, for a unit `q`. -/
theorem isNoetherianRing [IsNoetherianRing R] : IsNoetherianRing (OqM n q) :=
  GAlgebra.isNoetherianRing (isGRel q) (adjoin_gen q)

/-! ## Right Noetherian, via the anti-automorphism `x i j ↦ x (rev j) (rev i)` -/

/-- The anti-automorphism `x i j ↦ x (rev j) (rev i)`, into `O_q(Mₙ)ᵐᵒᵖ`. -/
noncomputable def flip : OqM n q →ₐ[R] (OqM n q)ᵐᵒᵖ :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R fun p => MulOpposite.op (x q p.2.rev p.1.rev), by
    rintro _ _ ⟨⟩
    · rename_i i j l h
      simp only [map_mul, map_smul, FreeAlgebra.lift_ι_apply, ← MulOpposite.op_mul,
        ← MulOpposite.op_smul]
      rw [rel_col q l.rev j.rev i.rev (Fin.rev_lt_rev.mpr h)]
    · rename_i i k j h
      simp only [map_mul, map_smul, FreeAlgebra.lift_ι_apply, ← MulOpposite.op_mul,
        ← MulOpposite.op_smul]
      rw [rel_row q j.rev k.rev i.rev (Fin.rev_lt_rev.mpr h)]
    · rename_i i k j l h₁ h₂
      simp only [map_mul, FreeAlgebra.lift_ι_apply, ← MulOpposite.op_mul]
      rw [rel_anti q l.rev j.rev k.rev i.rev (Fin.rev_lt_rev.mpr h₂) (Fin.rev_lt_rev.mpr h₁)]
    · rename_i i k j l h₁ h₂
      simp only [map_mul, map_smul, map_add, FreeAlgebra.lift_ι_apply, ← MulOpposite.op_mul,
        ← MulOpposite.op_smul, ← MulOpposite.op_add]
      rw [rel_diag q l.rev j.rev k.rev i.rev (Fin.rev_lt_rev.mpr h₂) (Fin.rev_lt_rev.mpr h₁),
        rel_anti q l.rev j.rev k.rev i.rev (Fin.rev_lt_rev.mpr h₂) (Fin.rev_lt_rev.mpr h₁)]⟩

theorem flip_x (i j : Fin n) : flip q (x q i j) = MulOpposite.op (x q j.rev i.rev) := by
  simp [flip, x, RingQuot.liftAlgHom_mkAlgHom_apply]

theorem flip_surjective : Function.Surjective (flip (n := n) q) := by
  intro z
  obtain ⟨f, hf⟩ := RingQuot.mkAlgHom_surjective R (Rel n q) z.unop
  rw [← MulOpposite.op_unop z, ← hf]
  clear hf z
  induction f using FreeAlgebra.induction with
  | grade0 r => exact ⟨algebraMap R _ r, by simp [AlgHom.commutes]⟩
  | grade1 p =>
    obtain ⟨i, j⟩ := p
    exact ⟨x q j.rev i.rev, by rw [flip_x, Fin.rev_rev, Fin.rev_rev]; rfl⟩
  | mul a b ha hb =>
    obtain ⟨a', ha'⟩ := ha
    obtain ⟨b', hb'⟩ := hb
    exact ⟨b' * a', by rw [map_mul, ha', hb', map_mul, MulOpposite.op_mul]⟩
  | add a b ha hb =>
    obtain ⟨a', ha'⟩ := ha
    obtain ⟨b', hb'⟩ := hb
    exact ⟨a' + b', by rw [map_add, ha', hb', map_add, MulOpposite.op_add]⟩

/-- **`O_q(Mₙ)` is right Noetherian**: `O_q(Mₙ)ᵐᵒᵖ` is (left) Noetherian. -/
theorem isNoetherianRing_op [IsNoetherianRing R] : IsNoetherianRing (OqM n q)ᵐᵒᵖ := by
  haveI := isNoetherianRing (n := n) q
  exact isNoetherianRing_of_surjective _ _ (flip q).toRingHom (flip_surjective q)

end QuantumMatrix

/-! ## Quantum `SLₙ` -/

namespace QuantumSL

open QuantumMatrix

variable {R : Type*} [CommRing R] (n : ℕ) (q : Rˣ)

/-- The number of inversions of a permutation. -/
def inv (σ : Equiv.Perm (Fin n)) : ℕ :=
  ((Finset.univ : Finset (Fin n × Fin n)).filter fun p => p.1 < p.2 ∧ σ p.2 < σ p.1).card

/-- The quantum determinant `det_q = Σ_σ (−q)^{ℓ(σ)} x 0 (σ 0) ⋯ x (n-1) (σ (n-1))`, in the free
algebra. -/
noncomputable def qdetFree : FreeAlgebra R (Fin n × Fin n) :=
  ∑ σ : Equiv.Perm (Fin n), ((-(q : R)) ^ inv n σ) •
    (List.ofFn fun i => FreeAlgebra.ι R (i, σ i)).prod

/-- The relations of `O_q(SLₙ)`: those of `O_q(Mₙ)` and `det_q = 1`. -/
inductive Rel : FreeAlgebra R (Fin n × Fin n) → FreeAlgebra R (Fin n × Fin n) → Prop
  | of {a b : FreeAlgebra R (Fin n × Fin n)} : QuantumMatrix.Rel n q a b → Rel a b
  | det : Rel (qdetFree n q) 1

/-- **Quantum `SLₙ`**: `O_q(SLₙ) = O_q(Mₙ) / (det_q − 1)`. -/
abbrev OqSL : Type _ := RingQuot (Rel n q)

/-- The quotient map `O_q(Mₙ) → O_q(SLₙ)`. -/
noncomputable def ofM : OqM n q →ₐ[R] OqSL n q :=
  RingQuot.liftAlgHom R ⟨RingQuot.mkAlgHom R (Rel n q), fun _ _ h =>
    RingQuot.mkAlgHom_rel R (Rel.of h)⟩

theorem ofM_surjective : Function.Surjective (ofM n q) := by
  intro z
  obtain ⟨f, rfl⟩ := RingQuot.mkAlgHom_surjective R (Rel n q) z
  exact ⟨RingQuot.mkAlgHom R (QuantumMatrix.Rel n q) f,
    RingQuot.liftAlgHom_mkAlgHom_apply R _ _ _⟩

/-- The quantum determinant is `1` in `O_q(SLₙ)`. -/
theorem qdet_eq_one :
    ofM n q (RingQuot.mkAlgHom R (QuantumMatrix.Rel n q) (qdetFree n q)) = 1 := by
  rw [ofM, RingQuot.liftAlgHom_mkAlgHom_apply]
  simpa using RingQuot.mkAlgHom_rel R (Rel.det (n := n) (q := q))

/-- **`O_q(SLₙ)` is left Noetherian** over any Noetherian commutative ring, for a unit `q`. -/
theorem isNoetherianRing [IsNoetherianRing R] : IsNoetherianRing (OqSL n q) := by
  haveI := QuantumMatrix.isNoetherianRing (n := n) q
  exact isNoetherianRing_of_surjective _ _ (ofM n q).toRingHom (ofM_surjective n q)

/-- **`O_q(SLₙ)` is right Noetherian**: `O_q(SLₙ)ᵐᵒᵖ` is (left) Noetherian. -/
theorem isNoetherianRing_op [IsNoetherianRing R] : IsNoetherianRing (OqSL n q)ᵐᵒᵖ := by
  haveI := QuantumMatrix.isNoetherianRing_op (n := n) q
  refine isNoetherianRing_of_surjective _ _ (ofM n q).toRingHom.op fun z => ?_
  obtain ⟨y, hy⟩ := ofM_surjective n q z.unop
  exact ⟨MulOpposite.op y, by simp [hy]⟩

end QuantumSL
