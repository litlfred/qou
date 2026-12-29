import QOU.Transcendental.MathlibExt.CompactGroupCharacter
import QOU.Transcendental.Representations.SU2Group.ClebschGordan
import QOU.Transcendental.Representations.SU2Group.SpinRepContinuous

/-!
# The mass of a function on `SU(2)`: every item

The mass of a function `ϱ` on `SU(2)` is its average over the left translates, averaged again:
`∫ (∫ ϱ(x y) dμ(x)) dμ(y)`. It is the Haar average of `ϱ`. For a character it is the dimension of the space of invariant vectors.

*Proof.* Haar measure is invariant under right translation, so the inner integral is a constant. `V_{n/2}` is irreducible, and for
`n ≥ 1` it is not trivial, so it has no invariant vector. By Clebsch–Gordan `χ_m χ_n` is the sum of the characters `χ_{m+n-2k}` with
`k ≤ min(m, n)`, and `χ_0` occurs exactly for `m = n`, once. ∎

Archimedean step: T3 `mass_every_item`
-/

set_option autoImplicit false

open MeasureTheory TensorProduct

namespace QOU.SU2

universe v

/-- **The mass on `SU(2)`, every item.** `χ n` is the character of `V_{n/2}`, the representation of spin `n/2` and dimension `n + 1`. -/
theorem mass_every_item [MeasurableSpace SU₂] [BorelSpace SU₂] (μ : Measure SU₂) [μ.IsHaarMeasure] [IsProbabilityMeasure μ]
    (χ : ℕ → SU₂ → ℂ) (hχ : ∀ n u, χ n u = LinearMap.trace ℂ (Fin (n + 1) → ℂ) (spinRep n u)) :
    -- the average over left translations is constant, and averaging again changes nothing
    (∀ (ϱ : SU₂ → ℂ) (y : SU₂), ∫ x, ϱ (x * y) ∂μ = ∫ x, ϱ x ∂μ) ∧
    (∀ ϱ : SU₂ → ℂ, ∫ y, ∫ x, ϱ (x * y) ∂μ ∂μ = ∫ x, ϱ x ∂μ) ∧
    -- the characters
    (∀ n, ∫ y, ∫ x, χ n (x * y) ∂μ ∂μ = if n = 0 then 1 else 0) ∧
    -- every continuous representation of finite dimension
    (∀ (W : Type v) [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W] (π : Representation ℂ SU₂ W),
      (∀ (φ : Module.Dual ℂ W) (w : W), Continuous fun u => φ (π u w)) →
        ∫ y, ∫ x, LinearMap.trace ℂ W (π (x * y)) ∂μ ∂μ = Module.finrank ℂ π.invariants) ∧
    -- products of two characters; `V_{1/2} ⊗ V_{1/2}` is the case `m = n = 1`
    ∀ m n, (∀ u, χ m u * χ n u = ∑ k : Fin (min m n + 1), χ (m + n - 2 * k.val) u) ∧
      ∫ y, ∫ x, χ m (x * y) * χ n (x * y) ∂μ ∂μ = if m = n then 1 else 0 := by
  have cv := (QOU.MathlibExt.CompactGroupCharacter.haar_character.{0, v} μ).2
  obtain ⟨r, c⟩ := QOU.MathlibExt.CompactGroupCharacter.haar_character.{0, 0} μ
  have r' : ∀ ϱ : SU₂ → ℂ, ∫ y, ∫ x, ϱ (x * y) ∂μ ∂μ = ∫ x, ϱ x ∂μ := fun ϱ => by simp only [r ϱ]; simp
  have cont : ∀ (n : ℕ) (φ : Module.Dual ℂ (Fin (n + 1) → ℂ)) (w), Continuous fun u => φ (spinRep n u w) := fun n φ w =>
    φ.continuous_of_finiteDimensional.comp (spinRep_continuous n w)
  have χc : ∀ n, Continuous (χ n) := fun n => by
    have : χ n = ∑ i, MathlibExt.MeanCharacter.coef (spinRep n) ((Pi.basisFun ℂ _).coord i) (Pi.basisFun ℂ _ i) := by
      rw [← MathlibExt.MeanCharacter.char_eq_sum]; exact funext (hχ n)
    rw [this, show (∑ i, MathlibExt.MeanCharacter.coef (spinRep n) ((Pi.basisFun ℂ _).coord i) (Pi.basisFun ℂ _ i)) = fun u =>
      ∑ i, (Pi.basisFun ℂ (Fin (n + 1))).coord i (spinRep n u (Pi.basisFun ℂ _ i)) from funext fun u => Finset.sum_apply ..]
    exact continuous_finset_sum _ fun i _ => cont n _ _
  have one : ∀ n, ∫ x, χ n x ∂μ = if n = 0 then 1 else 0 := fun n => by
    simp only [hχ]
    rw [c _ (spinRep n) (cont n)]
    split_ifs with h
    · subst h
      have : (spinRep 0).invariants = ⊤ := top_unique fun v _ u => funext fun i => by
        obtain rfl : i = 0 := Fin.ext (by omega)
        exact (SL2.repV_zero 0 (toSL2 u) v).trans (by rw [SL2.form_apply]; simp)
      rw [this, finrank_top]; simp
    · rw [MathlibExt.MeanCharacter.invariants_eq_bot _ ((clebsch_gordan n n).1 n) ?_, finrank_bot, Nat.cast_zero]
      by_contra hne
      push_neg at hne
      have := (clebsch_gordan n n).1 n (ℂ ∙ (Pi.single 0 1 : Fin (n + 1) → ℂ)) fun u v hv => by rw [hne]; exact hv
      rcases this with h0 | h0
      · rw [Submodule.span_singleton_eq_bot] at h0
        simpa using congrFun h0 0
      · have h1 := finrank_span_singleton (K := ℂ) (v := (Pi.single 0 1 : Fin (n + 1) → ℂ))
          fun e => by simpa using congrFun e 0
        rw [h0, finrank_top] at h1
        simp at h1
        exact h h1
  have prod : ∀ m n u, χ m u * χ n u = ∑ k : Fin (min m n + 1), χ (m + n - 2 * k.val) u := fun m n u => by
    obtain ⟨Φ, hΦ⟩ := (clebsch_gordan m n).2.1
    have e : (spinRep m).tprod (spinRep n) u = Φ.conj (LinearMap.pi fun k => spinRep (m + n - 2 * k.val) u ∘ₗ LinearMap.proj k) :=
      LinearMap.ext fun y => by
        rw [LinearEquiv.conj_apply_apply]
        refine Eq.trans ?_ (hΦ u (Φ.symm y)).symm
        rw [Φ.apply_symm_apply]
    simp only [hχ]
    rw [← LinearMap.trace_tensorProduct', ← MathlibExt.MeanCharacter.trace_pi, ← LinearMap.trace_conj' _ Φ, ← e]
    rfl
  refine ⟨r, r', fun n => by rw [r', one], fun W _ _ _ π hπ => by rw [r' fun u => LinearMap.trace ℂ W (π u)]; exact cv W π hπ,
    fun m n => ⟨prod m n, ?_⟩⟩
  rw [r' fun u => χ m u * χ n u]
  simp only [prod m n]
  rw [integral_finset_sum _ fun k _ => Continuous.integrable_of_hasCompactSupport (χc _) (HasCompactSupport.of_compactSpace _)]
  simp only [one]
  split_ifs with h
  · subst h
    rw [Finset.sum_eq_single (⟨m, by omega⟩ : Fin (min m m + 1))]
    · rw [if_pos (by simp only []; omega)]
    · intro k _ hk
      have := k.2
      rw [if_neg]
      intro e; exact hk (Fin.ext (by simp only []; omega))
    · simp
  · refine Finset.sum_eq_zero fun k _ => if_neg ?_
    have := k.2
    omega

end QOU.SU2
