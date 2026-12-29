import Mathlib.Algebra.Quaternion
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import QOU.Core.MobiusDivisionRing
import QOU.Core.UnitSphereInversion

/-!
# QOU.Core.QuaternionPoincareExtension — the Poincaré extension, ring-first

The algebra of the Poincaré extension of `SL(2, ℂ)` to upper half-space `H³`
(Beardon §4.1, Ratcliffe §4.4), stated over a commutative ring. The archimedean
part (the measure `dx dy dz / z³` and its invariance) is in
`QOU.Transcendental.MassTheory.HyperbolicMobiusAction`; this file has none of it.

**Setting.** `R` is a commutative ring (ordered where heights are compared), `C` a
commutative ring, and `E : HorizontalEmbedding R C` an injective ring homomorphism
`C →+* ℍ[R]` whose image is *horizontal* (`j`- and `k`-components zero). For
`R = ℝ`, `C = ℂ` it is `u + v i ↦ u + v i + 0 j + 0 k` (`cqEmb`). A point
`p : Fin 3 → R` is the quaternion `p₀ + p₁ i + p₂ j` (`emb`); a matrix `g` over `C`
acts by `w ↦ (a w + b)(c w + d)⁻¹` (`QOU.Core.MobiusDivisionRing.mob`), read back in
coordinates (`HorizontalEmbedding.poincareExt`).

* `den_ne_zero` — on the slice `{w | w.imK = 0, 0 < w.imJ}` the denominator `c w + d`
  of a determinant-one matrix never vanishes: its `j`- and `k`-components are
  `t · Re c` and `t · Im c`.
* `det_one_induction` — induction over determinant-one matrices along the Bruhat
  decomposition (translations, `S`, diagonals).
* `preservesSlice`, `poincareExt_mapsTo` — every determinant-one matrix maps the slice,
  hence `{p | 0 < p₂}`, to itself.
* `poincareExt_mul`, `poincareExt_one` — the composition law.
* `poincareExt_translation`, `poincareExt_matS`, `poincareExt_diagonal` — the three
  generator types in coordinates: a horizontal translation, the inversion in the unit
  sphere followed by `x ↦ −x`, and `(z, t) ↦ (c² z, |c|² t)`.

**Field-only steps are named hypotheses** (§7c): `hR : ∀ x : R, 0 < x → IsUnit x`
(positive heights are invertible) and `hC : ∀ c : C, c = 0 ∨ IsUnit c` (the Bruhat case
split). Over `ℝ`, `ℂ` they are `real_pos_isUnit` and `complex_eq_zero_or_isUnit`.

The `ℂ` section at the end instantiates at `R = ℝ`, `C = ℂ` (`poincareExt`,
`mobiusAction`, the parabolic group `{T(n)}`), the form the archimedean files consume.

No `sorry`, no axiom, no empirical input.

-- Ref: [beardon1983] §4.1 (the Poincaré extension; the quaternion formula)
-- Ref: [ratcliffe] §4.4 (Möbius transformations of upper half-space)
-/

namespace QOU.Core.QuaternionPoincare

open Quaternion Set QOU.Core.MobiusDivisionRing QOU.Core.UnitSphereInversion

/-! ## §1 — points as quaternions, over a commutative ring -/

section Ring

variable {R : Type*} [CommRing R]

/-- A point `(x, y, t)` as the quaternion `x + y i + t j`. -/
def emb (p : Fin 3 → R) : ℍ[R] := ⟨p 0, p 1, p 2, 0⟩

@[simp] theorem emb_re (p : Fin 3 → R) : (emb p).re = p 0 := rfl
@[simp] theorem emb_imI (p : Fin 3 → R) : (emb p).imI = p 1 := rfl
@[simp] theorem emb_imJ (p : Fin 3 → R) : (emb p).imJ = p 2 := rfl
@[simp] theorem emb_imK (p : Fin 3 → R) : (emb p).imK = 0 := rfl

/-- The first three coordinates of a quaternion. -/
def coords (q : ℍ[R]) : Fin 3 → R := ![q.re, q.imI, q.imJ]

@[simp] theorem coords_zero (q : ℍ[R]) : coords q 0 = q.re := rfl
@[simp] theorem coords_one (q : ℍ[R]) : coords q 1 = q.imI := rfl
@[simp] theorem coords_two (q : ℍ[R]) : coords q 2 = q.imJ := rfl

theorem coords_emb (p : Fin 3 → R) : coords (emb p) = p := by
  ext i; fin_cases i <;> rfl

theorem emb_coords {q : ℍ[R]} (hq : q.imK = 0) : emb (coords q) = q := by
  ext <;> simp [emb, hq]

/-- `|p|² = |emb p|²`. -/
theorem normSq_emb (p : Fin 3 → R) : normSq (emb p) = nsq p := by
  rw [Quaternion.normSq_def']; simp [emb, nsq]

/-- A quaternion whose norm is a unit is a unit, with inverse `|q|⁻² q̄`. -/
theorem ring_inverse_eq {q : ℍ[R]} (hq : IsUnit (normSq q)) :
    Ring.inverse q = Ring.inverse (normSq q) • star q := by
  have h : Ring.inverse (normSq q) * normSq q = 1 := Ring.inverse_mul_cancel _ hq
  have h1 : q * (Ring.inverse (normSq q) • star q) = 1 := by
    rw [mul_smul_comm, self_mul_star, smul_coe, h, coe_one]
  have h2 : (Ring.inverse (normSq q) • star q) * q = 1 := by
    rw [smul_mul_assoc, star_mul_self, smul_coe, h, coe_one]
  have := Ring.inverse_unit (⟨q, _, h1, h2⟩ : ℍ[R]ˣ)
  simpa using this

theorem isUnit_of_isUnit_normSq {q : ℍ[R]} (hq : IsUnit (normSq q)) : IsUnit q := by
  have h : Ring.inverse (normSq q) * normSq q = 1 := Ring.inverse_mul_cancel _ hq
  refine ⟨⟨q, Ring.inverse (normSq q) • star q, ?_, ?_⟩, rfl⟩
  · rw [mul_smul_comm, self_mul_star, smul_coe, h, coe_one]
  · rw [smul_mul_assoc, star_mul_self, smul_coe, h, coe_one]

/-- A quaternion is *horizontal* when its `j`- and `k`-components vanish. -/
def IsHorizontal (q : ℍ[R]) : Prop := q.imJ = 0 ∧ q.imK = 0

/-- The `j`-component of `c w + d`, `c, d` horizontal and `w.imK = 0`, is `Re c · w.imJ`. -/
theorem imJ_mul_add {c d w : ℍ[R]} (hc : IsHorizontal c) (hd : IsHorizontal d)
    (hw : w.imK = 0) : (c * w + d).imJ = c.re * w.imJ := by
  simp [Quaternion.imJ_mul, hc.1, hc.2, hd.1, hw]

/-- The `k`-component of `c w + d`, `c, d` horizontal and `w.imK = 0`, is `Im c · w.imJ`. -/
theorem imK_mul_add {c d w : ℍ[R]} (hc : IsHorizontal c) (hd : IsHorizontal d)
    (hw : w.imK = 0) : (c * w + d).imK = c.imI * w.imJ := by
  simp [Quaternion.imK_mul, hc.1, hc.2, hd.2, hw]

/-- The reflection `(x, y, t) ↦ (−x, y, t)` in a vertical plane. -/
def reflX (p : Fin 3 → R) : Fin 3 → R := ![-p 0, p 1, p 2]

theorem reflX_reflX (p : Fin 3 → R) : reflX (reflX p) = p := by
  ext i; fin_cases i <;> simp [reflX]

/-! ### Determinants of the generators, over a commutative ring `C` -/

variable {C : Type*} [CommRing C]

theorem det_translation (s : C) : (translation s).det = 1 := by
  simp [translation, Matrix.det_fin_two]

theorem det_matS : (matS : Matrix (Fin 2) (Fin 2) C).det = 1 := by
  simp [matS, Matrix.det_fin_two]

theorem det_diagonal {c c' : C} (hc : c * c' = 1) : (diagonal c c').det = 1 := by
  simp [QOU.Core.MobiusDivisionRing.diagonal, Matrix.det_fin_two, hc]

/-- **Induction over determinant-one matrices along the Bruhat decomposition.** A property
that holds for translations, for `S` and for the diagonals `Δ(c, c')` with `c c' = 1`, and
is closed under products of determinant-one matrices, holds for every matrix of
determinant one. The case split `c = 0 ∨ c` a unit is the named hypothesis `hC` (true
over a field). -/
theorem det_one_induction (hC : ∀ c : C, c = 0 ∨ IsUnit c)
    (P : Matrix (Fin 2) (Fin 2) C → Prop)
    (hmul : ∀ g h : Matrix (Fin 2) (Fin 2) C, g.det = 1 → h.det = 1 → P g → P h → P (g * h))
    (hT : ∀ s, P (translation s)) (hS : P matS)
    (hD : ∀ c c' : C, c * c' = 1 → P (diagonal c c'))
    {g : Matrix (Fin 2) (Fin 2) C} (hg : g.det = 1) : P g := by
  have hdet : g 0 0 * g 1 1 - g 0 1 * g 1 0 = 1 := by rwa [Matrix.det_fin_two] at hg
  rw [Matrix.eta_fin_two g]
  rcases hC (g 1 0) with hc | ⟨u, hu⟩
  · have had : g 0 0 * g 1 1 = 1 := by rw [hc, mul_zero, sub_zero] at hdet; exact hdet
    rw [hc, eq_diagonal_translation had]
    exact hmul _ _ (det_diagonal had) (det_translation _) (hD _ _ had) (hT _)
  · obtain ⟨c', hcu⟩ : ∃ c' : C, g 1 0 * c' = 1 := ⟨↑u⁻¹, by rw [← hu]; exact u.mul_inv⟩
    rw [eq_translation_matS_diagonal_translation hdet hcu]
    have h1 := det_translation (g 0 0 * c')
    have h2 : (translation (g 0 0 * c') * matS).det = 1 := by
      rw [Matrix.det_mul, h1, det_matS, one_mul]
    have h3 : (translation (g 0 0 * c') * matS * diagonal (g 1 0) c').det = 1 := by
      rw [Matrix.det_mul, h2, det_diagonal hcu, one_mul]
    exact hmul _ _ h3 (det_translation _)
      (hmul _ _ h2 (det_diagonal hcu) (hmul _ _ h1 det_matS (hT _) hS) (hD _ _ hcu)) (hT _)

end Ring

/-! ## §2 — horizontal embeddings and the three generators -/

section Half

variable {R : Type*} [CommRing R] [LinearOrder R]

/-- **Upper half-space inside `ℍ`**: the quaternions `x + y i + t j` with `t > 0`. -/
def slice : Set ℍ[R] := {q | q.imK = 0 ∧ 0 < q.imJ}

/-- **Upper half-space** `{p | 0 < p₂}`. -/
def upperHalf : Set (Fin 3 → R) := {p | 0 < p 2}

theorem emb_mem_slice {p : Fin 3 → R} (hp : p ∈ upperHalf) : emb p ∈ slice := ⟨rfl, hp⟩

theorem coords_mem_upperHalf {q : ℍ[R]} (hq : q ∈ slice) : coords q ∈ upperHalf := hq.2

end Half

/-- An injective ring homomorphism `C →+* ℍ[R]` with horizontal image: the abstract form
of `ℂ ⊂ ℍ`. -/
structure HorizontalEmbedding (R C : Type*) [CommRing R] [CommRing C] where
  /-- The embedding. -/
  ι : C →+* ℍ[R]
  /-- Its image has zero `j`- and `k`-components. -/
  horizontal : ∀ z, IsHorizontal (ι z)
  /-- It is injective. -/
  injective : Function.Injective ι

namespace HorizontalEmbedding

variable {R C : Type*} [CommRing R] [CommRing C] (E : HorizontalEmbedding R C)

theorem map_translation (s : C) : (translation s).map E.ι = translation (E.ι s) := by
  refine Matrix.ext fun i j => ?_; fin_cases i <;> fin_cases j <;> simp [translation]

theorem map_matS : (matS : Matrix (Fin 2) (Fin 2) C).map E.ι = matS := by
  refine Matrix.ext fun i j => ?_; fin_cases i <;> fin_cases j <;> simp [matS]

theorem map_diagonal (c c' : C) : (diagonal c c').map E.ι = diagonal (E.ι c) (E.ι c') := by
  refine Matrix.ext fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [QOU.Core.MobiusDivisionRing.diagonal]

/-- The horizontal translation vector of `s`. -/
def horiz (s : C) : Fin 3 → R := ![(E.ι s).re, (E.ι s).imI, 0]

theorem horiz_two (s : C) : E.horiz s 2 = 0 := rfl

/-- `T(s)` acts on `x + y i + t j` by adding `s`. -/
theorem mob_translation_emb (s : C) (p : Fin 3 → R) :
    mob ((translation s).map E.ι) (emb p) = emb (E.horiz s + p) := by
  have h := E.horizontal s
  rw [E.map_translation, mob_translation]
  ext <;> simp [emb, horiz, h.1, h.2, add_comm]

/-- `S` acts by the inversion in the unit sphere followed by `x ↦ −x`:
`−w⁻¹ = −w̄ / |w|²` and `−w̄ = −x + y i + t j`. -/
theorem mob_inversion_emb {p : Fin 3 → R} (hp : IsUnit (nsq p)) :
    mob ((matS : Matrix (Fin 2) (Fin 2) C).map E.ι) (emb p) = emb (reflX (inversion p)) := by
  rw [E.map_matS, mob_matS, ring_inverse_eq (by rwa [normSq_emb]), normSq_emb]
  ext <;> simp [emb, reflX, inversion]

/-- The map of `Δ(c, c')`: `(z, t) ↦ (c² z, |c|² t)` with `z = x + y i`. -/
def diagMap (c : C) (p : Fin 3 → R) : Fin 3 → R :=
  ![((E.ι c).re ^ 2 - (E.ι c).imI ^ 2) * p 0 - 2 * (E.ι c).re * (E.ι c).imI * p 1,
    2 * (E.ι c).re * (E.ι c).imI * p 0 + ((E.ι c).re ^ 2 - (E.ι c).imI ^ 2) * p 1,
    ((E.ι c).re ^ 2 + (E.ι c).imI ^ 2) * p 2]

theorem diagMap_two (c : C) (p : Fin 3 → R) :
    E.diagMap c p 2 = ((E.ι c).re ^ 2 + (E.ι c).imI ^ 2) * p 2 := rfl

/-- `Δ(c, c')` with `c c' = 1` acts by `w ↦ c w c`, which in coordinates is `diagMap c`. -/
theorem mob_diagonal_emb {c c' : C} (hc : c * c' = 1) (p : Fin 3 → R) :
    mob ((diagonal c c').map E.ι) (emb p) = emb (E.diagMap c p) := by
  have h := E.horizontal c
  rw [E.map_diagonal, mob_diagonal (by rw [← map_mul, hc, map_one])
    (by rw [← map_mul, mul_comm, hc, map_one])]
  ext <;> simp [emb, diagMap, Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul,
    Quaternion.imK_mul, h.1, h.2] <;> ring

/-- **The Poincaré extension** of `g` in coordinates: `p ↦ (a w + b)(c w + d)⁻¹` with
`w = p₀ + p₁ i + p₂ j`. -/
noncomputable def poincareExt (g : Matrix (Fin 2) (Fin 2) C) (p : Fin 3 → R) : Fin 3 → R :=
  coords (mob (g.map E.ι) (emb p))

/-- The identity matrix acts trivially. -/
theorem poincareExt_one (p : Fin 3 → R) : E.poincareExt 1 p = p := by
  rw [poincareExt, Matrix.map_one _ (map_zero E.ι) (map_one E.ι), mob_one, coords_emb]

/-- **The central scalar `-1` acts trivially** (`mob_neg`: a central unit leaves the
fraction unchanged). -/
theorem poincareExt_neg_one (p : Fin 3 → R) : E.poincareExt (-1) p = p := by
  have h := E.poincareExt_one p
  rw [poincareExt] at h ⊢
  rw [← mob_neg] at h
  convert h using 3
  funext i j
  fin_cases i <;> fin_cases j <;> simp [map_neg]

theorem poincareExt_translation (s : C) :
    E.poincareExt (translation s) = fun p => E.horiz s + p := by
  funext p; rw [poincareExt, E.mob_translation_emb, coords_emb]

theorem poincareExt_matS {p : Fin 3 → R} (hp : IsUnit (nsq p)) :
    E.poincareExt matS p = reflX (inversion p) := by
  rw [poincareExt, E.mob_inversion_emb hp, coords_emb]

theorem poincareExt_diagonal {c c' : C} (hc : c * c' = 1) :
    E.poincareExt (diagonal c c') = E.diagMap c := by
  funext p; rw [poincareExt, E.mob_diagonal_emb hc, coords_emb]

/-! ## §3 — upper half-space is preserved; the composition law (ordered `R`) -/

section Ordered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **The denominator `c w + d` is nonzero on the slice** when `ad − bc = 1`. -/
theorem den_ne_zero {g : Matrix (Fin 2) (Fin 2) C} (hg : g.det = 1) {w : ℍ[R]}
    (hw : w ∈ slice) : den (g.map E.ι) w ≠ 0 := by
  intro h
  have hc := E.horizontal (g 1 0)
  have hd := E.horizontal (g 1 1)
  have hJ := congrArg QuaternionAlgebra.imJ h
  have hK := congrArg QuaternionAlgebra.imK h
  simp only [den, Matrix.map_apply] at hJ hK
  rw [imJ_mul_add hc hd hw.1] at hJ
  rw [imK_mul_add hc hd hw.1] at hK
  have e1 : (E.ι (g 1 0)).re = 0 := (mul_eq_zero.mp (by simpa using hJ)).resolve_right hw.2.ne'
  have e2 : (E.ι (g 1 0)).imI = 0 := (mul_eq_zero.mp (by simpa using hK)).resolve_right hw.2.ne'
  have h0 : E.ι (g 1 0) = 0 := by ext <;> simp [e1, e2, hc.1, hc.2]
  have hc0 : g 1 0 = 0 := E.injective (by rw [h0, map_zero])
  simp only [den, Matrix.map_apply, hc0, map_zero, zero_mul, zero_add] at h
  have hd0 : g 1 1 = 0 := E.injective (by rw [h, map_zero])
  rw [Matrix.det_fin_two, hc0, hd0, mul_zero, mul_zero, sub_zero] at hg
  have h10 : (1 : ℍ[R]) = 0 := by rw [← map_one E.ι, ← hg, map_zero]
  exact one_ne_zero h10

theorem isUnit_den (hR : ∀ x : R, 0 < x → IsUnit x) {g : Matrix (Fin 2) (Fin 2) C}
    (hg : g.det = 1) {w : ℍ[R]} (hw : w ∈ slice) : IsUnit (den (g.map E.ι) w) :=
  isUnit_of_isUnit_normSq (hR _ (lt_of_le_of_ne normSq_nonneg
    (Ne.symm (mt normSq_eq_zero.mp (E.den_ne_zero hg hw)))))

/-- `g` maps the slice `H³ ⊂ ℍ` to itself. -/
def PreservesSlice (g : Matrix (Fin 2) (Fin 2) C) : Prop :=
  ∀ w ∈ slice, mob (g.map E.ι) w ∈ slice

theorem preservesSlice_mul (hR : ∀ x : R, 0 < x → IsUnit x) {g h : Matrix (Fin 2) (Fin 2) C}
    (hg1 : g.det = 1) (hh1 : h.det = 1) (hg : E.PreservesSlice g) (hh : E.PreservesSlice h) :
    E.PreservesSlice (g * h) := by
  intro w hw
  have hgh : (g * h).det = 1 := by rw [Matrix.det_mul, hg1, hh1, one_mul]
  have hu := E.isUnit_den hR hgh hw
  rw [Matrix.map_mul] at hu ⊢
  rw [mob_mul _ _ (E.isUnit_den hR hh1 hw) hu]
  exact hg _ (hh w hw)

omit [IsStrictOrderedRing R] in
theorem preservesSlice_translation (s : C) : E.PreservesSlice (translation s) := by
  intro w hw
  rw [← emb_coords hw.1, E.mob_translation_emb]
  refine emb_mem_slice ?_
  show 0 < (E.horiz s + coords w) 2
  simp only [Pi.add_apply, E.horiz_two, zero_add]
  exact hw.2

theorem preservesSlice_matS (hR : ∀ x : R, 0 < x → IsUnit x) : E.PreservesSlice matS := by
  intro w hw
  have hp : 0 < coords w 2 := hw.2
  have hu := hR _ (nsq_pos_of_mem hp)
  rw [← emb_coords hw.1, E.mob_inversion_emb hu]
  exact emb_mem_slice (show 0 < reflX (inversion (coords w)) 2 from inversion_mem hp hu)

/-- `|c|² > 0` for a unit `c`. -/
theorem normSq_horiz_pos {c c' : C} (hc : c * c' = 1) :
    0 < (E.ι c).re ^ 2 + (E.ι c).imI ^ 2 := by
  have h := E.horizontal c
  rcases (add_nonneg (sq_nonneg (E.ι c).re) (sq_nonneg (E.ι c).imI)).lt_or_eq with hlt | heq
  · exact hlt
  · exfalso
    have hab := (add_eq_zero_iff_of_nonneg (sq_nonneg _) (sq_nonneg _)).mp heq.symm
    have h0 : E.ι c = 0 := by
      ext <;> simp [pow_eq_zero_iff two_ne_zero |>.mp hab.1, pow_eq_zero_iff two_ne_zero |>.mp hab.2,
        h.1, h.2]
    have h10 : (1 : ℍ[R]) = 0 := by rw [← map_one E.ι, ← hc, map_mul, h0, zero_mul]
    exact one_ne_zero h10

theorem preservesSlice_diagonal {c c' : C} (hc : c * c' = 1) :
    E.PreservesSlice (diagonal c c') := by
  intro w hw
  rw [← emb_coords hw.1, E.mob_diagonal_emb hc]
  refine emb_mem_slice ?_
  show 0 < E.diagMap c (coords w) 2
  rw [E.diagMap_two]
  exact mul_pos (E.normSq_horiz_pos hc) hw.2

/-- **Every matrix of determinant one maps `H³ ⊂ ℍ` to itself.** -/
theorem preservesSlice (hR : ∀ x : R, 0 < x → IsUnit x) (hC : ∀ c : C, c = 0 ∨ IsUnit c)
    {g : Matrix (Fin 2) (Fin 2) C} (hg : g.det = 1) : E.PreservesSlice g :=
  det_one_induction hC E.PreservesSlice (fun _ _ h1 h2 => E.preservesSlice_mul hR h1 h2)
    E.preservesSlice_translation (E.preservesSlice_matS hR)
    (fun _ _ hc => E.preservesSlice_diagonal hc) hg

/-- `H³` is mapped to itself. -/
theorem poincareExt_mapsTo (hR : ∀ x : R, 0 < x → IsUnit x) (hC : ∀ c : C, c = 0 ∨ IsUnit c)
    {g : Matrix (Fin 2) (Fin 2) C} (hg : g.det = 1) :
    MapsTo (E.poincareExt g) upperHalf upperHalf := fun _ hp =>
  coords_mem_upperHalf (E.preservesSlice hR hC hg _ (emb_mem_slice hp))

/-- **The composition law on `H³`**: `(g h) · p = g · (h · p)`. -/
theorem poincareExt_mul (hR : ∀ x : R, 0 < x → IsUnit x) (hC : ∀ c : C, c = 0 ∨ IsUnit c)
    {g h : Matrix (Fin 2) (Fin 2) C} (hg : g.det = 1) (hh : h.det = 1)
    {p : Fin 3 → R} (hp : p ∈ upperHalf) :
    E.poincareExt (g * h) p = E.poincareExt g (E.poincareExt h p) := by
  have hw := emb_mem_slice hp
  have hgh : (g * h).det = 1 := by rw [Matrix.det_mul, hg, hh, one_mul]
  have hu := E.isUnit_den hR hgh hw
  rw [Matrix.map_mul] at hu
  rw [poincareExt, poincareExt, poincareExt, Matrix.map_mul, mob_mul _ _ (E.isUnit_den hR hh hw) hu,
    emb_coords (E.preservesSlice hR hC hh _ hw).1]

end Ordered

end HorizontalEmbedding

/-! ## §4 — the instance `ℝ`, `ℂ` -/

/-- The embedding `u + v i ↦ u + v i + 0 j + 0 k` of `ℂ` into the real quaternions. -/
def cq : ℂ →+* ℍ[ℝ] where
  toFun z := ⟨z.re, z.im, 0, 0⟩
  map_one' := by ext <;> simp
  map_mul' z w := by
    ext <;> simp [Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul,
      Quaternion.imK_mul] <;> ring
  map_zero' := by ext <;> simp
  map_add' _ _ := by ext <;> simp

@[simp] theorem cq_re (z : ℂ) : (cq z).re = z.re := rfl
@[simp] theorem cq_imI (z : ℂ) : (cq z).imI = z.im := rfl
@[simp] theorem cq_imJ (z : ℂ) : (cq z).imJ = 0 := rfl
@[simp] theorem cq_imK (z : ℂ) : (cq z).imK = 0 := rfl

/-- `ℂ ⊂ ℍ[ℝ]` as a horizontal embedding. -/
def cqEmb : HorizontalEmbedding ℝ ℂ where
  ι := cq
  horizontal _ := ⟨rfl, rfl⟩
  injective z w h := Complex.ext (congrArg QuaternionAlgebra.re h) (congrArg QuaternionAlgebra.imI h)

@[simp] theorem cqEmb_ι : cqEmb.ι = cq := rfl

/-- Positive reals are units (the field step `hR` at `ℝ`). -/
theorem real_pos_isUnit : ∀ x : ℝ, 0 < x → IsUnit x := fun _ hx => hx.ne'.isUnit

/-- Every complex number is zero or a unit (the field step `hC` at `ℂ`). -/
theorem complex_eq_zero_or_isUnit : ∀ c : ℂ, c = 0 ∨ IsUnit c := fun c =>
  (eq_or_ne c 0).imp id Ne.isUnit

/-- The horizontal translation vector of `s ∈ ℂ`: `(Re s, Im s, 0)`. -/
abbrev horiz (s : ℂ) : Fin 3 → ℝ := cqEmb.horiz s

/-- The map of `Δ(c, c⁻¹)`, `c ∈ ℂ`: `(z, t) ↦ (c² z, |c|² t)`. -/
abbrev diagMap (c : ℂ) : (Fin 3 → ℝ) → Fin 3 → ℝ := cqEmb.diagMap c

theorem diagMap_apply (c : ℂ) (p : Fin 3 → ℝ) :
    diagMap c p = ![(c.re ^ 2 - c.im ^ 2) * p 0 - 2 * c.re * c.im * p 1,
      2 * c.re * c.im * p 0 + (c.re ^ 2 - c.im ^ 2) * p 1, (c.re ^ 2 + c.im ^ 2) * p 2] := rfl

/-- **The Poincaré extension of `g ∈ M₂(ℂ)` to `H³`**, in coordinates `Fin 3 → ℝ`. -/
noncomputable abbrev poincareExt (g : Matrix (Fin 2) (Fin 2) ℂ) : (Fin 3 → ℝ) → Fin 3 → ℝ :=
  cqEmb.poincareExt g

theorem poincareExt_mapsTo {g : Matrix (Fin 2) (Fin 2) ℂ} (hg : g.det = 1) :
    MapsTo (poincareExt g) upperHalf upperHalf :=
  cqEmb.poincareExt_mapsTo real_pos_isUnit complex_eq_zero_or_isUnit hg

theorem poincareExt_one (p : Fin 3 → ℝ) : poincareExt 1 p = p := cqEmb.poincareExt_one p

theorem poincareExt_mul {g h : Matrix (Fin 2) (Fin 2) ℂ} (hg : g.det = 1) (hh : h.det = 1)
    {p : Fin 3 → ℝ} (hp : p ∈ upperHalf) :
    poincareExt (g * h) p = poincareExt g (poincareExt h p) :=
  cqEmb.poincareExt_mul real_pos_isUnit complex_eq_zero_or_isUnit hg hh hp

theorem poincareExt_translation (s : ℂ) :
    poincareExt (translation s) = fun p => horiz s + p :=
  cqEmb.poincareExt_translation s

theorem poincareExt_diagonal {c : ℂ} (hc : c ≠ 0) : poincareExt (diagonal c c⁻¹) = diagMap c :=
  cqEmb.poincareExt_diagonal (mul_inv_cancel₀ hc)

/-! ## §5 — the action of `SL(2, ℂ)` on `Fin 3 → ℝ` -/

/-- `SL(2, ℂ)`. -/
abbrev SL2C := Matrix.SpecialLinearGroup (Fin 2) ℂ

/-- The Poincaré extension on `H³`, the identity off it. -/
noncomputable def mobiusSMul (g : SL2C) (p : Fin 3 → ℝ) : Fin 3 → ℝ :=
  if 0 < p 2 then poincareExt (g : Matrix (Fin 2) (Fin 2) ℂ) p else p

theorem mobiusSMul_of_mem {g : SL2C} {p : Fin 3 → ℝ} (hp : p ∈ upperHalf) :
    mobiusSMul g p = poincareExt g p := if_pos hp

theorem mobiusSMul_of_not_mem {g : SL2C} {p : Fin 3 → ℝ} (hp : p ∉ upperHalf) :
    mobiusSMul g p = p := if_neg hp

theorem mobiusSMul_mem_iff (g : SL2C) (p : Fin 3 → ℝ) :
    mobiusSMul g p ∈ upperHalf ↔ p ∈ upperHalf := by
  by_cases hp : p ∈ upperHalf
  · rw [mobiusSMul_of_mem hp]; exact iff_of_true (poincareExt_mapsTo g.2 hp) hp
  · rw [mobiusSMul_of_not_mem hp]

/-- **`SL(2, ℂ)` acts on `Fin 3 → ℝ`** by the Poincaré extension on `H³`. -/
noncomputable def mobiusAction : MulAction SL2C (Fin 3 → ℝ) where
  smul := mobiusSMul
  one_smul p := by
    show mobiusSMul 1 p = p
    by_cases hp : p ∈ upperHalf
    · rw [mobiusSMul_of_mem hp, Matrix.SpecialLinearGroup.coe_one, poincareExt_one]
    · exact mobiusSMul_of_not_mem hp
  mul_smul g h p := by
    show mobiusSMul (g * h) p = mobiusSMul g (mobiusSMul h p)
    by_cases hp : p ∈ upperHalf
    · rw [mobiusSMul_of_mem hp, mobiusSMul_of_mem hp, mobiusSMul_of_mem
        (poincareExt_mapsTo h.2 hp), Matrix.SpecialLinearGroup.coe_mul,
        poincareExt_mul g.2 h.2 hp]
    · rw [mobiusSMul_of_not_mem hp, mobiusSMul_of_not_mem hp, mobiusSMul_of_not_mem hp]

section Action

attribute [local instance] mobiusAction

theorem smul_def (g : SL2C) (p : Fin 3 → ℝ) : g • p = mobiusSMul g p := rfl

/-- **The central element `-1` acts trivially.** -/
theorem neg_one_smul_eq (p : Fin 3 → ℝ) : (-1 : SL2C) • p = p := by
  rw [smul_def]
  by_cases hp : p ∈ upperHalf
  · rw [mobiusSMul_of_mem hp]
    simpa using cqEmb.poincareExt_neg_one p
  · exact mobiusSMul_of_not_mem hp

/-- **`-g` acts as `g`:** `-g = (-1) g` and `-1` is central and acts trivially. -/
theorem neg_smul_eq (g : SL2C) (p : Fin 3 → ℝ) : (-g) • p = g • p := by
  rw [← neg_one_mul g, mul_smul, neg_one_smul_eq]

open scoped Pointwise in
/-- `g • A ∩ H³ = poincareExt g '' (A ∩ H³)`. -/
theorem smul_set_inter (g : SL2C) (A : Set (Fin 3 → ℝ)) :
    (g • A) ∩ upperHalf = poincareExt (g : Matrix (Fin 2) (Fin 2) ℂ) '' (A ∩ upperHalf) := by
  ext q
  constructor
  · rintro ⟨⟨p, hpA, rfl⟩, hq⟩
    have hp : p ∈ upperHalf := (mobiusSMul_mem_iff g p).mp hq
    exact ⟨p, ⟨hpA, hp⟩, (mobiusSMul_of_mem hp).symm⟩
  · rintro ⟨p, ⟨hpA, hp⟩, rfl⟩
    exact ⟨⟨p, hpA, mobiusSMul_of_mem hp⟩, poincareExt_mapsTo g.2 hp⟩

/-- `n ↦ T(n)`, a homomorphism `ℤ → SL(2, ℂ)`. -/
noncomputable def parabolicZ : Multiplicative ℤ →* SL2C where
  toFun n := ⟨translation ((Multiplicative.toAdd n : ℤ) : ℂ), det_translation _⟩
  map_one' := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [translation]
  map_mul' a b := by
    apply Subtype.ext
    show translation _ = translation _ * translation _
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [translation, Matrix.mul_apply, Fin.sum_univ_two, add_comm]

/-- The parabolic group `{T(n) : n ∈ ℤ}`. -/
noncomputable def parabolicGroup : Subgroup SL2C := parabolicZ.range

instance : Countable parabolicGroup := by
  haveI : Countable (Multiplicative ℤ) := inferInstanceAs (Countable ℤ)
  have : Countable (Set.range parabolicZ) := (Set.countable_range _).to_subtype
  exact this

theorem parabolicZ_smul (n : Multiplicative ℤ) {p : Fin 3 → ℝ} (hp : p ∈ upperHalf) :
    parabolicZ n • p = horiz ((Multiplicative.toAdd n : ℤ) : ℂ) + p := by
  rw [smul_def, mobiusSMul_of_mem hp]
  show poincareExt (translation _) p = _
  rw [poincareExt_translation]

theorem parabolicZ_smul_zero (n : Multiplicative ℤ) {p : Fin 3 → ℝ} (hp : p ∈ upperHalf) :
    (parabolicZ n • p) 0 = (Multiplicative.toAdd n : ℤ) + p 0 := by
  rw [parabolicZ_smul n hp]; simp [horiz, HorizontalEmbedding.horiz]

end Action

end QOU.Core.QuaternionPoincare
