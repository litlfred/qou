import BraidKnotOctonion.QuantumGLHWSpechtId
import BraidKnotOctonion.QuantumSl2NotRootOfUnity

/-!
# The highest weight of `M_λ` is `λ`

`V^{⊗(m+1)} ≅ ⊕_λ M_λ ⊗ S_λ` (`QuantumGL.isotypicDecomp`), and for `q` not a root of unity each
nonzero `M_λ` is a simple `U_q(gl_d)`-module (`quantum_schur_weyl_duality`). This file finds
which one: `M_λ` has a highest-weight vector of weight `λ`, unique up to a scalar, and no
highest-weight vector of any other weight (`mult_highestWeight`).

Weights are functions `Fin d → ℕ`, and the raising operators send `e_i` towards `e_{i+1}` in this
library's order, so `λ` is read backwards: `rowWeight λ y` is the length of row `d − 1 − y`.

For `d = 2` this reads (`mult_spin`): `M_λ` contains a nonzero vector killed by `E₀₁` on which
`K⁻¹ = diag(q⁻¹, q)` acts by `q^{λ₁ − λ₂}`. Here `E₀₁` sends `e₀` to `e₁`, so it raises the
eigenvalue of `K⁻¹`: this is a highest-weight vector of spin `(λ₁ − λ₂)/2` for the triple
`(E₀₁, E₁₀, K⁻¹)`.

## The argument

`M_λ` is the range of the idempotent `ρ(E^λ_{bb})`, which preserves each highest-weight space
`HW_ν`. So `M_λ ∩ HW_ν` is the range of an idempotent on `HW_ν`, and its dimension is the trace
of `E^λ_{bb}` there. Since `HW_ν` is the Specht module `S_{λ(ν)}` (`hwCharStatement_all`), that
trace is the trace of the matrix unit `E^λ_{bb}` on `S_{λ(ν)}`: `1` if `λ(ν) = λ` and `0`
otherwise.

## Base ring (§7c)

A field of characteristic `0`, `q ≠ 0` not a root of unity; the characteristic is used to read a
dimension off a trace.

LaTeX labels: `prop:quantum-schur-weyl-duality`, `lem:feynman-eigenbasis-decomposition`
-/

namespace QOU.SchurWeyl.QuantumGL

open QOU.Mathlib QOU.SchurWeyl.JimboGL Module.SplitIsotypic
open QOU.SchurWeyl.QuantumGLRing (hwSpaceOf)

/-- The partition `λ` as a weight: `y ↦` the length of row `d − 1 − y`. -/
def rowWeight (d : ℕ) (D : YoungDiagram) (y : Fin d) : ℕ := D.rowLen (d - 1 - y)

theorem isDom_rowWeight (d : ℕ) (D : YoungDiagram) : IsDom (rowWeight d D) :=
  fun _ _ _ => D.rowLen_anti _ _ (by omega)

/-- `λ` with at most `d` rows is the row diagram of its weight. -/
theorem rowDiagram_rowWeight {d : ℕ} {D : YoungDiagram} (h : D.colLen 0 ≤ d) :
    rowDiagram (rowWeight d D) (isDom_rowWeight d D) = D := by
  refine SetLike.ext fun p => ?_
  rw [mem_rowDiagram]
  constructor
  · rintro ⟨y, h1, h2⟩
    exact YoungDiagram.mem_iff_lt_rowLen.mpr (by rw [h1]; exact h2)
  · intro hp
    have h0 : p.1 < d := lt_of_lt_of_le (YoungDiagram.mem_iff_lt_colLen.mp
      (D.up_left_mem le_rfl (Nat.zero_le p.2) hp)) h
    refine ⟨⟨d - 1 - p.1, by omega⟩, by simp; omega, ?_⟩
    have hp' : p.2 < D.rowLen p.1 := YoungDiagram.mem_iff_lt_rowLen.mp hp
    rw [rowWeight, show d - 1 - (d - 1 - p.1) = p.1 by omega]
    exact hp'

section Line

variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V]

theorem finrank_eq_trace_of_isProj [FiniteDimensional K V] {S : Submodule K V}
    {f : Module.End K V} (h : LinearMap.IsProj S f) :
    (Module.finrank K S : K) = LinearMap.trace K V f := h.trace.symm

theorem exists_forall_smul_of_finrank_eq_one {S : Submodule K V} (h : Module.finrank K S = 1) :
    ∃ v ∈ S, v ≠ 0 ∧ ∀ w ∈ S, ∃ c : K, w = c • v := by
  obtain ⟨v, hv0, hv⟩ := finrank_eq_one_iff'.mp h
  refine ⟨v, v.2, fun h0 => hv0 (Subtype.ext h0), fun w hw => ?_⟩
  obtain ⟨c, hc⟩ := hv ⟨w, hw⟩
  exact ⟨c, congrArg Subtype.val hc.symm⟩

end Line

variable {K : Type*} [Field K] [CharZero K] {d : ℕ} [NeZero d] (q : K) (hq : q ≠ 0)
  (hq2 : GenericParameter.NotRootOfUnity q) (m : ℕ)

/-- The trace of `E^λ_{bb}` on `HW_ν`, for a dominant weight `ν` of total `m + 1`. -/
theorem hwTrace_unitA (lam : Nat.Partition (m + 1))
    (b : StandardYoungTableau (partitionShape lam)) {ν : Fin d → ℕ} (hν : IsDom ν)
    (hs : ∑ y, ν y = m + 1) [Decidable (rowDiagram ν hν = partitionShape lam)] :
    hwTrace q hq m ν (unitA (AnyChar.heckeWedderburnF q hq hq2 m) lam b b)
      = if rowDiagram ν hν = partitionShape lam then 1 else 0 := by
  set mu := (toRowCap m ν hν hs).1
  have hmu : partitionShape mu = rowDiagram ν hν := partitionShape_toRowCap m ν hν hs
  rw [hwCharStatement_all q hq hq2 m ν hν hs,
    trace_seminormalRep_congr q hq hq2 m hmu.symm _ (partitionShape_card_succ mu)]
  show (AnyChar.heckeWedderburnF q hq hq2 m
    (unitA (AnyChar.heckeWedderburnF q hq hq2 m) lam b b) mu).trace = _
  rw [W_unitA]
  split_ifs with h
  · obtain rfl : mu = lam := by
      have h1 : partitionShape mu = partitionShape lam := hmu.trans h
      exact (partitionShapeEquiv (m + 1)).injective (Subtype.ext h1)
    rw [Pi.single_eq_same]
    simp [Matrix.trace_single_eq_same]
  · have hne : mu ≠ lam := fun e => h (by rw [← hmu, e])
    rw [Pi.single_eq_of_ne hne]
    exact Matrix.trace_zero _ _

omit [CharZero K] [NeZero d] in
/-- `dim (M_λ ∩ HW_ν)` is the trace of `E^λ_{bb}` on `HW_ν`. -/
theorem finrank_comap_mult (lam : Nat.Partition (m + 1)) (ν : Fin d → ℕ) :
    ((Module.finrank K ((mult d q hq hq2 m lam).comap (hwSpace q m ν).subtype) : ℕ) : K)
      = hwTrace q hq m ν
        (unitA (AnyChar.heckeWedderburnF q hq hq2 m) lam (baseTab m lam) (baseTab m lam)) := by
  set z := unitA (AnyChar.heckeWedderburnF q hq hq2 m) lam (baseTab m lam) (baseTab m lam)
  have hco : ∀ v : hwSpace q m ν,
      (hwAct q hq m ν z v : TensorSpace K d m) = rho d q hq m z v := fun v => by
    rw [rho_apply_eq]; rfl
  have hproj : LinearMap.IsProj ((mult d q hq hq2 m lam).comap (hwSpace q m ν).subtype)
      (hwAct q hq m ν z) := by
    refine ⟨fun v => ?_, fun v hv => ?_⟩
    · rw [Submodule.mem_comap, Submodule.subtype_apply, hco]
      exact ⟨_, rfl⟩
    · obtain ⟨w, hw⟩ := Submodule.mem_comap.mp hv
      refine Subtype.ext ?_
      rw [hco]
      rw [Submodule.subtype_apply] at hw
      rw [← hw]
      exact E_E_same (AnyChar.heckeWedderburnF q hq hq2 m) (rho d q hq m) lam _ _ _ w
  rw [hwTrace_eq_trace_hwAct]
  exact finrank_eq_trace_of_isProj hproj

/-- **The highest weight of `M_λ` is `λ`.** For `λ ⊢ m + 1` with at most `d` rows, `M_λ` contains
a highest-weight vector `v ≠ 0` of weight `λ`, and every nonzero highest-weight vector of `M_λ`
has weight `λ` and is a multiple of `v`. -/
theorem mult_highestWeight (lam : Nat.Partition (m + 1))
    (h : (partitionShape lam).colLen 0 ≤ d) :
    ∃ v ∈ mult d q hq hq2 m lam, v ≠ 0 ∧
      v ∈ hwSpaceOf q q⁻¹ m (rowWeight d (partitionShape lam)) ∧
      ∀ ν, ∀ w ∈ mult d q hq hq2 m lam, w ≠ 0 → w ∈ hwSpaceOf q q⁻¹ m ν →
        ν = rowWeight d (partitionShape lam) ∧ ∃ c : K, w = c • v := by
  classical
  set μ := rowWeight d (partitionShape lam)
  have hμ : IsDom μ := isDom_rowWeight d _
  have hD : rowDiagram μ hμ = partitionShape lam := rowDiagram_rowWeight h
  have hs : ∑ y, μ y = m + 1 := by
    rw [← card_rowDiagram μ hμ, hD, partitionShape_card_succ]
  have h1 : Module.finrank K ((mult d q hq hq2 m lam).comap (hwSpace q m μ).subtype) = 1 := by
    have := finrank_comap_mult q hq hq2 m lam μ
    rw [hwTrace_unitA q hq hq2 m lam _ hμ hs, if_pos hD] at this
    exact_mod_cast this
  obtain ⟨v, hvM, hv0, hv⟩ := exists_forall_smul_of_finrank_eq_one h1
  refine ⟨v.1, hvM, fun h0 => hv0 (Subtype.ext h0), by rw [hwSpaceOf_inv_eq]; exact v.2, fun ν w hw hw0 hwν => ?_⟩
  have hwν' : w ∈ hwSpace q m ν := by rwa [hwSpaceOf_inv_eq] at hwν
  have hνμ : ν = μ := by
    by_contra hne
    have hbot : hwSpaceOf q q⁻¹ m ν ≠ ⊥ := fun hb => hw0 (by
      rw [hb] at hwν; exact (Submodule.mem_bot K).mp hwν)
    have hνd : IsDom ν :=
      isDom_of_ne_bot q hq (sub_inv_ne_zero_of_notRootOfUnity hq hq2) hq2 m ν hbot
    have hνs : ∑ y, ν y = m + 1 := by
      by_contra hc; exact hbot (hwSpace_eq_bot_of_sum_ne q m ν hc)
    have h2 := finrank_comap_mult q hq hq2 m lam ν
    rw [hwTrace_unitA q hq hq2 m lam _ hνd hνs,
      if_neg fun e => hne (rowDiagram_injective _ _ (e.trans hD.symm))] at h2
    have h3 := Submodule.finrank_eq_zero.mp (Nat.cast_eq_zero.mp h2)
    have h4 : (⟨w, hwν'⟩ : hwSpace q m ν)
        ∈ (mult d q hq hq2 m lam).comap (hwSpace q m ν).subtype := hw
    rw [h3, Submodule.mem_bot] at h4
    exact hw0 (congrArg Subtype.val h4)
  subst hνμ
  obtain ⟨c, hc⟩ := hv ⟨w, hwν'⟩ hw
  exact ⟨rfl, c, congrArg Subtype.val hc⟩

/-- **The spin of `M_λ` is `(λ₁ − λ₂)/2`** (`d = 2`). For `λ` with at most two rows, `M_λ`
contains `v ≠ 0` with `E₀₁ v = 0` and `K⁻¹ v = q^{λ₁ − λ₂} v`. -/
theorem mult_spin (lam : Nat.Partition (m + 1)) (h : (partitionShape lam).colLen 0 ≤ 2) :
    ∃ v ∈ mult 2 q hq hq2 m lam, v ≠ 0 ∧ QuantumGLRing.raiseEnd q q⁻¹ (m + 1) 0 1 v = 0 ∧
      QuantumGLRing.cartanEnd (QuantumGLRing.kSl2 q⁻¹ q) v
        = q ^ ((partitionShape lam).rowLen 0 - (partitionShape lam).rowLen 1) • v := by
  obtain ⟨v, hvM, hv0, hv, -⟩ := mult_highestWeight (d := 2) q hq hq2 m lam h
  refine ⟨v, hvM, hv0, hv.2 0 1 rfl, ?_⟩
  have hle : (partitionShape lam).rowLen 1 ≤ (partitionShape lam).rowLen 0 :=
    (partitionShape lam).rowLen_anti _ _ zero_le_one
  rw [← hv.1, ← Module.End.mul_apply, QuantumGLRing.cartanEnd_mul_weightEnd,
    LinearMap.smul_apply, Fin.prod_univ_two]
  congr 1
  show q⁻¹ ^ (partitionShape lam).rowLen 1 * q ^ (partitionShape lam).rowLen 0 = _
  rw [pow_sub₀ q hq hle, inv_pow, mul_comm]

end QOU.SchurWeyl.QuantumGL
