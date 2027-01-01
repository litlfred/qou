import QOU.Transcendental.Representations.SU2Irreducibles
import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.Topology.Instances.Matrix
import Mathlib.Analysis.Complex.Basic

/-!
# `SU(2)` itself: its irreducible representations, Clebsch–Gordan, and `Sym²` of the adjoint

The statements for Mathlib's group `SU(2)`, the unitary `2 × 2` matrices of determinant `1`. This
file identifies that group with the unitary elements of `SL₂(ℂ)` (`isSU2`). The files in `SU2Group/`,
one for each theorem below, read off the results of `MathlibExt.SL2GroupClebschGordan` and
`QOU.Transcendental.Representations.SU2Irreducibles`.

* `spinRep n`: the representation `V_{n/2}` of `SU(2)`, on binary forms of degree `n`.
* `clebsch_gordan`: `V_{m/2} ⊗ V_{n/2} ≅ ⊕_k V_{(m+n)/2−k}`, and the swap for `m = n`.
* `exists_iso_spinRep`: the irreducible continuous representations of finite dimension are the
  `spinRep n`, each once; each `spinRep n` is irreducible by `isSU2.eq_bot_or_top`.
* `spin_labels`: this together with the simple modules of `U_q(sl₂)`, `q` not a root of unity.

`Sym²(V_1) ≅ V_0 ⊕ V_2` for `SU(2)` is `SL2.unitary_sym2_adjoint`, stated for the unitary elements of
`SL₂(K)` over a field with an involution; `isSU2` carries the matrix description of `SU(2)`.

-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. V
-/

set_option autoImplicit false

open TensorProduct Sl2Mod

namespace QOU.SU2

/-- The group `SU(2)`. -/
abbrev SU₂ : Type := ↥(Matrix.specialUnitaryGroup (Fin 2) ℂ)

/-- The entries of an element of `SU(2)`, as an element of `SL₂(ℂ)`. -/
def toSL2 : SU₂ →* SL2 ℂ where
  toFun u := ⟨u.1 0 0, u.1 0 1, u.1 1 0, u.1 1 1, by
    have := (Matrix.mem_specialUnitaryGroup_iff.1 u.2).2
    rwa [Matrix.det_fin_two] at this⟩
  map_one' := by ext <;> simp
  map_mul' u v := by ext <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

instance : ContinuousInv SU₂ :=
  ⟨by
    have : Continuous fun u : SU₂ => star u.1 := continuous_star.comp continuous_subtype_val
    exact this.subtype_mk _⟩

instance : IsTopologicalGroup SU₂ where

open Matrix in
/-- `SU(2)` is the group of unitary elements of `SL₂(ℂ)`. The key step: a matrix of determinant `1`
is special unitary exactly when its rows are `(a, b)` and `(−b̄, ā)`, since its inverse is its
adjugate, so it is unitary exactly when its conjugate transpose is the adjugate. -/
theorem isSU2 : IsSU2 toSL2 := by
  have key : ∀ {A : Matrix (Fin 2) (Fin 2) ℂ}, A.det = 1 →
      (A ∈ specialUnitaryGroup (Fin 2) ℂ ↔ A 1 1 = star (A 0 0) ∧ A 1 0 = -star (A 0 1)) := by
    intro A hd
    have h : A * A.adjugate = 1 := by rw [A.mul_adjugate, hd, one_smul]
    have hs : A ∈ specialUnitaryGroup (Fin 2) ℂ ↔ star A = A.adjugate := by
      rw [mem_specialUnitaryGroup_iff, and_iff_left hd]
      exact ⟨fun hu => left_inv_eq_right_inv (mem_unitaryGroup_iff'.1 hu) h,
        fun hs => mem_unitaryGroup_iff.2 (hs ▸ h)⟩
    rw [hs, A.adjugate_fin_two, ← Matrix.ext_iff]
    simp only [Fin.forall_fin_two, star_apply, of_apply, cons_val',
      cons_val_zero, cons_val_one, cons_val_fin_one]
    constructor
    · rintro ⟨⟨h1, -⟩, h3, -⟩
      exact ⟨h1.symm, by rw [h3, neg_neg]⟩
    · rintro ⟨h1, h2⟩
      simp [h1, h2]
  exact
  { mem := fun u => (key (Matrix.mem_specialUnitaryGroup_iff.1 u.2).2).1 u.2
    surj := by
      rintro g ⟨hd, hc⟩
      refine ⟨⟨!![g.a, g.b; g.c, g.d], ?_⟩, by ext <;> simp [toSL2]⟩
      exact (key (by rw [Matrix.det_fin_two_of, g.det])).2 ⟨hd, hc⟩
    inj := by
      intro u v h
      ext i j
      fin_cases i <;> fin_cases j
      exacts [congrArg SL2.a h, congrArg SL2.b h, congrArg SL2.c h, congrArg SL2.d h]
    cont_a := (continuous_apply_apply 0 0).comp continuous_subtype_val
    cont_b := (continuous_apply_apply 0 1).comp continuous_subtype_val }

/-- `SU(2)` is compact: closed in the matrices, with entries of absolute value at most `1`. -/
instance : CompactSpace SU₂ := by
  refine isCompact_iff_compactSpace (s := (Matrix.specialUnitaryGroup (Fin 2) ℂ :
    Set (Matrix (Fin 2) (Fin 2) ℂ))).1 ?_
  have hcl : IsClosed (Matrix.specialUnitaryGroup (Fin 2) ℂ : Set (Matrix (Fin 2) (Fin 2) ℂ)) := by
    have : (Matrix.specialUnitaryGroup (Fin 2) ℂ : Set (Matrix (Fin 2) (Fin 2) ℂ)) =
        {A | A * star A = 1} ∩ {A | A.det = 1} := by
      ext A
      exact Matrix.mem_specialUnitaryGroup_iff.trans (and_congr_left' Matrix.mem_unitaryGroup_iff)
    rw [this]
    exact (isClosed_eq (continuous_id.mul continuous_star) continuous_const).inter
      (isClosed_eq continuous_id.matrix_det continuous_const)
  refine IsCompact.of_isClosed_subset (isCompact_univ_pi fun _ : Fin 2 =>
    isCompact_univ_pi fun _ : Fin 2 => isCompact_closedBall (0 : ℂ) 1) hcl ?_
  intro A hA i _ j _
  rw [mem_closedBall_zero_iff]
  have h1 := congrFun (congrFun (Matrix.mem_unitaryGroup_iff'.1
    (Matrix.mem_specialUnitaryGroup_iff.1 hA).1) j) j
  rw [Matrix.mul_apply, Matrix.one_apply_eq] at h1
  have h2 : ∑ k, ‖A k j‖ ^ 2 = 1 := by
    have : ((∑ k, ‖A k j‖ ^ 2 : ℝ) : ℂ) = 1 := by
      rw [← h1, Complex.ofReal_sum]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [Matrix.star_apply, Complex.star_def, mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq]
    exact_mod_cast this
  have h3 := Finset.single_le_sum (f := fun k => ‖A k j‖ ^ 2) (fun k _ => sq_nonneg _)
    (Finset.mem_univ i)
  rw [h2] at h3
  exact (sq_le_one_iff₀ (norm_nonneg _)).1 h3

/-- The representation `V_{n/2}` of `SU(2)`, of spin `n/2` and dimension `n + 1`: binary forms of
degree `n`, with `SU(2)` acting by linear substitution. -/
noncomputable def spinRep (n : ℕ) : Representation ℂ SU₂ (Fin (n + 1) → ℂ) :=
  (SL2.repV n).comp toSL2

end QOU.SU2
