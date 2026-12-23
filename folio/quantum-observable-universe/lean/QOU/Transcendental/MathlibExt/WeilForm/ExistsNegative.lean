import QOU.Transcendental.MathlibExt.WeilForm.DistReflect
import QOU.Transcendental.MathlibExt.WeilForm.NormMulReflectLe
import QOU.Transcendental.MathlibExt.LaplaceTest.ExistsEven
import QOU.Transcendental.MathlibExt.LaplaceTest.Pow
import Mathlib.LinearAlgebra.Lagrange

/-!
# A zero off the line makes Weil's form negative

## The argument

Let `ρ₁ = 1 - conj ρ₀` be the reflection of `ρ₀`, a different point because `ρ₀` is off the line.
Translate an even nonnegative test function so that its transform `Φ` takes the same positive
value `A` at `ρ₀` and `ρ₁`. Then `|Φ| ≤ A/2` far from `1/2` in the strip, which leaves finitely many
zeros close by. Choose a polynomial `p` with `p(ρ₀) = 1`, `p(ρ₁) = -1` and `p = 0` at the other near
zeros, and set `F = p Φ (Φ/A)^{n+1}`. The terms at `ρ₀` and `ρ₁` are `-m(ρ₀) A²` and `-m(ρ₁) A²`, the
other near zeros contribute nothing, and the far ones contribute at most `4^{-(n+1)}` times a
convergent sum. For large `n` the total is negative.

Refs: A. Weil, *Sur les « formules explicites » de la théorie des nombres premiers* (1952);
E. Bombieri, *Remarks on Weil's quadratic functional in the theory of prime numbers I* (2000).

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 exists_negative
-/

set_option autoImplicit false

namespace WeilForm

open LaplaceTest Filter Topology Complex ComplexConjugate

/-- **A zero off the line makes the form negative somewhere.** Let `m` be a multiplicity function on
`ℂ`, supported in a vertical strip about `Re s = 1/2` and of polynomial growth. If `m ρ₀ ≠ 0` at a
point `ρ₀` off the line, some test function `F` has `Σ_ρ m(ρ) F(ρ) conj(F(1 - conj ρ)) < 0`. No
symmetry of `m` is assumed. -/
theorem exists_negative {m : ℂ → ℕ} {B : ℝ} (hB : ∀ ρ, m ρ ≠ 0 → |ρ.re - 1 / 2| ≤ B) {k : ℕ}
    (hm : Summable fun ρ => (m ρ : ℝ) * (1 + ‖ρ - 1 / 2‖ ^ k)⁻¹) {ρ₀ : ℂ} (h0 : m ρ₀ ≠ 0)
    (hre : ρ₀.re ≠ 1 / 2) :
    ∃ (F : ℂ → ℂ) (W : ℂ), IsLaplace F ∧ HasSum (term m F) W ∧ W.re < 0 := by
  obtain ⟨Ψ, hΨ, hev⟩ := exists_even
  set a := ρ₀.re - 1 / 2
  have ha : a ≠ 0 := sub_ne_zero.2 hre
  obtain ⟨hsym, A, hA, hΨa⟩ := hev a
  set ρ₁ := 1 - conj ρ₀
  have hne : ρ₀ ≠ ρ₁ := fun h => ha <| by
    have h1 : (1 - conj ρ₀).re - 1 / 2 = -(ρ₀.re - 1 / 2) := by simp; ring
    rw [show 1 - conj ρ₀ = ρ₁ from rfl, ← h] at h1
    change a = -a at h1; linarith
  set c : ℂ := 1 / 2 + ρ₀.im * I
  set Φ : ℂ → ℂ := fun s => Ψ (s - c)
  have hΦ : IsLaplace Φ := hΨ.comp_sub c
  have e0 : Φ ρ₀ = A := by
    rw [← hΨa]; exact congrArg Ψ (by apply Complex.ext <;> simp [c, a])
  have e1 : Φ ρ₁ = A := by
    rw [← hΨa, ← hsym]
    refine congrArg Ψ (Complex.ext ?_ ?_)
    · simp [c, a, ρ₁]; ring
    · simp [c, a, ρ₁]
  have hB0 : 0 ≤ B := (abs_nonneg _).trans (hB ρ₀ h0)
  have hstrip : ∀ {ρ : ℂ}, |ρ.re - 1 / 2| ≤ B → |(ρ - 1 / 2).re| ≤ B := fun h => by simpa using h
  have hstrip' : ∀ {ρ : ℂ}, |ρ.re - 1 / 2| ≤ B → |((1 - conj ρ) - 1 / 2).re| ≤ B := fun {ρ} h => by
    have : (1 - conj ρ).re - 1 / 2 = -(ρ.re - 1 / 2) := by simp; ring
    rw [show ((1 - conj ρ) - 1 / 2).re = (1 - conj ρ).re - 1 / 2 by simp, this, abs_neg]; exact h
  -- far from the centre the transform is at most half of `A`
  have hcent : ∀ {F : ℂ → ℂ}, IsLaplace F → IsLaplace fun z => F (z + 1 / 2) := fun hF => by
    simpa using hF.comp_sub (-(1 / 2))
  obtain ⟨C₁, hC₁⟩ := (hcent hΦ).decay B 1
  have hC₁0 : 0 ≤ C₁ := le_trans (by positivity) (hC₁ 0 (by simpa using hB0))
  set T := 2 * C₁ / A
  have hfar : ∀ s : ℂ, |(s - 1 / 2).re| ≤ B → T ≤ ‖s - 1 / 2‖ → ‖Φ s‖ ≤ A / 2 := fun s hs hT => by
    have h := hC₁ (s - 1 / 2) hs
    rw [sub_add_cancel, pow_one] at h
    have h2 : 2 * C₁ ≤ ‖s - 1 / 2‖ * A := (div_le_iff₀ hA).1 hT
    have h3 : 0 < 1 + ‖s - 1 / 2‖ := by positivity
    by_contra hlt
    push_neg at hlt
    nlinarith [mul_lt_mul_of_pos_left hlt h3]
  -- the finitely many near zeros
  have hfin : {ρ : ℂ | m ρ ≠ 0 ∧ ‖ρ - 1 / 2‖ < T}.Finite := by
    have hT0 : 0 ≤ T := by positivity
    have hlt : ∀ᶠ ρ in cofinite, (m ρ : ℝ) * (1 + ‖ρ - 1 / 2‖ ^ k)⁻¹ < (1 + T ^ k)⁻¹ :=
      hm.tendsto_cofinite_zero.eventually_lt_const (by positivity)
    refine (eventually_cofinite.1 hlt).subset fun ρ hρ => not_lt.2 ?_
    have h1 : (1 : ℝ) ≤ m ρ := by exact_mod_cast Nat.one_le_iff_ne_zero.2 hρ.1
    have h2 : (1 + T ^ k)⁻¹ ≤ (1 + ‖ρ - 1 / 2‖ ^ k)⁻¹ := by
      have := hρ.2.le
      gcongr
    exact h2.trans (le_mul_of_one_le_left (by positivity) h1)
  set N := insert ρ₀ (insert ρ₁ hfin.toFinset)
  set p : Polynomial ℂ := Lagrange.interpolate N id
    fun ρ => if ρ = ρ₀ then 1 else if ρ = ρ₁ then -1 else 0
  have hp : ∀ ρ ∈ N, p.eval ρ = if ρ = ρ₀ then 1 else if ρ = ρ₁ then -1 else 0 := fun ρ hρ =>
    Lagrange.eval_interpolate_at_node _ (Function.injective_id.injOn) hρ
  set Q : ℂ → ℂ := fun s => p.eval s * Φ s
  have hQ : IsLaplace Q := hΦ.polynomial_mul p
  obtain ⟨C, hC0, hC⟩ := norm_mul_reflect_le hQ B k
  set M : ℂ → ℝ := fun ρ => (m ρ : ℝ) * (1 + ‖ρ - 1 / 2‖ ^ k)⁻¹ * C
  have hM : Summable M := hm.mul_right _
  have hQM : ∀ ρ, m ρ ≠ 0 → (m ρ : ℝ) * (‖Q ρ‖ * ‖Q (1 - conj ρ)‖) ≤ M ρ := fun ρ hρ => by
    have := hC ρ (hB ρ hρ)
    calc _ ≤ (m ρ : ℝ) * ((1 + ‖ρ - 1 / 2‖ ^ k)⁻¹ * C) := by gcongr
      _ = M ρ := by simp only [M]; ring
  have hM0 : ∀ ρ, 0 ≤ M ρ := fun ρ => by positivity
  -- a power of `Φ` makes the far zeros negligible
  obtain ⟨n, hn⟩ : ∃ n : ℕ, (1 / 4 : ℝ) ^ (n + 1) * (∑' ρ, M ρ) < A ^ 2 := by
    have h : Tendsto (fun n : ℕ => (1 / 4 : ℝ) ^ (n + 1) * (∑' ρ, M ρ)) atTop (𝓝 (0 * _)) :=
      ((tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)).comp
        (tendsto_add_atTop_nat 1)).mul_const _
    rw [zero_mul] at h
    exact (h.eventually_lt_const (by positivity)).exists
  have hAc : (A : ℂ) ≠ 0 := ofReal_ne_zero.2 hA.ne'
  set F : ℂ → ℂ := fun s => Q s * (Φ s / A) ^ (n + 1)
  have hF : IsLaplace F := by
    convert (hQ.mul (hΦ.pow n)).const_mul (((A : ℂ) ^ (n + 1))⁻¹) using 2 with s
    simp only [F, div_pow]; ring
  have r0 : 1 - conj ρ₀ = ρ₁ := rfl
  have r1 : 1 - conj ρ₁ = ρ₀ := by simp [ρ₁]
  have hN0 : ρ₀ ∈ N := Finset.mem_insert_self _ _
  have hN1 : ρ₁ ∈ N := Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)
  have F0 : F ρ₀ = A := by simp [F, Q, hp ρ₀ hN0, e0, div_self hAc]
  have F1 : F ρ₁ = -A := by simp [F, Q, hp ρ₁ hN1, e1, div_self hAc, hne.symm]
  set R : ℂ → ℂ := fun ρ => if ρ ∈ ({ρ₀, ρ₁} : Finset ℂ) then -((m ρ : ℂ) * A ^ 2) else 0
  have hR : HasSum R (∑ ρ ∈ {ρ₀, ρ₁}, R ρ) :=
    hasSum_sum_of_ne_finset_zero fun ρ hρ => if_neg hρ
  have hRv : ∑ ρ ∈ {ρ₀, ρ₁}, R ρ = -(((m ρ₀ + m ρ₁ : ℝ) * A ^ 2 : ℝ) : ℂ) := by
    rw [Finset.sum_pair hne]
    simp only [R, Finset.mem_insert, Finset.mem_singleton, true_or, or_true, if_true]
    push_cast; ring
  have hD : ∀ ρ, ‖term m F ρ - R ρ‖ ≤ (1 / 4 : ℝ) ^ (n + 1) * M ρ := fun ρ => by
    have hnn : 0 ≤ (1 / 4 : ℝ) ^ (n + 1) * M ρ := mul_nonneg (by positivity) (hM0 ρ)
    by_cases hmem : ρ ∈ ({ρ₀, ρ₁} : Finset ℂ)
    · have : term m F ρ = R ρ := by
        simp only [R, if_pos hmem]
        rcases Finset.mem_insert.1 hmem with rfl | h
        · rw [term, r0, F0, F1, map_neg, conj_ofReal]; ring
        · rw [Finset.mem_singleton.1 h, term, r1, F0, F1, conj_ofReal]; ring
      rw [this, sub_self, norm_zero]; exact hnn
    · simp only [R, if_neg hmem, sub_zero]
      by_cases hmρ : m ρ = 0
      · simpa [term, hmρ] using hnn
      by_cases hnear : ‖ρ - 1 / 2‖ < T
      · have hρN : ρ ∈ N := Finset.mem_insert_of_mem (Finset.mem_insert_of_mem
          (hfin.mem_toFinset.2 ⟨hmρ, hnear⟩))
        simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hmem
        have : F ρ = 0 := by simp [F, Q, hp ρ hρN, hmem.1, hmem.2]
        simpa [term, this] using hnn
      · push_neg at hnear
        have hs := hB ρ hmρ
        have q1 := hfar ρ (hstrip hs) hnear
        have q2 := hfar (1 - conj ρ) (hstrip' hs) (by rw [dist_reflect]; exact hnear)
        have h4 : ‖Φ ρ / A‖ * ‖Φ (1 - conj ρ) / A‖ ≤ 1 / 4 := by
          have e : ∀ s, ‖Φ s‖ ≤ A / 2 → ‖Φ s / A‖ ≤ 1 / 2 := fun s h => by
            rw [norm_div, norm_real, Real.norm_of_nonneg hA.le, div_le_iff₀ hA]; linarith
          calc _ ≤ (1 / 2 : ℝ) * (1 / 2) := by
                exact mul_le_mul (e _ q1) (e _ q2) (norm_nonneg _) (by norm_num)
            _ = _ := by norm_num
        calc ‖term m F ρ‖ = ((m ρ : ℝ) * (‖Q ρ‖ * ‖Q (1 - conj ρ)‖))
              * (‖Φ ρ / A‖ * ‖Φ (1 - conj ρ) / A‖) ^ (n + 1) := by
              simp only [term, F, norm_mul, Complex.norm_natCast, norm_conj, norm_pow]; ring
          _ ≤ M ρ * (1 / 4) ^ (n + 1) := by
              gcongr
              · exact hQM ρ hmρ
          _ = _ := mul_comm _ _
  have hDs : Summable fun ρ => term m F ρ - R ρ := Summable.of_norm_bounded (hM.mul_left _) hD
  have hDn : ‖∑' ρ, (term m F ρ - R ρ)‖ < A ^ 2 :=
    (tsum_of_norm_bounded (hM.hasSum.mul_left _) hD).trans_lt hn
  refine ⟨F, _, hF, by simpa using hDs.hasSum.add hR, ?_⟩
  rw [hRv, add_re, neg_re, ofReal_re]
  have h1 : (1 : ℝ) ≤ m ρ₀ := by exact_mod_cast Nat.one_le_iff_ne_zero.2 h0
  have h2 : (0 : ℝ) ≤ m ρ₁ := Nat.cast_nonneg _
  have h3 := (Complex.abs_re_le_norm _).trans_lt hDn
  have h4 : A ^ 2 ≤ (m ρ₀ + m ρ₁) * A ^ 2 := le_mul_of_one_le_left (by positivity) (by linarith)
  linarith [(abs_lt.1 h3).2]

end WeilForm
