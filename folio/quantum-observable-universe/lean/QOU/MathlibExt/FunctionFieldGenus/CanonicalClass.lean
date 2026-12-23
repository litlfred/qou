import QOU.MathlibExt.CurveZeta.EffectiveClass

/-!
# Divisors of canonical degree

With `k` algebraically closed in `F`, of genus `g`, and `W` a canonical divisor:

* an effective divisor of degree `0` is `0`, and a divisor of degree `0` with a nonzero
  section `h` is the divisor of `h`;
* a divisor `D` of degree `2g - 2` with `l(D) ≥ g` is canonical: `D + (poles of h) = W`
  for some `h ≠ 0`, and `l(D) = g`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain Polynomial

namespace RiemannRoch

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F]
variable {R₁ : Type*} [CommRing R₁] [IsDedekindDomain R₁] [Algebra R₁ F] [IsFractionRing R₁ F]
  [Algebra k R₁] [IsScalarTower k R₁ F]
variable {R₂ : Type*} [CommRing R₂] [IsDedekindDomain R₂] [Algebra R₂ F] [IsFractionRing R₂ F]
  [Algebra k R₂] [IsScalarTower k R₂ F]
variable [∀ v : HeightOneSpectrum R₁, FiniteDimensional k (R₁ ⧸ v.asIdeal)]
  [∀ v : HeightOneSpectrum R₂, FiniteDimensional k (R₂ ⧸ v.asIdeal)]

theorem eq_zero_of_deg_eq_zero {E : Divisor R₁ R₂} (h : 0 ≤ E) (hE : deg k E = 0) : E = 0 := by
  by_contra h0
  have := deg_pos (k := k) h h0
  omega

/-- A divisor of degree `0` with a nonzero section `h` is the divisor of `h`. -/
theorem eq_pdiv_of_deg_eq_zero {E : Divisor R₁ R₂} (hE : deg k E = 0)
    (hpd : ∀ f : F, f ≠ 0 → deg k (pdiv R₁ R₂ f) = 0) {h : F} (h0 : h ≠ 0)
    (hh : h ∈ L k F E) : E = pdiv R₁ R₂ h := by
  have hle := (mem_L_iff h0).1 hh
  have h1 : (0 : Divisor R₁ R₂) ≤ E - pdiv R₁ R₂ h :=
    ⟨fun v => sub_nonneg.2 (hle.1 v), fun v => sub_nonneg.2 (hle.2 v)⟩
  have h2 : deg k (E - pdiv R₁ R₂ h) = 0 := by
    have e := deg_add (k := k) (E - pdiv R₁ R₂ h) (pdiv R₁ R₂ h)
    rw [sub_add_cancel, hpd h h0] at e
    omega
  exact (sub_eq_zero.1 (eq_zero_of_deg_eq_zero h1 h2))

/-- **A divisor of canonical degree with enough sections is canonical.** -/
theorem canonical_of_finrank (g : ℤ) {W : Divisor R₁ R₂}
    (hRR : ∀ D : Divisor R₁ R₂, (Module.finrank k (L k F D) : ℤ) -
      Module.finrank k (L k F (W - D)) = deg k D + 1 - g)
    (hW : deg k W = 2 * g - 2) (hpd : ∀ f : F, f ≠ 0 → deg k (pdiv R₁ R₂ f) = 0)
    {D : Divisor R₁ R₂} (hD : deg k D = 2 * g - 2) (hl : g ≤ Module.finrank k (L k F D)) :
    ∃ h : F, h ≠ 0 ∧ D + pdiv R₁ R₂ h = W ∧
      (Module.finrank k (L k F D) : ℤ) = Module.finrank k (L k F W) := by
  have hR := hRR D
  have hpos : 0 < Module.finrank k (L k F (W - D)) := by omega
  have hne : L k F (W - D) ≠ ⊥ := fun hb => by rw [hb, finrank_bot] at hpos; omega
  obtain ⟨h, hh, h0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hne
  have hdeg : deg k (W - D) = 0 := by
    have e := deg_add (k := k) (W - D) D
    rw [sub_add_cancel] at e
    omega
  have hE := eq_pdiv_of_deg_eq_zero hdeg hpd h0 hh
  have hDW : D + pdiv R₁ R₂ h = W := by rw [← hE]; abel
  refine ⟨h, h0, hDW, ?_⟩
  rw [← hDW, finrank_L_pdiv D h0]

end RiemannRoch

namespace RiemannRoch

variable (k : Type*) [Field k] (F : Type*) [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- **The canonical class.**  With `k` algebraically closed in `F`, there is a canonical
divisor `W`, and every divisor of degree `2g - 2` with `l(D) ≥ g` is `W` minus a principal
divisor, with `l(D) = g`. -/
theorem canonical_class (hk : ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F)) :
    ∃ W : Divisor (chart₁ k F) (chart₂ k F),
      (∀ D : Divisor (chart₁ k F) (chart₂ k F),
        (Module.finrank k (L k F D) : ℤ) - Module.finrank k (L k F (W - D)) =
          deg k D + 1 - genus k F) ∧
      deg k W = 2 * genus k F - 2 ∧ Module.finrank k (L k F W) = genus k F ∧
      ∀ D : Divisor (chart₁ k F) (chart₂ k F), deg k D = 2 * genus k F - 2 →
        genus k F ≤ Module.finrank k (L k F D) →
        ∃ h : F, h ≠ 0 ∧ D + pdiv (chart₁ k F) (chart₂ k F) h = W ∧
          Module.finrank k (L k F D) = genus k F := by
  obtain ⟨W, hRR, hW, hlW⟩ := riemannRoch k F hk
  refine ⟨W, hRR, hW, hlW, fun D hD hl => ?_⟩
  obtain ⟨h, h0, hDW, hf⟩ := canonical_of_finrank (genus k F : ℤ) hRR hW
    (fun f hf => deg_pdiv k F hf) hD (by exact_mod_cast hl)
  exact ⟨h, h0, hDW, by rw [hlW] at hf; exact_mod_cast hf⟩

end RiemannRoch
