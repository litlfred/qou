import MathlibExt.MertensConvolutionBound

/-!
# QOU.Core.MertensEpsForm — RH's arithmetic form, for every rational ε

Bean `qou-tnz2` (conjectures on cuts; the cut vocabulary is `QOU.Core.ConjectureCutForms`). RH is the one conjecture of the list
that needs no cut: Littlewood's form `M(n) = O(n^{1/2+ε})` for every `ε > 0` is
pure integer arithmetic. The repository states it as `MertensSqrtBound`
(`ε = 1/(2k)`, `MathlibExt/MertensConvolutionBound.lean`, #11394), and cites
Littlewood's equivalence with RH as `LittlewoodMertens`
(`QOU/Transcendental/Zeta/MertensForm.lean`). This file proves that the
statement for every rational `ε = p/q > 0`, with integer powers only, is the
same `Prop`, so there is one RH statement and not two.

**Not the Mertens conjecture.** Both forms quantify over `ε > 0` only
(`MertensSqrtBound` has `ε = 1/(2k)`, `k ≥ 1`; here `p ≥ 1`). The `ε = 0` bound
`|M(n)| ≤ C√n` is *not* RH: it is false (Odlyzko–te Riele 1985 disproved
`|M(n)| < √n`, and under RH with linear independence of the zeros Ingham
showed `M(n)/√n` unbounded). Despite its name, `MertensSqrtBound` is the
`√n · n^ε` form, which Littlewood showed equivalent to RH.

RH stays open: nothing here assumes either side.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.MertensEpsForm

open QOU.Infra.MertensConvolution

/-- `M(n)^{2q} ≤ C · n^{q+2p}` for every rational `ε = p/q > 0`, i.e.
`|M(n)| ≤ C' n^{1/2 + p/q}`. -/
def MertensEpsBound : Prop :=
  ∀ p q : ℕ, 0 < p → 0 < q → ∃ C : ℕ, ∀ n : ℕ,
    (mertens n) ^ (2 * q) ≤ (C : ℤ) * (n : ℤ) ^ (q + 2 * p)

/-- **The two arithmetic forms of RH agree.** -/
theorem mertensEpsBound_iff : MertensEpsBound ↔ MertensSqrtBound := by
  constructor
  · intro h k hk
    obtain ⟨C, hC⟩ := h 1 (2 * k) one_pos (by omega)
    refine ⟨max C 1, fun n => ?_⟩
    have h1 := hC n
    have hA : (0 : ℤ) ≤ (mertens n) ^ (2 * k) := by
      rw [pow_mul]; positivity
    have hB : (0 : ℤ) ≤ ((max C 1 : ℕ) : ℤ) * (n : ℤ) ^ (k + 1) := by positivity
    have hC1 : (C : ℤ) ≤ ((max C 1 : ℕ) : ℤ) := by exact_mod_cast le_max_left C 1
    have hC2 : (1 : ℤ) ≤ ((max C 1 : ℕ) : ℤ) := by exact_mod_cast le_max_right C 1
    have hsq : ((mertens n) ^ (2 * k)) ^ 2 ≤ (((max C 1 : ℕ) : ℤ) * (n : ℤ) ^ (k + 1)) ^ 2 := by
      have e1 : ((mertens n) ^ (2 * k)) ^ 2 = (mertens n) ^ (2 * (2 * k)) := by ring
      have e2 : (n : ℤ) ^ (2 * k + 2 * 1) = ((n : ℤ) ^ (k + 1)) ^ 2 := by ring
      rw [e1]
      calc (mertens n) ^ (2 * (2 * k)) ≤ (C : ℤ) * (n : ℤ) ^ (2 * k + 2 * 1) := h1
        _ = (C : ℤ) * ((n : ℤ) ^ (k + 1)) ^ 2 := by rw [e2]
        _ ≤ ((max C 1 : ℕ) : ℤ) ^ 2 * ((n : ℤ) ^ (k + 1)) ^ 2 := by
            apply mul_le_mul_of_nonneg_right _ (by positivity)
            nlinarith
        _ = (((max C 1 : ℕ) : ℤ) * (n : ℤ) ^ (k + 1)) ^ 2 := by ring
    exact (pow_le_pow_iff_left₀ hA hB (by norm_num)).mp hsq
  · intro h p q hp hq
    obtain ⟨C, hC⟩ := h q hq
    refine ⟨C, fun n => ?_⟩
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · have : mertens 0 = 0 := by simp [mertens]
      rw [this, zero_pow (by omega)]
      positivity
    · calc (mertens n) ^ (2 * q) ≤ (C : ℤ) * (n : ℤ) ^ (q + 1) := hC n
        _ ≤ (C : ℤ) * (n : ℤ) ^ (q + 2 * p) := by
            apply mul_le_mul_of_nonneg_left _ (by positivity)
            exact pow_le_pow_right₀ (by exact_mod_cast hn) (by omega)

end QOU.Core.MertensEpsForm
