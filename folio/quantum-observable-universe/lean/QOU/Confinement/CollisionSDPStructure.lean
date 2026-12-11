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
* **(E)–(H) Certificate assembly** (`alg:collision-height-sdp-certificate`): blending
  toward a strictly feasible primal, the bound loss of a diagonal dual shift, a
  Lipschitz extension of the dual height in a parameter, and the dual height as a
  finite minimum.

The vertex cubic for `V = σ₀σ₁⁻¹` is proved elsewhere (PR #10243) and is not
restated here.
-/

namespace QOU.Confinement.CollisionSDP

open Matrix

/-! ## (B) Seminormal–orthogonal congruence -/

section Congruence

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- The orthogonal-form matrix `M_o = D⁻¹ M D` for `D = diag d` with unit entries, so
`D⁻¹ = diag d⁻¹` (over a field: any nowhere-zero `d`, via `Units.mk0`). -/
def orthoForm {R : Type*} [CommRing R] (d : n → Rˣ) (M : Matrix n n R) : Matrix n n R :=
  diagonal (fun i => (((d i)⁻¹ : Rˣ) : R)) * M * diagonal (fun i => (d i : R))

/-- **Congruence identity** (generic commutative ring, unit diagonal):
`D (M_o + M_oᵀ) D = M G + G Mᵀ`, `G = D² = diag (d²)`. -/
theorem congr_symmPart_eq {R : Type*} [CommRing R] (d : n → Rˣ) (M : Matrix n n R) :
    diagonal (fun i => (d i : R)) * (orthoForm d M + (orthoForm d M)ᵀ) *
        diagonal (fun i => (d i : R))
      = M * diagonal (fun i => (d i : R) * d i) + diagonal (fun i => (d i : R) * d i) * Mᵀ := by
  have hL : diagonal (fun i => (d i : R)) * diagonal (fun i => (((d i)⁻¹ : Rˣ) : R))
      = (1 : Matrix n n R) := by
    rw [diagonal_mul_diagonal, ← diagonal_one]
    congr 1; funext i; exact (d i).mul_inv
  have hR : diagonal (fun i => (((d i)⁻¹ : Rˣ) : R)) * diagonal (fun i => (d i : R))
      = (1 : Matrix n n R) := by
    rw [diagonal_mul_diagonal, ← diagonal_one]
    congr 1; funext i; exact (d i).inv_mul
  have hDD : diagonal (fun i => (d i : R)) * diagonal (fun i => (d i : R))
      = diagonal (fun i => (d i : R) * d i) := diagonal_mul_diagonal _ _
  unfold orthoForm
  rw [transpose_mul, transpose_mul, diagonal_transpose, diagonal_transpose,
    Matrix.mul_add, Matrix.add_mul]
  congr 1
  · calc diagonal (fun i => (d i : R)) * (diagonal (fun i => (((d i)⁻¹ : Rˣ) : R)) * M *
          diagonal (fun i => (d i : R))) * diagonal (fun i => (d i : R))
        = (diagonal (fun i => (d i : R)) * diagonal (fun i => (((d i)⁻¹ : Rˣ) : R))) * M *
            (diagonal (fun i => (d i : R)) * diagonal (fun i => (d i : R))) := by
          simp only [Matrix.mul_assoc]
      _ = M * diagonal (fun i => (d i : R) * d i) := by rw [hL, hDD, Matrix.one_mul]
  · calc diagonal (fun i => (d i : R)) * (diagonal (fun i => (d i : R)) *
          (Mᵀ * diagonal (fun i => (((d i)⁻¹ : Rˣ) : R)))) * diagonal (fun i => (d i : R))
        = (diagonal (fun i => (d i : R)) * diagonal (fun i => (d i : R))) * Mᵀ *
            (diagonal (fun i => (((d i)⁻¹ : Rˣ) : R)) * diagonal (fun i => (d i : R))) := by
          simp only [Matrix.mul_assoc]
      _ = diagonal (fun i => (d i : R) * d i) * Mᵀ := by rw [hR, hDD, Matrix.mul_one]

/-- Over `ℝ`, congruence by a real diagonal matrix preserves PSD. -/
theorem posSemidef_diag_conj {d : n → ℝ} {X : Matrix n n ℝ} (hX : X.PosSemidef) :
    (diagonal d * X * diagonal d).PosSemidef := by
  have h := hX.conjTranspose_mul_mul_same (diagonal d)
  rwa [diagonal_conjTranspose, star_trivial] at h

/-- **Reading-2 test without square roots** (over `ℝ`): for a nowhere-zero diagonal `d`, the
symmetric part `M_o + M_oᵀ` of the orthogonal form is PSD iff `M G + G Mᵀ` is PSD. -/
theorem symmPart_posSemidef_iff {d : n → ℝ} (hd : ∀ i, d i ≠ 0) (M : Matrix n n ℝ) :
    (orthoForm (fun i => Units.mk0 (d i) (hd i)) M +
        (orthoForm (fun i => Units.mk0 (d i) (hd i)) M)ᵀ).PosSemidef ↔
      (M * diagonal (fun i => d i * d i) + diagonal (fun i => d i * d i) * Mᵀ).PosSemidef := by
  set u : n → ℝˣ := fun i => Units.mk0 (d i) (hd i)
  have hu : (fun i => (u i : ℝ)) = d := funext fun i => Units.val_mk0 (hd i)
  have hGG : (fun i => d i * d i) = fun i => (u i : ℝ) * u i := by rw [← hu]
  rw [hGG, ← congr_symmPart_eq u M, hu]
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
        (diagonal d * (orthoForm u M + (orthoForm u M)ᵀ) * diagonal d) *
          diagonal (fun i => (d i)⁻¹) = orthoForm u M + (orthoForm u M)ᵀ := by
      calc _ = (diagonal (fun i => (d i)⁻¹) * diagonal d) *
              (orthoForm u M + (orthoForm u M)ᵀ) *
              (diagonal d * diagonal (fun i => (d i)⁻¹)) := by simp only [Matrix.mul_assoc]
        _ = _ := by rw [hR, hL, Matrix.one_mul, Matrix.mul_one]
    rwa [e] at h'

end Congruence

/-! ## (C) Outer relaxation via a positive conditional expectation -/

section Relaxation

/-- A finite sum of PSD matrices is PSD. -/
theorem posSemidef_sum {n ι : Type*} [Fintype n] (s : Finset ι) (f : ι → Matrix n n ℝ)
    (hf : ∀ k ∈ s, (f k).PosSemidef) : (∑ k ∈ s, f k).PosSemidef := by
  induction s using Finset.cons_induction with
  | empty => simpa using (PosSemidef.zero : (0 : Matrix n n ℝ).PosSemidef)
  | cons a s ha ih =>
    rw [Finset.sum_cons]
    exact (hf a (Finset.mem_cons_self a s)).add
      (ih fun k hk => hf k (Finset.mem_cons_of_mem hk))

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

/-! ## (E)–(H) How the exact rational certificate is assembled

These lemmas record the steps used to turn a floating-point SDP solution into the
exact rational certificate of `alg:collision-height-sdp-certificate`: blending a
nearly-feasible primal toward a strictly feasible one (E), shifting a projected dual
matrix by `t • 1` to make it PSD and accounting for the height it costs (F),
extending a dual height from one parameter value to a neighbourhood (G), and taking
the dual height as a minimum over the finite state set (H). -/

section Certificate

/-- **(E) Blend toward a strictly feasible point** (`alg:collision-height-sdp-certificate`).
If `A + δ • 1` is PSD (so `A` has smallest eigenvalue `≥ -δ`) and `B - m • 1` is PSD
(`B` strictly feasible with margin `m`), then for `0 ≤ ε ≤ 1` with `δ ≤ ε (m + δ)` the
blend `(1 - ε) • A + ε • B` is PSD. -/
theorem blend_posSemidef {n : Type*} [Fintype n] [DecidableEq n]
    {A B : Matrix n n ℝ} {δ m ε : ℝ}
    (hA : (A + δ • (1 : Matrix n n ℝ)).PosSemidef)
    (hB : (B - m • (1 : Matrix n n ℝ)).PosSemidef)
    (hε0 : 0 ≤ ε) (hε1 : ε ≤ 1) (hε : δ ≤ ε * (m + δ)) :
    ((1 - ε) • A + ε • B).PosSemidef := by
  have e : (1 - ε) • A + ε • B
      = (1 - ε) • (A + δ • (1 : Matrix n n ℝ)) + ε • (B - m • (1 : Matrix n n ℝ))
        + (ε * (m + δ) - δ) • (1 : Matrix n n ℝ) := by
    ext i j
    simp only [add_apply, smul_apply, sub_apply, smul_eq_mul]
    ring
  rw [e]
  exact ((hA.smul (sub_nonneg.mpr hε1)).add (hB.smul hε0)).add
    (PosSemidef.one.smul (sub_nonneg.mpr hε))

/-- **(E), threshold form.** With `δ ≥ 0` and margin `m > 0`, any
`ε ∈ [δ / (m + δ), 1]` makes the blend PSD. -/
theorem blend_posSemidef_of_div_le {n : Type*} [Fintype n] [DecidableEq n]
    {A B : Matrix n n ℝ} {δ m ε : ℝ}
    (hA : (A + δ • (1 : Matrix n n ℝ)).PosSemidef)
    (hB : (B - m • (1 : Matrix n n ℝ)).PosSemidef)
    (hδ : 0 ≤ δ) (hm : 0 < m) (hε : δ / (m + δ) ≤ ε) (hε1 : ε ≤ 1) :
    ((1 - ε) • A + ε • B).PosSemidef := by
  have hpos : 0 < m + δ := by linarith
  have hε0 : 0 ≤ ε := le_trans (div_nonneg hδ hpos.le) hε
  refine blend_posSemidef hA hB hε0 hε1 ?_
  have := (div_le_iff₀ hpos).mp hε
  linarith

/-- **(E), cost of the blend.** For a linear cost `X ↦ tr (C * X)`, the blended cost
moves away from the cost of `A` by at most `ε` times the cost gap:
`|tr (C ((1-ε)A + εB)) - tr (C A)| ≤ ε |tr (C B) - tr (C A)|` for `ε ≥ 0`. -/
theorem blend_cost_le {n : Type*} [Fintype n] {A B C : Matrix n n ℝ} {ε : ℝ}
    (hε0 : 0 ≤ ε) :
    |(C * ((1 - ε) • A + ε • B)).trace - (C * A).trace|
      ≤ ε * |(C * B).trace - (C * A).trace| := by
  have e : (C * ((1 - ε) • A + ε • B)).trace - (C * A).trace
      = ε * ((C * B).trace - (C * A).trace) := by
    rw [Matrix.mul_add, Matrix.mul_smul, Matrix.mul_smul, trace_add, trace_smul, trace_smul,
      smul_eq_mul, smul_eq_mul]
    ring
  rw [e, abs_mul, abs_of_nonneg hε0]

/-- **(F) Bound loss of a diagonal shift** (generic ordered commutative ring). If `|tr S| ≤ T` and
`t ≥ 0`, replacing `Y` by `Y + t • 1` moves `tr (Y * S)` by at most `t * T`. -/
theorem shift_trace_dist_le {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {n : Type*} [Fintype n] [DecidableEq n] (Y S : Matrix n n R) {t T : R}
    (ht : 0 ≤ t) (hS : |S.trace| ≤ T) :
    |((Y + t • (1 : Matrix n n R)) * S).trace - (Y * S).trace| ≤ t * T := by
  have e : ((Y + t • (1 : Matrix n n R)) * S).trace - (Y * S).trace = t * S.trace := by
    rw [Matrix.add_mul, Matrix.smul_mul, Matrix.one_mul, trace_add, trace_smul, smul_eq_mul]
    ring
  rw [e, abs_mul, abs_of_nonneg ht]
  exact mul_le_mul_of_nonneg_left hS ht

/-- **(F), dual form.** A dual inequality for `(g, μ, Y)` gives one for the shifted
`(g - t T, μ, Y + t • 1)`, provided every `|tr (S s)| ≤ T`. `Y` itself need not be PSD. -/
theorem shifted_dual {ι : Type*} {m k : ℕ}
    (c : ι → ℝ) (a : ι → Fin m → ℝ) (S : ι → Matrix (Fin k) (Fin k) ℝ)
    (g : ℝ) (μ : Fin m → ℝ) (Y : Matrix (Fin k) (Fin k) ℝ) {t T : ℝ} (ht : 0 ≤ t)
    (hT : ∀ s, |(S s).trace| ≤ T)
    (hdual : ∀ s, g + ∑ i, μ i * a s i + (Y * S s).trace ≤ c s) :
    ∀ s, (g - t * T) + ∑ i, μ i * a s i
      + ((Y + t • (1 : Matrix (Fin k) (Fin k) ℝ)) * S s).trace ≤ c s := by
  intro s
  have h1 := (abs_sub_le_iff.mp (shift_trace_dist_le Y (S s) ht (hT s))).1
  have h2 := hdual s
  linarith

/-- **(F), certified bound.** If the projected dual matrix `Y` is only PSD after a
shift, `Y + t • 1` PSD with `t ≥ 0`, the height `g - t T` is still a lower bound for
every primal mixture. -/
theorem weak_duality_shifted {ι : Type*} [Fintype ι] {m k : ℕ}
    (c : ι → ℝ) (a : ι → Fin m → ℝ) (S : ι → Matrix (Fin k) (Fin k) ℝ)
    (g : ℝ) (μ : Fin m → ℝ) (Y : Matrix (Fin k) (Fin k) ℝ) {t T : ℝ} (ht : 0 ≤ t)
    (hμ : ∀ i, 0 ≤ μ i) (hY : (Y + t • (1 : Matrix (Fin k) (Fin k) ℝ)).PosSemidef)
    (hT : ∀ s, |(S s).trace| ≤ T)
    (hdual : ∀ s, g + ∑ i, μ i * a s i + (Y * S s).trace ≤ c s)
    (w : ι → ℝ) (hw : ∀ s, 0 ≤ w s) (hw1 : ∑ s, w s = 1)
    (ha : ∀ i, 0 ≤ ∑ s, w s * a s i) (hS : (∑ s, w s • S s).PosSemidef) :
    g - t * T ≤ ∑ s, w s * c s :=
  weak_duality c a S (g - t * T) μ _ hμ hY (shifted_dual c a S g μ Y ht hT hdual)
    w hw hw1 ha hS

/-- **(G) Lipschitz extension of a dual height in a parameter** (generic ordered
commutative ring). If `g + h s p ≤ c s p` for every state, each height term moves by at most `L`
(`|h s p' - h s p| ≤ L`) and each cost drops by at most `Lc` (`c s p - Lc ≤ c s p'`),
then `g - L - Lc` satisfies the dual inequality at `p'`. -/
theorem dual_height_lipschitz {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {ι P : Type*} (h c : ι → P → R) {g L Lc : R} {p p' : P}
    (hdual : ∀ s, g + h s p ≤ c s p) (hL : ∀ s, |h s p' - h s p| ≤ L)
    (hc : ∀ s, c s p - Lc ≤ c s p') :
    ∀ s, (g - L - Lc) + h s p' ≤ c s p' := by
  intro s
  have h1 := (abs_sub_le_iff.mp (hL s)).1
  have h2 := hdual s
  have h3 := hc s
  linarith

/-- **(H) The dual height as a finite minimum.** For a nonempty state set, the height
`g = min_s (c s - Σᵢ μᵢ (a s)ᵢ - tr (Y S s))` satisfies the dual inequality of
`weak_duality`. -/
theorem inf'_height_dual {ι : Type*} [Fintype ι] [Nonempty ι] {m k : ℕ}
    (c : ι → ℝ) (a : ι → Fin m → ℝ) (S : ι → Matrix (Fin k) (Fin k) ℝ)
    (μ : Fin m → ℝ) (Y : Matrix (Fin k) (Fin k) ℝ) :
    ∀ s, Finset.univ.inf' Finset.univ_nonempty
        (fun s => c s - ∑ i, μ i * a s i - (Y * S s).trace)
      + ∑ i, μ i * a s i + (Y * S s).trace ≤ c s := by
  intro s
  have := Finset.inf'_le (fun s => c s - ∑ i, μ i * a s i - (Y * S s).trace)
    (Finset.mem_univ s)
  linarith

/-- **(H), certified bound.** The finite-minimum height lower-bounds every primal
mixture, for `μ ≥ 0` and `Y` PSD. -/
theorem weak_duality_inf' {ι : Type*} [Fintype ι] [Nonempty ι] {m k : ℕ}
    (c : ι → ℝ) (a : ι → Fin m → ℝ) (S : ι → Matrix (Fin k) (Fin k) ℝ)
    (μ : Fin m → ℝ) (Y : Matrix (Fin k) (Fin k) ℝ)
    (hμ : ∀ i, 0 ≤ μ i) (hY : Y.PosSemidef)
    (w : ι → ℝ) (hw : ∀ s, 0 ≤ w s) (hw1 : ∑ s, w s = 1)
    (ha : ∀ i, 0 ≤ ∑ s, w s * a s i) (hS : (∑ s, w s • S s).PosSemidef) :
    Finset.univ.inf' Finset.univ_nonempty
        (fun s => c s - ∑ i, μ i * a s i - (Y * S s).trace) ≤ ∑ s, w s * c s :=
  weak_duality c a S _ μ Y hμ hY (inf'_height_dual c a S μ Y) w hw hw1 ha hS

end Certificate

end QOU.Confinement.CollisionSDP
