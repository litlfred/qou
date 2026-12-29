import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.Algebra.Homology.HomologicalComplexAbelian
import Mathlib.Algebra.Homology.HomologySequence
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# A resolution by complexes in which every second map is a homology isomorphism

Let `… → C 2 → C 1 → C 0 → D → 0` be an exact sequence of nonnegative chain complexes, given by short
exact sequences `0 → Z (q + 1) → C q → Z q → 0` with `Z 0 = D`. If the maps `C 2 → C 1`, `C 4 → C 3`, …
induce isomorphisms on homology, then so does `C 0 → D` (`ChainComplex.Resolution.bijective_augmentation`).

This takes the place of the spectral sequence of a double complex. The proof is an induction on the degree
with the long exact homology sequences.
-/

set_option autoImplicit false

open CategoryTheory HomologicalComplex

universe u

namespace ChainComplex

variable {k : Type u} [Ring k]

theorem homologyMap_comp_apply {A B C : ChainComplex (ModuleCat.{u} k) ℕ} (f : A ⟶ B) (g : B ⟶ C)
    (n : ℕ) (x : A.homology n) :
    homologyMap (f ≫ g) n x = homologyMap g n (homologyMap f n x) :=
  congrArg (fun φ => φ.hom x) (homologyMap_comp f g n)

section LongExact

variable {A B C : ChainComplex (ModuleCat.{u} k) ℕ} {f : A ⟶ B} {g : B ⟶ C} {w : f ≫ g = 0}
  (h : (ShortComplex.mk f g w).ShortExact) (n : ℕ)

include h

theorem exists_of_homologyMap_eq_zero {x : B.homology n} (hx : homologyMap g n x = 0) :
    ∃ y, homologyMap f n y = x := (ShortComplex.moduleCat_exact_iff _).mp (h.homology_exact₂ n) x hx

/-- If `H_n(A) → H_n(B)` is injective then `H_(n+1)(B) → H_(n+1)(C)` is surjective. -/
theorem homologyMap_surjective (hf : Function.Injective (homologyMap f n)) :
    Function.Surjective (homologyMap g (n + 1)) := fun x => by
  refine (ShortComplex.moduleCat_exact_iff _).mp (h.homology_exact₃ (n + 1) n rfl) x (hf ?_)
  rw [map_zero]
  exact congrArg (fun φ => φ.hom x) (h.δ_comp (n + 1) n rfl)

/-- If `H_(n+1)(B) → H_(n+1)(C)` is surjective then `H_n(A) → H_n(B)` is injective. -/
theorem homologyMap_injective (hg : Function.Surjective (homologyMap g (n + 1))) :
    Function.Injective (homologyMap f n) := (injective_iff_map_eq_zero _).mpr fun x hx => by
  obtain ⟨y, hy⟩ := (ShortComplex.moduleCat_exact_iff _).mp (h.homology_exact₁ (n + 1) n rfl) x hx
  obtain ⟨z, rfl⟩ := hg y
  rw [← hy]
  exact congrArg (fun φ => φ.hom z) (h.comp_δ (n + 1) n rfl)

theorem homologyMap_zero_surjective : Function.Surjective (homologyMap g 0) := by
  have : Epi g := h.epi_g
  have : Epi (homologyMap g 0) := epi_homologyMap_of_epi_of_not_rel g 0 (by simp)
  exact (ModuleCat.epi_iff_surjective _).mp this

end LongExact

/-- A resolution of `Z 0` by the complexes `C q`, in short exact sequences. -/
structure Resolution (C Z : ℕ → ChainComplex (ModuleCat.{u} k) ℕ) where
  /-- The inclusions. -/
  i (q : ℕ) : Z (q + 1) ⟶ C q
  /-- The projections. -/
  p (q : ℕ) : C q ⟶ Z q
  w (q : ℕ) : i q ≫ p q = 0
  exact (q : ℕ) : (ShortComplex.mk (i q) (p q) (w q)).ShortExact

namespace Resolution

/-- The maps `C 2 → C 1`, `C 4 → C 3`, … induce isomorphisms on homology. -/
def IsAlternating {C Z : ℕ → ChainComplex (ModuleCat.{u} k) ℕ} (R : Resolution C Z) : Prop :=
  ∀ q m : ℕ, Function.Bijective (homologyMap (R.p (2 * q + 2) ≫ R.i (2 * q + 1)) m)

/-- The resolution of `Z 2`. -/
def shift {C Z : ℕ → ChainComplex (ModuleCat.{u} k) ℕ} (R : Resolution C Z) :
    Resolution (fun q => C (q + 2)) fun q => Z (q + 2) where
  i q := R.i (q + 2)
  p q := R.p (q + 2)
  w q := R.w (q + 2)
  exact q := R.exact (q + 2)

theorem eq_zero_of_surjective {C Z : ℕ → ChainComplex (ModuleCat.{u} k) ℕ} (R : Resolution C Z)
    (hR : R.IsAlternating) (m : ℕ) (hs : Function.Surjective (homologyMap (R.p 1) m)) (x : (Z 1).homology m) : x = 0 := by
  obtain ⟨y, rfl⟩ := hs x
  obtain ⟨z, rfl⟩ := (hR 0 m).2 y
  rw [← homologyMap_comp_apply, Category.assoc, R.w 1, Limits.comp_zero, homologyMap_zero]
  rfl

theorem main (n : ℕ) : ∀ {C Z : ℕ → ChainComplex (ModuleCat.{u} k) ℕ} (R : Resolution C Z),
    R.IsAlternating → (∀ x : (Z 1).homology n, x = 0) ∧ Function.Bijective (homologyMap (R.p 0) n) := by
  induction n with
  | zero =>
    intro C Z R hR
    have h₀ := R.eq_zero_of_surjective hR 0 (homologyMap_zero_surjective (R.exact 1))
    refine ⟨h₀, (injective_iff_map_eq_zero _).mpr fun x hx => ?_,
      homologyMap_zero_surjective (R.exact 0)⟩
    obtain ⟨y, rfl⟩ := exists_of_homologyMap_eq_zero (R.exact 0) 0 hx
    rw [h₀ y, map_zero]
  | succ n ih =>
    intro C Z R hR
    have h₂ : Function.Bijective (homologyMap (R.p 2) n) := (ih R.shift fun q m => hR (q + 1) m).2
    have h₁ : Function.Injective (homologyMap (R.i 1) n) := fun a b hab => by
      obtain ⟨a, rfl⟩ := h₂.2 a
      obtain ⟨b, rfl⟩ := h₂.2 b
      rw [← homologyMap_comp_apply, ← homologyMap_comp_apply] at hab
      rw [(hR 0 n).1 hab]
    have h₀ := R.eq_zero_of_surjective hR (n + 1) (homologyMap_surjective (R.exact 1) n h₁)
    refine ⟨h₀, (injective_iff_map_eq_zero _).mpr fun x hx => ?_,
      homologyMap_surjective (R.exact 0) n fun a b _ => ((ih R hR).1 a).trans ((ih R hR).1 b).symm⟩
    obtain ⟨y, rfl⟩ := exists_of_homologyMap_eq_zero (R.exact 0) (n + 1) hx
    rw [h₀ y, map_zero]

/-- **The augmentation of a resolution in which every second map is a homology isomorphism is a homology
isomorphism.** -/
theorem bijective_augmentation {C Z : ℕ → ChainComplex (ModuleCat.{u} k) ℕ} (R : Resolution C Z)
    (hR : R.IsAlternating) (n : ℕ) : Function.Bijective (homologyMap (R.p 0) n) := (main n R hR).2

section OfExact

variable (C : ℕ → ChainComplex (ModuleCat.{u} k) ℕ) (D : ChainComplex (ModuleCat.{u} k) ℕ)
  (d : ∀ q, C (q + 1) ⟶ C q) (ε : C 0 ⟶ D)

/-- The complexes of cycles of an augmented complex of complexes. -/
noncomputable def cyc : ℕ → ChainComplex (ModuleCat.{u} k) ℕ
  | 0 => D
  | 1 => Limits.kernel ε
  | q + 2 => Limits.kernel (d q)

theorem epi_lift {A B B' : ChainComplex (ModuleCat.{u} k) ℕ} (f : A ⟶ B) (g : B ⟶ B') (w : f ≫ g = 0)
    (h : ∀ n (x : B.X n), g.f n x = 0 → ∃ y, f.f n y = x) : Epi (Limits.kernel.lift g f w) := by
  refine (ShortComplex.exact_iff_epi_kernel_lift (ShortComplex.mk f g w)).mp ?_
  exact exact_of_degreewise_exact _ fun n => (ShortComplex.moduleCat_exact_iff _).mpr (h n)

theorem shortExact_kernel {A B : ChainComplex (ModuleCat.{u} k) ℕ} (f : A ⟶ B) [Epi f] :
    (ShortComplex.mk (Limits.kernel.ι f) f (Limits.kernel.condition f)).ShortExact :=
  { exact := ShortComplex.exact_of_f_is_kernel _ (Limits.kernelIsKernel f) }

theorem shortExact_lift {A B B' : ChainComplex (ModuleCat.{u} k) ℕ} (f : A ⟶ B) (g : B ⟶ B')
    (w : f ≫ g = 0) (h : ∀ n (x : B.X n), g.f n x = 0 → ∃ y, f.f n y = x)
    (w' : Limits.kernel.ι f ≫ Limits.kernel.lift g f w = 0) :
    (ShortComplex.mk (Limits.kernel.ι f) (Limits.kernel.lift g f w) w').ShortExact :=
  have := epi_lift f g w h
  let φ : ShortComplex.mk (Limits.kernel.ι f) (Limits.kernel.lift g f w) w' ⟶
      ShortComplex.mk (Limits.kernel.ι f) f (Limits.kernel.condition f) :=
    { τ₁ := 𝟙 _, τ₂ := 𝟙 _, τ₃ := Limits.kernel.ι g }
  { exact := (ShortComplex.exact_iff_of_epi_of_isIso_of_mono φ).mpr
      (ShortComplex.exact_of_f_is_kernel _ (Limits.kernelIsKernel f)) }

/-- A resolution, from an exact augmented complex of complexes. -/
noncomputable def ofExact (w₀ : d 0 ≫ ε = 0) (w : ∀ q, d (q + 1) ≫ d q = 0)
    (hε : ∀ n, Function.Surjective (ε.f n))
    (h₀ : ∀ n (x : (C 0).X n), ε.f n x = 0 → ∃ y, (d 0).f n y = x)
    (h : ∀ q n (x : (C (q + 1)).X n), (d q).f n x = 0 → ∃ y, (d (q + 1)).f n y = x) :
    Resolution C (cyc C D d ε) where
  i
    | 0 => Limits.kernel.ι ε
    | q + 1 => Limits.kernel.ι (d q)
  p
    | 0 => ε
    | 1 => Limits.kernel.lift ε (d 0) w₀
    | q + 2 => Limits.kernel.lift (d q) (d (q + 1)) (w q)
  w
    | 0 => Limits.kernel.condition ε
    | 1 => by
      rw [← cancel_mono (Limits.kernel.ι ε), Category.assoc, Limits.kernel.lift_ι,
        Limits.kernel.condition, Limits.zero_comp]
    | q + 2 => by
      rw [← cancel_mono (Limits.kernel.ι (d q)), Category.assoc, Limits.kernel.lift_ι,
        Limits.kernel.condition, Limits.zero_comp]
  exact
    | 0 => by
      have : ∀ n, Epi (ε.f n) := fun n => (ModuleCat.epi_iff_surjective _).mpr (hε n)
      have : Epi ε := epi_of_epi_f ε this
      exact shortExact_kernel ε
    | 1 => shortExact_lift (d 0) ε w₀ h₀ _
    | q + 2 => shortExact_lift (d (q + 1)) (d q) (w q) (h q) _

theorem ofExact_isAlternating (w₀ : d 0 ≫ ε = 0) (w : ∀ q, d (q + 1) ≫ d q = 0)
    (hε : ∀ n, Function.Surjective (ε.f n))
    (h₀ : ∀ n (x : (C 0).X n), ε.f n x = 0 → ∃ y, (d 0).f n y = x)
    (h : ∀ q n (x : (C (q + 1)).X n), (d q).f n x = 0 → ∃ y, (d (q + 1)).f n y = x)
    (hb : ∀ q m, Function.Bijective (homologyMap (d (2 * q + 1)) m)) :
    (ofExact C D d ε w₀ w hε h₀ h).IsAlternating := fun q m => by
  have : Limits.kernel.lift (d (2 * q)) (d (2 * q + 1)) (w (2 * q)) ≫ Limits.kernel.ι (d (2 * q)) =
      d (2 * q + 1) := Limits.kernel.lift_ι _ _ _
  exact this ▸ hb q m

end OfExact

end Resolution

end ChainComplex
