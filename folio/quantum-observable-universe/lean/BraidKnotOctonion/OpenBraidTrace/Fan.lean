import BraidKnotOctonion.OpenBraidTrace.FiveTermCore

/-!
# The fan of tetrahedra

`fan_sum`: the shapes `(1 - X)² / ((1 - X/T)(1 - T X))` at `X, T X, T² X, …` telescope, one five-term relation for each
step.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.OpenBraidTrace

variable {F G : Type*} [Field F] [AddCommGroup G] {L : F → G}

/-- The shape of a fan tetrahedron, in `X` and the ratio `T`. -/
def fanShape (T X : F) : F := (1 - X) ^ 2 / ((1 - X / T) * (1 - T * X))

/-- One step of the fan is one five-term relation. -/
theorem fan_step (hL : IsDilog L) {T X : F} (hT : T ≠ 0) (hT1 : T ≠ 1) (hX : X ≠ 0) (h0 : 1 - X ≠ 0) (h1 : T - X ≠ 0)
    (h2 : 1 - T * X ≠ 0) :
    L (fanShape T X) = (L ((1 - X) / (T - X)) - L ((1 - X) / (X / T - X))) -
      (L ((1 - T * X) / (T - T * X)) - L ((1 - T * X) / (X - T * X))) := by
  have hT1' : 1 - T ≠ 0 := sub_ne_zero.2 hT1.symm
  have hT2 : T - 1 ≠ 0 := sub_ne_zero.2 hT1
  have k := five hL (x := (1 - X) / (T - X)) (y := (1 - T * X) / (T * (1 - X))) (x1 := (T - 1) / (T - X))
    (y1 := (T - 1) / (T * (1 - X))) (m3 := (1 - T * X) * (T - X) / (T * (1 - X) ^ 2))
    (m31 := X * (T - 1) ^ 2 / (T * (1 - X) ^ 2)) (m4 := (1 - T * X) / (1 - X)) (m5 := T * (1 - X) / (T - X))
    (by field_simp; ring) (by field_simp; ring) (by field_simp; ring) (by field_simp) (by field_simp) (by field_simp)
    (by simp [*]) (by simp [*]) (by simp [*]) (by simp [*]) (by simp [*])
  have a3 : L (fanShape T X) = -L ((1 - T * X) * (T - X) / (T * (1 - X) ^ 2)) :=
    orb_inv hL (w := X * (T - 1) ^ 2 / (T * (1 - X) ^ 2)) (by field_simp; ring) (by simp [*]) (by simp [*])
      (by rw [fanShape]; field_simp)
  have a4 : L ((1 - T * X) / (X - T * X)) = -L ((1 - T * X) / (1 - X)) :=
    orb_qinv hL (w := -(X * (1 - T)) / (1 - X)) (by field_simp; ring) (by simp [*]) (by simp [*])
      (by rw [show X - T * X = X * (1 - T) by ring]; field_simp)
  have a5 : L ((1 - X) / (X / T - X)) = -L (T * (1 - X) / (T - X)) :=
    orb_qinv hL (w := X * (T - 1) / (T - X)) (by field_simp; ring) (by simp [*]) (by simp [*])
      (by rw [show X / T - X = -(X * (T - 1)) / T by field_simp; ring]; field_simp)
  have a2 : T - T * X = T * (1 - X) := by ring
  rw [a3, a4, a5, a2]
  linear_combination (norm := module) -k

/-- The boundary term of the fan at `X`. -/
def edge (L : F → G) (T X : F) : G := L ((1 - X) / (T - X)) - L ((1 - X) / (X / T - X))

theorem fan_sum (hL : IsDilog L) {T X : F} (hT : T ≠ 0) (hT1 : T ≠ 1) (hX : X ≠ 0) (h1 : T - X ≠ 0) :
    ∀ m : ℕ, (∀ i ≤ m, 1 - T ^ i * X ≠ 0) →
      ∑ i ∈ Finset.range m, L (fanShape T (T ^ i * X)) = edge L T X - edge L T (T ^ m * X)
  | 0, _ => by simp
  | m + 1, h => by
    have hm : T - T ^ m * X ≠ 0 := by
      cases m with
      | zero => simpa using h1
      | succ j =>
        have := h j (by omega)
        rw [show T - T ^ (j + 1) * X = T * (1 - T ^ j * X) by ring]
        exact mul_ne_zero hT this
    have e : T * (T ^ m * X) = T ^ (m + 1) * X := by ring
    have hs := fan_step hL hT hT1 (mul_ne_zero (pow_ne_zero m hT) hX) (h m (by omega)) hm
      (by rw [e]; exact h (m + 1) le_rfl)
    rw [Finset.sum_range_succ, fan_sum hL hT hT1 hX h1 m (fun i hi => h i (by omega)), hs, edge, edge, edge, e,
      show T ^ (m + 1) * X / T = T ^ m * X by rw [pow_succ']; field_simp]
    abel_nf


end BraidKnotOctonion.OpenBraidTrace
