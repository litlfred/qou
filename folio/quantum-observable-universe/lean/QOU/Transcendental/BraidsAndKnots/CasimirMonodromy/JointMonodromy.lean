import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.NumericMonodromy
import MathlibExt.GlueMatrixUnits
import BraidKnotOctonion.GlSubmodule

/-!
# The monodromy of the Casimir connection and a commuting algebra

Let `V` be a finite-dimensional module of `𝔤𝔩_{m+1}`, and `W` a module of `U_q(𝔰𝔩_{m+1})`, with `q = e^{2πih}` not a root of unity. Let an algebra `H` with
matrix units act on `V` and on `W`, and let it commute with `𝔤𝔩_{m+1}` and with `U_q(𝔰𝔩_{m+1})`.

**`joint_monodromy`**: if there is an isomorphism `V ≅ W` of `H`-modules that keeps the weights, then there is an isomorphism `V ≅ W` of `H`-modules that
carries the monodromy of the Casimir connection to the quantum Weyl group action.

*Proof.* Let `e` be a diagonal matrix unit of a block of `H`. Then `eV` is a module of `𝔤𝔩_{m+1}` and `eW` is a module of `U_q(𝔰𝔩_{m+1})`, and they have the same
weight ranks. So `casimir_monodromy` gives an isomorphism `eV ≅ eW` that carries the monodromy of `eV` to the quantum Weyl group action on `eW`. The matrix
units extend these isomorphisms, one for each block, to `V ≅ W` (`exists_glue`). ∎

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 7.1.

Archimedean step: T3 `joint_monodromy`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws

variable {m : ℕ} {V W : Type} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W]
  {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V} {H : Type*} [Ring H] [Algebra ℂ H] {Λ : Type*} [Fintype Λ] {ι : Λ → Type*} [∀ l, Fintype (ι l)]

theorem joint_monodromy (hx : GLRelations x) {h : ℂ} (hh : ∀ n : ℕ, 0 < n → Complex.exp (2 * Real.pi * Complex.I * h) ^ n ≠ 1)
    (ρ : QWt (qU h) (cartanA m) (fun _ => 1) (Module.End ℂ W)) {N : ℕ} (hN : ∀ j, ρ.E j ^ N = 0) {e : ∀ l, ι l → ι l → H}
    (he : MatrixUnitsGlue.Units (R := ℂ) e) (o : ∀ l, ι l) (a : H →ₐ[ℂ] Module.End ℂ V) (b : H →ₐ[ℂ] Module.End ℂ W)
    (ha : ∀ t i j, Commute (a t) (x i j)) (hbE : ∀ t i, Commute (b t) (ρ.E i)) (hbF : ∀ t i, Commute (b t) (ρ.F i)) (hbP : ∀ t μ, Commute (b t) (ρ.P μ))
    (Θ : V ≃ₗ[ℂ] W) (hΘ : ∀ t v, Θ (a t v) = b t (Θ v)) (hw : ∀ μ v, v ∈ weightSpace x μ ↔ ρ.P μ (Θ v) = Θ v) :
    ∃ U : V ≃ₗ[ℂ] W, (∀ t v, U (a t v) = b t (U v)) ∧ ∀ j v, U ((casimirRep hx (h / 2) (σ j) : Module.End ℂ V) v) = ρ.lusztigT N j (U v) := by
  let p : ∀ l, Module.End ℂ V := fun l => a (e l (o l) (o l))
  let r : ∀ l, Module.End ℂ W := fun l => b (e l (o l) (o l))
  have hp : ∀ l v, p l (p l v) = p l v := fun l v => by
    change (a _ * a _) v = _; rw [← map_mul, he.mul_same]
  have hr : ∀ l w, r l (r l w) = r l w := fun l w => by
    change (b _ * b _) w = _; rw [← map_mul, he.mul_same]
  have hxL : ∀ l i j, ∀ v ∈ LinearMap.range (p l), x i j v ∈ LinearMap.range (p l) := by
    rintro l i j _ ⟨v, rfl⟩; exact ⟨x i j v, LinearMap.congr_fun (ha _ i j).eq v⟩
  have hS : ∀ l, ρ.Stable (LinearMap.range (r l)) := fun l =>
    ⟨by rintro i _ ⟨v, rfl⟩; exact ⟨ρ.E i v, LinearMap.congr_fun (hbE _ i).eq v⟩, by rintro i _ ⟨v, rfl⟩; exact ⟨ρ.F i v, LinearMap.congr_fun (hbF _ i).eq v⟩,
      by rintro μ _ ⟨v, rfl⟩; exact ⟨ρ.P μ v, LinearMap.congr_fun (hbP _ μ).eq v⟩⟩
  have hmem : ∀ l v, v ∈ LinearMap.range (p l) ↔ Θ v ∈ LinearMap.range (r l) := fun l v => by
    constructor
    · rintro ⟨u, rfl⟩; exact ⟨Θ u, (hΘ _ u).symm⟩
    · rintro ⟨u, hu⟩
      refine ⟨Θ.symm u, Θ.injective ?_⟩
      rw [hΘ, LinearEquiv.apply_symm_apply]; exact hu
  have hres : ∀ l j (v : LinearMap.range (p l)), ((casimirRep (restrict_relations hx (hxL l)) (h / 2) (σ j) : Module.End ℂ (LinearMap.range (p l))) v : V) =
      (casimirRep hx (h / 2) (σ j) : Module.End ℂ V) v := fun l j v =>
    LinearMap.congr_fun (casimirRep_intertwine (restrict_relations hx (hxL l)) hx (L := (LinearMap.range (p l)).subtype) (fun _ _ _ => rfl) (h / 2) j) v
  have key : ∀ l, ∃ u : LinearMap.range (p l) ≃ₗ[ℂ] LinearMap.range (r l), ∀ j v,
      (u ((casimirRep (restrict_relations hx (hxL l)) (h / 2) (σ j) : Module.End ℂ (LinearMap.range (p l))) v) : W) = ρ.lusztigT N j (u v) := fun l => by
    obtain ⟨τ, hτ, u, -, hu⟩ := (casimir_monodromy (restrict_relations hx (hxL l)) hh).2 (LinearMap.range (r l)) (ρ.restrict (hS l)) N
      (finrank_restrict (hxL l) ρ (hS l) Θ (hmem l) hw) fun j => LinearMap.ext fun w => Subtype.ext (by
        have h1 : ∀ k : ℕ, ((((ρ.restrict (hS l)).E j ^ k) w : LinearMap.range (r l)) : W) = (ρ.E j ^ k) w := fun k => by
          induction k with
          | zero => rfl
          | succ k ih => rw [pow_succ', pow_succ', Module.End.mul_apply, Module.End.mul_apply, ← ih]; rfl
        rw [h1, hN]; rfl)
    refine ⟨u, fun j v => ?_⟩
    rw [hu, hτ, lusztigT_restrict]
  choose u hu using key
  have hcomm : ∀ (j : Fin m) t, Commute (casimirRep hx (h / 2) (σ j) : Module.End ℂ V) (a t) := fun j t =>
    (casimirRep_intertwine hx hx (L := a t) (fun i k _ => (ha t i k).eq) (h / 2) j).symm
  obtain ⟨U, hU1, hU2⟩ := MatrixUnitsGlue.exists_glue he a b o (C := fun j => (casimirRep hx (h / 2) (σ j) : Module.End ℂ V)) (S := fun j => ρ.lusztigT N j)
    hcomm (fun j t => LinearMap.ext fun w => (lusztigT_intertwine (f := b t) ⟨fun i => LinearMap.congr_fun (hbE t i).eq, fun i => LinearMap.congr_fun (hbF t i).eq,
      fun μ => LinearMap.congr_fun (hbP t μ).eq⟩ N j w).symm)
    (f := fun l => (LinearMap.range (r l)).subtype ∘ₗ (u l : _ →ₗ[ℂ] _) ∘ₗ (p l).rangeRestrict)
    (g := fun l => (LinearMap.range (p l)).subtype ∘ₗ ((u l).symm : _ →ₗ[ℂ] _) ∘ₗ (r l).rangeRestrict)
    (fun l v => by obtain ⟨w, hw⟩ := (u l ((p l).rangeRestrict v)).2; change r l (u l _ : W) = (u l _ : W); rw [← hw, hr])
    (fun l v => by obtain ⟨w, hw⟩ := ((u l).symm ((r l).rangeRestrict v)).2; change p l ((u l).symm _ : V) = ((u l).symm _ : V); rw [← hw, hp])
    (fun l v => by
      have h1 : (r l).rangeRestrict (u l ((p l).rangeRestrict v) : W) = u l ((p l).rangeRestrict v) := Subtype.ext (by
        obtain ⟨w, hw⟩ := (u l ((p l).rangeRestrict v)).2; change r l (u l _ : W) = (u l _ : W); rw [← hw, hr])
      change ((u l).symm ((r l).rangeRestrict (u l ((p l).rangeRestrict v) : W)) : V) = _
      rw [h1, LinearEquiv.symm_apply_apply]; rfl)
    (fun l v => by
      have h1 : (p l).rangeRestrict ((u l).symm ((r l).rangeRestrict v) : V) = (u l).symm ((r l).rangeRestrict v) := Subtype.ext (by
        obtain ⟨w, hw⟩ := ((u l).symm ((r l).rangeRestrict v)).2; change p l ((u l).symm _ : V) = ((u l).symm _ : V); rw [← hw, hp])
      change (u l ((p l).rangeRestrict ((u l).symm ((r l).rangeRestrict v) : V)) : W) = _
      rw [h1, LinearEquiv.apply_symm_apply]; rfl)
    (fun l j v => by
      have h1 : (p l).rangeRestrict ((casimirRep hx (h / 2) (σ j) : Module.End ℂ V) v) =
          (casimirRep (restrict_relations hx (hxL l)) (h / 2) (σ j) : Module.End ℂ (LinearMap.range (p l))) ((p l).rangeRestrict v) := Subtype.ext (by
        rw [hres]; exact (LinearMap.congr_fun (hcomm j _).eq v).symm)
      change (u l ((p l).rangeRestrict _) : W) = ρ.lusztigT N j (u l ((p l).rangeRestrict v))
      rw [h1, hu])
  exact ⟨U, hU1, hU2⟩

end KZHolonomy
