/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Tactic
import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.RingQuot

/-!
# PBW basis of the quantum plane

The quantum plane `QPlane q = R⟨u, v⟩ / (u v − q v u)`, over any commutative ring `R` and any
`q ∈ R` (not necessarily a unit). Its relation is the cup `Σ E_ij x_i x_j` with `E₀₁ = 1`,
`E₁₀ = −q` (`cup_eq_rel`), an invertible cup form exactly when `q` is a unit (`cupCoeff_det`).

**What is proved.**

* `basis` — the ordered monomials `vᵇ uᵃ`, `(a, b) ∈ ℕ × ℕ`, form an `R`-basis (the PBW
  theorem). *Spanning*: `u · vᵇ uᵃ = qᵇ vᵇ uᵃ⁺¹` and `v · vᵇ uᵃ = vᵇ⁺¹ uᵃ`, so the span of the
  ordered monomials is a left ideal containing `1`. *Independence*: the quantum plane acts on
  the free module with basis `e(a, b)` by `u e(a, b) = qᵇ e(a + 1, b)`, `v e(a, b) = e(a, b + 1)`
  (these operators satisfy `u v = q v u`, `rep_rel`), and `vᵇ uᵃ · e(0, 0) = e(a, b)`. This
  representation is the diamond lemma for the single rule `u v ↦ q v u`, done by hand.
* `deg_eq_span` — the degree-`k` piece `deg q k` (spanned by the words of length `k`:
  `deg 0 = R·1`, `deg (k+1) = u·deg k + v·deg k`) is spanned by the `k + 1` ordered monomials
  with `a + b = k`.
* `finrank_deg`, `gradedRank_eq` — for nontrivial `R`, `deg q k` is free of rank `k + 1`.

The same presentation is `QOU.QuantumGroup.QuantumPlaneFrobenius.QPlane`. Literature: Manin,
*Quantum groups and noncommutative geometry* (1988); Bergman, *The diamond lemma for ring
theory*, Adv. Math. 29 (1978) 178–218. Mathlib-generic: no `QOU` import. No measured value
enters.
-/

namespace QuantumPlane

open Finsupp

variable {R : Type*} [CommRing R] (q : R)

/-! ## The cup coefficients -/

/-- The cup coefficients of the quantum plane, `E₀₁ = 1`, `E₁₀ = −q`, `E₀₀ = E₁₁ = 0`: the
relation is `Σ E_ij x_i x_j = u v − q v u`. -/
def cupCoeff (i j : Fin 2) : R :=
  if i = 0 ∧ j = 1 then 1 else if i = 1 ∧ j = 0 then -q else 0

/-- `E₀₀E₁₁ − E₀₁E₁₀ = q`: the cup form is invertible exactly when `q` is a unit. -/
theorem cupCoeff_det :
    cupCoeff q 0 0 * cupCoeff q 1 1 - cupCoeff q 0 1 * cupCoeff q 1 0 = q := by
  simp [cupCoeff]

/-- The cup relation `Σ E_ij x_i x_j` is `u v − q v u`. -/
theorem cup_eq_rel :
    ∑ i, ∑ j, cupCoeff q i j • (FreeAlgebra.ι R i * FreeAlgebra.ι R j) =
      FreeAlgebra.ι R 0 * FreeAlgebra.ι R 1 - q • (FreeAlgebra.ι R 1 * FreeAlgebra.ι R 0) := by
  simp [cupCoeff, Fin.sum_univ_two, sub_eq_add_neg]

/-! ## The quantum plane -/

/-- The relation `u v = q v u` on the free algebra on `u = 0`, `v = 1`. -/
inductive Rel (q : R) : FreeAlgebra R (Fin 2) → FreeAlgebra R (Fin 2) → Prop
  | uv : Rel q (FreeAlgebra.ι R 0 * FreeAlgebra.ι R 1) (q • (FreeAlgebra.ι R 1 * FreeAlgebra.ι R 0))

/-- The quantum plane `R⟨u, v⟩ / (u v − q v u)`. -/
abbrev QPlane (q : R) : Type _ := RingQuot (Rel q)

/-- The generators `u = gen q 0`, `v = gen q 1`. -/
noncomputable def gen (i : Fin 2) : QPlane q := RingQuot.mkAlgHom R (Rel q) (FreeAlgebra.ι R i)

theorem gen_rel : gen q 0 * gen q 1 = q • (gen q 1 * gen q 0) := by
  unfold gen
  rw [← map_mul, ← map_mul, ← map_smul, RingQuot.mkAlgHom_rel R Rel.uv]

/-- `u vᵐ = q^m vᵐ u`. -/
theorem gen0_mul_gen1_pow (m : ℕ) : gen q 0 * gen q 1 ^ m = q ^ m • (gen q 1 ^ m * gen q 0) := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [pow_succ, ← mul_assoc, ih, smul_mul_assoc, mul_assoc, gen_rel, mul_smul_comm, smul_smul,
      ← mul_assoc, pow_succ]

/-! ## Ordered monomials -/

/-- The ordered monomial `vᵇ uᵃ` for `p = (a, b)`. -/
noncomputable def mono (p : ℕ × ℕ) : QPlane q := gen q 1 ^ p.2 * gen q 0 ^ p.1

theorem mono_zero : mono q (0, 0) = 1 := by simp [mono]

theorem gen0_mul_mono (a b : ℕ) : gen q 0 * mono q (a, b) = q ^ b • mono q (a + 1, b) := by
  simp only [mono]
  rw [← mul_assoc, gen0_mul_gen1_pow q b, smul_mul_assoc, mul_assoc, ← pow_succ']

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
noncomputable def rep : QPlane q →ₐ[R] Module.End R (ℕ × ℕ →₀ R) :=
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
  let L : QPlane q →ₗ[R] (ℕ × ℕ →₀ R) :=
    (LinearMap.applyₗ (single (0, 0) (1 : R))).comp (rep q).toLinearMap
  have h : L ∘ mono q = fun p => single p (1 : R) := by
    funext p; simp [L, rep_mono_origin]
  apply LinearIndependent.of_comp L
  rw [h]
  exact (Finsupp.basisSingleOne).linearIndependent

/-- The span of the ordered monomials is stable under left multiplication. -/
theorem mul_mem_span (z w : QPlane q) (hw : w ∈ Submodule.span R (Set.range (mono q))) :
    z * w ∈ Submodule.span R (Set.range (mono q)) := by
  obtain ⟨f, rfl⟩ := RingQuot.mkAlgHom_surjective R (Rel q) z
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
  have h1 : (1 : QPlane q) ∈ Submodule.span R (Set.range (mono q)) :=
    Submodule.subset_span ⟨(0, 0), mono_zero q⟩
  simpa using mul_mem_span q z 1 h1

/-- **PBW theorem for the quantum plane.** The ordered monomials `vᵇ uᵃ` are an `R`-basis. -/
noncomputable def basis : Module.Basis (ℕ × ℕ) R (QPlane q) :=
  Module.Basis.mk (mono_linearIndependent q) (mono_span q)

theorem basis_apply (p : ℕ × ℕ) : basis q p = mono q p := by
  simp [basis]

/-! ## The grading -/

/-- The degree-`k` piece: spanned by the words of length `k` in `u, v`. -/
noncomputable def deg : ℕ → Submodule R (QPlane q)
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
  let b : Finset.antidiagonal k → QPlane q := fun p => mono q p.1
  have hb : LinearIndependent R b :=
    (mono_linearIndependent q).comp _ Subtype.val_injective
  have hr : Set.range b = mono q '' antidiag k := by
    ext x; simp [b, antidiag]
  rw [deg_eq_span, ← hr, finrank_span_eq_card hb]
  simp

/-- The graded rank `rank_R (deg q k)`. -/
noncomputable def gradedRank (k : ℕ) : ℕ := Module.finrank R (deg q k)

theorem gradedRank_eq [Nontrivial R] (k : ℕ) : gradedRank q k = k + 1 := finrank_deg q k

end QuantumPlane
