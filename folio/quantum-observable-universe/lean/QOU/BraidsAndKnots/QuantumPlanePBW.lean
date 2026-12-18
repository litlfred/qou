/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Tactic
import QOU.QuantumGroup.QuantumPlaneFrobenius
import QOU.BraidsAndKnots.VacuumRingCupHilbert

/-!
# The quantum plane has the PBW basis `vᵇ uᵃ`: the `CupHilbert` instance at `n = 2`

The vacuum ring at `n = 2` is the quantum plane `QPlane R q = R⟨u, v⟩ / (u v − q v u)`
(`QOU.QuantumGroup.QuantumPlaneFrobenius`). Its one relation is the cup
`Σ E_ij x_i x_j` for the matrix `E = !![0, 1; −q, 0]` (`cup_eq_rel`), which is invertible
exactly when `q` is a unit (`det E = q`).

**What is proved here, over any commutative ring `R` and any `q ∈ R`.**

* `basis` — the ordered monomials `vᵇ uᵃ`, `(a, b) ∈ ℕ × ℕ`, form an `R`-basis of the quantum
  plane (the PBW theorem; `QuantumPlaneFrobenius` cited it, this file proves it).
  *Spanning*: `u · vᵇ uᵃ = qᵇ vᵇ uᵃ⁺¹` and `v · vᵇ uᵃ = vᵇ⁺¹ uᵃ`, so the span of the ordered
  monomials is a left ideal containing `1`. *Independence*: the quantum plane acts on the free
  module with basis `e(a, b)` by `u e(a, b) = qᵇ e(a + 1, b)`, `v e(a, b) = e(a, b + 1)`
  (these two operators satisfy `u v = q v u`, `rep_rel`), and `vᵇ uᵃ · e(0, 0) = e(a, b)`.
  This representation is the diamond lemma for the one rule `u v ↦ q v u`, done by hand.
* `deg_eq_span` — the degree-`k` piece `deg q k` (spanned by the words of length `k` in the
  generators, defined by `deg 0 = R·1`, `deg (k+1) = u·deg k + v·deg k`) is spanned by the
  `k + 1` ordered monomials `vᵇ uᵃ` with `a + b = k`.
* `finrank_deg` — for nontrivial `R`, `deg q k` is free of rank `k + 1`.
* `cupHilbert` — **the `CupHilbert` hypothesis of `VacuumRingCupHilbert` holds at `n = 2`**
  for the graded ranks of the quantum plane. So `gkFinite_iff_eq_two` is now unconditional for
  the quantum plane, and `rank_quantum_plane` is a statement about an actual algebra.

Ring-first: no field, no real numbers, no fractions, and `q` need not be a unit (the basis
holds for every `q`; invertibility of the cup matrix is only needed for the reading as the
vacuum ring). No measured value enters.

Literature: the PBW basis of the quantum plane is standard (Manin, *Quantum groups and
non-commutative geometry*, 1988; Bergman's diamond lemma, Adv. Math. 29 (1978) 178–218).
-/

namespace QOU.BraidsAndKnots.QuantumPlanePBW

open QOU.QuantumGroup.QuantumPlaneFrobenius Finsupp

variable {R : Type*} [CommRing R] (q : R)

/-! ## The cup matrix -/

/-- The cup matrix of the quantum plane: the relation is `Σ E_ij x_i x_j = u v − q v u`. -/
def cupMatrix : Matrix (Fin 2) (Fin 2) R := !![0, 1; -q, 0]

theorem det_cupMatrix : (cupMatrix q).det = q := by
  simp [cupMatrix, Matrix.det_fin_two]

/-- The cup relation `Σ E_ij x_i x_j` is `u v − q v u`. -/
theorem cup_eq_rel :
    ∑ i, ∑ j, cupMatrix q i j • (FreeAlgebra.ι R i * FreeAlgebra.ι R j) =
      FreeAlgebra.ι R 0 * FreeAlgebra.ι R 1 - q • (FreeAlgebra.ι R 1 * FreeAlgebra.ι R 0) := by
  simp [cupMatrix, Fin.sum_univ_two, sub_eq_add_neg]

/-! ## Ordered monomials -/

/-- The ordered monomial `vᵇ uᵃ` for `p = (a, b)`. -/
noncomputable def mono (p : ℕ × ℕ) : QPlane R q := gen q 1 ^ p.2 * gen q 0 ^ p.1

theorem mono_zero : mono q (0, 0) = 1 := by simp [mono]

theorem gen0_mul_mono (a b : ℕ) : gen q 0 * mono q (a, b) = q ^ b • mono q (a + 1, b) := by
  simp only [mono]
  rw [← mul_assoc, mul_pow_comm (gen_rel q) b, smul_mul_assoc, mul_assoc, ← pow_succ']

theorem gen1_mul_mono (a b : ℕ) : gen q 1 * mono q (a, b) = mono q (a, b + 1) := by
  simp only [mono]
  rw [← mul_assoc, ← pow_succ']

/-! ## The representation on `ℕ × ℕ →₀ R` -/

/-- `u e(a, b) = qᵇ e(a + 1, b)`. -/
noncomputable def opU : Module.End R (ℕ × ℕ →₀ R) :=
  linearCombination R fun p => single (p.1 + 1, p.2) (q ^ p.2)

/-- `v e(a, b) = e(a, b + 1)`. -/
noncomputable def opV : Module.End R (ℕ × ℕ →₀ R) :=
  linearCombination R fun p => single (p.1, p.2 + 1) (1 : R)

theorem opU_single (p : ℕ × ℕ) (r : R) :
    opU q (single p r) = single (p.1 + 1, p.2) (r * q ^ p.2) := by
  simp [opU, smul_single]

theorem opV_single (p : ℕ × ℕ) (r : R) : opV (R := R) (single p r) = single (p.1, p.2 + 1) r := by
  simp [opV, smul_single]

/-- The two operators satisfy the quantum-plane relation `u v = q v u`. -/
theorem rep_rel : opU q * opV = q • (opV * opU q) := by
  apply Finsupp.lhom_ext
  intro p r
  simp only [Module.End.mul_apply, LinearMap.smul_apply, opV_single, opU_single, smul_single,
    smul_eq_mul]
  congr 1
  ring

/-- The quantum plane acting on `ℕ × ℕ →₀ R`. -/
noncomputable def rep : QPlane R q →ₐ[R] Module.End R (ℕ × ℕ →₀ R) :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R ![opU q, opV], by
    rintro _ _ ⟨⟩
    simp only [map_mul, map_smul, FreeAlgebra.lift_ι_apply]
    simpa using rep_rel q⟩

theorem rep_gen0 : rep q (gen q 0) = opU q := by
  simp [rep, gen, RingQuot.liftAlgHom_mkAlgHom_apply]

theorem rep_gen1 : rep q (gen q 1) = opV := by
  simp [rep, gen, RingQuot.liftAlgHom_mkAlgHom_apply]

theorem opU_pow_origin (a : ℕ) : (opU q ^ a) (single (0, 0) 1) = single (a, 0) (1 : R) := by
  induction a with
  | zero => simp
  | succ a ih => rw [pow_succ', Module.End.mul_apply, ih, opU_single]; simp

theorem opV_pow_single (a b : ℕ) :
    (opV ^ b) (single (a, 0) 1) = single (a, b) (1 : R) := by
  induction b with
  | zero => simp
  | succ b ih => rw [pow_succ', Module.End.mul_apply, ih, opV_single]

/-- `vᵇ uᵃ · e(0, 0) = e(a, b)`. -/
theorem rep_mono_origin (p : ℕ × ℕ) : rep q (mono q p) (single (0, 0) 1) = single p (1 : R) := by
  obtain ⟨a, b⟩ := p
  simp only [mono, map_mul, map_pow, rep_gen0, rep_gen1, Module.End.mul_apply, opU_pow_origin,
    opV_pow_single]

/-! ## The PBW basis -/

/-- The ordered monomials are linearly independent. -/
theorem mono_linearIndependent : LinearIndependent R (mono q) := by
  let L : QPlane R q →ₗ[R] (ℕ × ℕ →₀ R) :=
    (LinearMap.applyₗ (single (0, 0) (1 : R))).comp (rep q).toLinearMap
  have h : L ∘ mono q = fun p => single p (1 : R) := by
    funext p; simp [L, rep_mono_origin]
  apply LinearIndependent.of_comp L
  rw [h]
  exact (Finsupp.basisSingleOne).linearIndependent

/-- The span of the ordered monomials is stable under left multiplication. -/
theorem mul_mem_span (z w : QPlane R q) (hw : w ∈ Submodule.span R (Set.range (mono q))) :
    z * w ∈ Submodule.span R (Set.range (mono q)) := by
  obtain ⟨f, rfl⟩ := RingQuot.mkAlgHom_surjective R (QRel R q) z
  induction f using FreeAlgebra.induction generalizing w with
  | grade0 r =>
    rw [AlgHom.commutes, ← Algebra.smul_def]
    exact Submodule.smul_mem _ r hw
  | grade1 i =>
    change gen q i * w ∈ _
    induction hw using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨⟨a, b⟩, rfl⟩ := hx
      fin_cases i
      · show gen q 0 * mono q (a, b) ∈ _
        rw [gen0_mul_mono]
        exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, rfl⟩)
      · show gen q 1 * mono q (a, b) ∈ _
        rw [gen1_mul_mono]
        exact Submodule.subset_span ⟨_, rfl⟩
    | zero => simp
    | add x y _ _ hx hy => rw [mul_add]; exact Submodule.add_mem _ hx hy
    | smul r x _ hx => rw [mul_smul_comm]; exact Submodule.smul_mem _ r hx
  | mul a b ha hb =>
    rw [map_mul, mul_assoc]
    exact ha _ (hb _ hw)
  | add a b ha hb =>
    rw [map_add, add_mul]
    exact Submodule.add_mem _ (ha _ hw) (hb _ hw)

/-- The ordered monomials span the quantum plane. -/
theorem mono_span : ⊤ ≤ Submodule.span R (Set.range (mono q)) := by
  intro z _
  have h1 : (1 : QPlane R q) ∈ Submodule.span R (Set.range (mono q)) :=
    Submodule.subset_span ⟨(0, 0), mono_zero q⟩
  simpa using mul_mem_span q z 1 h1

/-- **PBW theorem for the quantum plane.** The ordered monomials `vᵇ uᵃ` are an `R`-basis. -/
noncomputable def basis : Module.Basis (ℕ × ℕ) R (QPlane R q) :=
  Module.Basis.mk (mono_linearIndependent q) (mono_span q)

theorem basis_apply (p : ℕ × ℕ) : basis q p = mono q p := by
  simp [basis]

/-! ## The grading -/

/-- The degree-`k` piece: spanned by the words of length `k` in `u, v`. -/
noncomputable def deg : ℕ → Submodule R (QPlane R q)
  | 0 => Submodule.span R {1}
  | k + 1 => (deg k).map (LinearMap.mulLeft R (gen q 0)) ⊔
      (deg k).map (LinearMap.mulLeft R (gen q 1))

/-- The ordered monomials of degree `k`. -/
def antidiag (k : ℕ) : Set (ℕ × ℕ) := ↑(Finset.antidiagonal k)

theorem mem_antidiag {k : ℕ} {p : ℕ × ℕ} : p ∈ antidiag k ↔ p.1 + p.2 = k := by
  simp [antidiag]

/-- **The degree-`k` piece is spanned by the `k + 1` ordered monomials of degree `k`.** -/
theorem deg_eq_span (k : ℕ) : deg q k = Submodule.span R (mono q '' antidiag k) := by
  induction k with
  | zero =>
    have : antidiag 0 = {(0, 0)} := by
      ext ⟨a, b⟩; simp [mem_antidiag]
    simp [deg, this, mono_zero]
  | succ k ih =>
    simp only [deg, ih, Submodule.map_span]
    apply le_antisymm
    · apply sup_le <;> rw [Submodule.span_le] <;> rintro _ ⟨_, ⟨⟨a, b⟩, hp, rfl⟩, rfl⟩ <;>
        rw [mem_antidiag] at hp <;> simp only [LinearMap.mulLeft_apply, SetLike.mem_coe]
      · rw [gen0_mul_mono]
        exact Submodule.smul_mem _ _ (Submodule.subset_span
          ⟨(a + 1, b), mem_antidiag.mpr (by simp at hp ⊢; omega), rfl⟩)
      · rw [gen1_mul_mono]
        exact Submodule.subset_span ⟨(a, b + 1), mem_antidiag.mpr (by simp at hp ⊢; omega), rfl⟩
    · rw [Submodule.span_le]
      rintro _ ⟨⟨a, b⟩, hp, rfl⟩
      rw [mem_antidiag] at hp
      simp only at hp
      rcases b with _ | b
      · -- `uᵏ⁺¹ = u · uᵏ`
        have ha : a = k + 1 := by omega
        subst ha
        apply Submodule.mem_sup_left
        apply Submodule.subset_span
        refine ⟨mono q (k, 0), ⟨(k, 0), mem_antidiag.mpr (by simp), rfl⟩, ?_⟩
        simp [gen0_mul_mono]
      · apply Submodule.mem_sup_right
        apply Submodule.subset_span
        refine ⟨mono q (a, b), ⟨(a, b), mem_antidiag.mpr (by simp; omega), rfl⟩, ?_⟩
        simp [gen1_mul_mono]

/-- **Degree `k` of the quantum plane is free of rank `k + 1`.** -/
theorem finrank_deg [Nontrivial R] (k : ℕ) : Module.finrank R (deg q k) = k + 1 := by
  let b : Finset.antidiagonal k → QPlane R q := fun p => mono q p.1
  have hb : LinearIndependent R b :=
    (mono_linearIndependent q).comp _ Subtype.val_injective
  have hr : Set.range b = mono q '' antidiag k := by
    ext x; simp [b, antidiag]
  rw [deg_eq_span, ← hr, finrank_span_eq_card hb]
  simp

/-- **The `CupHilbert` instance at `n = 2`.** The graded ranks of the quantum plane satisfy
`(Σ a_k tᵏ)(1 − 2t + t²) = 1`. -/
theorem cupHilbert [Nontrivial R] :
    VacuumRingCupHilbert.CupHilbert 2 (fun k => (Module.finrank R (deg q k) : ℤ)) where
  zero := by simp [finrank_deg]
  one := by simp [finrank_deg]
  step k := by simp only [finrank_deg]; push_cast; ring

/-- The quantum plane has finite Gelfand–Kirillov dimension, now unconditionally. -/
theorem gkFinite [Nontrivial R] :
    VacuumRingCupHilbert.GKFinite (fun k => (Module.finrank R (deg q k) : ℤ)) :=
  (VacuumRingCupHilbert.gkFinite_iff_eq_two (cupHilbert q) (fun _ => by positivity)).mpr rfl

end QOU.BraidsAndKnots.QuantumPlanePBW
