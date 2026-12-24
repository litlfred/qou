import MathlibExt.DGBimodule.EvQuasiIso
import MathlibExt.DGBimodule.SyzygyFlat

/-!
# Bounded complexes with finitely generated cohomology

`R` is noetherian. A bounded complex with cohomology finitely generated over `R` in each degree, whose terms are projective over
`R` except for the last one, which is flat, is perfect in each degree (`isPerfect_of_flat`).
-/

set_option autoImplicit false

open DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {R L : Type u} [CommRing R] [Ring L] [Algebra R L] {𝓛 : ℤ → Submodule R L} {F : Bi 𝓛}

/-- One step, downwards in the cohomological degree. -/
theorem exists_homotopy_step [IsNoetherianRing R] {q g : ℤ} (hp : Module.Projective R (F.gr (q, g)) ∨ F.gr (q - 1, g) = ⊥)
    {V : Submodule R F.X} (hV : Module.Finite R V) (hz : ∀ z ∈ F.gr (q, g), F.d z = 0 → ∃ v ∈ V, ∃ w, z = v + F.d w)
    {s : F.X →ₗ[R] F.X} {W₁ : Submodule R F.X} (hW₁ : Module.Finite R W₁)
    (hs' : ∀ x ∈ F.gr (q + 1, g), s x ∈ F.gr (q, g))
    (h1 : ∀ x ∈ F.gr (q + 1, g), hpi F s x ∈ W₁) :
    ∃ (σ : F.gr (q, g) →ₗ[R] F.gr (q - 1, g)) (W : Submodule R F.X), Module.Finite R W ∧
      ∀ x : F.gr (q, g), x.1 - (F.d (σ x).1 + s (F.d x.1)) ∈ W := by
  let u : F.gr (q, g) →ₗ[R] F.X := (LinearMap.id - s ∘ₗ F.d) ∘ₗ Submodule.subtype _
  have hu : ∀ x, u x = x.1 - s (F.d x.1) := fun _ => rfl
  have hug : ∀ x, u x ∈ F.gr (q, g) := fun x => sub_mem x.2 (hs' _ (F.d_mem x.2))
  have hdu : ∀ x, F.d (u x) = hpi F s (F.d x.1) := fun x => by
    rw [hu, hpi_apply, F.d_d, map_zero, add_zero, map_sub]
  have hle : LinearMap.range (F.d ∘ₗ u) ≤ W₁ := by
    rintro _ ⟨x, rfl⟩; exact (hdu x) ▸ h1 _ (F.d_mem x.2)
  haveI : IsNoetherian R W₁ := isNoetherian_of_isNoetherianRing_of_finite R W₁
  obtain ⟨t, ht⟩ : (LinearMap.range (F.d ∘ₗ u)).FG :=
    Module.Finite.iff_fg.1 (Module.Finite.of_injective (Submodule.inclusion hle) (Submodule.inclusion_injective hle))
  obtain ⟨t', -, ht'⟩ := exists_finset_preimage (f := F.d ∘ₗ u) (s := Set.univ) (t := t) (fun y hy => by
    obtain ⟨x, hx⟩ := (ht ▸ Submodule.subset_span hy : y ∈ LinearMap.range (F.d ∘ₗ u)); exact ⟨x, trivial, hx⟩)
  let Y₀ : Submodule R (F.gr (q, g)) := Submodule.span R (t' : Set _)
  haveI : Module.Finite R Y₀ := Module.Finite.iff_fg.2 ⟨t', rfl⟩
  let W : Submodule R F.X := Y₀.map u ⊔ V.map (proj F.internal (q, g))
  have hWf : Module.Finite R W := inferInstance
  have key : ∀ x, ∃ w ∈ W, ∃ y ∈ F.gr (q - 1, g), u x = w + F.d y := fun x => by
    have h2 : (F.d ∘ₗ u) x ∈ Y₀.map (F.d ∘ₗ u) := by
      rw [Submodule.map_span, ht', ht]; exact ⟨x, rfl⟩
    obtain ⟨y, hy, hyx⟩ := h2
    obtain ⟨v, hv, w, hw⟩ := hz (u x - u y) (sub_mem (hug x) (hug y)) (by
      rw [map_sub]; exact sub_eq_zero.2 hyx.symm)
    refine ⟨u y + proj F.internal (q, g) v, add_mem (Submodule.mem_sup_left ⟨y, hy, rfl⟩) (Submodule.mem_sup_right ⟨v, hv, rfl⟩),
      proj F.internal (q - 1, g) w, proj_mem _ _ _, ?_⟩
    have h3 := congrArg (proj F.internal (q, g)) hw
    have h4 := F.proj_d q g w
    rw [proj_same _ (sub_mem (hug x) (hug y)), map_add, h4] at h3
    rw [add_assoc, ← h3, add_sub_cancel]
  obtain hp | hp := hp
  · let π : W × F.gr (q - 1, g) →ₗ[R] F.X := W.subtype.coprod (F.d ∘ₗ Submodule.subtype _)
    obtain ⟨l, hl⟩ := Module.projective_lifting_property π.rangeRestrict (u.codRestrict (LinearMap.range π) fun x => by
      obtain ⟨w, hw, y, hy, e⟩ := key x
      exact ⟨(⟨w, hw⟩, ⟨y, hy⟩), e.symm⟩) π.surjective_rangeRestrict
    refine ⟨LinearMap.snd R _ _ ∘ₗ l, W, hWf, fun x => ?_⟩
    have h5 : (l x).1.1 + F.d (l x).2.1 = u x := congrArg Subtype.val (LinearMap.congr_fun hl x)
    have h6 : x.1 - (F.d (l x).2.1 + s (F.d x.1)) = (l x).1.1 := by
      rw [hu] at h5
      rw [add_comm (F.d (l x).2.1), ← sub_sub, ← h5, add_sub_cancel_right]
    exact h6.symm ▸ (l x).1.2
  · refine ⟨0, W, hWf, fun x => ?_⟩
    obtain ⟨w, hw, y, hy, e⟩ := key x
    rw [hp, Submodule.mem_bot] at hy
    rw [hy, map_zero, add_zero] at e
    change x.1 - (F.d 0 + s (F.d x.1)) ∈ W
    rw [map_zero, zero_add, ← hu, e]; exact hw

/-- **A homotopy from the identity to a map with finitely generated image in each degree.** -/
theorem exists_finite_homotopy [IsNoetherianRing R] (hb : F.Bounded)
    (hp : ∀ q g, Module.Projective R (F.gr (q, g)) ∨ F.gr (q - 1, g) = ⊥)
    (hz : ∀ i, ∃ V : Submodule R F.X, Module.Finite R V ∧ ∀ z ∈ F.gr i, F.d z = 0 → ∃ v ∈ V, ∃ w, z = v + F.d w) :
    ∃ s : F.X →ₗ[R] F.X, (∀ (p : ℤ) (g : ℤ), ∀ x ∈ F.gr (p, g), s x ∈ F.gr (p - 1, g)) ∧
      ∀ i, ∃ W : Submodule R F.X, Module.Finite R W ∧ ∀ x ∈ F.gr i, hpi F s x ∈ W := by
  obtain ⟨b, hb⟩ := hb
  have triv : ∀ (s : F.X →ₗ[R] F.X) (p g : ℤ), F.gr (p, g) = ⊥ →
      ∃ W : Submodule R F.X, Module.Finite R W ∧ ∀ x ∈ F.gr (p, g), hpi F s x ∈ W := fun s p g h =>
    ⟨⊥, inferInstance, fun x hx => by rw [h, Submodule.mem_bot] at hx; rw [hx, map_zero]; exact zero_mem _⟩
  have step : ∀ (g : ℤ) (n : ℕ), ∃ s : F.X →ₗ[R] F.X, (∀ p : ℤ, ∀ x ∈ F.gr (p, g), s x ∈ F.gr (p - 1, g)) ∧
      ∀ p : ℤ, b + 1 - n ≤ p → ∃ W : Submodule R F.X, Module.Finite R W ∧ ∀ x ∈ F.gr (p, g), hpi F s x ∈ W := fun g n => by
    induction n with
    | zero => exact ⟨0, fun p x _ => zero_mem _, fun p hq => triv _ _ _ (hb p g (lt_of_lt_of_le (by push_cast at hq; omega) (le_abs_self p)))⟩
    | succ n ih =>
      obtain ⟨s, h1, h2⟩ := ih
      obtain ⟨q, hq⟩ : ∃ q : ℤ, q = b - n := ⟨_, rfl⟩
      obtain ⟨W₁, hW₁, h3⟩ := h2 (q + 1) (by omega)
      obtain ⟨V, hV, h4⟩ := hz (q, g)
      obtain ⟨σ, W, hW, h5⟩ := exists_homotopy_step (hp q g) hV h4 hW₁
        (fun x hx => by have := h1 _ x hx; rwa [add_sub_cancel_right] at this) h3
      let π : F.X →ₗ[R] F.gr (q, g) := (proj F.internal (q, g)).codRestrict _ (proj_mem _ _)
      let s' : F.X →ₗ[R] F.X := s ∘ₗ (LinearMap.id - proj F.internal (q, g)) + Submodule.subtype _ ∘ₗ σ ∘ₗ π
      have e1 : ∀ x, s' x = s (x - proj F.internal (q, g) x) + (σ (π x)).1 := fun _ => rfl
      have e2 : ∀ {p : ℤ}, p ≠ q → ∀ x ∈ F.gr (p, g), s' x = s x := fun {p} hpq x hx => by
        have h6 : proj F.internal (q, g) x = 0 := proj_ne _ (fun e => hpq (congrArg Prod.fst e)) hx
        have h7 : π x = 0 := Subtype.ext h6
        rw [e1, h6, h7, map_zero, sub_zero]; exact add_zero _
      have e3 : ∀ x : F.gr (q, g), s' x.1 = (σ x).1 := fun x => by
        have h6 : proj F.internal (q, g) x.1 = x.1 := proj_same _ x.2
        have h7 : π x.1 = x := Subtype.ext h6
        rw [e1, h6, h7, sub_self, map_zero, zero_add]
      refine ⟨s', fun p x hx => ?_, fun p hpn => ?_⟩
      · obtain rfl | hpq := eq_or_ne p q
        · rw [e3 ⟨x, hx⟩]; exact (σ _).2
        · rw [e2 hpq x hx]; exact h1 p x hx
      · obtain rfl | hpq := eq_or_ne p q
        · refine ⟨W, hW, fun x hx => ?_⟩
          rw [hpi_apply, e3 ⟨x, hx⟩, e2 (p := p + 1) (by omega) _ (F.d_mem hx)]
          exact h5 ⟨x, hx⟩
        · obtain ⟨W', hW', h6⟩ := h2 p (by push_cast at hpn; omega)
          refine ⟨W', hW', fun x hx => ?_⟩
          rw [hpi_apply, e2 hpq x hx, e2 (p := p + 1) (by push_cast at hpn; omega) _ (F.d_mem hx)]
          exact h6 x hx
  choose s h1 h2 using fun g => step g (2 * b + 2).toNat
  refine ⟨glue F.internal fun i => s i.2 ∘ₗ (F.gr i).subtype, fun p g x hx => ?_, fun i => ?_⟩
  · rw [glue_apply F.internal _ hx]; exact h1 g p x hx
  · obtain ⟨p, g⟩ := i
    by_cases h : -b - 1 ≤ p
    · obtain ⟨W, hW, h3⟩ := h2 g p (by omega)
      refine ⟨W, hW, fun x hx => ?_⟩
      rw [hpi_apply, glue_apply F.internal _ hx, glue_apply F.internal _ (F.d_mem hx)]
      exact h3 x hx
    · exact triv _ _ _ (hb p g (lt_of_lt_of_le (by omega) (neg_abs_le p |> neg_le.1)))

/-- **Perfect in each degree.** The terms are projective, except that in the lowest degree it is enough that they are flat. -/
theorem isPerfect_of_flat [IsNoetherianRing R] (hb : F.Bounded) (he : ∃ e : ℤ, ∀ (p g : ℤ), g < e → F.gr (p, g) = ⊥)
    (hp : ∀ q g, Module.Projective R (F.gr (q, g)) ∨
      (F.gr (q - 1, g) = ⊥ ∧ Module.Flat R (F.gr (q, g)) ∧ Module.Projective R (F.gr (q + 1, g))))
    (hz : ∀ i, ∃ V : Submodule R F.X, Module.Finite R V ∧ ∀ z ∈ F.gr i, F.d z = 0 → ∃ v ∈ V, ∃ w, z = v + F.d w) : IsPerfect F := by
  obtain ⟨s, h1, h2⟩ := exists_finite_homotopy hb (fun q g => (hp q g).imp_right And.left) hz
  refine ⟨hb, he, fun i => ?_, s, h1, h2⟩
  obtain ⟨q, g⟩ := i
  obtain h | ⟨h3, h4, h5⟩ := hp q g
  · exact h
  · obtain ⟨W, hW, h6⟩ := h2 (q, g)
    have h7 : ∀ x ∈ F.gr (q + 1, g), s x ∈ F.gr (q, g) := fun x hx => by
      have := h1 _ _ x hx; rwa [add_sub_cancel_right] at this
    haveI : IsNoetherian R W := isNoetherian_of_isNoetherianRing_of_finite R W
    haveI : Module.Finite R (W.comap (F.gr (q, g)).subtype) :=
      Module.Finite.of_injective (((F.gr (q, g)).subtype ∘ₗ Submodule.subtype _).codRestrict W fun x => x.2)
        fun x y h => by
          have h' : x.1.1 = y.1.1 := congrArg (fun w : W => w.1) h
          exact Subtype.val_injective (Subtype.val_injective h')
    refine projective_of_flat (s.restrict h7) (F.d.restrict fun x hx => F.d_mem hx) (W.comap (F.gr (q, g)).subtype) fun x => ?_
    have h8 : s x.1 = 0 := by
      have := h1 q g x.1 x.2; rwa [h3, Submodule.mem_bot] at this
    have := h6 x.1 x.2
    rw [hpi_apply, h8, map_zero, zero_add] at this
    exact this

end MathlibExt.DGBimodule
