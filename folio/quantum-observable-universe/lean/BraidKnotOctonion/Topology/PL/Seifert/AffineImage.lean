/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.GenusSum
import BraidKnotOctonion.PLAffineEquivariance

set_option autoImplicit false

/-!
# The genus of an image under an affine equivalence

* `SeifertSurface.map` : the image of a Seifert surface under an affine equivalence `f` of `ℝ³` is a Seifert surface of the image of the
  link; it has the same Euler characteristic and is connected if the surface is,
* `seifertGenus_map` : **a link and its image under `f` have the same genus**; `f` may reverse the orientation of `ℝ³`, so mirror images have
  the same genus,
* `IsPrimeKnot.map` : **the image of a prime knot is prime,**
* `refl₃` : the reflection of `ℝ³` in the plane `z = 0`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Finset PolygonalLink

variable (f : (Fin 3 → ℝ) ≃ᵃ[ℝ] (Fin 3 → ℝ)) {L K K₁ K₂ : PolygonalLink ℝ (Fin 3 → ℝ)}

lemma dedges_map (L : PolygonalLink ℝ (Fin 3 → ℝ)) : (L.map f).dedges = {e | ∃ a b, (a, b) ∈ L.dedges ∧ e = (f a, f b)} := by
  ext e
  constructor
  · rintro ⟨i, j, rfl⟩; exact ⟨_, _, ⟨i, j, rfl⟩, rfl⟩
  · rintro ⟨a, b, ⟨i, j, h⟩, rfl⟩
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 h
    exact ⟨i, j, rfl⟩

lemma affine_apply (x : Fin 3 → ℝ) : f x = f.linear x + f 0 := by
  have := f.map_vadd 0 x
  simpa using this

lemma meetsProperly_map {V : Type} [Fintype V] {g : V → Fin 3 → ℝ} {A B : Finset V} (h : MeetsProperly g A B) :
    MeetsProperly (fun v => f (g v)) A B := by
  have key : ∀ {C : Finset V} {t : V → ℝ}, IsBaryOn C t → realize (fun v => f (g v)) t = f (realize g t) := fun {C t} ht => by
    unfold realize
    have e : ∀ v ∈ (univ : Finset V), t v • f (g v) = t v • f.linear (g v) + t v • f 0 := fun v _ => by rw [affine_apply f (g v), smul_add]
    rw [affine_apply f (∑ v, t v • g v), map_sum, sum_congr rfl e, sum_add_distrib, ← sum_smul, ht.2.1, one_smul]
    simp only [map_smul]
  exact fun t t' ht ht' e => h t t' ht ht' (f.injective (by rw [← key ht, ← key ht', e]))

/-- **The image of a Seifert surface.** -/
def SeifertSurface.map (S : SeifertSurface L) : SeifertSurface (L.map f) where
  V := S.V
  T := S.T
  pos v := f (S.pos v)
  tri := S.tri
  tri_injective := S.tri_injective
  meets i j := meetsProperly_map f (S.meets i j)
  coherent := S.coherent
  used := S.used
  fan := S.fan
  boundary := by
    rw [dedges_map, S.boundary]
    ext e
    constructor
    · rintro ⟨a, b, ⟨i, k, h, h'⟩, rfl⟩
      obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 h
      exact ⟨i, k, rfl, h'⟩
    · rintro ⟨i, k, rfl, h'⟩; exact ⟨_, _, ⟨i, k, rfl, h'⟩, rfl⟩

lemma SeifertSurface.HasGenus.map {S : SeifertSurface L} {g : ℕ} (h : S.HasGenus g) : (S.map f).HasGenus g := h

/-- **An affine equivalence does not change the genus.** -/
theorem seifertGenus_map (L : PolygonalLink ℝ (Fin 3 → ℝ)) : seifertGenus (L.map f) = seifertGenus L := by
  unfold seifertGenus
  congr 1
  ext g
  constructor
  · rintro ⟨M, S, h1, h2⟩
    refine ⟨M.map f.symm, S.map f.symm, ?_, h2.map f.symm⟩
    have := h1.map f.symm
    rwa [map_symm_map] at this
  · rintro ⟨M, S, h1, h2⟩; exact ⟨M.map f, S.map f, h1.map f, h2.map f⟩

/-- The image of a plane that splits a link splits the image. -/
theorem IsConnectedSum.map (h : IsConnectedSum K K₁ K₂) : IsConnectedSum (K.map f) (K₁.map f) (K₂.map f) := by
  obtain ⟨M, M₁, M₂, h0, h1, h2, φ, c, p, q, A, B, hne, hp, hq, hA, hB, e, e₁, e₂⟩ := h
  let ψ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ := φ ∘ₗ (f.linear.symm : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ))
  have hψ : ∀ x, ψ (f x) = φ x + ψ (f 0) := fun x => by rw [affine_apply f x, map_add]; simp [ψ]
  have seg : ∀ {a b y : Fin 3 → ℝ}, y ∈ segment ℝ (f a) (f b) → ∃ x ∈ segment ℝ a b, f x = y := fun {a b y} hy => by
    have : y ∈ f '' segment ℝ a b := by rw [show (f '' segment ℝ a b) = _ from image_segment ℝ f.toAffineMap a b]; exact hy
    exact this
  have him : ∀ {N : PolygonalLink ℝ (Fin 3 → ℝ)}, (N.map f).dedges = Prod.map f f '' N.dedges := fun {N} => by
    rw [dedges_map]; ext x
    constructor
    · rintro ⟨a, b, h, rfl⟩; exact ⟨_, h, rfl⟩
    · rintro ⟨⟨a, b⟩, h, rfl⟩; exact ⟨a, b, h, rfl⟩
  refine ⟨M.map f, M₁.map f, M₂.map f, h0.map f, h1.map f, h2.map f, ψ, c + ψ (f 0), f p, f q, Prod.map f f '' A, Prod.map f f '' B,
    fun h => hne (f.injective h), by rw [hψ, hp], by rw [hψ, hq], ?_, ?_, by rw [him, e, Set.image_union], by rw [him, e₁, Set.image_insert_eq]; rfl,
    by rw [him, e₂, Set.image_insert_eq]; rfl⟩
  · rintro _ ⟨x, hx, rfl⟩ y hy
    obtain ⟨z, hz, rfl⟩ := seg hy
    obtain ⟨h3, h4⟩ := hA x hx z hz
    rw [hψ z]
    exact ⟨by linarith, fun h => (h4 (by linarith)).imp (congrArg f) (congrArg f)⟩
  · rintro _ ⟨x, hx, rfl⟩ y hy
    obtain ⟨z, hz, rfl⟩ := seg hy
    obtain ⟨h3, h4⟩ := hB x hx z hz
    rw [hψ z]
    exact ⟨by linarith, fun h => (h4 (by linarith)).imp (congrArg f) (congrArg f)⟩

/-- The image of a trivial knot is trivial. -/
theorem deltaEquiv_unknot_map (h : DeltaEquiv unknot K) : DeltaEquiv unknot (K.map f) :=
  (deltaEquiv_unknot_of_hasGenus_zero (L := unknot.map f) (S := unknotDisc.map f) rfl (.refl _) (unknotDisc_hasGenus.map f)).trans _ _ _ (h.map f)

theorem deltaEquiv_unknot_map_iff : DeltaEquiv unknot (K.map f) ↔ DeltaEquiv unknot K :=
  ⟨fun h => by have := deltaEquiv_unknot_map f.symm h; rwa [map_symm_map] at this, deltaEquiv_unknot_map f⟩

/-- **The image of a prime knot is prime.** -/
theorem IsPrimeKnot.map (h : IsPrimeKnot K) : IsPrimeKnot (K.map f) := by
  refine ⟨h.1, fun h' => h.2.1 ((deltaEquiv_unknot_map_iff f).1 h'), fun K₁ K₂ hs => ?_⟩
  have h1 := hs.map f.symm
  rw [map_symm_map] at h1
  exact (h.2.2 _ _ h1).imp (deltaEquiv_unknot_map_iff f.symm).1 (deltaEquiv_unknot_map_iff f.symm).1

/-- The reflection of `ℝ³` in the plane `z = 0`. -/
def reflLinear : (Fin 3 → ℝ) ≃ₗ[ℝ] (Fin 3 → ℝ) where
  toFun x := ![x 0, x 1, -x 2]
  invFun x := ![x 0, x 1, -x 2]
  map_add' x y := by ext i; fin_cases i <;> simp [add_comm]
  map_smul' r x := by ext i; fin_cases i <;> simp
  left_inv x := by ext i; fin_cases i <;> simp
  right_inv x := by ext i; fin_cases i <;> simp

/-- The same map as an affine equivalence. -/
def refl₃ : (Fin 3 → ℝ) ≃ᵃ[ℝ] (Fin 3 → ℝ) := reflLinear.toAffineEquiv

lemma refl₃_apply (x : Fin 3 → ℝ) : refl₃ x = ![x 0, x 1, -x 2] := rfl

end QOU.MathlibExt.PL
