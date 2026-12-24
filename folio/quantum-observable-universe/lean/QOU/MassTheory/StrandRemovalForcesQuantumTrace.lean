import Mathlib.Tactic

/-!
# Strand removal that keeps the Temperley–Lieb algebra forces the quantum trace (n = 1)

Setting (named choice N13, attack route).  Write `q = s²` and let `ξ` be the singlet of
`V ⊗ V`, represented as the rank-2 operator `Xi = (0, s⁻¹; -s, 0)`, so the Temperley–Lieb
generator is `e = |ξ⟩⟨ξ|` with `e² = (q + q⁻¹) e`.  A strand-removal expectation of the form
`id ⊗ ψ`, `ψ(y) = Tr(A y)`, sends `e` to `Xi * B * XiT ∈ End(V)` with `B = Aᵀ`.  Requiring
the image of `TL₂` to lie in `TL₁` means this operator is scalar.

* `strandRemoval_scalar_iff` : it is scalar iff `A` is diagonal with `b₂₂ = q² b₁₁`,
  i.e. `A ∝ K⁻¹`, the pivotal (quantum-trace) functional.
* `classical_trace_scalar_iff` : the classical trace `A = 1` qualifies iff `s⁴ = 1`,
  i.e. `q² = 1`.

Algebraic identity over any commutative ring `F` with `s` a unit (`Ring.inverse s`).
-/

namespace QOU.MassTheory.StrandRemoval

variable {F : Type*} [CommRing F]

/-- Rank-2 operator carrier `(e00, e01; e10, e11)` over `F`. -/
@[ext]
structure End2 (F : Type*) where
  e00 : F
  e01 : F
  e10 : F
  e11 : F

instance : One (End2 F) where
  one := ⟨1, 0, 0, 1⟩

instance : Mul (End2 F) where
  mul x y := ⟨x.e00 * y.e00 + x.e01 * y.e10, x.e00 * y.e01 + x.e01 * y.e11,
              x.e10 * y.e00 + x.e11 * y.e10, x.e10 * y.e01 + x.e11 * y.e11⟩

instance : SMul F (End2 F) where
  smul c x := ⟨c * x.e00, c * x.e01, c * x.e10, c * x.e11⟩

@[simp] theorem one_e00 : (1 : End2 F).e00 = 1 := rfl
@[simp] theorem one_e01 : (1 : End2 F).e01 = 0 := rfl
@[simp] theorem one_e10 : (1 : End2 F).e10 = 0 := rfl
@[simp] theorem one_e11 : (1 : End2 F).e11 = 1 := rfl

@[simp] theorem mul_e00 (x y : End2 F) : (x * y).e00 = x.e00 * y.e00 + x.e01 * y.e10 := rfl
@[simp] theorem mul_e01 (x y : End2 F) : (x * y).e01 = x.e00 * y.e01 + x.e01 * y.e11 := rfl
@[simp] theorem mul_e10 (x y : End2 F) : (x * y).e10 = x.e10 * y.e00 + x.e11 * y.e10 := rfl
@[simp] theorem mul_e11 (x y : End2 F) : (x * y).e11 = x.e10 * y.e01 + x.e11 * y.e11 := rfl

@[simp] theorem smul_e00 (c : F) (x : End2 F) : (c • x).e00 = c * x.e00 := rfl
@[simp] theorem smul_e01 (c : F) (x : End2 F) : (c • x).e01 = c * x.e01 := rfl
@[simp] theorem smul_e10 (c : F) (x : End2 F) : (c • x).e10 = c * x.e10 := rfl
@[simp] theorem smul_e11 (c : F) (x : End2 F) : (c • x).e11 = c * x.e11 := rfl

/-- The singlet `ξ` of `V ⊗ V` as a rank-2 operator, with `q = s²`. -/
noncomputable def Xi (s : F) : End2 F := ⟨0, Ring.inverse s, -s, 0⟩

/-- Its transpose, written out. -/
noncomputable def XiT (s : F) : End2 F := ⟨0, -s, Ring.inverse s, 0⟩

/-- Image of `e = |ξ⟩⟨ξ|` under `id ⊗ ψ`, `ψ(y) = Tr(A y)`, where `B = Aᵀ`. -/
noncomputable def removalOfE (s : F) (B : End2 F) : End2 F :=
  Xi s * B * XiT s

theorem removalOfE_entries (s b11 b12 b21 b22 : F) :
    removalOfE s ⟨b11, b12, b21, b22⟩ =
      ⟨Ring.inverse s ^ 2 * b22, -(Ring.inverse s * s) * b21,
       -(Ring.inverse s * s) * b12, s ^ 2 * b11⟩ := by
  ext <;> simp [removalOfE, Xi, XiT] <;> ring

theorem strandRemoval_scalar_iff (s : F) (hs : IsUnit s) (b11 b12 b21 b22 : F) :
    (∃ c : F, removalOfE s ⟨b11, b12, b21, b22⟩ = c • (1 : End2 F)) ↔
      b12 = 0 ∧ b21 = 0 ∧ b22 = s ^ 4 * b11 := by
  have hu : Ring.inverse s * s = 1 := Ring.inverse_mul_cancel s hs
  have hus : s * Ring.inverse s = 1 := Ring.mul_inverse_cancel s hs
  rw [removalOfE_entries]
  constructor
  · rintro ⟨c, h⟩
    have h00 : Ring.inverse s ^ 2 * b22 = c := by
      have := congrArg End2.e00 h; simpa using this
    have h01 : -(Ring.inverse s * s) * b21 = 0 := by
      have := congrArg End2.e01 h; simpa using this
    have h10 : -(Ring.inverse s * s) * b12 = 0 := by
      have := congrArg End2.e10 h; simpa using this
    have h11 : s ^ 2 * b11 = c := by
      have := congrArg End2.e11 h; simpa using this
    rw [hu] at h01 h10
    have hb21 : b21 = 0 := by linear_combination -h01
    have hb12 : b12 = 0 := by linear_combination -h10
    refine ⟨hb12, hb21, ?_⟩
    have heq : Ring.inverse s ^ 2 * b22 = s ^ 2 * b11 := h00.trans h11.symm
    calc b22 = (s * Ring.inverse s) ^ 2 * b22 := by rw [hus, one_pow, one_mul]
      _ = s ^ 2 * (Ring.inverse s ^ 2 * b22) := by ring
      _ = s ^ 4 * b11 := by rw [heq]; ring
  · rintro ⟨h12, h21, h22⟩
    refine ⟨s ^ 2 * b11, ?_⟩
    ext <;> simp [hu, h12, h21, h22]
    calc Ring.inverse s ^ 2 * (s ^ 4 * b11)
        = (Ring.inverse s * s) ^ 2 * (s ^ 2 * b11) := by ring
      _ = s ^ 2 * b11 := by rw [hu, one_pow, one_mul]

/-- The classical trace is an admissible removal iff `q² = s⁴ = 1`. -/
theorem classical_trace_scalar_iff (s : F) (hs : IsUnit s) :
    (∃ c : F, removalOfE s ⟨1, 0, 0, 1⟩ = c • (1 : End2 F)) ↔
      s ^ 4 = 1 := by
  rw [strandRemoval_scalar_iff s hs]
  constructor
  · rintro ⟨-, -, h⟩; simpa using h.symm
  · intro h; exact ⟨rfl, rfl, by simpa using h.symm⟩

end QOU.MassTheory.StrandRemoval
