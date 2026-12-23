import BraidKnotOctonion.SchurWeylTrace
import BraidKnotOctonion.RossoJonesMiddle

/-!
# Part (i) of the Rosso–Jones inner product: the two-row split of the quantum trace

On `V^{⊗r}`, `V = R²`, `r = n + 1`, the quantum trace `tr(W X)` of every weight-preserving `X`
that commutes with the raising operator `E` splits over the standard modules
`W_{r,j} = ker E ∩ V_{r−j}`, `2j ≤ r`, with weight `q^r [r − 2j + 1]_q`:

`tr(W X) = Σ_{2j ≤ r} q^r [r − 2j + 1]_q · tr(X | W_{r,j})`.

The weight `[r − 2j + 1]_q` is the quantum dimension `d_{(r−j, j)}(q)` of the two-row class, and
only the classes with at most two rows (`j ≤ r/2`) occur. This is the weight and radical
statement of part (i) of `prop:rj-canonical-inner-product`, in the tensor model. The
identification of `W_{r,j}` with the Specht module of `(r − j, j)` is not formalised here.

The trace statements are over a field `R`, under `QIntRegular q (n + 1)` (`[k]_q ≠ 0` for
`1 ≤ k ≤ r`): the trace of an endomorphism of `W_{r,j}` needs `W_{r,j}` to have a basis.
-/

namespace QOU.Archimedean.SchurWeylTrace

open QOU.Archimedean.RossoJonesGeneral QOU.IwahoriHecke.TensorMarkovModel

variable {R : Type*} [CommRing R] {q : R}

/-- `Σ_{m=j}^{j+k} q^{2m} = q^{2j+k} [k + 1]_q`. -/
theorem sum_Icc_sq_pow (hq : IsUnit q) (j : ℕ) :
    ∀ k : ℕ, ∑ m ∈ Finset.Icc j (j + k), (q ^ 2) ^ m = q ^ (2 * j + k) * qn q (k + 1)
  | 0 => by simp [qn_one, ← pow_mul, mul_comm]
  | k + 1 => by
    rw [show j + (k + 1) = (j + k) + 1 by omega,
      Finset.sum_Icc_succ_top (by omega), sum_Icc_sq_pow hq j k, qn_succ q (k + 1)]
    have h : q ^ (2 * j + (k + 1)) * Ring.inverse q = q ^ (2 * j + k) := by
      rw [← add_assoc, pow_succ, mul_assoc, Ring.mul_inverse_cancel q hq, mul_one]
    rw [mul_add, ← mul_assoc, h, ← pow_mul, ← pow_add]
    rw [show 2 * j + (k + 1) + (k + 1) = 2 * (j + k + 1) by ring]
    ring


/-- **The two-row split of the quantum trace** (`r = n + 1`). For every weight-preserving `X`
commuting with `E`, `tr(W X) = Σ_{2j ≤ r} (Σ_{m=j}^{r−j} q^{2m}) · tr(X | W_{r,j})`. -/
theorem trace_W_split {R : Type*} [Field R] {q : R} (hq : IsUnit q) {n : ℕ} (hqn : QIntRegular q (n + 1))
    {X : Matrix (Fin (n + 1) → Fin 2) (Fin (n + 1) → Fin 2) R} (hX : WP X)
    (hc : X * Em q n = Em q n * X) :
    Matrix.trace (W q (n + 1) * X)
      = ∑ j ∈ Finset.range ((n + 1) / 2 + 1),
          (∑ m ∈ Finset.Icc j (n + 1 - j), (q ^ 2) ^ m) * trK q X hX hc (n + 1 - j) := by
  rw [trace_W_eq_sum_T]
  rw [Finset.sum_congr rfl fun m hm => by
    rw [T_eq_trace_blk, trace_split hq hqn hX hc m (by simpa [Nat.lt_succ_iff] using hm),
      Finset.mul_sum]]
  simp only [Finset.sum_mul]
  refine Finset.sum_comm' fun m j => ?_
  simp only [Finset.mem_range, Finset.mem_Icc, Nat.lt_succ_iff, le_min_iff]
  omega

/-- **Part (i) in the tensor model.** The weight of the standard module `W_{r,j}` in the quantum
trace is `q^r [r − 2j + 1]_q`, the quantum dimension of the two-row class `(r − j, j)` up to the
factor `q^r`; classes with more than two rows do not occur. -/
theorem trace_W_split_qdim {R : Type*} [Field R] {q : R} (hq : IsUnit q) {n : ℕ} (hqn : QIntRegular q (n + 1))
    {X : Matrix (Fin (n + 1) → Fin 2) (Fin (n + 1) → Fin 2) R} (hX : WP X)
    (hc : X * Em q n = Em q n * X) :
    Matrix.trace (W q (n + 1) * X)
      = ∑ j ∈ Finset.range ((n + 1) / 2 + 1),
          q ^ (n + 1) * qn q (n + 1 - 2 * j + 1) * trK q X hX hc (n + 1 - j) := by
  rw [trace_W_split hq hqn hX hc]
  refine Finset.sum_congr rfl fun j hj => ?_
  have hj' : 2 * j ≤ n + 1 := by
    have := Finset.mem_range.mp hj; omega
  have hk : n + 1 - j = j + (n + 1 - 2 * j) := by omega
  rw [hk, sum_Icc_sq_pow hq j (n + 1 - 2 * j), show 2 * j + (n + 1 - 2 * j) = n + 1 by omega,
    ← hk]

/-- **`prop:rj-canonical-inner-product` for general `r = n + 1`, in the tensor model.**
(i) The quantum trace splits over the two-row standard modules `W_{r,j}` with weight
`q^r [r − 2j + 1]_q`. (iii) For `gcd(r, s) = 1`, the Rosso–Jones formula for the torus knot
`T(r, s)`. The Markov form of (iii), for every Markov trace with `z = q^2/[2]_q`, is
`QOU.Archimedean.RossoJonesGeneral.markov_rossoJones`. -/
theorem rj_canonical_inner_product_general {R : Type*} [Field R] {q : R} (hq : IsUnit q) {n : ℕ} (hqn : QIntRegular q (n + 1)) :
    (∀ (X : Matrix (Fin (n + 1) → Fin 2) (Fin (n + 1) → Fin 2) R) (hX : WP X)
        (hc : X * Em q n = Em q n * X),
        Matrix.trace (W q (n + 1) * X)
          = ∑ j ∈ Finset.range ((n + 1) / 2 + 1),
              q ^ (n + 1) * qn q (n + 1 - 2 * j + 1) * trK q X hX hc (n + 1 - j)) ∧
    (∀ p : ℕ, Nat.Coprime (n + 1) p →
        q ^ (2 * p) * Matrix.trace (W q (n + 1) * gam q n ^ p)
          = (∑ m ∈ Finset.range (n + 2), (q ^ 2) ^ m) * q ^ (p * (n + 2))
            - (∑ m ∈ Finset.Ioo 0 (n + 1), (q ^ 2) ^ m) * q ^ (p * n)) :=
  ⟨fun _ hX hc => trace_W_split_qdim hq hqn hX hc,
    fun p hcop => rossoJones_of_coprime hq n p hcop⟩

end QOU.Archimedean.SchurWeylTrace
