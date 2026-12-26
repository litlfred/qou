import QOU.BringsSurface.ReyesCaroccaWeierstrass
import Mathlib.Geometry.Manifold.MFDeriv.SpecificFunctions

/-!
# Theorem 2 of Reyes-Carocca needs the true dimensions `ℓ(nP)`

`ReyesCaroccaThm2 T` is stated for any `T : WeierstrassTheory`, and `T.ell` is a free function with
the listed properties. These properties do not determine `ℓ(nP)`. Take a surface `X₀` of genus `3`
and a set `S` of `24` points on which `Aut(X₀)` acts transitively. Give the points of `S` the gaps
`1, 2, 4` and all other points the gaps `1, 2, 3` (`respread`). All the properties still hold, and
now the points of `S` are the Weierstrass points and are simple. If `X₀` is not one of the curves
`𝒞_t` of the theorem, the statement is false for this theory (`not_reyesCaroccaThm2`).

Such a surface exists: the hyperelliptic curve `y² = x⁸ + 14x⁴ + 1`, whose `48` automorphisms have
an orbit of `24` points over the midpoints of the edges of the cube. That curve is not used in the
proof. A proof of Theorem 2 must therefore define `ℓ(nP)` by meromorphic functions.
-/

set_option autoImplicit false

namespace QOU.BringsSurface.ReyesCaroccaWeierstrass

open MvPolynomial

/-- Dimensions with the gaps `1, 2, 4`. -/
def ellSimple (n : ℕ) : ℕ := if n ≤ 2 then 1 else if n ≤ 4 then 2 else n - 2

/-- Dimensions with the gaps `1, 2, 3`. -/
def ellPlain (n : ℕ) : ℕ := if n ≤ 3 then 1 else n - 2

lemma weight_simple : weightOf 3 ellSimple = 1 := by decide

lemma weight_plain : weightOf 3 ellPlain = 0 := by decide

lemma IsBiholomorphism.symm {X Y : CompactRiemannSurface} {φ : X.X ≃ₜ Y.X}
    (h : IsBiholomorphism φ) : IsBiholomorphism φ.symm := ⟨h.2, h.1⟩

lemma IsBiholomorphism.trans {X Y Z : CompactRiemannSurface} {φ : X.X ≃ₜ Y.X} {ψ : Y.X ≃ₜ Z.X}
    (h : IsBiholomorphism φ) (k : IsBiholomorphism ψ) : IsBiholomorphism (φ.trans ψ) :=
  ⟨k.1.comp h.1, h.2.comp k.2⟩

lemma IsBiholomorphism.refl (X : CompactRiemannSurface) :
    IsBiholomorphism (Homeomorph.refl X.X) :=
  ⟨fun _ => mdifferentiableAt_id, fun _ => mdifferentiableAt_id⟩

variable (T : WeierstrassTheory) (X₀ : CompactRiemannSurface) (S : Set X₀.X)

/-- The points that some biholomorphism to `X₀` sends into `S`. -/
def Marked (X : CompactRiemannSurface) (P : X.X) : Prop :=
  ∃ φ : X.X ≃ₜ X₀.X, IsBiholomorphism φ ∧ φ P ∈ S

variable {X₀ S}

lemma marked_iso {X Y : CompactRiemannSurface} {φ : X.X ≃ₜ Y.X} (h : IsBiholomorphism φ)
    (P : X.X) : Marked X₀ S Y (φ P) ↔ Marked X₀ S X P := by
  constructor
  · rintro ⟨ψ, hψ, hP⟩
    exact ⟨φ.trans ψ, h.trans hψ, hP⟩
  · rintro ⟨ψ, hψ, hP⟩
    exact ⟨φ.symm.trans ψ, h.symm.trans hψ, by simpa using hP⟩

/-- When `S` is stable under `Aut(X₀)`, one biholomorphism decides which points are marked. -/
lemma marked_iff (hS : ∀ φ : X₀.X ≃ₜ X₀.X, IsBiholomorphism φ → ∀ P ∈ S, φ P ∈ S)
    {X : CompactRiemannSurface} {ψ : X.X ≃ₜ X₀.X} (hψ : IsBiholomorphism ψ) (P : X.X) :
    Marked X₀ S X P ↔ ψ P ∈ S := by
  refine ⟨?_, fun h => ⟨ψ, hψ, h⟩⟩
  rintro ⟨φ, hφ, hP⟩
  simpa using hS (φ.symm.trans ψ) (hφ.symm.trans hψ) _ hP

variable (X₀ S)

/- Which surfaces are biholomorphic to `X₀`, and which points are marked, are taken as decidable
hypotheses rather than decided by classical logic. -/
variable [∀ X : CompactRiemannSurface, Decidable (Biholomorphic X X₀)]
  [∀ (X : CompactRiemannSurface) (P : X.X), Decidable (Marked X₀ S X P)]

/-- The new dimensions: changed only on surfaces biholomorphic to `X₀`. -/
noncomputable def newEll (X : CompactRiemannSurface) (P : X.X) (n : ℕ) : ℕ :=
  if Biholomorphic X X₀ then (if Marked X₀ S X P then ellSimple n else ellPlain n)
  else T.ell X P n

variable {X₀ S}

lemma newEll_marked {X : CompactRiemannSurface} (h : Biholomorphic X X₀) {P : X.X}
    (hP : Marked X₀ S X P) : newEll T X₀ S X P = ellSimple := by
  funext n; rw [newEll, if_pos h, if_pos hP]

lemma newEll_unmarked {X : CompactRiemannSurface} (h : Biholomorphic X X₀) {P : X.X}
    (hP : ¬ Marked X₀ S X P) : newEll T X₀ S X P = ellPlain := by
  funext n; rw [newEll, if_pos h, if_neg hP]

lemma newEll_other {X : CompactRiemannSurface} (h : ¬ Biholomorphic X X₀) (P : X.X) :
    newEll T X₀ S X P = T.ell X P := by
  funext n; rw [newEll, if_neg h]

lemma newEll_cases (X : CompactRiemannSurface) (P : X.X) :
    (Biholomorphic X X₀ ∧ (newEll T X₀ S X P = ellSimple ∨ newEll T X₀ S X P = ellPlain)) ∨
      newEll T X₀ S X P = T.ell X P := by
  by_cases h : Biholomorphic X X₀
  · by_cases hP : Marked X₀ S X P
    · exact Or.inl ⟨h, Or.inl (newEll_marked T h hP)⟩
    · exact Or.inl ⟨h, Or.inr (newEll_unmarked T h hP)⟩
  · exact Or.inr (newEll_other T h P)

/-- The points of non-zero weight on a surface biholomorphic to `X₀` are the marked points. -/
lemma newWeight_ne_zero (hg : T.genus X₀ = 3) {X : CompactRiemannSurface}
    (h : Biholomorphic X X₀) (P : X.X) :
    weightOf (T.genus X) (newEll T X₀ S X P) ≠ 0 ↔ Marked X₀ S X P := by
  rw [T.genus_iso X X₀ h, hg]
  by_cases hP : Marked X₀ S X P
  · simp [newEll_marked T h hP, weight_simple, hP]
  · simp [newEll_unmarked T h hP, weight_plain, hP]

omit [∀ X : CompactRiemannSurface, Decidable (Biholomorphic X X₀)] in
lemma biholomorphic_congr {X Y : CompactRiemannSurface} {φ : X.X ≃ₜ Y.X}
    (h : IsBiholomorphism φ) : Biholomorphic Y X₀ ↔ Biholomorphic X X₀ :=
  ⟨fun ⟨ψ, hψ⟩ => ⟨φ.trans ψ, h.trans hψ⟩, fun ⟨ψ, hψ⟩ => ⟨φ.symm.trans ψ, h.symm.trans hψ⟩⟩

lemma newWeierstrass_finite (hg : T.genus X₀ = 3) (hf : S.Finite)
    (hS : ∀ φ : X₀.X ≃ₜ X₀.X, IsBiholomorphism φ → ∀ P ∈ S, φ P ∈ S) (X : CompactRiemannSurface) :
    {P : X.X | weightOf (T.genus X) (newEll T X₀ S X P) ≠ 0}.Finite := by
  by_cases h : Biholomorphic X X₀
  · obtain ⟨ψ, hψ⟩ := id h
    refine (hf.preimage ψ.injective.injOn).subset fun P hP => ?_
    exact (marked_iff hS hψ P).1 ((newWeight_ne_zero T hg h P).1 hP)
  · simpa only [newEll_other T h] using T.weierstrass_finite X

/-- **The theory with the gaps `1, 2, 4` on `S`.** -/
noncomputable def respread (hg : T.genus X₀ = 3) (hf : S.Finite) (hc : S.ncard = 24)
    (hS : ∀ φ : X₀.X ≃ₜ X₀.X, IsBiholomorphism φ → ∀ P ∈ S, φ P ∈ S) : WeierstrassTheory :=
  { T with
    ell := newEll T X₀ S
    ell_zero := fun X P => by
      rcases newEll_cases (S := S) (X₀ := X₀) T X P with ⟨-, h | h⟩ | h <;> rw [h]
      · rfl
      · rfl
      · exact T.ell_zero X P
    ell_mono := fun X P n => by
      rcases newEll_cases (S := S) (X₀ := X₀) T X P with ⟨-, h | h⟩ | h <;> rw [h]
      · unfold ellSimple; split_ifs <;> omega
      · unfold ellPlain; split_ifs <;> omega
      · exact T.ell_mono X P n
    ell_step := fun X P n => by
      rcases newEll_cases (S := S) (X₀ := X₀) T X P with ⟨-, h | h⟩ | h <;> rw [h]
      · unfold ellSimple; split_ifs <;> omega
      · unfold ellPlain; split_ifs <;> omega
      · exact T.ell_step X P n
    ell_one := fun X P h1 => by
      rcases newEll_cases (S := S) (X₀ := X₀) T X P with ⟨-, h | h⟩ | h <;> rw [h]
      · rfl
      · rfl
      · exact T.ell_one X P h1
    riemannRoch := fun X P n hn => by
      rcases newEll_cases (S := S) (X₀ := X₀) T X P with ⟨hb, h | h⟩ | h <;> rw [h]
      · rw [T.genus_iso X X₀ hb, hg] at hn ⊢
        unfold ellSimple; split_ifs <;> omega
      · rw [T.genus_iso X X₀ hb, hg] at hn ⊢
        unfold ellPlain; split_ifs <;> omega
      · exact T.riemannRoch X P n hn
    ell_iso := fun X Y φ hφ P n => by
      by_cases h : Biholomorphic X X₀
      · have h' := (biholomorphic_congr hφ).2 h
        by_cases hP : Marked X₀ S X P
        · rw [newEll_marked T h hP, newEll_marked T h' ((marked_iso hφ P).2 hP)]
        · rw [newEll_unmarked T h hP,
            newEll_unmarked T h' (fun hc => hP ((marked_iso hφ P).1 hc))]
      · have h' : ¬ Biholomorphic Y X₀ := fun hc => h ((biholomorphic_congr hφ).1 hc)
        rw [newEll_other T h, newEll_other T h']
        exact T.ell_iso X Y φ hφ P n
    weierstrass_finite := newWeierstrass_finite T hg hf hS
    total_weight := fun X h2 => by
      by_cases h : Biholomorphic X X₀
      · obtain ⟨ψ, hψ⟩ := id h
        have hone : ∀ P ∈ (newWeierstrass_finite T hg hf hS X).toFinset,
            weightOf (T.genus X) (newEll T X₀ S X P) = 1 := fun P hP => by
          have hm := (newWeight_ne_zero T hg h P).1 (by simpa using hP)
          rw [newEll_marked T h hm, T.genus_iso X X₀ h, hg, weight_simple]
        rw [Finset.sum_congr rfl hone, ← Finset.card_eq_sum_ones,
          ← Set.ncard_eq_toFinset_card _ (newWeierstrass_finite T hg hf hS X)]
        have hset : {P : X.X | weightOf (T.genus X) (newEll T X₀ S X P) ≠ 0} = ψ ⁻¹' S := by
          ext P
          exact (newWeight_ne_zero T hg h P).trans (marked_iff hS hψ P)
        rw [hset, Set.ncard_preimage_of_injective_subset_range ψ.injective
          (fun y _ => ψ.surjective y), hc, T.genus_iso X X₀ h, hg]
      · simp only [newEll_other T h]
        exact T.total_weight X h2 }

/-- **The statement fails for some theory.** `X₀` has genus `3` and is none of the curves of the
theorem, and `S` is an orbit of `24` points of its automorphism group. -/
theorem not_reyesCaroccaThm2 (hg : T.genus X₀ = 3) (hf : S.Finite) (hc : S.ncard = 24)
    (hS : ∀ φ : X₀.X ≃ₜ X₀.X, IsBiholomorphism φ → ∀ P ∈ S, φ P ∈ S)
    (ht : ∀ P ∈ S, ∀ Q ∈ S, ∃ φ : X₀.X ≃ₜ X₀.X, IsBiholomorphism φ ∧ φ P = Q)
    (hX : ∀ t : ℂ, KKAdmissible t → t ≠ 0 → t ≠ 3 → ¬ T.cutOut X₀ 2 {kkQuartic t}) :
    ¬ ∀ T' : WeierstrassTheory, ReyesCaroccaThm2 T' := by
  intro hall
  have hb : Biholomorphic X₀ X₀ := ⟨_, IsBiholomorphism.refl X₀⟩
  have hW : ∀ P, (respread T hg hf hc hS).IsWeierstrass X₀ P → P ∈ S := fun P hP =>
    (marked_iff hS (IsBiholomorphism.refl X₀) P).1 ((newWeight_ne_zero T hg hb P).1 hP)
  have hg' : (respread T hg hf hc hS).genus X₀ = 3 := hg
  have key := (hall (respread T hg hf hc hS) X₀ (by rw [hg']; norm_num)).1
    ⟨fun P Q hP hQ => ht P (hW P hP) Q (hW Q hQ), fun P hP => by
      have hm := (newWeight_ne_zero T hg hb P).1 hP
      change weightOf (T.genus X₀) (newEll T X₀ S X₀ P) = 1
      rw [newEll_marked T hb hm, hg, weight_simple]⟩
  rcases key with ⟨h4, -⟩ | ⟨-, t, h1, h2, h3, h4⟩
  · rw [hg'] at h4; omega
  · exact hX t h1 h2 h3 h4

end QOU.BringsSurface.ReyesCaroccaWeierstrass
