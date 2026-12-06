import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# One-sided weak-vertex normalisation of `Q_β` (conjecture)

Scope (a): a labelled comparison, never a derived row. The one-sided weak vertex has left and right
weights `q⁻¹` and `q` against the symmetric average `[2]/2 = (q+q⁻¹)/2`. With `o = (q−q⁻¹)/(q+q⁻¹)`
the right-handed weight over the average is `1+o = 2q²/(q²+1)`, and `(1+o)/(1−o) = q²`.

The class states the single open hypothesis: the scored `Q` carries the symmetric average at each of
two weak vertices, and the one-sided right-handed weight replaces it at both, so
`Q_total = Q_scored·(1+o)⁻²`. No instance is given. The theorems derive the closed forms.

-- Ref: [leitner2026] docs/audits/2026-12-06-weak-vertex-factor-on-neutron-q.md
-/

namespace QOU.Nuclear.OneSidedVertexNormalisation

variable {R : Type*} [Field R]

/-- Odd part of the one-sided vertex, `o = (q−q⁻¹)/(q+q⁻¹)`. -/
noncomputable def oddPart (q : R) : R := (q - q⁻¹) / (q + q⁻¹)

/-- **Conjecture (two one-sided vertices replace the symmetric average).** -/
class TwoVertexOneSided (q qTotal qScored : R) : Prop where
  scale : qTotal = qScored * ((1 + oddPart q) ^ 2)⁻¹

theorem sum_ne_zero (q : R) (hq : q ≠ 0) (h : q ^ 2 + 1 ≠ 0) : q + q⁻¹ ≠ 0 := by
  intro h0
  apply h
  have : q * (q + q⁻¹) = 0 := by rw [h0]; ring
  have e : q * (q + q⁻¹) = q ^ 2 + 1 := by field_simp
  rw [e] at this
  exact this

/-- `(1+o)(q²+1) = 2q²`. -/
theorem one_add_oddPart_mul (q : R) (hq : q ≠ 0) (h : q ^ 2 + 1 ≠ 0) :
    (1 + oddPart q) * (q ^ 2 + 1) = 2 * q ^ 2 := by
  have h2 := sum_ne_zero q hq h
  unfold oddPart
  field_simp
  ring

/-- `1+o = (1−o)·q²`, i.e. `(1+o)/(1−o) = q²`. -/
theorem one_add_eq_sq_mul (q : R) (hq : q ≠ 0) (h : q ^ 2 + 1 ≠ 0) :
    1 + oddPart q = (1 - oddPart q) * q ^ 2 := by
  have h2 := sum_ne_zero q hq h
  unfold oddPart
  field_simp
  ring

/-! ### The per-vertex form: the scored value is the symmetric average of the two handed weights -/

/-- Left and right vertex weights `W_L = q⁻¹`, `W_R = q` (units of `J`), and their symmetric average. -/
noncomputable def wAvg (q : R) : R := (q⁻¹ + q) / 2

/-- **Conjecture (per-vertex form).** The scored `Q` carries the symmetric average `(W_L+W_R)/2` at each of
`k` weak vertices; the one-sided right-handed vertex carries `W_R`, and `Q` scales by `(avg/W_R)^k`.
The open inputs are the vertex count `k` and that the replacement happens. -/
class OneSidedVertexNormalised (k : ℕ) (q qTotal qScored : R) : Prop where
  scale : qTotal = qScored * (wAvg q / q) ^ k

/-- `avg/W_R = (1+o)⁻¹`. -/
theorem wAvg_div_wR (q : R) (hq : q ≠ 0) (h : q ^ 2 + 1 ≠ 0) :
    wAvg q / q = (1 + oddPart q)⁻¹ := by
  have h2 := sum_ne_zero q hq h
  have e : 1 + oddPart q = 2 * q / (q + q⁻¹) := by
    unfold oddPart; field_simp; ring
  rw [e, inv_div]
  unfold wAvg
  field_simp
  ring

/-- The per-vertex class at `k = 2` is the two-vertex class. -/
theorem two_vertex_of_perVertex (q qTotal qScored : R) (hq : q ≠ 0) (h : q ^ 2 + 1 ≠ 0)
    [OneSidedVertexNormalised 2 q qTotal qScored] : TwoVertexOneSided q qTotal qScored := by
  refine ⟨?_⟩
  rw [OneSidedVertexNormalised.scale (k := 2) (q := q) (qTotal := qTotal) (qScored := qScored),
    wAvg_div_wR q hq h, inv_pow]

end QOU.Nuclear.OneSidedVertexNormalisation
