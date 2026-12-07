import QCalculus.QDifferenceConfluentObstruction

/-!
# Per-`n` balanced moment fibre algebra over a generic field

Purely algebraic fibre half of the balanced q-Borel normalizer

  `N^bal(n) = (v^{C(n-1, 2)})⁻¹ · [n-1]_{v²}!`

in the half-variable `v` (`v² = q`), together with the exact finite-sum closed
form `sum_c2_closed_form` over `ℚ` for the quadratic coefficient `c₂(n)`.

The real-analytic `q → 1` limit (`balancedNormalizerR`, `tendsto_balancedNormalizerR`,
`BalancedH2Expansion`, `balanced_kernel_tendsto_schwinger_of_confluence`) lives
behind the analytic boundary in
`QOU.Transcendental.MassTheory.BalancedMomentConfluenceReal`.

## Main results

* `pow_mul_qint_inv` / `pow_choose_mul_qfact_inv` — bar transform of `[k+1]_q`
  and `[m]_q!` over any `[Field K]`.
* `balancedNormalizer_inv` — bar-invariance `N^bal_{v⁻¹}(n) = N^bal_v(n)`.
* `sq_balancedNormalizer` — polynomial square identity
  `N^bal(n)² = [n-1]_{v²}! · [n-1]_{(v²)⁻¹}!`.
* `balancedNormalizer_succ` — positive-kernel factorization
  `N^bal(k+1) = [k]_{(v²)⁻¹}! · v^{C(k,2)}`.
* `qint_one`, `qfact_one`, `balancedNormalizer_one` — classical Specialization
  at `v = 1`.
* `sum_c2_closed_form`, `sum_c2_closed_form_of_one_le` — exact rational sum
  `∑_{k=1}^{n-1} (k² - 1)/24 = (n-1)(n-2)(2n+3)/144`.

-- Ref: [leitner2026] predicted-spectra, conj:schwinger-measure-computational-time;
--      computations/probes/qborel_confluence_pos_probe.py (C1, C2, C4);
--      docs/audits/2026-07-25-balanced-moment-confluence-lean.md; bean `qou-dk7p`.
-/

set_option autoImplicit false

namespace QOU.Archimedean.BalancedMomentConfluence

open Finset
open QOU.Mass.QDifferenceConfluentObstruction (qint qfact)

/-! ## Fibre algebra (generic field — §7c: no `ℝ`, no ordering) -/

section Fibre

variable {K : Type*} [Field K]

/-- **Bar transform of the quantum integer.**
`q^k · [k+1]_{q⁻¹} = [k+1]_q` — the reflection `i ↦ k − i` of the
geometric sum, exact over any field with `q ≠ 0`. -/
theorem pow_mul_qint_inv (q : K) (hq : q ≠ 0) (k : ℕ) :
    q ^ k * qint q⁻¹ (k + 1) = qint q (k + 1) := by
  simp only [qint]
  rw [← Finset.sum_range_reflect (fun j => q ^ j) (k + 1), Finset.mul_sum]
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [Finset.mem_range, Nat.lt_succ_iff] at hi
  rw [inv_pow, Nat.add_sub_cancel, pow_sub₀ q hq hi]

/-- **Bar transform of the q-factorial.**
`q^{C(m,2)} · [m]_{q⁻¹}! = [m]_q!` (`C(m,2) = m(m−1)/2 = Nat.choose m 2`):
the probe's exact identity `N_q(n) = q^{(n−1)(n−2)/2}·N_{q⁻¹}(n)` in
multiplied (division-free) form. -/
theorem pow_choose_mul_qfact_inv (q : K) (hq : q ≠ 0) (m : ℕ) :
    q ^ (m.choose 2) * qfact q⁻¹ m = qfact q m := by
  induction m with
  | zero => simp [qfact]
  | succ m ih =>
      have hchoose : (m + 1).choose 2 = m + m.choose 2 := by
        rw [Nat.choose_succ_succ, Nat.choose_one_right]
      calc q ^ ((m + 1).choose 2) * qfact q⁻¹ (m + 1)
          = (q ^ m * qint q⁻¹ (m + 1)) * (q ^ (m.choose 2) * qfact q⁻¹ m) := by
            rw [hchoose, pow_add,
              show qfact q⁻¹ (m + 1) = qint q⁻¹ (m + 1) * qfact q⁻¹ m from rfl]
            ring
        _ = qint q (m + 1) * qfact q m := by
            rw [pow_mul_qint_inv q hq m, ih]
        _ = qfact q (m + 1) := rfl

/-- **The balanced q-Borel normalizer in the half-variable** `v = q^{1/2}`:
`N^bal(n) = v^{−C(n−1,2)} · [n−1]_{v²}!`. For `v² = q` this is the integer-power
realization of `q^{−(n−1)(n−2)/4}·[n−1]_q!`. -/
def balancedNormalizer (v : K) (n : ℕ) : K :=
  (v ^ ((n - 1).choose 2))⁻¹ * qfact (v ^ 2) (n - 1)

/-- **Bar-invariance of the balanced normalizer:** `N^bal_{v⁻¹}(n) = N^bal_v(n)`. -/
theorem balancedNormalizer_inv (v : K) (hv : v ≠ 0) (n : ℕ) :
    balancedNormalizer v⁻¹ n = balancedNormalizer v n := by
  have hv2 : (v ^ 2 : K) ≠ 0 := pow_ne_zero _ hv
  have hb := pow_choose_mul_qfact_inv (v ^ 2) hv2 (n - 1)
  unfold balancedNormalizer
  simp only [inv_pow, inv_inv]
  rw [← hb, ← pow_mul, two_mul, pow_add]
  field_simp

/-- **Geometric-mean (squared) factorization** (probe C1b):
`N^bal(n)² = [n−1]_{q}! · [n−1]_{q⁻¹}!` at `q = v²`. -/
theorem sq_balancedNormalizer (v : K) (hv : v ≠ 0) (n : ℕ) :
    balancedNormalizer v n ^ 2
      = qfact (v ^ 2) (n - 1) * qfact ((v ^ 2)⁻¹) (n - 1) := by
  have hv2 : (v ^ 2 : K) ≠ 0 := pow_ne_zero _ hv
  have hb := pow_choose_mul_qfact_inv (v ^ 2) hv2 (n - 1)
  unfold balancedNormalizer
  rw [← hb, ← pow_mul, two_mul, pow_add]
  field_simp

/-- **The exact positive-kernel split** (probe C4d):
`N^bal(k+1) = [k]_{(v²)⁻¹}! · v^{C(k,2)}`. -/
theorem balancedNormalizer_succ (v : K) (hv : v ≠ 0) (k : ℕ) :
    balancedNormalizer v (k + 1)
      = qfact ((v ^ 2)⁻¹) k * v ^ (k.choose 2) := by
  have hv2 : (v ^ 2 : K) ≠ 0 := pow_ne_zero _ hv
  have hb := pow_choose_mul_qfact_inv (v ^ 2) hv2 k
  unfold balancedNormalizer
  rw [Nat.add_sub_cancel, ← hb, ← pow_mul, two_mul, pow_add]
  field_simp

/-- Evaluation of `[k]_1` over any field. -/
@[simp] theorem qint_one (k : ℕ) : qint (1 : K) k = (k : K) := by
  simp [qint]

/-- Evaluation of `[m]_1!` over any field. -/
@[simp] theorem qfact_one (m : ℕ) : qfact (1 : K) m = (m.factorial : K) := by
  induction m with
  | zero => simp [qfact]
  | succ m ih =>
      show qint (1 : K) (m + 1) * qfact (1 : K) m = _
      rw [qint_one, ih, Nat.factorial_succ]
      push_cast
      ring

/-- At `v = 1` (the confluence point `q = 1`) the balanced normalizer is
the classical `(n−1)!`. -/
@[simp] theorem balancedNormalizer_one (n : ℕ) :
    balancedNormalizer (1 : K) n = ((n - 1).factorial : K) := by
  simp [balancedNormalizer]

end Fibre

/-! ## Exact rational `c₂(n)` finite-sum identity -/

/-- **The `c₂(n)` closed-form sum identity** (probe C2's symbolic summation):
with `m = n − 1`, `∑_{k=1}^{m} (k²−1)/24 = m(m−1)(2m+5)/144` over `ℚ`. -/
theorem sum_c2_closed_form (m : ℕ) :
    ∑ k ∈ Finset.range m, (((k : ℚ) + 1) ^ 2 - 1) / 24
      = (m : ℚ) * ((m : ℚ) - 1) * (2 * (m : ℚ) + 5) / 144 := by
  induction m with
  | zero => simp
  | succ m ih =>
      rw [Finset.sum_range_succ, ih]
      push_cast
      field_simp
      ring

/-- `n`-indexed form of `sum_c2_closed_form` for `n ≥ 1`:
`c₂(n) = ∑_{k=1}^{n−1}(k²−1)/24 = (n−1)(n−2)(2n+3)/144`. -/
theorem sum_c2_closed_form_of_one_le {n : ℕ} (hn : 1 ≤ n) :
    ∑ k ∈ Finset.range (n - 1), (((k : ℚ) + 1) ^ 2 - 1) / 24
      = ((n : ℚ) - 1) * ((n : ℚ) - 2) * (2 * (n : ℚ) + 3) / 144 := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hn
  rw [Nat.add_sub_cancel_left, sum_c2_closed_form]
  push_cast
  ring

end QOU.Archimedean.BalancedMomentConfluence
