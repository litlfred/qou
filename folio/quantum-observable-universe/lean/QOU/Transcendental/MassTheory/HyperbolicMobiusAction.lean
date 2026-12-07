import Mathlib.Algebra.Quaternion
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.MeasureTheory.Constructions.Polish.Basic
import QOU.Core.MobiusDivisionRing
import QOU.Transcendental.MassTheory.HyperbolicVolumeInversion

/-!
# The Poincaré extension of `SL(2, ℂ)` to `H³`, and the invariance of `hypVolume`

`QOU.Transcendental.MassTheory.HyperbolicVolumeMeasure` defines `hypVolume = dx dy dz / z³`
on upper half-space and proves it invariant under horizontal translation and dilation;
`HyperbolicVolumeInversion` adds the inversion in the unit sphere and the height-fixing
linear isometries. Those are maps, not a group action. This file supplies the action.

**The action.** A matrix `g = [[a, b], [c, d]] ∈ SL(2, ℂ)` acts on a point
`p = (x, y, t)` of upper half-space by the quaternion formula of the Poincaré extension

    g · w = (a w + b)(c w + d)⁻¹,       w = x + y i + t j ∈ ℍ,

with `ℂ ⊂ ℍ` as `u + v i` (Beardon §4.1, Ratcliffe §4.4). The algebra is
`QOU.Core.MobiusDivisionRing.mob`, whose composition law holds over any ring.

* `poincareExt g p` — the formula, read back in coordinates `Fin 3 → ℝ`.
* `den_ne_zero` — on the slice `{w | w.imK = 0, w.imJ > 0}` (the image of `H³`) the
  denominator `c w + d` never vanishes when `ad − bc = 1`: its `j`- and `k`-components
  are `t · Re c` and `t · Im c`.
* `poincareExt_mul` — **composition law** on `H³`: `(g h) · p = g · (h · p)`.
* `poincareExt_one`, `poincareExt_mapsTo` — the identity acts trivially; `H³` is mapped to
  itself.
* `hypVolume_poincareExt_image` — **every element of `SL(2, ℂ)` preserves `hypVolume`**:
  `hypVolume (g · A) = hypVolume A` for measurable `A ⊆ H³`.

The proof of the last two goes through the Bruhat decomposition
(`QOU.Core.MobiusDivisionRing.eq_translation_matS_diagonal_translation`): every
`g` is a product of translations `T(s)` (`w ↦ w + s`, a horizontal translation), the
element `S` (`w ↦ −w⁻¹`, the inversion in the unit sphere followed by the reflection
`x ↦ −x`) and diagonals `Δ(c, c⁻¹)` (`w ↦ c w c`, the linear map scaling the height by
`|c|²` and rotating the horizontal plane by `arg c²`). Each generator's invariance is
the corpus's own: `hypVolume_add_left`, `hypVolume_inversion_image`,
`hypVolume_linear_image`, and `hypVolume_linear_image_scale` below. Measurability of the
images uses the Lusin–Souslin theorem (`MeasurableSet.image_of_continuousOn_injOn`).

The action as a `MulAction` and the volume of a quotient `H³/Γ` are in
`QOU.Transcendental.MassTheory.HyperbolicManifoldVolume`.

Archimedean (ℝ, ℂ, ℍ over ℝ): the Lebesgue measure, change of variables, ordering —
§7c. The ring-first algebra (composition law, Bruhat decomposition) is in
`QOU.Core.MobiusDivisionRing`.

No `sorry`, no axiom, no empirical input.

-- Ref: [beardon1983] §4.1 (the Poincaré extension; the quaternion formula)
-- Ref: [ratcliffe] §4.4 (Möbius transformations of upper half-space), §4.6 (the volume)
-- Ref: [thurston1978] Ch. 1 (the upper half-space model and its isometries)
-/

namespace QOU.Archimedean.HyperbolicMobius

open MeasureTheory Set Quaternion
open QOU.Core.MobiusDivisionRing
open QOU.Archimedean.HyperbolicVolume

/-! ## §1 — `ℂ ⊂ ℍ`, and `H³` as a slice of `ℍ` -/

/-- The embedding `u + v i ↦ u + v i + 0 j + 0 k` of `ℂ` into the real quaternions. -/
def cq : ℂ →+* ℍ[ℝ] where
  toFun z := ⟨z.re, z.im, 0, 0⟩
  map_one' := by ext <;> simp
  map_mul' z w := by ext <;> simp [Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul,
    Quaternion.imK_mul]
  map_zero' := by ext <;> simp
  map_add' z w := by ext <;> simp

@[simp] theorem cq_re (z : ℂ) : (cq z).re = z.re := rfl
@[simp] theorem cq_imI (z : ℂ) : (cq z).imI = z.im := rfl
@[simp] theorem cq_imJ (z : ℂ) : (cq z).imJ = 0 := rfl
@[simp] theorem cq_imK (z : ℂ) : (cq z).imK = 0 := rfl

/-- A point `(x, y, t)` as the quaternion `x + y i + t j`. -/
def emb (p : Fin 3 → ℝ) : ℍ[ℝ] := ⟨p 0, p 1, p 2, 0⟩

@[simp] theorem emb_re (p : Fin 3 → ℝ) : (emb p).re = p 0 := rfl
@[simp] theorem emb_imI (p : Fin 3 → ℝ) : (emb p).imI = p 1 := rfl
@[simp] theorem emb_imJ (p : Fin 3 → ℝ) : (emb p).imJ = p 2 := rfl
@[simp] theorem emb_imK (p : Fin 3 → ℝ) : (emb p).imK = 0 := rfl

/-- The first three coordinates of a quaternion. -/
def coords (q : ℍ[ℝ]) : Fin 3 → ℝ := ![q.re, q.imI, q.imJ]

@[simp] theorem coords_zero (q : ℍ[ℝ]) : coords q 0 = q.re := rfl
@[simp] theorem coords_one (q : ℍ[ℝ]) : coords q 1 = q.imI := rfl
@[simp] theorem coords_two (q : ℍ[ℝ]) : coords q 2 = q.imJ := rfl

theorem coords_emb (p : Fin 3 → ℝ) : coords (emb p) = p := by
  ext i; fin_cases i <;> rfl

theorem emb_coords {q : ℍ[ℝ]} (hq : q.imK = 0) : emb (coords q) = q := by
  ext <;> simp [hq]

/-- **Upper half-space inside `ℍ`**: the quaternions `x + y i + t j` with `t > 0`. -/
def slice : Set ℍ[ℝ] := {q | q.imK = 0 ∧ 0 < q.imJ}

theorem emb_mem_slice {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) : emb p ∈ slice :=
  ⟨rfl, hp⟩

theorem coords_mem_upperHalfSpace {q : ℍ[ℝ]} (hq : q ∈ slice) :
    coords q ∈ upperHalfSpace := hq.2

/-! ## §2 — the denominator never vanishes on the slice -/

/-- The `j`- and `k`-components of `c w + d` are `t · Re c` and `t · Im c`. -/
theorem den_imJ (c d : ℂ) {w : ℍ[ℝ]} (hw : w.imK = 0) :
    (cq c * w + cq d).imJ = c.re * w.imJ := by
  simp [Quaternion.imJ_mul, hw]

theorem den_imK (c d : ℂ) {w : ℍ[ℝ]} (hw : w.imK = 0) :
    (cq c * w + cq d).imK = c.im * w.imJ := by
  simp [Quaternion.imK_mul, hw]

/-- **The denominator `c w + d` is nonzero on the slice** when `ad − bc = 1`. -/
theorem den_ne_zero {g : Matrix (Fin 2) (Fin 2) ℂ} (hg : g.det = 1) {w : ℍ[ℝ]}
    (hw : w ∈ slice) : den (g.map cq) w ≠ 0 := by
  intro h
  have hJ := congrArg QuaternionAlgebra.imJ h
  have hK := congrArg QuaternionAlgebra.imK h
  simp only [den, Matrix.map_apply] at hJ hK
  rw [den_imJ _ _ hw.1] at hJ
  rw [den_imK _ _ hw.1] at hK
  simp only [Quaternion.imJ_zero, Quaternion.imK_zero] at hJ hK
  have hc : g 1 0 = 0 := by
    apply Complex.ext
    · exact (mul_eq_zero.mp hJ).resolve_right hw.2.ne'
    · exact (mul_eq_zero.mp hK).resolve_right hw.2.ne'
  simp only [den, Matrix.map_apply, hc, map_zero, zero_mul, zero_add] at h
  have hd : g 1 1 = 0 := by
    have : cq (g 1 1) = cq 0 := by rw [h, map_zero]
    have h0 := congrArg QuaternionAlgebra.re this
    have h1 := congrArg QuaternionAlgebra.imI this
    simp at h0 h1
    exact Complex.ext h0 h1
  rw [Matrix.det_fin_two, hc, hd] at hg
  simp at hg

theorem isUnit_den {g : Matrix (Fin 2) (Fin 2) ℂ} (hg : g.det = 1) {w : ℍ[ℝ]}
    (hw : w ∈ slice) : IsUnit (den (g.map cq) w) :=
  (den_ne_zero hg hw).isUnit


/-! ## §3 — the three generator types, in coordinates -/

theorem map_translation (s : ℂ) : (translation s).map cq = translation (cq s) := by
  refine Matrix.ext fun i j => ?_; fin_cases i <;> fin_cases j <;> simp [translation]

theorem map_matS : (matS : Matrix (Fin 2) (Fin 2) ℂ).map cq = matS := by
  refine Matrix.ext fun i j => ?_; fin_cases i <;> fin_cases j <;> simp [matS]

theorem map_diagonal (c c' : ℂ) : (diagonal c c').map cq = diagonal (cq c) (cq c') := by
  refine Matrix.ext fun i j => ?_; fin_cases i <;> fin_cases j <;> simp [QOU.Core.MobiusDivisionRing.diagonal]

/-- The horizontal translation vector of `s ∈ ℂ`. -/
def horiz (s : ℂ) : Fin 3 → ℝ := ![s.re, s.im, 0]

theorem horiz_two (s : ℂ) : horiz s 2 = 0 := rfl

/-- `T(s)` acts on `x + y i + t j` by adding `s`. -/
theorem mob_translation_emb (s : ℂ) (p : Fin 3 → ℝ) :
    mob ((translation s).map cq) (emb p) = emb (horiz s + p) := by
  rw [map_translation, mob_translation]
  ext <;> simp [emb, horiz, add_comm]

/-- The reflection `(x, y, t) ↦ (−x, y, t)` in a vertical plane. -/
def reflX (p : Fin 3 → ℝ) : Fin 3 → ℝ := ![-p 0, p 1, p 2]

open QOU.Core.UnitSphereInversion in
/-- `S` acts by the inversion in the unit sphere followed by `x ↦ −x`:
`−w⁻¹ = −w̄ / |w|²` and `−w̄ = −x + y i + t j`. -/
theorem mob_inversion_emb (p : Fin 3 → ℝ) :
    mob ((matS : Matrix (Fin 2) (Fin 2) ℂ).map cq) (emb p) =
      emb (reflX (QOU.Core.UnitSphereInversion.inversion p)) := by
  rw [map_matS, mob_matS, Ring.inverse_eq_inv']
  have hn : normSq (emb p) = nsq p := by
    rw [Quaternion.normSq_def']; simp [emb, nsq]
  ext <;> simp [Quaternion.inv_def, hn, reflX, QOU.Core.UnitSphereInversion.inversion,
    Ring.inverse_eq_inv']

/-- The linear map of `Δ(c, c⁻¹)`: `(z, t) ↦ (c² z, |c|² t)` with `z = x + y i`. -/
def diagLin (c : ℂ) : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ) :=
  LinearMap.toContinuousLinearMap (Matrix.toLin' !![c.re ^ 2 - c.im ^ 2, -(2 * c.re * c.im), 0;
    2 * c.re * c.im, c.re ^ 2 - c.im ^ 2, 0; 0, 0, c.re ^ 2 + c.im ^ 2])

theorem diagLin_apply (c : ℂ) (p : Fin 3 → ℝ) :
    diagLin c p = ![(c.re ^ 2 - c.im ^ 2) * p 0 - 2 * c.re * c.im * p 1,
      2 * c.re * c.im * p 0 + (c.re ^ 2 - c.im ^ 2) * p 1, (c.re ^ 2 + c.im ^ 2) * p 2] := by
  ext i; fin_cases i <;> simp [diagLin, Matrix.mulVec, dotProduct, Fin.sum_univ_three] <;> ring

/-- `Δ(c, c')` with `c c' = 1` acts by `w ↦ c w c`, which in coordinates is `diagLin c`. -/
theorem mob_diagonal_emb {c c' : ℂ} (hc : c * c' = 1) (p : Fin 3 → ℝ) :
    mob ((diagonal c c').map cq) (emb p) = emb (diagLin c p) := by
  rw [map_diagonal, mob_diagonal (by rw [← map_mul, hc, map_one])
    (by rw [← map_mul, mul_comm, hc, map_one])]
  rw [diagLin_apply]
  ext <;> simp [emb, Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul,
    Quaternion.imK_mul] <;> ring


/-! ## §4 — every element of `SL(2, ℂ)` preserves the slice; the composition law -/

theorem det_translation (s : ℂ) : (translation s).det = 1 := by
  simp [translation, Matrix.det_fin_two]

theorem det_matS : (matS : Matrix (Fin 2) (Fin 2) ℂ).det = 1 := by
  simp [matS, Matrix.det_fin_two]

theorem det_diagonal {c : ℂ} (hc : c ≠ 0) : (diagonal c c⁻¹).det = 1 := by
  simp [QOU.Core.MobiusDivisionRing.diagonal, Matrix.det_fin_two, hc]

/-- **Induction over `SL(2, ℂ)` along the Bruhat decomposition.** A property of matrices
that holds for translations, for `S` and for the diagonals, and is closed under products
of determinant-one matrices, holds for every matrix of determinant one. -/
theorem det_one_induction (P : Matrix (Fin 2) (Fin 2) ℂ → Prop)
    (hmul : ∀ g h : Matrix (Fin 2) (Fin 2) ℂ, g.det = 1 → h.det = 1 → P g → P h → P (g * h))
    (hT : ∀ s, P (translation s)) (hS : P matS)
    (hD : ∀ c : ℂ, c ≠ 0 → P (diagonal c c⁻¹))
    {g : Matrix (Fin 2) (Fin 2) ℂ} (hg : g.det = 1) : P g := by
  have hdet : g 0 0 * g 1 1 - g 0 1 * g 1 0 = 1 := by rwa [Matrix.det_fin_two] at hg
  rw [Matrix.eta_fin_two g] at hg ⊢
  by_cases hc : g 1 0 = 0
  · have had : g 0 0 * g 1 1 = 1 := by rw [hc, mul_zero, sub_zero] at hdet; exact hdet
    have ha : g 0 0 ≠ 0 := left_ne_zero_of_mul_eq_one had
    have hd : g 1 1 = (g 0 0)⁻¹ := eq_inv_of_mul_eq_one_right had
    rw [hc, eq_diagonal_translation had, hd]
    exact hmul _ _ (det_diagonal ha) (det_translation _) (hD _ ha) (hT _)
  · rw [eq_translation_matS_diagonal_translation hdet (mul_inv_cancel₀ hc)]
    have h1 := det_translation (g 0 0 * (g 1 0)⁻¹)
    have h2 : (translation (g 0 0 * (g 1 0)⁻¹) * matS).det = 1 := by
      rw [Matrix.det_mul, h1, det_matS, one_mul]
    have h3 : (translation (g 0 0 * (g 1 0)⁻¹) * matS * diagonal (g 1 0) (g 1 0)⁻¹).det = 1 := by
      rw [Matrix.det_mul, h2, det_diagonal hc, one_mul]
    exact hmul _ _ h3 (det_translation _)
      (hmul _ _ h2 (det_diagonal hc) (hmul _ _ h1 det_matS (hT _) hS) (hD _ hc)) (hT _)

/-- `g` maps the slice `H³ ⊂ ℍ` to itself. -/
def PreservesSlice (g : Matrix (Fin 2) (Fin 2) ℂ) : Prop :=
  ∀ w ∈ slice, mob (g.map cq) w ∈ slice

theorem preservesSlice_mul {g h : Matrix (Fin 2) (Fin 2) ℂ} (hg1 : g.det = 1) (hh1 : h.det = 1)
    (hg : PreservesSlice g) (hh : PreservesSlice h) : PreservesSlice (g * h) := by
  intro w hw
  have hgh : (g * h).det = 1 := by rw [Matrix.det_mul, hg1, hh1, one_mul]
  have hu := isUnit_den hgh hw
  rw [Matrix.map_mul] at hu ⊢
  rw [mob_mul _ _ (isUnit_den hh1 hw) hu]
  exact hg _ (hh w hw)

theorem preservesSlice_translation (s : ℂ) : PreservesSlice (translation s) := by
  intro w hw
  rw [← emb_coords hw.1, mob_translation_emb]
  refine emb_mem_slice ?_
  show 0 < (horiz s + coords w) 2
  simp only [Pi.add_apply, horiz_two, zero_add]
  exact hw.2

theorem inversion_mem_upperHalfSpace {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) :
    QOU.Core.UnitSphereInversion.inversion p ∈ upperHalfSpace :=
  QOU.Core.UnitSphereInversion.inversion_mem (x := p) hp
    (QOU.Core.UnitSphereInversion.nsq_pos_of_mem (x := p) hp).ne'.isUnit

theorem preservesSlice_matS : PreservesSlice matS := by
  intro w hw
  rw [← emb_coords hw.1, mob_inversion_emb]
  exact emb_mem_slice (inversion_mem_upperHalfSpace (coords_mem_upperHalfSpace hw))

theorem normSq_pos' {c : ℂ} (hc : c ≠ 0) : 0 < c.re ^ 2 + c.im ^ 2 := by
  have := Complex.normSq_pos.mpr hc
  rw [Complex.normSq_apply] at this
  nlinarith [this]

theorem diagLin_two (c : ℂ) (p : Fin 3 → ℝ) : diagLin c p 2 = (c.re ^ 2 + c.im ^ 2) * p 2 := by
  rw [diagLin_apply]; rfl

theorem diagLin_mem {c : ℂ} (hc : c ≠ 0) {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) :
    diagLin c p ∈ upperHalfSpace := by
  show 0 < diagLin c p 2
  rw [diagLin_two]
  exact mul_pos (normSq_pos' hc) hp

theorem preservesSlice_diagonal {c : ℂ} (hc : c ≠ 0) : PreservesSlice (diagonal c c⁻¹) := by
  intro w hw
  rw [← emb_coords hw.1, mob_diagonal_emb (mul_inv_cancel₀ hc)]
  exact emb_mem_slice (diagLin_mem hc (coords_mem_upperHalfSpace hw))

/-- **Every matrix of determinant one maps `H³ ⊂ ℍ` to itself.** -/
theorem preservesSlice {g : Matrix (Fin 2) (Fin 2) ℂ} (hg : g.det = 1) : PreservesSlice g :=
  det_one_induction PreservesSlice (fun _ _ h1 h2 => preservesSlice_mul h1 h2)
    preservesSlice_translation preservesSlice_matS (fun _ hc => preservesSlice_diagonal hc) hg

/-! ### The action on `Fin 3 → ℝ` -/

/-- **The Poincaré extension** of `g` to upper half-space, in coordinates:
`p ↦ (a w + b)(c w + d)⁻¹` with `w = p₀ + p₁ i + p₂ j`. -/
noncomputable def poincareExt (g : Matrix (Fin 2) (Fin 2) ℂ) (p : Fin 3 → ℝ) : Fin 3 → ℝ :=
  coords (mob (g.map cq) (emb p))

/-- `H³` is mapped to itself. -/
theorem poincareExt_mapsTo {g : Matrix (Fin 2) (Fin 2) ℂ} (hg : g.det = 1) :
    MapsTo (poincareExt g) upperHalfSpace upperHalfSpace := fun _ hp =>
  coords_mem_upperHalfSpace (preservesSlice hg _ (emb_mem_slice hp))

/-- The identity matrix acts trivially. -/
theorem poincareExt_one (p : Fin 3 → ℝ) : poincareExt 1 p = p := by
  rw [poincareExt, Matrix.map_one _ (map_zero cq) (map_one cq), mob_one, coords_emb]

/-- **The composition law on `H³`**: `(g h) · p = g · (h · p)`. -/
theorem poincareExt_mul {g h : Matrix (Fin 2) (Fin 2) ℂ} (hg : g.det = 1) (hh : h.det = 1)
    {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) :
    poincareExt (g * h) p = poincareExt g (poincareExt h p) := by
  have hw := emb_mem_slice hp
  have hgh : (g * h).det = 1 := by rw [Matrix.det_mul, hg, hh, one_mul]
  have hu := isUnit_den hgh hw
  rw [Matrix.map_mul] at hu
  rw [poincareExt, poincareExt, poincareExt, Matrix.map_mul, mob_mul _ _ (isUnit_den hh hw) hu,
    emb_coords (preservesSlice hh _ hw).1]

end QOU.Archimedean.HyperbolicMobius
