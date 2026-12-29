import QOU.Transcendental.MathlibExt.FlagLabels

/-!
# The sum over the flags from cochains at representatives of the cone points

The cochains of `sum_flags_labels` at a cone point `c` are obtained by transport from a representative of the orbit of `c`. So they are only needed at
the representatives, where they are invariant under the stabilizer up to a term.

Archimedean step: T1 sum_flags_orbits
-/

set_option autoImplicit false

namespace MathlibExt.FlagCycle

open Finsupp Metric MathlibExt.Smearing MathlibExt.FreshCone MathlibExt.ConeSubdivisionChains

/-- **The sum over the flags**, from cochains at the representatives `b i` of the cone points. The cone point `c` is `t c • b (o c)`. -/
theorem sum_flags_orbits {Γ Y S F A J : Type} {G : Type*} [Group Γ] [PseudoMetricSpace Y] [MulAction Γ Y] [IsIsometricSMul Γ Y] [MulAction Γ S]
    [MulAction Γ A] [Fintype F] [DecidableEq F] [AddCommGroup G] (s : Straight Γ Y) (hfree : ∀ (g : Γ) (y : Y), g • y = y → g = 1) {e : A → Y}
    (he : Function.Injective e) (heg : ∀ (g : Γ) a, e (g • a) = g • e a) {b : J → S} {o : S → J} {t : S → Γ} (ho : ∀ (g : Γ) c, o (g • c) = o c)
    (ht : ∀ c, t c • b (o c) = c) {ε : F → ℤ} {v : F → S} {p q : F → Fin 3 → A}
    (h : Flags Γ ε v (fun x => e ∘ p x) fun x => e ∘ q x) (hp : ∀ x, Function.Injective (p x)) (hε : ∀ x, ε x = 1 ∨ ε x = -1) {γ : F → Γ}
    (hv : ∀ x, v (h.r 3 x) = γ x • v x) (hq : ∀ x j, j ≠ 2 → q (h.r 3 x) j = γ x • q x j) {I : (Fin 4 → A) → G} {K : J → (Fin 3 → A) → G}
    {Λ : (Fin 3 → A) → G} {Λ' : J → (Fin 2 → A) → G} {Ψ : J → Γ → A → G}
    (hI : ∀ u : Fin 5 → A, Function.Injective u → ∑ j : Fin 5, ((-1 : ℤ) ^ (j : ℕ)) • I (u ∘ j.succAbove) = 0) (hIi : ∀ (g : Γ) u, I (g • u) = I u)
    (hK : ∀ i (u : Fin 4 → A), Function.Injective u → ∑ j : Fin 4, ((-1 : ℤ) ^ (j : ℕ)) • K i (u ∘ j.succAbove) = I u)
    (hKi : ∀ i (g : Γ), g • b i = b i → ∀ u, K i (g • u) = K i u) (hΛ : ∀ (g : Γ) u, Λ (g • u) = Λ u)
    {P : Y → ℝ → Prop} (hP : ∀ y, ∃ r, 0 < r ∧ P y r) (hPg : ∀ (g : Γ) y r, P y r → P (g • y) r)
    (hd : ∀ y r, 0 < r → {a | dist (e a) y < r}.Infinite) {N : J → Set Y} (hN : ∀ i, IsOpen (N i))
    (hV : ∀ y r, P y r → ∀ w : Fin 4 → A, Function.Injective w → (∀ j, dist (e (w j)) y < r) → I w = ∑ j : Fin 4, ((-1 : ℤ) ^ (j : ℕ)) • Λ (w ∘ j.succAbove))
    (hW : ∀ y r, P y r → ∀ i, (ball y r ∩ N i).Nonempty → ∀ w : Fin 3 → A, Function.Injective w → (∀ j, dist (e (w j)) y < r) →
      K i w = Λ w - ∑ j : Fin 3, ((-1 : ℤ) ^ (j : ℕ)) • Λ' i (w ∘ j.succAbove))
    (hqN : ∀ x u, s.S 2 (e ∘ q x) u ∈ (fun y => (t (v x))⁻¹ • y) ⁻¹' N (o (v x)))
    (hΨ : ∀ y r, P y r → ∀ i, (ball y r ∩ N i).Nonempty → ∀ g : Γ, g • b i = b i → ∀ w : Fin 2 → A, Function.Injective w → (∀ j, dist (e (w j)) y < r) →
      Λ' i (g • w) - Λ' i w = Ψ i g (w 1) - Ψ i g (w 0)) :
    ∑ x, ε x • K (o (v x)) ((t (v x))⁻¹ • p x) = ∑ x ∈ Finset.univ.filter (ε · = 1),
      (Ψ (o (v x)) ((t (γ x • v x))⁻¹ * γ x * t (v x)) ((t (v x))⁻¹ • q x 1) - Ψ (o (v x)) ((t (γ x • v x))⁻¹ * γ x * t (v x)) ((t (v x))⁻¹ • q x 0)) := by
  -- the difference of two representatives is in the stabilizer
  have hst : ∀ (g : Γ) c, ((t (g • c))⁻¹ * g * t c) • b (o c) = b (o c) := fun g c => by
    have h1 := ht (g • c)
    rw [ho] at h1
    rw [mul_smul, mul_smul, ht, inv_smul_eq_iff, h1]
  have inj : ∀ {n : ℕ} (g : Γ) (w : Fin n → A), Function.Injective w → Function.Injective (g • w) := fun g w hw i j hij => hw (smul_left_cancel g hij)
  have near : ∀ {n : ℕ} (g : Γ) (w : Fin n → A) y r, (∀ j, dist (e (w j)) y < r) → ∀ j, dist (e ((g • w) j)) (g • y) < r := fun g w y r hw j => by
    show dist (e (g • w j)) _ < r
    rw [heg, dist_smul]; exact hw j
  have ball' : ∀ (g : Γ) y r (M : Set Y), (ball y r ∩ (fun y => g • y) ⁻¹' M).Nonempty → (ball (g • y) r ∩ M).Nonempty := fun g y r M ⟨z, hz, hM⟩ =>
    ⟨g • z, by show dist _ _ < r; rw [dist_smul]; exact hz, hM⟩
  refine sum_flags_labels s hfree he heg h hp hε hv hq (I := I) (K := fun c w => K (o c) ((t c)⁻¹ • w)) (Λ := Λ) (Λ' := fun c w => Λ' (o c) ((t c)⁻¹ • w))
    (Ψ := fun x a => Ψ (o (v x)) ((t (γ x • v x))⁻¹ * γ x * t (v x)) ((t (v x))⁻¹ • a)) hI hIi (fun c u hu => ?_) (fun g c u => ?_) hΛ hP hPg hd
    (N := fun c => (fun y => (t c)⁻¹ • y) ⁻¹' N (o c)) (fun c => (hN _).preimage (continuous_const_smul _)) hV (fun y r hy c hc w hw hwd => ?_) hqN
    fun y r hy x hc w hw hwd => ?_
  · rw [← hIi (t c)⁻¹ u, ← hK (o c) _ (inj _ u hu)]; rfl
  · show K (o (g • c)) _ = K (o c) ((t c)⁻¹ • u)
    rw [ho, ← hKi (o c) _ (hst g c) ((t c)⁻¹ • u)]
    simp only [smul_smul]
    congr 2; group
  · refine (hW _ r (hPg (t c)⁻¹ y r hy) (o c) (ball' _ y r _ hc) _ (inj _ w hw) (near _ w y r hwd)).trans ?_
    rw [hΛ]; rfl
  · show Λ' (o (γ x • v x)) _ - _ = _
    have := hΨ _ r (hPg (t (v x))⁻¹ y r hy) (o (v x)) (ball' _ y r _ hc) _ (hst (γ x) (v x)) _ (inj _ w hw) (near _ w y r hwd)
    refine Eq.trans ?_ this
    rw [ho]; simp only [smul_smul]
    congr 3; group

end MathlibExt.FlagCycle
