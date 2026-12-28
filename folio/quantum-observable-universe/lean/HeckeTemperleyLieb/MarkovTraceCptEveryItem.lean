import HeckeTemperleyLieb.MarkovTraceSymmetries

/-! # CPT and the Markov trace: the whole statement -/

set_option autoImplicit false

namespace QOU.IwahoriHecke.MarkovTraceSymmetries

open QOU.IwahoriHecke.JonesNormalForm

/-- **CPT and the Markov trace, every item.** Let `s` satisfy the braid relations on `N` generators
with `s_i² = a s_i + 1`, and let `t` be a normalised Markov trace with parameter `z`. Let `s'`
satisfy them with `-a`, and let `t'` be a normalised Markov trace with parameter `z - a`. On braid
words `cpt` is reversal followed by the mirror; it gives the inverse. (1) `t (cpt w) = t' w` for every
word `w`, and for `a = q - qi` the data are those with `q` and `qi` exchanged. (2) If `μ` is a unit
with `μ² z = z - a`, then `μ^e(cpt w) t (cpt w) = μ^(-e(w)) t' w`, and `μ⁻¹` normalises `(-a, z - a)`
with the same loop value `μ z`. -/
theorem cpt_every_item {R : Type*} [CommRing R] {N : ℕ} {a : R} {A : Type*} [Ring A] [Algebra R A]
    {s : ℕ → A} (hs : HeckeFamily N a 1 s) (z : R) (t : A →ₗ[R] R)
    (ht1 : t 1 = 1) (hcyc : ∀ x y : A, t (x * y) = t (y * x))
    (hmark : ∀ k, k < N → ∀ x ∈ Algebra.adjoin R (s '' Set.Iio k), t (x * s k) = z * t x)
    {B : Type*} [Ring B] [Algebra R B] {s' : ℕ → B} (hs' : HeckeFamily N (-a) 1 s')
    (t' : B →ₗ[R] R) (ht1' : t' 1 = 1) (hcyc' : ∀ x y : B, t' (x * y) = t' (y * x))
    (hmark' : ∀ k, k < N → ∀ x ∈ Algebra.adjoin R (s' '' Set.Iio k),
      t' (x * s' k) = (z - a) * t' x) :
    ((∀ w : List (Fin N × Bool), evalWord (stdα a) stdβ s w * evalWord (stdα a) stdβ s (cpt w) = 1) ∧
      (∀ w : List (Fin N × Bool), t (evalWord (stdα a) stdβ s (cpt w)) = t' (evalWord (stdα (-a)) stdβ s' w)) ∧
      ∀ q qi : R, a = q - qi → -a = qi - q) ∧
    ∀ μ : Rˣ, (μ : R) ^ 2 * z = z - a →
      (∀ w : List (Fin N × Bool), ((μ ^ writhe (cpt w) : Rˣ) : R) * t (evalWord (stdα a) stdβ s (cpt w))
        = ((μ ^ (-writhe w) : Rˣ) : R) * t' (evalWord (stdα (-a)) stdβ s' w)) ∧
      ((μ⁻¹ : Rˣ) : R) ^ 2 * (z - a) = (z - a) - -a ∧ ((μ⁻¹ : Rˣ) : R) * (z - a) = μ * z := by
  refine ⟨⟨fun w => ?_, qcpt_law hs z t ht1 hcyc hmark hs' t' ht1' hcyc' hmark',
    fun q qi h => by rw [h]; ring⟩, fun μ hμ => ⟨fun w => ?_, ?_⟩⟩
  · induction w with
    | nil => simp [cpt, mirror]
    | cons p w ih =>
      have hc : cpt (p :: w) = cpt w ++ [(p.1, !p.2)] := by simp [cpt, mirror]
      have hl : letter (stdα a) stdβ s p * letter (stdα a) stdβ s (p.1, !p.2) = 1 := by
        obtain ⟨i, e⟩ := p
        have h1 := mul_inv_gen hs i.2
        have h2 := inv_mul_gen hs i.2
        cases e
        · simpa [letter, stdα, stdβ, invFamily, sub_eq_add_neg, add_comm] using h2
        · simpa [letter, stdα, stdβ, invFamily, sub_eq_add_neg, add_comm] using h1
      rw [hc, evalWord_append, evalWord_cons, evalWord_cons, evalWord_nil, mul_one, mul_assoc,
        ← mul_assoc (evalWord _ _ _ w), ih, one_mul, hl]
  · rw [zpow_neg, ← inv_zpow]
    exact normalised_qcpt_law hs z t ht1 hcyc hmark hs' t' ht1' hcyc' hmark' μ w
  · have := isNormaliser_inv (a := a) (z := z) (μ := μ) (by rw [IsNormaliser, ← sq]; exact hμ)
    exact ⟨by rw [sq]; exact this.1, this.2⟩

end QOU.IwahoriHecke.MarkovTraceSymmetries
