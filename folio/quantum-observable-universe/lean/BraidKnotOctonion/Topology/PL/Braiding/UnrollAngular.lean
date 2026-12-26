/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.UnrollPassClosure
import QOU.Core.PL.PlaneCollinear

set_option autoImplicit false

/-!
# Closed braids cut into angular sectors

A closed braid about the vertical axis of `ℝ³` is cut by `M` half-planes through the axis, in
the horizontal directions `d 0, d 1, …, d (M - 1)`, read counterclockwise. Strand `p` meets the
half-plane of `d k` in one point, and between two consecutive half-planes it runs straight; after
the last half-plane it runs to the point of strand `σ p` on the first. This is a family of
passes (`UnrollPassClosure`) with vertices

  `angVert d D p k = Y⁻¹ • (d k, Z)`,   `(Y, Z) = D p k`,   `Y > 0`,

so the point sits at `Y⁻¹` times the direction `d k`, at height `Y⁻¹ Z`.

## Why `(Y, Z)` and not radius and height

`(Y, Z)` are **projective coordinates of the sector**. A point of the piece from
`Y₁⁻¹ (d, Z₁)` to `Y₂⁻¹ (d', Z₂)` is `α (d, Z₁) + β (d', Z₂)` with `α, β ≥ 0`; its horizontal
part `α d + β d'` fixes `α` and `β`, and with `t = β / (α + β)` the interpolated data
`(1 - t) (Y₁, Z₁) + t (Y₂, Z₂)` is `(α + β)⁻¹ (1, height)`. So two pieces of one sector meet
exactly when their straight `(Y, Z)` segments meet at the same `t`:
the condition `GenBraid.Distinct` of a generic braid, with the parallel slabs of `x` replaced
by the sectors of a pencil of half-planes. Pieces of different sectors never meet as soon as
the half-open sectors are disjoint, which is the statement that the directions turn once around
the axis.

## What is a DEFINITION here

* `det2 a b` — the planar determinant, from `QOU.Core.PL.PlaneCollinear` (one shared
  definition, so this chain and the regular-projection chain import together).
* `angDirNext M d k`, `angDataNext M σ D p k` — the direction and the data after `k`.
* `angVert d D p k` — the vertex `Y⁻¹ • (d k, Z)`.
* `SectorsDisjoint M d` — the half-open sectors `{α d k + β d (k + 1) : α > 0, β ≥ 0}` are
  pairwise disjoint.
* `SlabDistinct M σ D` — in every sector the straight `(Y, Z)` segments of distinct strands
  never meet at the same parameter.

## What is a THEOREM here

* `angVert_passInjective` — **an angular closed braid whose sectors are disjoint, whose
  consecutive directions turn positively and whose strands are slab-distinct has jointly
  injective pieces**, hence a closure `passClosure M σ (angVert d D)`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

variable {n : ℕ}

lemma eq_zero_of_det2 {𝕜 : Type*} [CommRing 𝕜] [IsDomain 𝕜] {a b : 𝕜 × 𝕜} (h : det2 a b ≠ 0)
    {s t : 𝕜}
    (h1 : s * a.1 + t * b.1 = 0) (h2 : s * a.2 + t * b.2 = 0) : s = 0 ∧ t = 0 := by
  unfold det2 at h
  constructor
  · have : s * (a.1 * b.2 - a.2 * b.1) = 0 := by linear_combination b.2 * h1 - b.1 * h2
    exact (mul_eq_zero.1 this).resolve_right h
  · have : t * (a.1 * b.2 - a.2 * b.1) = 0 := by linear_combination a.1 * h2 - a.2 * h1
    exact (mul_eq_zero.1 this).resolve_right h

section
variable (M : ℕ) (σ : Equiv.Perm (Fin n))

section data
variable {𝕜 : Type*} (d : ℕ → 𝕜 × 𝕜) (D : Fin n → ℕ → 𝕜 × 𝕜)

/-- The direction of the half-plane after the `k`-th one. -/
def angDirNext (k : ℕ) : 𝕜 × 𝕜 := if k + 1 < M then d (k + 1) else d 0

/-- The data of strand `p` on the half-plane after the `k`-th one. -/
def angDataNext (p : Fin n) (k : ℕ) : 𝕜 × 𝕜 := if k + 1 < M then D p (k + 1) else D (σ p) 0

end data

section ordered
variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] (d : ℕ → 𝕜 × 𝕜) (D : Fin n → ℕ → 𝕜 × 𝕜)

/-- **The half-open sectors are pairwise disjoint**: the directions turn once around the
axis. -/
def SectorsDisjoint : Prop :=
  ∀ k k' : ℕ, k < M → k' < M → ∀ α β α' β' : 𝕜, 0 < α → 0 ≤ β → 0 < α' → 0 ≤ β' →
    α • d k + β • angDirNext M d k = α' • d k' + β' • angDirNext M d k' → k = k'

/-- **Slab-distinct strands**: in every sector, the straight segments of the projective data of
distinct strands never meet at the same parameter. -/
def SlabDistinct : Prop :=
  ∀ k : ℕ, k < M → ∀ t ∈ Icc (0 : 𝕜) 1, ∀ p p' : Fin n,
    (1 - t) • D p k + t • angDataNext M σ D p k =
      (1 - t) • D p' k + t • angDataNext M σ D p' k → p = p'

end ordered

variable (d : ℕ → ℝ × ℝ) (D : Fin n → ℕ → ℝ × ℝ)

/-- **The vertex** of strand `p` on the `k`-th half-plane: `Y⁻¹ • (d k, Z)` for
`(Y, Z) = D p k`. -/
noncomputable def angVert (p : Fin n) (k : ℕ) : Fin 3 → ℝ :=
  ![(D p k).1⁻¹ * (d k).1, (D p k).1⁻¹ * (d k).2, (D p k).1⁻¹ * (D p k).2]

lemma angVert_passNext (p : Fin n) (k : ℕ) :
    passNext M σ (angVert d D) p k =
      ![(angDataNext M σ D p k).1⁻¹ * (angDirNext M d k).1,
        (angDataNext M σ D p k).1⁻¹ * (angDirNext M d k).2,
        (angDataNext M σ D p k).1⁻¹ * (angDataNext M σ D p k).2] := by
  unfold passNext angDataNext angDirNext angVert
  split_ifs <;> rfl

/-- **Angular closed braids have jointly injective pieces.** -/
theorem angVert_passInjective (hY : ∀ p k, k < M → 0 < (D p k).1)
    (hdet : ∀ k, k < M → 0 < det2 (d k) (angDirNext M d k))
    (hsec : SectorsDisjoint M d) (hslab : SlabDistinct M σ D) :
    PassInjective M σ (angVert d D) := by
  -- positivity of the data after `k`
  have hYn : ∀ p k, k < M → 0 < (angDataNext M σ D p k).1 := by
    intro p k hk
    unfold angDataNext
    split_ifs with h
    · exact hY p (k + 1) h
    · exact hY (σ p) 0 (by omega)
  intro p p' k k' u u' hk hk' hu hu' h
  obtain ⟨hu0, hu1⟩ := hu
  obtain ⟨hu0', hu1'⟩ := hu'
  simp only [passPiece, angVert_passNext] at h
  have hx := congrFun h 0
  have hy := congrFun h 1
  have hz := congrFun h 2
  simp only [angVert, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons] at hx hy hz
  -- the sector weights
  set Y1 := (D p k).1
  set Yn := (angDataNext M σ D p k).1
  set Y1' := (D p' k').1
  set Yn' := (angDataNext M σ D p' k').1
  have hY1 : 0 < Y1 := hY p k hk
  have hYn1 : 0 < Yn := hYn p k hk
  have hY1' : 0 < Y1' := hY p' k' hk'
  have hYn1' : 0 < Yn' := hYn p' k' hk'
  set α := (1 - u) * Y1⁻¹ with hα
  set β := u * Yn⁻¹ with hβ
  set α' := (1 - u') * Y1'⁻¹ with hα'
  set β' := u' * Yn'⁻¹ with hβ'
  have hαp : 0 < α := mul_pos (by linarith) (inv_pos.2 hY1)
  have hβp : 0 ≤ β := mul_nonneg hu0 (inv_pos.2 hYn1).le
  have hαp' : 0 < α' := mul_pos (by linarith) (inv_pos.2 hY1')
  have hβp' : 0 ≤ β' := mul_nonneg hu0' (inv_pos.2 hYn1').le
  -- the same sector
  have hkk : k = k' := by
    refine hsec k k' hk hk' α β α' β' hαp hβp hαp' hβp' ?_
    ext
    · simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul]; linear_combination hx
    · simp only [Prod.snd_add, Prod.smul_snd, smul_eq_mul]; linear_combination hy
  subst hkk
  -- the same weights
  obtain ⟨hA, hB⟩ := eq_zero_of_det2 (hdet k hk).ne' (s := α - α') (t := β - β')
    (by linear_combination hx) (by linear_combination hy)
  have hαe : α = α' := by linarith
  have hβe : β = β' := by linarith
  -- the same strand, by slab-distinctness at `t = β / (α + β)`
  have hs : 0 < α + β := by linarith
  have hαY : α * Y1 = 1 - u := by rw [hα, mul_assoc, inv_mul_cancel₀ hY1.ne', mul_one]
  have hβY : β * Yn = u := by rw [hβ, mul_assoc, inv_mul_cancel₀ hYn1.ne', mul_one]
  have hαY' : α * Y1' = 1 - u' := by
    rw [hαe, hα', mul_assoc, inv_mul_cancel₀ hY1'.ne', mul_one]
  have hβY' : β * Yn' = u' := by rw [hβe, hβ', mul_assoc, inv_mul_cancel₀ hYn1'.ne', mul_one]
  have hpp : p = p' := by
    refine hslab k hk (β / (α + β)) ⟨div_nonneg hβp hs.le, (div_le_one hs).2 (by linarith)⟩
      p p' ?_
    have e1 : 1 - β / (α + β) = α / (α + β) := by
      rw [eq_div_iff hs.ne', sub_mul, div_mul_cancel₀ _ hs.ne']; ring
    rw [e1]
    ext
    · simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul]
      rw [div_mul_eq_mul_div, div_mul_eq_mul_div, div_mul_eq_mul_div, div_mul_eq_mul_div,
        ← add_div, ← add_div, hαY, hβY, hαY', hβY']
      ring
    · simp only [Prod.snd_add, Prod.smul_snd, smul_eq_mul]
      rw [div_mul_eq_mul_div, div_mul_eq_mul_div, div_mul_eq_mul_div, div_mul_eq_mul_div,
        ← add_div, ← add_div]
      congr 1
      have e2 : α * (D p k).2 + β * (angDataNext M σ D p k).2 =
          (1 - u) * (Y1⁻¹ * (D p k).2) + u * (Yn⁻¹ * (angDataNext M σ D p k).2) := by
        rw [hα, hβ]; ring
      have e3 : α * (D p' k).2 + β * (angDataNext M σ D p' k).2 =
          (1 - u') * (Y1'⁻¹ * (D p' k).2) + u' * (Yn'⁻¹ * (angDataNext M σ D p' k).2) := by
        rw [hαe, hβe, hα', hβ']; ring
      rw [e2, e3, hz]
  subst hpp
  refine ⟨rfl, rfl, ?_⟩
  -- the same parameter
  have : (1 - u) = (1 - u') := by rw [← hαY, ← hαY']
  linarith

end

end QOU.MathlibExt.PL
