import Mathlib.Analysis.Complex.Basic

/-!
# `U(1)`-equivariant reduction on the exceptional divisor

Content block `prop:u1-equivariant-reduction`. Write a point of
`𝒮_p ≅ S² ⊂ ℂ × ℝ` as `(w, z)` with `‖w‖² + z² = 1`; the polar rotation by
`u ∈ U(1)` is `(w, z) ↦ (u w, z)`, and `z = cos φ` is the polar height. The
theorems below say: `z` is a complete orbit invariant, its image is
`[-1, 1] ≅ [0, π]`, the fixed points are the two poles `z = ±1`, and over the
interior the action is free, so the fibre is a single phase circle.
-/

namespace QOU.U1Reduction

/-- Points of the unit sphere in `ℂ × ℝ`. -/
def Sphere : Set (ℂ × ℝ) := {p | Complex.normSq p.1 + p.2 ^ 2 = 1}

/-- The polar `U(1)` rotation. -/
def rot (u : ℂ) (p : ℂ × ℝ) : ℂ × ℝ := (u * p.1, p.2)

theorem rot_mem {u : ℂ} (hu : Complex.normSq u = 1) {p : ℂ × ℝ} (hp : p ∈ Sphere) :
    rot u p ∈ Sphere := by
  simp only [Sphere, Set.mem_setOf_eq, rot, map_mul, hu, one_mul] at *; exact hp

/-- Two sphere points lie in one `U(1)` orbit iff they have the same height. -/
theorem sameOrbit_iff {p p' : ℂ × ℝ} (hp : p ∈ Sphere) (hp' : p' ∈ Sphere) :
    (∃ u : ℂ, Complex.normSq u = 1 ∧ rot u p = p') ↔ p.2 = p'.2 := by
  constructor
  · rintro ⟨u, -, rfl⟩; rfl
  · intro hz
    simp only [Sphere, Set.mem_setOf_eq] at hp hp'
    have hn : Complex.normSq p.1 = Complex.normSq p'.1 := by rw [hz] at hp; linarith
    by_cases h0 : p.1 = 0
    · have : p'.1 = 0 := by
        rw [h0, map_zero] at hn; exact Complex.normSq_eq_zero.mp hn.symm
      exact ⟨1, by simp, Prod.ext (by simp [rot, h0, this]) hz⟩
    · refine ⟨p'.1 / p.1, ?_, Prod.ext ?_ hz⟩
      · rw [map_div₀, ← hn, div_self]; exact (Complex.normSq_pos.mpr h0).ne'
      · simp [rot, div_mul_cancel₀ _ h0]

/-- The orbit space is the interval of heights `[-1, 1]` (`z = cos φ`, `φ ∈ [0, π]`). -/
theorem height_image : (fun p : ℂ × ℝ => p.2) '' Sphere = Set.Icc (-1) 1 := by
  ext z
  simp only [Set.mem_image, Sphere, Set.mem_setOf_eq, Set.mem_Icc]
  constructor
  · rintro ⟨p, hp, rfl⟩
    have h0 := Complex.normSq_nonneg p.1
    constructor <;> nlinarith
  · rintro ⟨h1, h2⟩
    have hs : 0 ≤ 1 - z ^ 2 := by nlinarith
    refine ⟨((Real.sqrt (1 - z ^ 2) : ℝ), z), ?_, rfl⟩
    rw [Complex.normSq_ofReal, Real.mul_self_sqrt hs]; ring

/-- The fixed points of the rotation are exactly the two poles `z = ±1`. -/
theorem fixed_iff {p : ℂ × ℝ} (hp : p ∈ Sphere) :
    (∀ u : ℂ, Complex.normSq u = 1 → rot u p = p) ↔ p.2 = 1 ∨ p.2 = -1 := by
  simp only [Sphere, Set.mem_setOf_eq] at hp
  constructor
  · intro h
    have h1 := congrArg Prod.fst (h (-1) (by simp))
    simp only [rot, neg_one_mul] at h1
    have h1' : p.1 = 0 := by
      have : (2 : ℂ) * p.1 = 0 := by linear_combination -h1
      exact (mul_eq_zero.mp this).resolve_left two_ne_zero
    rw [h1', map_zero, zero_add] at hp
    have : (p.2 - 1) * (p.2 + 1) = 0 := by ring_nf; linarith
    rcases mul_eq_zero.mp this with h | h
    · left; linarith
    · right; linarith
  · intro hz u _
    have : Complex.normSq p.1 = 0 := by rcases hz with hz | hz <;> rw [hz] at hp <;> linarith
    rw [Complex.normSq_eq_zero] at this
    exact Prod.ext (by simp [rot, this]) rfl

/-- Over the interior `-1 < z < 1` the action is free: only `u = 1` fixes a
point, so each fibre is one phase circle. -/
theorem free_interior {p : ℂ × ℝ} (hp : p ∈ Sphere) (hz : p.2 ^ 2 < 1) {u : ℂ}
    (h : rot u p = p) : u = 1 := by
  simp only [Sphere, Set.mem_setOf_eq] at hp
  have h0 : p.1 ≠ 0 := by
    intro h0; rw [h0, map_zero, zero_add] at hp; linarith
  have h1 := congrArg Prod.fst h
  simp only [rot] at h1
  have : (u - 1) * p.1 = 0 := by rw [sub_mul, h1, one_mul, sub_self]
  exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_right h0)

/-- **`U(1)`-equivariant reduction.** Height classifies orbits, the orbit space
is `[-1, 1]`, the fixed points are the two poles, and the action is free over
the interior. -/
theorem u1EquivariantReduction :
    (∀ p ∈ Sphere, ∀ p' ∈ Sphere,
        (∃ u : ℂ, Complex.normSq u = 1 ∧ rot u p = p') ↔ p.2 = p'.2) ∧
      (fun p : ℂ × ℝ => p.2) '' Sphere = Set.Icc (-1) 1 ∧
      (∀ p ∈ Sphere, (∀ u : ℂ, Complex.normSq u = 1 → rot u p = p) ↔ p.2 = 1 ∨ p.2 = -1) ∧
      (∀ p ∈ Sphere, p.2 ^ 2 < 1 → ∀ u : ℂ, rot u p = p → u = 1) :=
  ⟨fun _ hp _ hp' => sameOrbit_iff hp hp', height_image, fun _ hp => fixed_iff hp,
    fun _ hp hz _ h => free_interior hp hz h⟩

-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/u1-equivariant-reduction.ts
end QOU.U1Reduction
