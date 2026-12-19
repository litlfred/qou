import QOU.BraidsAndKnots.CupAlgebraHilbertInstance
import QOU.GrobnerShirshov.QSerreStandard
import Mathlib.FieldTheory.IsAlgClosed.Basic
import UGB.GrobnerShirshov.AlgOps

/-!
# The cup algebra's Hilbert function does not depend on the choice of generators

`hilb E d` is the rank of the degree-`d` piece of `A_E = k⟨x₁,…,xₙ⟩ / (Σ E_ij x_i x_j)`, defined
on Mathlib's free algebra with no rewriting system and no word order. Two facts:

* `finrank_degPart_eq_hilb`: when the cup has an off-diagonal unit leading term, the rewriting
  system `CupAlgebraHilbertInstance.cupData` computes it.
* `hilb_congr`: a linear change of generators `x_i ↦ Σ_k P_ik x_k`, `P` invertible, turns the cup
  of `E` into the cup of `Pᵀ E P` and leaves the Hilbert function unchanged.
-/

namespace QOU.BraidsAndKnots.CupChangeOfGenerators

open UGB.GrobnerShirshov UGB.GrobnerShirshov.Diamond QOU.GrobnerShirshov
  QOU.GrobnerShirshov.Quadratic QOU.GrobnerShirshov.HomogeneousGrading
  QOU.BraidsAndKnots.VacuumRingCupHilbert QOU.BraidsAndKnots.CupAlgebraHilbertInstance Finset

variable {n : ℕ} {k : Type*} [Field k]

/-- The span of the words of length `d`. -/
noncomputable def degW (d : ℕ) : Submodule k (MA (Fin n) k) :=
  Submodule.span k (Set.range fun w : {w : Monomial (Fin n) // w.length = d} => ofW w.val)

/-- The ideal of the cup, as the span of its words-in-context. -/
noncomputable def cupIdeal (E : Fin n → Fin n → k) : Submodule k (MA (Fin n) k) :=
  ctxSpan {cup E}

/-- The degree-`d` piece of `A_E`. -/
noncomputable def piece (E : Fin n → Fin n → k) (d : ℕ) :
    Submodule k (MA (Fin n) k ⧸ cupIdeal E) :=
  (degW d).map (cupIdeal E).mkQ

/-- **The Hilbert function of the cup algebra.** -/
noncomputable def hilb (E : Fin n → Fin n → k) (d : ℕ) : ℕ := Module.finrank k (piece E d)

theorem ctxSpan_singleton_smul (x : MA (Fin n) k) {c : k} (hc : c ≠ 0) :
    ctxSpan {c • x} = ctxSpan ({x} : Set (MA (Fin n) k)) := by
  have key : ∀ (c : k) (y : MA (Fin n) k), ctxSpan {c • y} ≤ ctxSpan ({y} : Set (MA (Fin n) k)) := by
    intro c y
    refine Submodule.span_le.2 ?_
    rintro _ ⟨_, rfl, a, b, rfl⟩
    rw [mul_smul_comm, smul_mul_assoc]
    exact Submodule.smul_mem _ c (Submodule.subset_span ⟨y, rfl, a, b, rfl⟩)
  refine le_antisymm (key c x) ?_
  have := key c⁻¹ (c • x)
  rwa [smul_smul, inv_mul_cancel₀ hc, one_smul] at this

section Bridge

variable [DecidableEq k] (ord : AdmissibleOrder (Fin n)) (E : Fin n → Fin n → k) (a b : Fin n)
  (u : kˣ) (hu : (u : k) = E a b)
  (hlead : ∀ i j, E i j ≠ 0 → (i, j) ≠ (a, b) → ord.lt [i, j] [a, b])

omit [DecidableEq k] in
include hu in
theorem sysRels_cupData :
    sysRels (cupData ord E a b u hlead).sys = {(↑u⁻¹ : k) • cup E} := by
  ext x
  constructor
  · rintro ⟨r, ⟨p, rfl⟩, rfl⟩
    obtain ⟨⟨x', y'⟩, hp⟩ := p
    have hp' : (x', y') = (a, b) := hp
    obtain ⟨rfl, rfl⟩ := Prod.mk.injEq _ _ _ _ ▸ hp'
    rw [Set.mem_singleton_iff, QuadData.toMA_rule]
    exact relMA_eq ord E x' y' u hu hlead
  · rintro rfl
    refine ⟨_, ⟨⟨(a, b), rfl⟩, rfl⟩, ?_⟩
    rw [QuadData.toMA_rule]
    exact (relMA_eq ord E a b u hu hlead).symm

include hu in
/-- **The rewriting system computes the Hilbert function.** -/
theorem finrank_degPart_eq_hilb (d : ℕ) :
    Module.finrank k (degPart (cupData ord E a b u hlead).sys d) = hilb E d := by
  have hI : (systemIdeal (cupData ord E a b u hlead).sys).map
      (freeAlgEquivMA (G := Fin n) (k := k)).toLinearMap = cupIdeal E := by
    rw [systemIdeal_map, sysRels_cupData ord E a b u hu hlead, cupIdeal,
      ctxSpan_singleton_smul _ (u⁻¹).ne_zero]
  let e := Submodule.Quotient.equiv _ _ (freeAlgEquivMA (G := Fin n) (k := k)) hI
  have hmap : (degPart (cupData ord E a b u hlead).sys d).map e.toLinearMap = piece E d := by
    rw [degPart, Submodule.map_span, piece, degW, Submodule.map_span, ← Set.range_comp,
      ← Set.range_comp]
    refine congrArg (Submodule.span k) (congrArg Set.range (funext fun w => ?_))
    show e (Submodule.Quotient.mk (word w.val)) = _
    rw [Submodule.Quotient.equiv_apply]
    show Submodule.Quotient.mk (freeAlgEquivMA (FreeAlg.mk _)) = _
    rw [freeAlgEquivMA_mk, toMA_single]
    rfl
  rw [hilb, ← hmap, LinearEquiv.finrank_map_eq]

end Bridge

section Change

/-- The new generator `Σ_j P_ij x_j`. -/
noncomputable def gen (P : Matrix (Fin n) (Fin n) k) (i : Fin n) : MA (Fin n) k :=
  ∑ j, P i j • ofW [j]

/-- **The change of generators** `x_i ↦ Σ_j P_ij x_j`, as an algebra map of the free algebra. -/
noncomputable def subst (P : Matrix (Fin n) (Fin n) k) : MA (Fin n) k →ₐ[k] MA (Fin n) k :=
  MonoidAlgebra.lift k (FreeMonoid (Fin n)) (MA (Fin n) k) (FreeMonoid.lift (gen P))

theorem subst_ofW (P : Matrix (Fin n) (Fin n) k) (w : List (Fin n)) :
    subst P (ofW w) = (w.map (gen P)).prod := by
  rw [subst, ofW, MonoidAlgebra.lift_single, one_smul, FreeMonoid.lift_ofList]

theorem subst_ofW_cons (P : Matrix (Fin n) (Fin n) k) (i : Fin n) (w : List (Fin n)) :
    subst P (ofW (i :: w)) = gen P i * subst P (ofW w) := by
  rw [subst_ofW, subst_ofW, List.map_cons, List.prod_cons]

theorem subst_gen (P : Matrix (Fin n) (Fin n) k) (i : Fin n) : subst P (ofW [i]) = gen P i := by
  rw [subst_ofW]; simp

theorem subst_pair (P : Matrix (Fin n) (Fin n) k) (i j : Fin n) :
    subst P (ofW [i, j]) = gen P i * gen P j := by
  rw [subst_ofW]; simp

/-- **The cup transforms by congruence**: `x ↦ P x` sends the cup of `E` to the cup of `Pᵀ E P`. -/
theorem subst_cup (P : Matrix (Fin n) (Fin n) k) (E : Matrix (Fin n) (Fin n) k) :
    subst P (cup E) = cup (P.transpose * E * P) := by
  have hpair : ∀ i j, gen P i * gen P j = ∑ p : Fin n × Fin n, (P i p.1 * P j p.2) • ofW [p.1, p.2] := by
    intro i j
    rw [gen, gen, Finset.sum_mul, Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun y _ => ?_
    rw [smul_mul_assoc, mul_smul_comm, smul_smul, ← ofW_append]
    rfl
  rw [cup, map_sum]
  simp only [map_smul, subst_pair, hpair, Finset.smul_sum, smul_smul]
  rw [Finset.sum_comm, cup]
  refine Finset.sum_congr rfl fun q _ => ?_
  rw [← Finset.sum_smul]
  congr 1
  simp only [Matrix.mul_apply, Matrix.transpose_apply, Finset.sum_mul, Fintype.sum_prod_type]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  ring

theorem subst_cupIdeal (P E : Matrix (Fin n) (Fin n) k) :
    cupIdeal E ≤ (cupIdeal (P.transpose * E * P)).comap (subst P).toLinearMap := by
  intro x hx
  rw [Submodule.mem_comap, AlgHom.toLinearMap_apply]
  have hx' : x ∈ Submodule.span k {y | ∃ z ∈ ({cup E} : Set (MA (Fin n) k)),
      ∃ a b : Monomial (Fin n), y = ofW a * z * ofW b} := hx
  clear hx
  induction hx' using Submodule.span_induction with
  | mem y hy =>
    obtain ⟨z, hz, a, b, rfl⟩ := hy
    rw [Set.mem_singleton_iff] at hz
    subst hz
    rw [map_mul, map_mul, subst_cup]
    have h0 : cup (P.transpose * E * P) ∈ cupIdeal (P.transpose * E * P) :=
      Submodule.subset_span ⟨_, rfl, [], [], by rw [ofW_nil, one_mul, mul_one]⟩
    exact ctxSpan_mul_right _ (ctxSpan_mul_left _ h0 _) _
  | zero => rw [map_zero]; exact zero_mem _
  | add y z _ _ hy hz => rw [map_add]; exact add_mem hy hz
  | smul c y _ hy => rw [map_smul]; exact Submodule.smul_mem _ c hy

theorem ofW_mem_degW (w : List (Fin n)) : (ofW w : MA (Fin n) k) ∈ degW w.length :=
  Submodule.subset_span ⟨⟨w, rfl⟩, rfl⟩

theorem degW_mul {d₁ d₂ : ℕ} {x y : MA (Fin n) k} (hx : x ∈ degW d₁) (hy : y ∈ degW d₂) :
    x * y ∈ degW (d₁ + d₂) := by
  induction hx using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨⟨w₁, rfl⟩, rfl⟩ := hx
    induction hy using Submodule.span_induction with
    | mem y hy =>
      obtain ⟨⟨w₂, rfl⟩, rfl⟩ := hy
      rw [← ofW_append, ← List.length_append]
      exact ofW_mem_degW _
    | zero => simp
    | add y z _ _ hy hz => rw [mul_add]; exact add_mem hy hz
    | smul c y _ hy => rw [mul_smul_comm]; exact Submodule.smul_mem _ c hy
  | zero => simp
  | add x z _ _ hx hz => rw [add_mul]; exact add_mem hx hz
  | smul c x _ hx => rw [smul_mul_assoc]; exact Submodule.smul_mem _ c hx

theorem gen_mem (P : Matrix (Fin n) (Fin n) k) (i : Fin n) : gen P i ∈ degW 1 :=
  Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (ofW_mem_degW [j])

theorem subst_ofW_mem (P : Matrix (Fin n) (Fin n) k) (w : List (Fin n)) :
    subst P (ofW w) ∈ degW w.length := by
  induction w with
  | nil => rw [ofW_nil, map_one, ← ofW_nil]; exact ofW_mem_degW []
  | cons i w ih =>
    rw [subst_ofW_cons, List.length_cons, add_comm]
    exact degW_mul (gen_mem P i) ih

theorem subst_degW (P : Matrix (Fin n) (Fin n) k) (d : ℕ) :
    (degW d).map (subst P).toLinearMap ≤ (degW d : Submodule k (MA (Fin n) k)) := by
  rw [degW, Submodule.map_span_le]
  rintro _ ⟨⟨w, rfl⟩, rfl⟩
  exact subst_ofW_mem P w

theorem subst_comp (P Q : Matrix (Fin n) (Fin n) k) :
    (subst Q).comp (subst P) = subst (P * Q) := by
  refine MonoidAlgebra.algHom_ext' (FreeMonoid.hom_eq fun i => ?_)
  change subst Q (subst P (ofW [i])) = subst (P * Q) (ofW [i])
  rw [subst_gen, subst_gen, gen, map_sum, gen]
  simp only [map_smul, subst_gen, gen, Finset.smul_sum, smul_smul, Matrix.mul_apply]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun l _ => ?_
  rw [Finset.sum_smul]

theorem subst_one : subst (1 : Matrix (Fin n) (Fin n) k) = AlgHom.id k _ := by
  refine MonoidAlgebra.algHom_ext' (FreeMonoid.hom_eq fun i => ?_)
  change subst 1 (ofW [i]) = ofW [i]
  rw [subst_gen, gen]
  simp [Matrix.one_apply]

instance degW_finite (d : ℕ) : Module.Finite k (degW d : Submodule k (MA (Fin n) k)) := by
  have : Finite {w : Monomial (Fin n) // w.length = d} :=
    inferInstanceAs (Finite (List.Vector (Fin n) d))
  exact Module.Finite.iff_fg.2 (Submodule.fg_span (Set.finite_range _))

instance piece_finite (E : Fin n → Fin n → k) (d : ℕ) : Module.Finite k (piece E d) :=
  Module.Finite.iff_fg.2 (Submodule.FG.map _ (Module.Finite.iff_fg.1 (degW_finite d)))

/-- One direction of the invariance: a change of generators with a right inverse does not lower
the Hilbert function. -/
theorem hilb_le (P Q E : Matrix (Fin n) (Fin n) k) (hPQ : P * Q = 1) (d : ℕ) :
    hilb E d ≤ hilb (P.transpose * E * P) d := by
  set E' := P.transpose * E * P
  have hE : Q.transpose * E' * Q = E := by
    rw [show Q.transpose * E' * Q = (P * Q).transpose * E * (P * Q) by
      simp only [E', Matrix.transpose_mul, Matrix.mul_assoc], hPQ, Matrix.transpose_one,
      Matrix.one_mul, Matrix.mul_one]
  let Φ := (cupIdeal E).mapQ (cupIdeal E') (subst P).toLinearMap (subst_cupIdeal P E)
  let Ψ := (cupIdeal E').mapQ (cupIdeal E) (subst Q).toLinearMap (hE ▸ subst_cupIdeal Q E')
  have hΨΦ : ∀ x, Ψ (Φ x) = x := by
    intro x
    induction x using Submodule.Quotient.induction_on with
    | H y =>
      show Submodule.Quotient.mk (subst Q (subst P y)) = Submodule.Quotient.mk y
      rw [← AlgHom.comp_apply, subst_comp, hPQ, subst_one]
      rfl
  have hinj : Function.Injective Φ := fun x y h => by rw [← hΨΦ x, ← hΨΦ y, h]
  have hle : (piece E d).map Φ ≤ piece E' d := by
    rw [piece, piece, ← Submodule.map_comp, Submodule.mapQ_mkQ, Submodule.map_comp]
    exact Submodule.map_mono (subst_degW P d)
  calc hilb E d = Module.finrank k ((piece E d).map Φ) :=
        (Submodule.equivMapOfInjective Φ hinj (piece E d)).finrank_eq
    _ ≤ hilb E' d := Submodule.finrank_mono hle

/-- **The Hilbert function is invariant under an invertible change of generators.** -/
theorem hilb_congr (P Q E : Matrix (Fin n) (Fin n) k) (hPQ : P * Q = 1) (d : ℕ) :
    hilb (P.transpose * E * P) d = hilb E d := by
  refine le_antisymm ?_ (hilb_le P Q E hPQ d)
  have hQP : Q * P = 1 := Matrix.mul_eq_one_comm.1 hPQ
  have h := hilb_le Q P (P.transpose * E * P) hQP d
  have hE : Q.transpose * (P.transpose * E * P) * Q = E := by
    rw [show Q.transpose * (P.transpose * E * P) * Q = (P * Q).transpose * E * (P * Q) by
      simp only [Matrix.transpose_mul, Matrix.mul_assoc], hPQ, Matrix.transpose_one,
      Matrix.one_mul, Matrix.mul_one]
  rwa [hE] at h

theorem congr_mul_eq_one (P Q E F : Matrix (Fin n) (Fin n) k) (hPQ : P * Q = 1)
    (hEF : E * F = 1) : (P.transpose * E * P) * (Q * F * Q.transpose) = 1 := by
  have hQP : Q * P = 1 := Matrix.mul_eq_one_comm.1 hPQ
  calc (P.transpose * E * P) * (Q * F * Q.transpose)
      = P.transpose * (E * ((P * Q) * (F * Q.transpose))) := by simp only [Matrix.mul_assoc]
    _ = P.transpose * Q.transpose := by
          rw [hPQ, Matrix.one_mul, ← Matrix.mul_assoc E, hEF, Matrix.one_mul]
    _ = 1 := by rw [← Matrix.transpose_mul, hQP, Matrix.transpose_one]

end Change

section Normalise

variable {m : ℕ}

/-- The permutation matrix whose column `l` is `e_{σ l}`. -/
def permMat (σ : Equiv.Perm (Fin (m + 2))) : Matrix (Fin (m + 2)) (Fin (m + 2)) k :=
  Matrix.of fun i l => if i = σ l then 1 else 0

theorem permMat_congr (σ : Equiv.Perm (Fin (m + 2))) (E : Matrix (Fin (m + 2)) (Fin (m + 2)) k)
    (a b : Fin (m + 2)) :
    ((permMat σ).transpose * E * permMat σ : Matrix (Fin (m + 2)) (Fin (m + 2)) k) a b =
      E (σ a) (σ b) := by
  simp [permMat, Matrix.mul_apply, Matrix.transpose_apply]

theorem permMat_swap_mul (i j : Fin (m + 2)) :
    permMat (k := k) (Equiv.swap i j) * permMat (Equiv.swap i j) = 1 := by
  ext a b
  simp only [permMat, Matrix.mul_apply, Matrix.of_apply, Matrix.one_apply, mul_ite, mul_one,
    mul_zero]
  rw [Finset.sum_eq_single (Equiv.swap i j b)]
  · simp [Equiv.swap_apply_self]
  · intro c _ hc
    simp [hc]
  · simp

/-- The shear `x₀ ↦ x₀ + t x₁`: the identity plus `t` in entry `(1, 0)`. -/
def shear (t : k) : Matrix (Fin (m + 2)) (Fin (m + 2)) k := 1 + Matrix.single 1 0 t

theorem shear_mul_shear (t : k) : shear (m := m) t * shear (-t) = 1 := by
  have h01 : (0 : Fin (m + 2)) ≠ 1 := by simp
  have hz : (Matrix.single (1 : Fin (m + 2)) (0 : Fin (m + 2)) t : Matrix _ _ k) *
      Matrix.single (1 : Fin (m + 2)) (0 : Fin (m + 2)) (-t) = 0 := by
    rw [Matrix.single_mul_single_of_ne]; exact h01
  simp only [shear, add_mul, mul_add, Matrix.one_mul, Matrix.mul_one, hz, add_zero]
  rw [add_assoc, ← Matrix.single_add, add_neg_cancel, Matrix.single_zero, add_zero]

theorem shear_congr_zero (t : k) (E : Matrix (Fin (m + 2)) (Fin (m + 2)) k) :
    ((shear t).transpose * E * shear t : Matrix (Fin (m + 2)) (Fin (m + 2)) k) 0 0 = E 0 0 + t * (E 0 1 + E 1 0) + t ^ 2 * E 1 1 := by
  simp [shear, Matrix.mul_apply, Matrix.transpose_apply, Matrix.add_apply, Matrix.one_apply,
    Matrix.single, Matrix.of_apply, add_mul, mul_add, Finset.sum_add_distrib]
  ring

theorem exists_row_ne (E F : Matrix (Fin (m + 2)) (Fin (m + 2)) k) (hEF : E * F = 1) :
    ∃ j, E 0 j ≠ 0 := by
  by_contra h
  push_neg at h
  have := congrFun (congrFun hEF 0) 0
  simp [Matrix.mul_apply, h] at this

/-- With `E₀₀ = 0`, a transposition of generators makes `E₀₁ ≠ 0`. -/
theorem step_offdiag (E F : Matrix (Fin (m + 2)) (Fin (m + 2)) k) (hEF : E * F = 1)
    (h00 : E 0 0 = 0) :
    ∃ E' : Matrix (Fin (m + 2)) (Fin (m + 2)) k,
      (∀ d, hilb E' d = hilb E d) ∧ E' 0 0 = 0 ∧ E' 0 1 ≠ 0 := by
  obtain ⟨j, hj⟩ := exists_row_ne E F hEF
  have hj0 : j ≠ 0 := by rintro rfl; exact hj h00
  have h01 : (0 : Fin (m + 2)) ≠ 1 := by simp
  have hσ0 : Equiv.swap (1 : Fin (m + 2)) j 0 = 0 := Equiv.swap_apply_of_ne_of_ne h01 hj0.symm
  refine ⟨(permMat (Equiv.swap 1 j)).transpose * E * permMat (Equiv.swap 1 j),
    fun d => hilb_congr _ _ E (permMat_swap_mul 1 j) d, ?_, ?_⟩
  · rw [permMat_congr, hσ0, h00]
  · rw [permMat_congr, hσ0, Equiv.swap_apply_left]; exact hj

/-- **Normal form over an algebraically closed field.** Every invertible `E` is congruent, by an
invertible change of generators, to one with `E₀₀ = 0` and `E₀₁ ≠ 0`. The step that needs the
field to be algebraically closed is an isotropic vector `x₀ + t x₁` of the form `xᵀ E x`. -/
theorem exists_normal [IsAlgClosed k] (E F : Matrix (Fin (m + 2)) (Fin (m + 2)) k)
    (hEF : E * F = 1) :
    ∃ E' : Matrix (Fin (m + 2)) (Fin (m + 2)) k,
      (∀ d, hilb E' d = hilb E d) ∧ E' 0 0 = 0 ∧ E' 0 1 ≠ 0 := by
  by_cases h00 : E 0 0 = 0
  · exact step_offdiag E F hEF h00
  by_cases h11 : E 1 1 = 0
  · have hP := permMat_swap_mul (k := k) (0 : Fin (m + 2)) 1
    have h1 := congr_mul_eq_one _ _ E F hP hEF
    have hE1 : ((permMat (Equiv.swap (0 : Fin (m + 2)) 1)).transpose * E *
        permMat (Equiv.swap 0 1) : Matrix (Fin (m + 2)) (Fin (m + 2)) k) 0 0 = 0 := by
      rw [permMat_congr, Equiv.swap_apply_left]; exact h11
    obtain ⟨E', hd, h0, h1'⟩ := step_offdiag _ _ h1 hE1
    exact ⟨E', fun d => (hd d).trans (hilb_congr _ _ E hP d), h0, h1'⟩
  · open Polynomial in
    have hdeg : (C (E 1 1) * X ^ 2 + C (E 0 1 + E 1 0) * X + C (E 0 0)).degree = 2 :=
      degree_quadratic h11
    obtain ⟨t, ht⟩ := IsAlgClosed.exists_root
      (Polynomial.C (E 1 1) * Polynomial.X ^ 2 + Polynomial.C (E 0 1 + E 1 0) * Polynomial.X +
        Polynomial.C (E 0 0)) (by rw [hdeg]; norm_num)
    have ht' : E 0 0 + t * (E 0 1 + E 1 0) + t ^ 2 * E 1 1 = 0 := by
      simp only [Polynomial.IsRoot, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C,
        Polynomial.eval_pow, Polynomial.eval_X] at ht
      linear_combination ht
    have hP := shear_mul_shear (m := m) t
    have h1 := congr_mul_eq_one _ _ E F hP hEF
    have hE1 : ((shear t).transpose * E * shear t : Matrix (Fin (m + 2)) (Fin (m + 2)) k) 0 0 = 0 := by
      rw [shear_congr_zero]; exact ht'
    obtain ⟨E', hd, h0, h1'⟩ := step_offdiag _ _ h1 hE1
    exact ⟨E', fun d => (hd d).trans (hilb_congr _ _ E hP d), h0, h1'⟩

open Classical in
/-- **Zhang's Hilbert series, over an algebraically closed field.** For every invertible
`E ∈ GLₙ(k)`, `n ≥ 2`, the cup algebra `A_E = k⟨x₁,…,xₙ⟩ / (Σ E_ij x_i x_j)` has graded ranks
satisfying the recursion of `1/(1 − n t + t²)` (Zhang 1998, Thm 0.1; Dubois-Violette–Launer). -/
theorem cupHilbert_hilb [IsAlgClosed k] (E F : Matrix (Fin (m + 2)) (Fin (m + 2)) k)
    (hEF : E * F = 1) : CupHilbert ((m + 2 : ℕ) : ℤ) (fun d => (hilb E d : ℤ)) := by
  obtain ⟨E', hd, h0, h1⟩ := exists_normal E F hEF
  let rank : Fin (m + 2) → ℕ := fun i => m + 2 - i.val
  have hinj : Function.Injective rank := fun a b h => by
    have := a.isLt; have := b.isLt
    exact Fin.ext (by simp only [rank] at h; omega)
  let ord := mkDegLexOrder rank hinj
  let u := Units.mk0 (E' 0 1) h1
  have hlead : ∀ i j, E' i j ≠ 0 → (i, j) ≠ (0, 1) → ord.lt [i, j] [0, 1] := by
    intro i j hij hne
    right
    refine ⟨rfl, ?_⟩
    by_cases hi : i = 0
    · subst hi
      have hj0 : j.val ≠ 0 := fun h => hij (by rw [show j = 0 from Fin.ext h]; exact h0)
      have hj1 : j.val ≠ 1 := fun h => hne (by rw [show j = 1 from Fin.ext (by simp [h])])
      have := j.isLt
      refine List.Lex.cons (List.Lex.rel ?_)
      simp only [rank, Fin.val_one]
      omega
    · have hi0 : i.val ≠ 0 := fun h => hi (Fin.ext h)
      have := i.isLt
      refine List.Lex.rel ?_
      simp only [rank, Fin.val_zero]
      omega
  have key := cupHilbert ord E' 0 1 u hlead (by simp)
  have heq : (fun d => (hilb E d : ℤ)) =
      fun d => (Module.finrank k (degPart (cupData ord E' 0 1 u hlead).sys d) : ℤ) :=
    funext fun d => by rw [finrank_degPart_eq_hilb ord E' 0 1 u rfl hlead, hd]
  rw [heq]
  exact key

end Normalise

end QOU.BraidsAndKnots.CupChangeOfGenerators
