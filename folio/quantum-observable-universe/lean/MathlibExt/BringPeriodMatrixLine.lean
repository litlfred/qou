import MathlibExt.BringSymmetricLocusPositivity
import MathlibExt.BringPolarizationForm
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Complex.Order

/-!
# The `S₅`-symmetric period matrices of Bring's curve are the line `τ C`

`MathlibExt.BringSymmetricLocus` and `MathlibExt.BringSymmetricLocusPositivity` show that the
`S₅`-invariant complex structures `u(f) = Σ fₖ Mₖ` on `H₁(Bring, R)` compatible with the
intersection form `ω` and positive form one sheet of a two-sheeted hyperboloid, in the
Riera–Rodríguez coordinates `α₁, …, α₈`. This file reads off their period matrices.

* `tP_symplectic`, `tmul_tP_tPinv`, `tmul_tPinv_tP`: an integer basis `a₁, …, a₄, b₁, …, b₄`
  of `H₁(Bring, ℤ)` (the columns of `tP`), unimodular and symplectic: `ω(aᵢ, bⱼ) = δᵢⱼ`,
  `ω(aᵢ, aⱼ) = ω(bᵢ, bⱼ) = 0`.
* `tPinv_tM`: in this basis each commutant generator `Mₖ` has the block form
  `[[αₖ, βₖ C], [γₖ (6 − C), δₖ]]`, with `C` the polarization form of
  `MathlibExt.BringPolarizationForm` and `C (6 − C) = 5`.
* `periodMap_u`: for `u(f)` on the hyperboloid and `τ` with `5(f₀ − f₁) τ = ι − (2f₀ + f₂ + f₃)`,
  `ι² = −1`, the period map `v ↦ a(v) + τ C b(v)` (normalized by `aⱼ ↦ eⱼ`, `bⱼ ↦ τ C eⱼ`)
  turns `u(f)` into multiplication by `ι`. So the period matrix of `u(f)` in this basis is `τ C`.
* `sheet_product`, `pos_sheet_iff`: on the hyperboloid
  `(f₀ − f₁)(f₀ − 2f₁ − 2f₂) = 1 + (3f₁ + f₂)²/4`, so the positive sheet is `f₀ − f₁ > 0`.
* `tau_im`, `periodMap_u_complex`, `periodMatrix_mem_siegelSet`: over `ℂ`, a point `f` of the positive sheet gives
  `Im τ = 1 / (5(f₀ − f₁)) > 0`, so `τ C` lies in the Siegel half-space.
* `exists_on_sheet`: every `τ` with `Im τ > 0` arises from a point of the positive sheet,
  namely `f₀ = |τ|² / Im τ`, `f₀ − f₁ = 1 / (5 Im τ)`, `α(f) = −Re τ / Im τ`.

This is the classical statement (Riera–Rodríguez, Theorem 1) that the `S₅`-symmetric period
matrices of Bring's curve are `{τ C : Im τ > 0}`. The basis `tP` was found by splitting
`H₁(Bring, ℚ)` along the idempotent `M₂` of the commutant `≅ M₂(ℚ)`, whose image and kernel are
Lagrangian; every identity below is an integer table identity checked by the kernel.

-- Ref: [riera-rodriguez-1992] Riera, Rodríguez, The period matrix of Bring's curve, Pacific J.
--   Math. 154 (1992) 179–200, Theorem 1.
-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new (2024), §2.2.
-/

set_option autoImplicit false

namespace BringPeriodMatrixLine

open Finset BringSymmetricLocus BringPolarizationForm

/-! ## An integer symplectic basis -/

/-- The basis change: column `j` is the `j`-th new basis vector in the coordinates `α₁, …, α₈`; columns `0–3` are `a₁, …, a₄` and columns `4–7` are `b₁, …, b₄`. -/
def tP : Fin 8 → Fin 8 → ℤ :=
  ![![-1, 0, 1, -1, 1, 1, 0, 1],
    ![0, -1, 0, 0, 0, 1, 0, 0],
    ![0, 0, 0, -1, 0, 0, 1, 1],
    ![0, -1, -1, 0, 1, 1, 1, 0],
    ![0, -1, 0, 0, 1, 1, 0, 0],
    ![0, -1, -1, 1, 1, 0, 1, -1],
    ![-1, 0, 0, -1, 1, 0, 1, 1],
    ![-1, 0, 0, 0, 1, 0, 0, -1]]

/-- The inverse of `tP`, also integral. -/
def tPinv : Fin 8 → Fin 8 → ℤ :=
  ![![0, -1, 1, 0, 1, 0, -1, 0],
    ![1, -1, 0, 1, -1, 0, -1, 0],
    ![1, 0, 1, -1, 0, 1, -1, 0],
    ![1, 0, -1, 0, -1, 1, 0, -1],
    ![0, -1, 0, 0, 1, 0, 0, 0],
    ![1, 0, 0, 1, -1, 0, -1, 0],
    ![1, 0, 1, 0, -1, 1, -1, 0],
    ![0, 0, -1, 0, 0, 0, 1, -1]]

theorem tmul_tP_tPinv : tmul tP tPinv = tM3 := by decide +kernel

theorem tmul_tPinv_tP : tmul tPinv tP = tM3 := by decide +kernel

/-- The standard symplectic table `J = [[0, 1], [−1, 0]]`. -/
def tJ : Fin 8 → Fin 8 → ℤ := fun i j =>
  if j.val = i.val + 4 then 1 else if i.val = j.val + 4 then -1 else 0

/-- **The basis is symplectic**: `Pᵀ C_ω P = J`, i.e. `ω(aᵢ, bⱼ) = δᵢⱼ` and the `a`'s and the
`b`'s are each isotropic. -/
theorem tP_symplectic : (fun i j => ∑ k, ∑ l, tP k i * tC k l * tP l j) = tJ := by
  decide +kernel

/-! ## The commutant in the new basis -/

/-- The polarization form `C` as an integer table (`polC v = C v`). -/
def polTab : Fin 4 → Fin 4 → ℤ :=
  ![![4, 1, 1, -1], ![1, 4, -1, 1], ![1, -1, 4, 1], ![-1, 1, 1, 4]]

/-- Reduction of an index of `Fin 8` mod `4`. -/
def m4 (i : Fin 8) : Fin 4 := ⟨i.val % 4, Nat.mod_lt _ (by norm_num)⟩

/-- The block table `[[a, b C], [c (6 − C), d]]`. -/
def blk (a b c d : ℤ) : Fin 8 → Fin 8 → ℤ := fun i j =>
  if i.val < 4 then
    (if j.val < 4 then (if i = j then a else 0) else b * polTab (m4 i) (m4 j))
  else
    (if j.val < 4 then c * ((if m4 i = m4 j then 6 else 0) - polTab (m4 i) (m4 j))
      else (if i = j then d else 0))

/-- Block coefficients `αₖ, βₖ, γₖ, δₖ` of `M₀, …, M₃`. -/
def kA : Fin 4 → ℤ := ![2, 0, 1, 1]
/-- See `kA`. -/
def kB : Fin 4 → ℤ := ![-1, 0, 0, 0]
/-- See `kA`. -/
def kC : Fin 4 → ℤ := ![1, -1, 0, 0]
/-- See `kA`. -/
def kD : Fin 4 → ℤ := ![-2, 1, 0, 1]

/-- **Block form**: `P⁻¹ Mₖ = [[αₖ, βₖ C], [γₖ (6 − C), δₖ]] P⁻¹`. -/
theorem tPinv_tM : ∀ k, tmul tPinv (tM k) = tmul (blk (kA k) (kB k) (kC k) (kD k)) tPinv := by
  decide +kernel

variable {R : Type*} [CommRing R]

/-- Coordinates in the basis `a₁, …, a₄, b₁, …, b₄`. -/
def coords (v : Fin 8 → R) : Fin 8 → R := (op tPinv : Module.End R (Fin 8 → R)) v

/-- The `a`-coordinates. -/
def aPart (w : Fin 8 → R) : Fin 4 → R := fun i => w (Fin.castAdd 4 i)

/-- The `b`-coordinates. -/
def bPart (w : Fin 8 → R) : Fin 4 → R := fun i => w (Fin.natAdd 4 i)

theorem aPart_blk (a b c d : ℤ) (w : Fin 8 → R) (i : Fin 4) :
    aPart ((op (blk a b c d) : Module.End R (Fin 8 → R)) w) i =
      a * aPart w i + b * polC (bPart w) i := by
  fin_cases i <;>
    simp [aPart, bPart, op_apply, Fin.sum_univ_eight, blk, polTab, polC, m4] <;> ring

theorem bPart_blk (a b c d : ℤ) (w : Fin 8 → R) (i : Fin 4) :
    bPart ((op (blk a b c d) : Module.End R (Fin 8 → R)) w) i =
      c * (6 * aPart w i - polC (aPart w) i) + d * bPart w i := by
  fin_cases i <;>
    simp [aPart, bPart, op_apply, Fin.sum_univ_eight, blk, polTab, polC, m4] <;> ring

theorem coords_u (f : Fin 4 → R) (v : Fin 8 → R) :
    coords (u f v) = ∑ k, f k • (op (blk (kA k) (kB k) (kC k) (kD k)) :
      Module.End R (Fin 8 → R)) (coords v) := by
  have h : (op tPinv : Module.End R (Fin 8 → R)) * u f =
      ∑ k, f k • (op (blk (kA k) (kB k) (kC k) (kD k)) * op tPinv) := by
    simp only [u, mul_sum, mul_smul_comm, ← op_mul, tPinv_tM]
  have := congrArg (fun X : Module.End R (Fin 8 → R) => X v) h
  simpa [coords, LinearMap.sum_apply, Module.End.mul_apply] using this

/-- `α(f) = Σ fₖ αₖ = 2f₀ + f₂ + f₃`. -/
def cA (f : Fin 4 → R) : R := 2 * f 0 + f 2 + f 3

theorem aPart_coords_u (f : Fin 4 → R) (v : Fin 8 → R) (i : Fin 4) :
    aPart (coords (u f v)) i =
      cA f * aPart (coords v) i - f 0 * polC (bPart (coords v)) i := by
  have h := congrArg (fun w => aPart w i) (coords_u f v)
  simp only [aPart, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_four] at h
  rw [show aPart (coords (u f v)) i = _ from h]
  have e := fun k => aPart_blk (R := R) (kA k) (kB k) (kC k) (kD k) (coords v) i
  simp only [aPart] at e
  rw [e 0, e 1, e 2, e 3]
  simp [kA, kB, cA, aPart]; ring

theorem bPart_coords_u (f : Fin 4 → R) (v : Fin 8 → R) (i : Fin 4) :
    bPart (coords (u f v)) i =
      (f 0 - f 1) * (6 * aPart (coords v) i - polC (aPart (coords v)) i) +
        (-2 * f 0 + f 1 + f 3) * bPart (coords v) i := by
  have h := congrArg (fun w => bPart w i) (coords_u f v)
  simp only [bPart, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Fin.sum_univ_four] at h
  rw [show bPart (coords (u f v)) i = _ from h]
  have e := fun k => bPart_blk (R := R) (kA k) (kB k) (kC k) (kD k) (coords v) i
  simp only [bPart] at e
  rw [e 0, e 1, e 2, e 3]
  simp [kC, kD, aPart, bPart]; ring

/-! ## The period map -/

/-- The period map of the basis: `aⱼ ↦ eⱼ`, `bⱼ ↦ τ C eⱼ`, i.e. `v ↦ a(v) + τ C b(v)`. Its
matrix against `b` is the period matrix `Z = τ C`. -/
def periodMap (τ : R) (v : Fin 8 → R) : Fin 4 → R :=
  aPart (coords v) + τ • polC (bPart (coords v))

theorem polC_polC (x : Fin 4 → R) (i : Fin 4) :
    polC (fun j => 6 * x j - polC x j) i = 5 * x i := by
  fin_cases i <;> simp [polC] <;> ring

theorem polC_smul_add (s t : R) (x y : Fin 4 → R) (i : Fin 4) :
    polC (fun j => s * x j + t * y j) i = s * polC x i + t * polC y i := by
  fin_cases i <;> simp [polC] <;> ring

/-- **The period matrix of `u(f)` is `τ C`.** Let `u(f)` be an `S₅`-invariant complex structure
(trace zero, on the hyperboloid, written `α(f)² + 1 = 5 f₀ (f₀ − f₁)`), `ι² = −1`, and
`5(f₀ − f₁) τ = ι − α(f)` with `5(f₀ − f₁)` a unit. Then the period map with period matrix
`τ C` intertwines `u(f)` with multiplication by `ι`. -/
theorem periodMap_u (f : Fin 4 → R) (ι τ : R) (hs : f 1 + f 2 + 2 * f 3 = 0)
    (hsheet : cA f ^ 2 + 1 = 5 * f 0 * (f 0 - f 1)) (hι : ι * ι = -1)
    (hτ : 5 * (f 0 - f 1) * τ = ι - cA f) (hu : IsUnit (5 * (f 0 - f 1))) (v : Fin 8 → R) :
    periodMap τ (u f v) = ι • periodMap τ v := by
  have hB : -f 0 + τ * (-2 * f 0 + f 1 + f 3) = ι * τ := by
    apply hu.mul_left_cancel
    simp only [cA] at hsheet hτ ⊢
    linear_combination (-(2 * f 0 + f 2 + f 3 + ι)) * hτ + hsheet + (5 * (f 0 - f 1) * τ) * hs - hι
  funext i
  have hb : ∀ j, bPart (coords (u f v)) j =
      (f 0 - f 1) * (6 * aPart (coords v) j - polC (aPart (coords v)) j) +
        (-2 * f 0 + f 1 + f 3) * bPart (coords v) j := bPart_coords_u f v
  have hpc : polC (bPart (coords (u f v))) i =
      (f 0 - f 1) * (5 * aPart (coords v) i) +
        (-2 * f 0 + f 1 + f 3) * polC (bPart (coords v)) i := by
    rw [funext hb]
    fin_cases i <;> simp [polC] <;> ring
  simp only [periodMap, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  rw [aPart_coords_u, hpc]
  linear_combination (aPart (coords v) i) * hτ + polC (bPart (coords v)) i * hB

/-! ## Over `ℂ`: the positive sheet is the upper half-plane -/


section Complex

open Complex
open scoped ComplexOrder

/-- **The two sheets.** On the hyperboloid `Q(f) = 4`,
`(f₀ − f₁)(f₀ − 2f₁ − 2f₂) = 1 + (3f₁ + f₂)²/4`. -/
theorem sheet_product (g : Fin 4 → ℝ) (hq : bringQ g = 4) :
    (g 0 - g 1) * (g 0 - 2 * g 1 - 2 * g 2) = 1 + (3 * g 1 + g 2) ^ 2 / 4 := by
  simp only [bringQ] at hq
  linear_combination hq / 4

/-- The positive sheet `f₀ − 2f₁ − 2f₂ > 0` of `omega_u_pos_iff` is `f₀ − f₁ > 0`. -/
theorem pos_sheet_iff (g : Fin 4 → ℝ) (hq : bringQ g = 4) :
    0 < g 0 - g 1 ↔ 0 < g 0 - 2 * g 1 - 2 * g 2 := by
  have hp : 0 < (g 0 - g 1) * (g 0 - 2 * g 1 - 2 * g 2) := by
    rw [sheet_product g hq]; positivity
  exact pos_iff_pos_of_mul_pos hp

/-- The hyperboloid in the normal form used by `periodMap_u`. -/
theorem sheet_of_bringQ (g : Fin 4 → ℝ) (hs : g 1 + g 2 + 2 * g 3 = 0) (hq : bringQ g = 4) :
    cA g ^ 2 + 1 = 5 * g 0 * (g 0 - g 1) := by
  simp only [bringQ] at hq
  simp only [cA]
  linear_combination (-(1 / 4 : ℝ)) * hq + ((8 * g 0 - g 1 + 3 * g 2 + 2 * g 3) / 4) * hs

/-- The modulus `τ(f) = (i − α(f)) / (5(f₀ − f₁))` of the point `f`. -/
noncomputable def tau (g : Fin 4 → ℝ) : ℂ := (I - ((cA g : ℝ) : ℂ)) / ((5 * (g 0 - g 1) : ℝ) : ℂ)

theorem tau_im (g : Fin 4 → ℝ) : (tau g).im = 1 / (5 * (g 0 - g 1)) := by
  rw [tau, Complex.div_ofReal_im]
  simp

/-- **The period matrix over `ℂ`.** For `f` on the positive sheet, the period map with period
matrix `τ(f) C` turns `u(f)` into multiplication by `i`. -/
theorem periodMap_u_complex (g : Fin 4 → ℝ) (hs : g 1 + g 2 + 2 * g 3 = 0) (hq : bringQ g = 4)
    (hpos : 0 < g 0 - 2 * g 1 - 2 * g 2) (v : Fin 8 → ℂ) :
    periodMap (tau g) (u (fun k => (g k : ℂ)) v) = I • periodMap (tau g) v := by
  have hc : g 0 - g 1 ≠ 0 := ((pos_sheet_iff g hq).2 hpos).ne'
  have hc' : (5 : ℂ) * ((g 0 : ℂ) - g 1) ≠ 0 := by exact_mod_cast mul_ne_zero (by norm_num) hc
  refine periodMap_u _ I (tau g) (by exact_mod_cast hs) ?_ I_mul_I ?_ (isUnit_iff_ne_zero.2 hc') v
  · have h := congrArg (fun r : ℝ => (r : ℂ)) (sheet_of_bringQ g hs hq)
    simp only [cA] at h ⊢
    push_cast at h
    exact h
  · have ha : (g 0 : ℂ) - g 1 ≠ 0 := by exact_mod_cast hc
    simp only [tau]
    push_cast
    simp only [cA]
    push_cast
    exact mul_div_cancel₀ _ hc'

/-- `h(v, Cv) > 0` for `v ≠ 0` over `ℂ`. -/
theorem stdH_polEnd_pos (v : Fin 4 → ℂ) (hv : v ≠ 0) : 0 < stdH v (polEnd v) := by
  have hsq : ∀ a : ℂ, star a * a = ((normSq a : ℝ) : ℂ) := fun a => by
    rw [Complex.star_def, mul_comm, Complex.mul_conj]
  rw [stdH_polC_self]
  simp only [hsq]
  norm_cast
  obtain ⟨i, hi⟩ := Function.ne_iff.1 hv
  have h0 := normSq_nonneg (v 0); have h1 := normSq_nonneg (v 1)
  have h2 := normSq_nonneg (v 2); have h3 := normSq_nonneg (v 3)
  have r := fun a : ℂ => normSq_nonneg a
  have hpos : 0 < normSq (v i) := normSq_pos.2 hi
  have hle : normSq (v i) ≤ normSq (v 0) + normSq (v 1) + normSq (v 2) + normSq (v 3) := by
    fin_cases i <;> simp <;> linarith
  linarith [r (v 0 + v 1), r (v 0 + v 2), r (v 0 - v 3), r (v 1 - v 2), r (v 1 + v 3),
    r (v 2 + v 3)]

/-- **Riera–Rodríguez, Theorem 1.** For `Im τ > 0`, `τ C` lies in the Siegel half-space. -/
theorem tau_mem_siegelSet (τ : ℂ) (h : 0 < τ.im) :
    τ • (polEnd : Module.End ℂ (Fin 4 → ℂ)) ∈ SiegelUpperHalfSpace.siegelSet stdS stdH I := by
  rw [smul_polEnd_mem_siegelSet_iff]
  intro v hv
  have hI : I * (star τ - τ) = ((2 * τ.im : ℝ) : ℂ) := by
    apply Complex.ext <;> (simp; try ring)
  rw [← mul_assoc, hI]
  exact mul_pos (by exact_mod_cast (by positivity : (0 : ℝ) < 2 * τ.im)) (stdH_polEnd_pos v hv)

/-- **The `S₅`-symmetric points have period matrix in the Siegel half-space.** -/
theorem periodMatrix_mem_siegelSet (g : Fin 4 → ℝ) (hq : bringQ g = 4)
    (hpos : 0 < g 0 - 2 * g 1 - 2 * g 2) :
    tau g • (polEnd : Module.End ℂ (Fin 4 → ℂ)) ∈ SiegelUpperHalfSpace.siegelSet stdS stdH I := by
  apply tau_mem_siegelSet
  have := (pos_sheet_iff g hq).2 hpos
  rw [tau_im]; positivity

/-- **Every `τ` in the upper half-plane arises.** -/
theorem exists_on_sheet (τ : ℂ) (h : 0 < τ.im) :
    ∃ g : Fin 4 → ℝ, g 1 + g 2 + 2 * g 3 = 0 ∧ bringQ g = 4 ∧
      0 < g 0 - 2 * g 1 - 2 * g 2 ∧ tau g = τ := by
  set x := τ.re
  set y := τ.im
  have hy : y ≠ 0 := h.ne'
  let g0 : ℝ := (x ^ 2 + y ^ 2) / y
  let g1 : ℝ := g0 - 1 / (5 * y)
  let g2 : ℝ := g1 - 2 * x / y - 4 * g0
  let g3 : ℝ := -(g1 + g2) / 2
  let gv : Fin 4 → ℝ := ![g0, g1, g2, g3]
  have e0 : gv 0 = g0 := rfl
  have e1 : gv 1 = g1 := rfl
  have e2 : gv 2 = g2 := rfl
  have e3 : gv 3 = g3 := rfl
  have hs : gv 1 + gv 2 + 2 * gv 3 = 0 := by rw [e1, e2, e3]; simp only [g3]; ring
  have hq : bringQ gv = 4 := by
    simp only [bringQ, e0, e1, e2, g2, g1, g0]
    linear_combination (4 + 4 * y * y⁻¹) * mul_inv_cancel₀ hy
  have hc : gv 0 - gv 1 = 1 / (5 * y) := by rw [e0, e1]; simp only [g1]; ring
  have hpos : 0 < gv 0 - gv 1 := by rw [hc]; positivity
  refine ⟨gv, hs, hq, (pos_sheet_iff _ hq).1 hpos, ?_⟩
  apply Complex.ext
  · rw [tau, Complex.div_ofReal_re]
    simp only [cA, e0, e2, e3, e1, g3, g2, g1, g0]
    simp only [div_eq_mul_inv, mul_inv]
    simp
    linear_combination x * mul_inv_cancel₀ hy
  · rw [tau_im, hc]
    ring_nf
    exact inv_inv y

end Complex

end BringPeriodMatrixLine
