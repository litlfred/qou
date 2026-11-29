import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Data.Real.Archimedean
import Mathlib.Data.Real.StarOrdered

/-!
# Structural lemmas behind the collision SDP

Three structural facts used by the collision (exceptional-divisor) SDP.

* **(B) Seminormal–orthogonal congruence.** For an invertible diagonal `D = diag d`,
  `M_o = D⁻¹ M D` and `G = D²`, the identity
  `D (M_o + M_oᵀ) D = M G + G Mᵀ` holds over any field, so over `ℝ`
  the symmetric part of the orthogonal-form matrix is PSD iff `M G + G Mᵀ` is PSD.
  This lets reading 2 (symmetric-part PSD) be tested in the seminormal form
  without square roots.
* **(C) Outer relaxation.** `E(X) = Σₖ wₖ Pₖᵀ X Pₖ` with `wₖ ≥ 0` preserves PSD;
  and abstractly, if a map sends every full-feasible point to a chain-feasible
  point of the same cost, the chain infimum is at most the full infimum.
* **(D) Weak duality** for the reading-2 mixture SDP over `ℝ`, resting on
  `trace (Y * Z) ≥ 0` for PSD `Y`, `Z`.

The vertex cubic for `V = σ₀σ₁⁻¹` is proved elsewhere (PR #10243) and is not
restated here.
-/

namespace QOU.Confinement.CollisionSDP

open Matrix

/-! ## (B) Seminormal–orthogonal congruence -/

section Congruence

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- The orthogonal-form matrix `M_o = D⁻¹ M D` for `D = diag d`, with `D⁻¹ = diag d⁻¹`. -/
def orthoForm {R : Type*} [Field R] (d : n → R) (M : Matrix n n R) : Matrix n n R :=
  diagonal (fun i => (d i)⁻¹) * M * diagonal d

/-- **Congruence identity** (generic field): `D (M_o + M_oᵀ) D = M G + G Mᵀ`,
`G = D² = diag (d²)`. -/
theorem congr_symmPart_eq {R : Type*} [Field R] (d : n → R) (hd : ∀ i, d i ≠ 0)
    (M : Matrix n n R) :
    diagonal d * (orthoForm d M + (orthoForm d M)ᵀ) * diagonal d
      = M * diagonal (fun i => d i * d i) + diagonal (fun i => d i * d i) * Mᵀ := by
  have hL : diagonal d * diagonal (fun i => (d i)⁻¹) = (1 : Matrix n n R) := by
    rw [diagonal_mul_diagonal, ← diagonal_one]
    congr 1; funext i; exact mul_inv_cancel₀ (hd i)
  have hR : diagonal (fun i => (d i)⁻¹) * diagonal d = (1 : Matrix n n R) := by
    rw [diagonal_mul_diagonal, ← diagonal_one]
    congr 1; funext i; exact inv_mul_cancel₀ (hd i)
  have hDD : diagonal d * diagonal d = diagonal (fun i => d i * d i) := diagonal_mul_diagonal _ _
  unfold orthoForm
  rw [transpose_mul, transpose_mul, diagonal_transpose, diagonal_transpose,
    Matrix.mul_add, Matrix.add_mul]
  congr 1
  · calc diagonal d * (diagonal (fun i => (d i)⁻¹) * M * diagonal d) * diagonal d
        = (diagonal d * diagonal (fun i => (d i)⁻¹)) * M * (diagonal d * diagonal d) := by
          simp only [Matrix.mul_assoc]
      _ = M * diagonal (fun i => d i * d i) := by rw [hL, hDD, Matrix.one_mul]
  · calc diagonal d * (diagonal d * (Mᵀ * diagonal (fun i => (d i)⁻¹))) * diagonal d
        = (diagonal d * diagonal d) * Mᵀ * (diagonal (fun i => (d i)⁻¹) * diagonal d) := by
          simp only [Matrix.mul_assoc]
      _ = diagonal (fun i => d i * d i) * Mᵀ := by rw [hR, hDD, Matrix.mul_one]

/-- Over `ℝ`, congruence by a real diagonal matrix preserves PSD. -/
theorem posSemidef_diag_conj {d : n → ℝ} {X : Matrix n n ℝ} (hX : X.PosSemidef) :
    (diagonal d * X * diagonal d).PosSemidef := by
  have h := hX.conjTranspose_mul_mul_same (diagonal d)
  rwa [diagonal_conjTranspose, star_trivial] at h

/-- **Reading-2 test without square roots** (over `ℝ`): the symmetric part
`M_o + M_oᵀ` of the orthogonal form is PSD iff `M G + G Mᵀ` is PSD. -/
theorem symmPart_posSemidef_iff {d : n → ℝ} (hd : ∀ i, d i ≠ 0) (M : Matrix n n ℝ) :
    (orthoForm d M + (orthoForm d M)ᵀ).PosSemidef ↔
      (M * diagonal (fun i => d i * d i) + diagonal (fun i => d i * d i) * Mᵀ).PosSemidef := by
  rw [← congr_symmPart_eq d hd M]
  constructor
  · exact posSemidef_diag_conj
  · intro h
    have h' := posSemidef_diag_conj (d := fun i => (d i)⁻¹) h
    have hR : diagonal (fun i => (d i)⁻¹) * diagonal d = (1 : Matrix n n ℝ) := by
      rw [diagonal_mul_diagonal, ← diagonal_one]
      congr 1; funext i; exact inv_mul_cancel₀ (hd i)
    have hL : diagonal d * diagonal (fun i => (d i)⁻¹) = (1 : Matrix n n ℝ) := by
      rw [diagonal_mul_diagonal, ← diagonal_one]
      congr 1; funext i; exact mul_inv_cancel₀ (hd i)
    have e : diagonal (fun i => (d i)⁻¹) *
        (diagonal d * (orthoForm d M + (orthoForm d M)ᵀ) * diagonal d) *
          diagonal (fun i => (d i)⁻¹) = orthoForm d M + (orthoForm d M)ᵀ := by
      calc _ = (diagonal (fun i => (d i)⁻¹) * diagonal d) *
              (orthoForm d M + (orthoForm d M)ᵀ) *
              (diagonal d * diagonal (fun i => (d i)⁻¹)) := by simp only [Matrix.mul_assoc]
        _ = _ := by rw [hR, hL, Matrix.one_mul, Matrix.mul_one]
    rwa [e] at h'

end Congruence

/-! ## (C) Outer relaxation via a positive conditional expectation -/

section Relaxation

/-- A finite sum of PSD matrices is PSD. -/
theorem posSemidef_sum {n ι : Type*} [Fintype n] (s : Finset ι) (f : ι → Matrix n n ℝ)
    (hf : ∀ k ∈ s, (f k).PosSemidef) : (∑ k ∈ s, f k).PosSemidef := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using (PosSemidef.zero : (0 : Matrix n n ℝ).PosSemidef)
  | insert a s ha ih =>
    rw [Finset.sum_insert ha]
    exact (hf a (Finset.mem_insert_self a s)).add
      (ih fun k hk => hf k (Finset.mem_insert_of_mem hk))

/-- The conditional expectation `E(X) = Σₖ wₖ • (Pₖᵀ * X * Pₖ)`. -/
def condExp {n m ι : Type*} [Fintype n] [Fintype ι] (w : ι → ℝ) (P : ι → Matrix n m ℝ)
    (X : Matrix n n ℝ) : Matrix m m ℝ :=
  ∑ k, w k • ((P k)ᵀ * X * P k)

/-- `E` preserves PSD when every weight is nonnegative. -/
theorem condExp_posSemidef {n m ι : Type*} [Fintype n] [Fintype m] [Fintype ι]
    {w : ι → ℝ} (hw : ∀ k, 0 ≤ w k) (P : ι → Matrix n m ℝ) {X : Matrix n n ℝ}
    (hX : X.PosSemidef) : (condExp w P X).PosSemidef := by
  unfold condExp
  refine posSemidef_sum _ _ fun k _ => ?_
  have h := hX.conjTranspose_mul_mul_same (P k)
  rw [conjTranspose_eq_transpose_of_trivial] at h
  exact h.smul (hw k)

/-- **Outer relaxation, abstract form.** If `π` sends every full-feasible point to a
chain-feasible point of the same cost, then every lower bound for the chain cost on
`Fchain` is a lower bound for the full cost on `Ffull`. -/
theorem lowerBound_transfer {α β : Type*} {Ffull : Set β} {Fchain : Set α}
    (cFull : β → ℝ) (cChain : α → ℝ) (π : β → α)
    (hπ : ∀ w ∈ Ffull, π w ∈ Fchain) (hc : ∀ w, cChain (π w) = cFull w)
    {g : ℝ} (hg : ∀ x ∈ Fchain, g ≤ cChain x) : ∀ w ∈ Ffull, g ≤ cFull w :=
  fun w hw => hc w ▸ hg _ (hπ w hw)

/-- **Outer relaxation, infimum form.** `g_chain ≤ g_full`, with the infima taken as
`sInf` over `ℝ`; needs the chain costs bounded below and the full set nonempty. -/
theorem chain_inf_le_full_inf {α β : Type*} {Ffull : Set β} {Fchain : Set α}
    (cFull : β → ℝ) (cChain : α → ℝ) (π : β → α)
    (hπ : ∀ w ∈ Ffull, π w ∈ Fchain) (hc : ∀ w, cChain (π w) = cFull w)
    (hbdd : BddBelow (cChain '' Fchain)) (hne : Ffull.Nonempty) :
    sInf (cChain '' Fchain) ≤ sInf (cFull '' Ffull) := by
  refine le_csInf (hne.image _) ?_
  rintro y ⟨w, hw, rfl⟩
  rw [← hc w]
  exact csInf_le hbdd ⟨π w, hπ w hw, rfl⟩

end Relaxation

/-! ## (D) Weak duality for the reading-2 mixture SDP -/

section WeakDuality

/-- `trace (Y * Z) ≥ 0` for real PSD `Y`, `Z` (via the spectral theorem for `Y`). -/
theorem trace_mul_nonneg {n : Type*} [Fintype n] [DecidableEq n] {Y Z : Matrix n n ℝ}
    (hY : Y.PosSemidef) (hZ : Z.PosSemidef) : 0 ≤ (Y * Z).trace := by
  set U : Matrix n n ℝ := (hY.1.eigenvectorUnitary : Matrix n n ℝ) with hU
  set f : n → ℝ := RCLike.ofReal ∘ hY.1.eigenvalues with hf
  have hspec : Y = U * diagonal f * star U := hY.1.spectral_theorem
  have hcyc : (U * diagonal f * star U * Z).trace = (diagonal f * (star U * Z * U)).trace := by
    rw [show U * diagonal f * star U * Z = U * (diagonal f * star U * Z) by
        simp only [Matrix.mul_assoc], trace_mul_comm]
    simp only [Matrix.mul_assoc]
  have hW : (star U * Z * U).PosSemidef := by
    simpa [Matrix.star_eq_conjTranspose] using hZ.conjTranspose_mul_mul_same U
  rw [hspec, hcyc]
  simp only [trace, diag_apply, diagonal_mul]
  refine Finset.sum_nonneg fun i _ => mul_nonneg ?_ ?_
  · simpa [hf] using hY.eigenvalues_nonneg i
  · have := hW.2 (Pi.single i 1)
    simpa using this

/-- **Weak duality** for the reading-2 mixture SDP. States `s : ι` carry cost `c s`,
alone-trace vector `a s : Fin m → ℝ` and matrix `S s`. A dual point `(g, μ, Y)` with
`μ ≥ 0`, `Y` PSD and `g + Σᵢ μᵢ (a s)ᵢ + tr (Y S s) ≤ c s` for all `s` bounds every
primal mixture `w ≥ 0`, `Σ w = 1`, `Σ w a ≥ 0`, `Σ w S` PSD: `g ≤ Σ w c`. -/
theorem weak_duality {ι : Type*} [Fintype ι] {m k : ℕ}
    (c : ι → ℝ) (a : ι → Fin m → ℝ) (S : ι → Matrix (Fin k) (Fin k) ℝ)
    (g : ℝ) (μ : Fin m → ℝ) (Y : Matrix (Fin k) (Fin k) ℝ)
    (hμ : ∀ i, 0 ≤ μ i) (hY : Y.PosSemidef)
    (hdual : ∀ s, g + ∑ i, μ i * a s i + (Y * S s).trace ≤ c s)
    (w : ι → ℝ) (hw : ∀ s, 0 ≤ w s) (hw1 : ∑ s, w s = 1)
    (ha : ∀ i, 0 ≤ ∑ s, w s * a s i) (hS : (∑ s, w s • S s).PosSemidef) :
    g ≤ ∑ s, w s * c s := by
  have h1 : ∑ s, w s * (g + ∑ i, μ i * a s i + (Y * S s).trace) ≤ ∑ s, w s * c s :=
    Finset.sum_le_sum fun s _ => mul_le_mul_of_nonneg_left (hdual s) (hw s)
  have h2 : ∑ s, w s * (g + ∑ i, μ i * a s i + (Y * S s).trace)
      = g + ∑ i, μ i * (∑ s, w s * a s i) + (Y * ∑ s, w s • S s).trace := by
    simp only [mul_add, Finset.sum_add_distrib, ← Finset.sum_mul, hw1, one_mul,
      trace_sum, Matrix.mul_smul, trace_smul, smul_eq_mul, Finset.mul_sum]
    congr 1
    congr 1
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun s _ => by ring
  have h3 : 0 ≤ ∑ i, μ i * (∑ s, w s * a s i) :=
    Finset.sum_nonneg fun i _ => mul_nonneg (hμ i) (ha i)
  have h4 : 0 ≤ (Y * ∑ s, w s • S s).trace := trace_mul_nonneg hY hS
  linarith

end WeakDuality

end QOU.Confinement.CollisionSDP
