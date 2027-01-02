import MathlibExt.QuantumCasimir.AllTypes
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FreeModule.PID

/-!
# Every finite-dimensional module deforms

Let `𝔤` be a complex semisimple Lie algebra with Cartan matrix `a`, `R` a principal ideal domain that contains `ℚ`, and `q ∈ Rˣ` any unit.

**`exists_deformation`**: for every finite-dimensional module `V` of `𝔤` there is a module `W` of `U_q(𝔤)`, free of finite rank over `R`, with the weight
multiplicities of `V`. The same holds for a module `V` of `U_{q'}(𝔤)` over a field, if `q'` is not a root of unity.

For `R = ℂ⟦h⟧` and `q = e^h` this is the module of `U_h(𝔤)` that corresponds to `V⟦h⟧`.

*Proof.* `V` is a direct sum of highest-weight modules (`reducible_all`). For each highest weight take the module of `exists_free_specialisation`. ∎

Base ring: a principal ideal domain that contains `ℚ`, for `W`. The module `V` is over a field of characteristic `0`, because it has to be a direct sum
of simple modules.

-- Ref: [chari1994guide] Chari–Pressley, "A Guide to Quantum Groups", §10.1
-/

set_option autoImplicit false

universe u v

namespace QuantumWeight.QWt

variable {I : Type} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ} {R : Type u} [CommRing R] [IsDomain R] [IsPrincipalIdealRing R]
  {k : Type v} [Field k] [CharZero k]

theorem finrank_prod_P {q : Rˣ} {M N : Type u} [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M]
    [AddCommGroup N] [Module R N] [Module.Free R N] [Module.Finite R N] (ρ : QWt q a d (Module.End R M)) (σ : QWt q a d (Module.End R N)) (μ : I → ℤ) :
    Module.finrank R (LinearMap.range ((ρ.prod σ).P μ)) = Module.finrank R (LinearMap.range (ρ.P μ)) + Module.finrank R (LinearMap.range (σ.P μ)) := by
  have h : LinearMap.range ((ρ.prod σ).P μ) = (LinearMap.range (ρ.P μ)).prod (LinearMap.range (σ.P μ)) := by
    refine Submodule.ext fun z => ⟨?_, ?_⟩
    · rintro ⟨w, rfl⟩; exact ⟨⟨w.1, rfl⟩, ⟨w.2, rfl⟩⟩
    · rintro ⟨⟨x, hx⟩, ⟨y, hy⟩⟩; exact ⟨(x, y), Prod.ext hx hy⟩
  let e : (LinearMap.range (ρ.P μ)).prod (LinearMap.range (σ.P μ)) ≃ₗ[R] LinearMap.range (ρ.P μ) × LinearMap.range (σ.P μ) :=
    { toFun := fun z => (⟨z.1.1, z.2.1⟩, ⟨z.1.2, z.2.2⟩), invFun := fun z => ⟨(z.1, z.2), z.1.2, z.2.2⟩
      map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl, left_inv := fun _ => rfl, right_inv := fun _ => rfl }
  rw [h, e.finrank_eq, Module.finrank_prod]

/-- **Every finite-dimensional module of `𝔤` deforms to a module of `U_q(𝔤)`, free of finite rank.** -/
theorem exists_deformation (h : FinType a d) (hoff : ∀ i j, i ≠ j → a i j ≤ 0) [Algebra ℚ R] (q : Rˣ) {q' : kˣ} (hq' : Regular q') {V : Type v} [AddCommGroup V] [Module k V]
    [FiniteDimensional k V] (ρ : QWt q' a d (Module.End k V)) :
    ∃ (W : Type u) (_ : AddCommGroup W) (_ : Module R W) (_ : Module.Free R W) (_ : Module.Finite R W) (σ : QWt q a d (Module.End R W)),
      ∀ μ, Module.finrank R (LinearMap.range (σ.P μ)) = Module.finrank k (LinearMap.range (ρ.P μ)) := by
  obtain ⟨ht, hht⟩ := h.exists_ht
  induction hn : Module.finrank k V using Nat.strong_induction_on generalizing V with
  | _ n ih =>
    by_cases h0 : ∃ x : V, x ≠ 0
    · obtain ⟨x, hx⟩ := h0
      obtain ⟨lam, v, hv0, hv, hmax⟩ := ρ.exists_max_weight ht hx
      have hE : ∀ i, ρ.E i v = 0 := fun i => by
        have h1 := LinearMap.congr_fun (ρ.E_P i lam) v
        rw [Module.End.mul_apply, hv, hmax _ (by rw [map_add]; have := hht i; omega)] at h1
        exact h1
      have hL := stable_span ρ hv hE
      obtain ⟨C, hC, hc⟩ := reducible_all h hq' ρ _ hL
      have h1 : (⟨v, Submodule.subset_span ⟨[], rfl⟩⟩ : Submodule.span k (Set.range (ρ.word v))) ≠ 0 := fun h => hv0 (congrArg Subtype.val h)
      have hlt : Module.finrank k C < n := by
        rw [← hn]
        refine Submodule.finrank_lt fun h => hv0 ?_
        have h2 := hc.inf_eq_bot
        rw [h, inf_top_eq] at h2
        exact (Submodule.mem_bot k).mp (h2 ▸ Submodule.subset_span ⟨[], rfl⟩)
      obtain ⟨W₁, _, _, σ₁, -, -, -, _, _, h₁⟩ := exists_free_specialisation h hoff q
        (dominant_of_generic hht h.diag (fun i _ hm => (qIntZ_ne_zero_all h hq' i hm).isUnit) hv hE hv0)
      obtain ⟨W₂, _, _, _, _, σ₂, h₂⟩ := ih _ hlt (ρ.restrict hC) rfl
      exact ⟨W₁ × W₂, inferInstance, inferInstance, inferInstance, inferInstance, σ₁.prod σ₂, fun μ => by
        rw [finrank_prod_P, h₁, h₂, finrank_P_split hc hL hC, finrank_eq_genMult h hoff hq' (restrict_isHighest hv hE) h1]⟩
    · push_neg at h0
      let σ : QWt q a d (Module.End R PUnit.{u + 1}) :=
        { E := 0, F := 0, S := ∅, P := 0, P_mul := fun _ _ => Subsingleton.elim _ _, P_sum := Subsingleton.elim _ _, E_P := fun _ _ => Subsingleton.elim _ _
          F_P := fun _ _ => Subsingleton.elim _ _, EF := fun _ _ _ => Subsingleton.elim _ _, serre_E := fun _ _ _ => Subsingleton.elim _ _
          serre_F := fun _ _ _ => Subsingleton.elim _ _ }
      haveI : Subsingleton V := ⟨fun x y => (h0 x).trans (h0 y).symm⟩
      exact ⟨PUnit, inferInstance, inferInstance, inferInstance, inferInstance, σ, fun μ => by
        rw [Module.finrank_zero_of_subsingleton, Module.finrank_zero_of_subsingleton]⟩

end QuantumWeight.QWt
