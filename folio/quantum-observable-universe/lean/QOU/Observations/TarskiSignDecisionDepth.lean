import QOU.Core.TarskiSign

/-!
# Finite-`N` signs decided along the sign expansion, as one statement

Formalisation of items 1–3 of `prop:tarski-sign-decision-depth`, assembled from the
sorry-free lemmas of `QOU.Core.TarskiSign` over an ordered field. The `4₁` table in the
block is example data and is not formalised here.
-/

namespace QOU.AppendixSurreals.TarskiSignDecisionDepth

open QOU.Core.TarskiSign

/-- **`prop:tarski-sign-decision-depth`, items 1–3.** Over an ordered field `K`:
1. a Bernstein form with nonnegative coefficients and positive end coefficients is positive
   on `[a, b]`, and so is a Taylor shift with nonnegative coefficients and positive constant
   term on `[m, ∞)`; a polynomial with no zero on `[m, b]` puts each of its roots `α ≤ b`
   below `m` (one sign of the expansion);
2. after `n` signs, `α` lies in the window `lo < α ≤ hi`, and a positivity certificate on
   that window gives `0 < f(α)`;
3. in an Archimedean `K`, once the window has both bounds, the cut of `α` by its windows is
   located. -/
theorem tarski_sign_decision_depth {K : Type*} [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] :
    (∀ {a b x : K} {n : ℕ} {c : ℕ → K}, a < b → a ≤ x → x ≤ b → (∀ i ≤ n, 0 ≤ c i) →
        0 < c 0 → 0 < c n → 0 < bernstein a b n c x) ∧
    (∀ {m x : K} {n : ℕ} {c : ℕ → K}, m ≤ x → (∀ i ≤ n, 0 ≤ c i) → 0 < c 0 →
        0 < taylorUp m n c x) ∧
    (∀ {p : K → K} {α m b : K}, p α = 0 → α ≤ b → (∀ x, m ≤ x → x ≤ b → p x ≠ 0) → α < m) ∧
    (∀ (α : K) (n : ℕ),
        ((follow α n).hasLo = true → (((follow α n).lo : ℚ) : K) < α) ∧
        ((follow α n).hasHi = true → α ≤ (((follow α n).hi : ℚ) : K))) ∧
    (∀ {α : K} {f : K → K} {n : ℕ}, (follow α n).hasLo = true → (follow α n).hasHi = true →
        (∀ x, (((follow α n).lo : ℚ) : K) ≤ x → x ≤ (((follow α n).hi : ℚ) : K) → 0 < f x) →
        0 < f α) ∧
    ([Archimedean K] → ∀ (α : K) {n : ℕ}, (follow α n).hasLo = true →
        (follow α n).hasHi = true → (gonshorCut α).Located) :=
  ⟨fun hab hax hxb hc h0 hn => bernstein_pos hab hax hxb hc h0 hn,
    fun hmx hc h0 => taylorUp_pos hmx hc h0,
    fun hα hαb hcert => lt_of_excluded hα hαb hcert,
    follow_window,
    fun hLo hHi hcert => pos_of_window hLo hHi hcert,
    @fun _ α _ hL hH => gonshorCut_located α hL hH⟩

end QOU.AppendixSurreals.TarskiSignDecisionDepth
