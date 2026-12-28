import QOU.PreTranscription.T2BringResolventResidue

/-!
# When the resolvent `1 / (1 - h qⁿ)` exists, and which values it takes

The norm of `1 - h qⁿ` to the vacuum ring decides whether the resolvent exists. Without an inverse, the truncated geometric series
gives a compatible system of inverses modulo the powers of `h`. The resolvents at different exponents are different values, so no
finite set contains them all.
-/

namespace QOU.BraidKnot.ResolventContext

open QOU.PreTranscription.T2BringResolventResidue
open QOU.PreTranscription.T2VacuumAetherHypothesisStrata
open QOU.PreTranscription.T2VacuumAetherHypothesisStrata.AetherExt

/-- The truncated geometric series `∑_{m ≤ M} aᵐ wᵐ`. -/
def moment {R : Type*} [CommRing R] (a w : R) (M : ℕ) : R := ∑ m ∈ Finset.range (M + 1), a ^ m * w ^ m

theorem moment_eq {R : Type*} [CommRing R] (a w : R) (M : ℕ) : (1 - w * a) * moment a w M = 1 - (w * a) ^ (M + 1) := by
  induction M with
  | zero => simp [moment]
  | succ M ih => rw [moment, Finset.sum_range_succ, ← moment, mul_add, ih]; ring

/-- No finite set contains the resolvents at all exponents `k (p - 1)`, for `p, k ≥ 2` coprime. -/
theorem infinitely_many {R : Type*} [CommRing R] {q qi : R} {F : ℕ → R} (hF : ∀ n, den q qi n * F n = 1)
    (h : ∀ a b : ℕ, (q - qi) * (q ^ a - q ^ b) = 0 → a = b) (T : Finset R) :
    ∃ p k : ℕ, 2 ≤ p ∧ 2 ≤ k ∧ Nat.Coprime p k ∧ F (k * (p - 1)) ∉ T := by
  by_contra c
  push_neg at c
  have m : ∀ j : ℕ, F (2 * j + 3) ∈ T := fun j => by
    have := c 2 (2 * j + 3) le_rfl (by omega) (by rw [Nat.coprime_two_left]; exact ⟨j + 1, by ring⟩)
    simpa using this
  have inj : Function.Injective fun j : ℕ => (⟨F (2 * j + 3), m j⟩ : T) := fun i j e => by
    have := h _ _ ((resolvent_eq_iff q qi (hF _) (hF _)).1 (congrArg Subtype.val e))
    omega
  exact not_injective_infinite_finite _ inj

/-- **Every item of the page.** `k` is a commutative ring with an element `δ`, and `q` and `q⁻¹` are the two roots of `x² - δx + 1` in
the aether ring over `k`. `h = q - q⁻¹`.

1. In every commutative ring an element `F` with `(1 - h qⁿ) F = 1` exists exactly when `1 - h qⁿ` is a unit, and it is then unique.
2. In the aether ring the product of `1 - h qⁿ` with its image under `q ↦ q⁻¹` is `1 - (δ² - 4)(1 + uₙ(δ))`, where
   `qⁿ - q⁻ⁿ = h uₙ(δ)`. So `1 - h qⁿ` is a unit, or a non-zero-divisor, exactly when this element of `k` is.
3. Over `ℤ[δ]` it is a non-zero-divisor and not a unit, for every `n`.
4. In every commutative ring `(1 - h qⁿ) ∑_{m ≤ M} (qⁿ)ᵐ hᵐ = 1 - (h qⁿ)^(M+1)`. The sums are compatible modulo the powers of `h` and
   are the unique inverses of `1 - h qⁿ` there, so they define its inverse in the `h`-adic tower.
5. Two resolvents agree exactly when `h (qᵃ - qᵇ) = 0`. If this happens only for `a = b`, then the resolvents at the exponents
   `k (p - 1)`, for `p, k ≥ 2` coprime, do not lie in a finite set. -/
theorem resolvent_context_every_item :
    (∀ {R : Type*} [CommRing R] (q qi : R) (n : ℕ), ((∃ F, den q qi n * F = 1) ↔ IsUnit (den q qi n)) ∧
      ∀ F G, den q qi n * F = 1 → den q qi n * G = 1 → F = G) ∧
    (∀ {k : Type*} [CommRing k] (δ : k) (n : ℕ), qRoot δ * qiRoot δ = 1 ∧ qRoot δ + qiRoot δ = ofBase k δ δ ∧
      qRoot δ ^ n - qiRoot δ ^ n = (qRoot δ - qiRoot δ) * ofBase k δ (chebU δ n) ∧
      deck k δ (qRoot δ) = qiRoot δ ∧
      den (qRoot δ) (qiRoot δ) n * deck k δ (den (qRoot δ) (qiRoot δ) n) = ofBase k δ (1 - (δ ^ 2 - 4) * (1 + chebU δ n)) ∧
      (IsUnit (den (qRoot δ) (qiRoot δ) n) ↔ IsUnit (1 - (δ ^ 2 - 4) * (1 + chebU δ n))) ∧
      ((∀ x, den (qRoot δ) (qiRoot δ) n * x = 0 → x = 0) ↔ ∀ c : k, (1 - (δ ^ 2 - 4) * (1 + chebU δ n)) * c = 0 → c = 0)) ∧
    (∀ n : ℕ, (∀ x, den (qRoot (Polynomial.X : Polynomial ℤ)) (qiRoot Polynomial.X) n * x = 0 → x = 0) ∧
      ¬ IsUnit (den (qRoot (Polynomial.X : Polynomial ℤ)) (qiRoot Polynomial.X) n)) ∧
    (∀ {R : Type*} [CommRing R] (q qi : R) (n M : ℕ),
      den q qi n * moment (q ^ n) (q - qi) M = 1 - ((q - qi) * q ^ n) ^ (M + 1) ∧
      (q - qi) ^ (M + 1) ∣ den q qi n * moment (q ^ n) (q - qi) M - 1 ∧
      (q - qi) ^ (M + 1) ∣ moment (q ^ n) (q - qi) (M + 1) - moment (q ^ n) (q - qi) M ∧
      ∀ G, (q - qi) ^ (M + 1) ∣ den q qi n * G - 1 → (q - qi) ^ (M + 1) ∣ G - moment (q ^ n) (q - qi) M) ∧
    ∀ {R : Type*} [CommRing R] (q qi : R) (F : ℕ → R), (∀ n, den q qi n * F n = 1) →
      (∀ a b, F a = F b ↔ (q - qi) * (q ^ a - q ^ b) = 0) ∧
      ((∀ a b : ℕ, (q - qi) * (q ^ a - q ^ b) = 0 → a = b) → ∀ T : Finset R,
        ∃ p k : ℕ, 2 ≤ p ∧ 2 ≤ k ∧ Nat.Coprime p k ∧ F (k * (p - 1)) ∉ T) := by
  refine ⟨fun q qi n => ⟨⟨fun ⟨F, h⟩ => isUnit_iff_exists_inv.2 ⟨F, h⟩, fun h => h.exists_right_inv⟩, fun F G h1 h2 => ?_⟩,
    fun δ n => ⟨q_mul_qi δ, q_add_qi δ, pow_sub_pow_eq δ n, by ext <;> simp [deck, qRoot, qiRoot], (norm_trace_denA δ n).1,
      (denA_unit_nzd δ n).1, (denA_unit_nzd δ n).2.1⟩, denA_universal, fun q qi n M => ?_,
    fun q qi F hF => ⟨fun a b => resolvent_eq_iff q qi (hF a) (hF b), infinitely_many hF⟩⟩
  · linear_combination G * h1 - F * h2
  · have e := moment_eq (q ^ n) (q - qi) M
    have d : (q - qi) ^ (M + 1) ∣ den q qi n * moment (q ^ n) (q - qi) M - 1 := by
      refine ⟨-(q ^ n) ^ (M + 1), ?_⟩
      show (1 - (q - qi) * q ^ n) * _ - 1 = _
      rw [e, mul_pow]; ring
    refine ⟨e, d, ⟨(q ^ n) ^ (M + 1), ?_⟩, fun G hG => ?_⟩
    · rw [moment, Finset.sum_range_succ, ← moment]; ring
    · have := (dvd_sub (hG.mul_left (moment (q ^ n) (q - qi) M)) (d.mul_left G))
      convert this using 1
      ring

end QOU.BraidKnot.ResolventContext
