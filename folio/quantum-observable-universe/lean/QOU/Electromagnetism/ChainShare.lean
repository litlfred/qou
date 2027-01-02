import QOU.BringsSurface.ChainResponse

set_option autoImplicit false

/-!
# The share at the end of a chain has no free scale

The action of a chain of curves is `A = aV + bVᵀ`, where `V` has `1` on the diagonal and `-1` where curve
`i` meets curve `i + 1`. The response `A⁻¹` changes with a common factor of `a` and `b`. The share
`A⁻¹(aV)` does not. Its first column `x` solves `A x = aV e₀ = a e₀`, which is written here row by row,
with no matrix.

* `share_scale`: the equations for `(ca, cb)` and for `(a, b)` have the same solutions.
* `share_end`: `x₀ (1 + t + … + tⁿ⁺¹) = 1 + t + … + tⁿ` for `n + 1` curves, for every `n`, from the
  equations themselves.
* `share_step`: at `t = q²`, in every scale, the share at the end changes by `1/(q [n+2][n+3])` when one
  more curve is added at the far end; cleared. `share_step_inv`: at `t = q⁻²` it is `q/([n+2][n+3])`.
* `turn_step`: the other share `1 - x₀` changes by the same amount with the other sign.
* `other_share`, `other_step`: if the end curve comes after its neighbour and not before (so the end reads
  `Vᵀ` where the first reads `V`), the share changes by `-q/([n+2][n+3])` at the same `t = q²`. This is the
  share at the other end of the chain.
* `no_constant_field`: on an even number of curves a field that is the same after one return is zero.
* `hole_field`: on an odd number of curves there is one, alternating.
-/

namespace QOU.Electromagnetism.ChainShare

open QOU.BringsSurface.ChainResponse

variable {R : Type*} [CommRing R]

/-- `x` is the first column of `A⁻¹(aV)` for `n + 1` curves; `x (n + 1) = 0` is the end of the chain. -/
structure IsShare (a b : R) (n : ℕ) (x : ℕ → R) : Prop where
  first : (a + b) * x 0 - a * x 1 = a
  rows : ∀ i, i < n → (a + b) * x (i + 1) - a * x (i + 2) - b * x i = 0
  last : x (n + 1) = 0

/-- **A common factor of the action drops out.** -/
theorem share_scale (a b c c' : R) (hc : c' * c = 1) (n : ℕ) (x : ℕ → R) :
    IsShare (c * a) (c * b) n x ↔ IsShare a b n x := by
  constructor
  · intro h
    refine ⟨?_, fun i hi => ?_, h.last⟩
    · linear_combination c' * h.first - ((a + b) * x 0 - a * x 1 - a) * hc
    · linear_combination c' * h.rows i hi -
        ((a + b) * x (i + 1) - a * x (i + 2) - b * x i) * hc
  · intro h
    refine ⟨?_, fun i hi => ?_, h.last⟩
    · linear_combination c * h.first
    · linear_combination c * h.rows i hi

/-- From the far end: `D_{k+1} x_{n-k} = t D_k x_{n-k-1}`. -/
theorem share_back (t : R) (n : ℕ) (x : ℕ → R) (h : IsShare 1 t n x) :
    ∀ k i, i + k + 1 = n → chainDet t (k + 1) * x (i + 1) = t * chainDet t k * x i
  | 0, i, hi => by
    have r := h.rows i (by omega)
    have e : x (i + 2) = 0 := by rw [show i + 2 = n + 1 by omega]; exact h.last
    simp only [chainDet]
    linear_combination r + e
  | k + 1, i, hi => by
    have r := h.rows i (by omega)
    have ih := share_back t n x h k (i + 1) (by omega)
    rw [chainDet_succ_succ]
    linear_combination chainDet t (k + 1) * r + ih

/-- **The share at the end**, for `n + 1` curves. -/
theorem share_end (t : R) (n : ℕ) (x : ℕ → R) (h : IsShare 1 t n x) :
    x 0 * chainDet t (n + 1) = chainDet t n := by
  cases n with
  | zero =>
    have f := h.first
    have l := h.last
    simp only [chainDet]
    linear_combination f + l
  | succ n =>
    have b := share_back t (n + 1) x h n 0 (by omega)
    rw [chainDet_succ_succ]
    linear_combination chainDet t (n + 1) * h.first + b

/-- **At `t = q²`, in every scale `c`:** one more curve at the far end changes the share at the near end
by `1/(q [n+2][n+3])`, for `n + 1` curves against `n + 2`. -/
theorem share_step (q q' c c' : R) (h : q * q' = 1) (hc : c' * c = 1) (n : ℕ) (x y : ℕ → R)
    (hx : IsShare c (c * q ^ 2) n x) (hy : IsShare c (c * q ^ 2) (n + 1) y) :
    q * qnum q q' (n + 2) * qnum q q' (n + 3) * (y 0 - x 0) = 1 := by
  have hx' : IsShare (c * 1) (c * q ^ 2) n x := by rw [mul_one]; exact hx
  have hy' : IsShare (c * 1) (c * q ^ 2) (n + 1) y := by rw [mul_one]; exact hy
  exact step_q q q' (x 0) (y 0) h n
    (share_end _ _ _ ((share_scale 1 (q ^ 2) c c' hc n x).1 hx'))
    (share_end _ _ _ ((share_scale 1 (q ^ 2) c c' hc (n + 1) y).1 hy'))

/-- At `t = q⁻²` the factor is `q` and not `q⁻¹`, in every scale. -/
theorem share_step_inv (q q' c c' : R) (h : q * q' = 1) (hc : c' * c = 1) (n : ℕ) (x y : ℕ → R)
    (hx : IsShare c (c * q' ^ 2) n x) (hy : IsShare c (c * q' ^ 2) (n + 1) y) :
    q' * qnum q q' (n + 2) * qnum q q' (n + 3) * (y 0 - x 0) = 1 := by
  have s := share_step q' q c c' (by rw [mul_comm, h]) hc n x y hx hy
  rwa [qnum_symm q q', qnum_symm q q'] at s

/-- The share with a turn is `1 - x₀`; it changes by the same amount with the other sign. -/
theorem turn_step (q q' c c' : R) (h : q * q' = 1) (hc : c' * c = 1) (n : ℕ) (x y : ℕ → R)
    (hx : IsShare c (c * q ^ 2) n x) (hy : IsShare c (c * q ^ 2) (n + 1) y) :
    q * qnum q q' (n + 2) * qnum q q' (n + 3) * ((1 - y 0) - (1 - x 0)) = -1 := by
  linear_combination -share_step q q' c c' h hc n x y hx hy

/-- `z` is the first column of `A⁻¹(aV)` with `V` and `Vᵀ` exchanged along the chain: the end curve comes after
its neighbour. The column of `aV` is then `a e₀ - a e₁`. -/
structure IsOtherShare (a b : R) (n : ℕ) (z : ℕ → R) : Prop where
  first : (a + b) * z 0 - b * z 1 = a
  rows : ∀ i, i < n → (a + b) * z (i + 1) - b * z (i + 2) - a * z i = if i = 0 then -a else 0
  last : z (n + 1) = 0

/-- The other share is one minus a share with the two weights exchanged. -/
theorem other_share (a b : R) (n : ℕ) (z : ℕ → R) (h : IsOtherShare a b n z) :
    IsShare b a n (fun i => (if i = 0 then 1 else 0) - z i) := by
  refine ⟨?_, fun i hi => ?_, by simp [h.last]⟩
  · have f := h.first
    simp only [ite_true, one_ne_zero, ite_false]
    linear_combination -f
  · have r := h.rows i hi
    rcases Nat.eq_zero_or_pos i with rfl | hp
    · simp only [ite_true] at r
      simp
      linear_combination -r
    · have hi0 : i ≠ 0 := by omega
      simp only [hi0, ite_false] at r
      simp [hi0]
      linear_combination -r

/-- **At the other end the direction is the other one:** the change is `-q/([n+2][n+3])` at `t = q²`. -/
theorem other_step (q q' c c' : R) (h : q * q' = 1) (hc : c' * c = 1) (n : ℕ) (z w : ℕ → R)
    (hz : IsOtherShare c (c * q ^ 2) n z) (hw : IsOtherShare c (c * q ^ 2) (n + 1) w) :
    q' * qnum q q' (n + 2) * qnum q q' (n + 3) * (w 0 - z 0) = -1 := by
  have e : c * q ^ 2 * q' ^ 2 = c := by linear_combination c * (q * q' + 1) * h
  have d : c' * q' ^ 2 * (c * q ^ 2) = 1 := by
    linear_combination c' * c * (q * q' + 1) * h + hc
  have hx := other_share _ _ _ _ hz
  have hy := other_share _ _ _ _ hw
  have s := share_step_inv q q' (c * q ^ 2) (c' * q' ^ 2) h d n _ _
    (by rw [e]; exact hx) (by rw [e]; exact hy)
  simp only [ite_true] at s
  linear_combination -s

/-! ## Fields that are the same after one return

A field is a row `χ`. One return is `V⁻¹Vᵀ`, so `χ` is constant when `p = χV⁻¹` satisfies `pV = pVᵀ`.
With `p 0 = 0` and `p (n + 1) = 0` at the two ends, for `n` curves numbered from `1`, this says
`p (j + 2) = p j`. -/

/-- **On an even number of curves every constant field is zero.** -/
theorem no_constant_field (m : ℕ) (p : ℕ → R) (h0 : p 0 = 0) (hn : p (2 * m + 1) = 0)
    (h : ∀ j, j < 2 * m → p (j + 2) = p j) : ∀ j, j ≤ 2 * m + 1 → p j = 0 := by
  have even : ∀ k, k ≤ m → p (2 * k) = 0 := by
    intro k
    induction k with
    | zero => intro _; simpa using h0
    | succ k ih => intro hk; rw [show 2 * (k + 1) = 2 * k + 2 by ring, h _ (by omega)]; exact ih (by omega)
  have odd : ∀ k, k ≤ m → p (2 * (m - k) + 1) = 0 := by
    intro k
    induction k with
    | zero => intro _; simpa using hn
    | succ k ih =>
      intro hk
      have e := h (2 * (m - (k + 1)) + 1) (by omega)
      rw [← e, show 2 * (m - (k + 1)) + 1 + 2 = 2 * (m - k) + 1 by omega]
      exact ih (by omega)
  intro j hj
  rcases Nat.even_or_odd' j with ⟨k, rfl | rfl⟩
  · exact even k (by omega)
  · have := odd (m - k) (by omega)
    rwa [show m - (m - k) = k by omega] at this

/-- On an odd number of curves there is a constant field: `p = 0, 1, 0, 1, …, 1, 0`. -/
theorem hole_field (m : ℕ) : ∃ p : ℕ → R, p 0 = 0 ∧ p (2 * m + 2) = 0 ∧ p 1 = 1 ∧
    ∀ j, p (j + 2) = p j :=
  ⟨fun j => if j % 2 = 1 then 1 else 0, by simp, by simp, by simp, fun j => by simp⟩

end QOU.Electromagnetism.ChainShare
