import MathlibExt.QuantumWeightIntertwiner

/-!
# Natural families of operators on the modules of `U_q(𝔤)`

* `OpSystem`: on every finitely generated module of `U_q(𝔤)`, a family of operators `t_j` that commutes with the maps of modules.
* `Conj`: one isomorphism carries one family to another.
* `OpSystem.withP`: a natural family, enlarged by the projections `P_μ` to the weight spaces. An isomorphism that carries one enlarged family
  to another also carries weight spaces to weight spaces.

Base ring: any commutative ring.
-/

set_option autoImplicit false

universe u

namespace QuantumWeight.QWt

variable {I J : Type} [DecidableEq I] [Fintype I] {K : Type u} [CommRing K] {q : Kˣ} {a : I → I → ℤ} {d : I → ℕ}

/-- A natural family of operators on the finitely generated modules. -/
structure OpSystem (J : Type) (q : Kˣ) (a : I → I → ℤ) (d : I → ℕ) where
  T : ∀ {V : Type u} [AddCommGroup V] [Module K V], QWt q a d (Module.End K V) → (J → Module.End K V) → Prop
  nat : ∀ {V W : Type u} [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W] [Module.Finite K V] [Module.Finite K W]
    {ρ : QWt q a d (Module.End K V)} {σ : QWt q a d (Module.End K W)} {t s}, T ρ t → T σ s → ∀ {f : V →ₗ[K] W}, Intertwines ρ σ f →
      ∀ j x, f (t j x) = s j (f x)
  summand : ∀ {V W : Type u} [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]
    {ρ : QWt q a d (Module.End K V)} {σ : QWt q a d (Module.End K W)} {t}, T ρ t → ∀ {i : W →ₗ[K] V} {p : V →ₗ[K] W}, Intertwines σ ρ i →
      Intertwines ρ σ p → p ∘ₗ i = LinearMap.id → T σ fun j => p ∘ₗ t j ∘ₗ i

/-- One isomorphism carries the family `t` to the family `s`. -/
def Conj {V W : Type u} [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W] (t : J → Module.End K V) (s : J → Module.End K W) : Prop :=
  ∃ U : V ≃ₗ[K] W, ∀ j x, U (t j x) = s j (U x)

/-- The family with the weight projections. -/
def OpSystem.withP (𝒮 : OpSystem (K := K) J q a d) : OpSystem (K := K) (J ⊕ (I → ℤ)) q a d where
  T ρ t := 𝒮.T ρ (fun j => t (Sum.inl j)) ∧ ∀ μ, t (Sum.inr μ) = ρ.P μ
  nat := fun {V W _ _ _ _ _ _ ρ σ t s} ht hs f hf j x => by
    rcases j with j | μ
    · exact 𝒮.nat ht.1 hs.1 hf j x
    · rw [ht.2, hs.2]; exact hf.P μ x
  summand := fun {V W _ _ _ _ ρ σ t} ht {i p} hi hp hpi =>
    ⟨𝒮.summand ht.1 hi hp hpi, fun μ => LinearMap.ext fun x => by
      rw [LinearMap.comp_apply, LinearMap.comp_apply, ht.2, hp.P]
      exact congrArg (σ.P μ) (LinearMap.congr_fun hpi x)⟩

end QuantumWeight.QWt
