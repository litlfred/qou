import BraidKnotOctonion.MatrixTits

/-!
# Linear maps on the polynomials with fixed row degrees

* `rows_ext`: two linear maps on `rows ν` are equal if they agree on the monomials.
* `ExpAt.restrict`: if `exp(x) f = g` is a finite sum, `f` lies in a submodule and `x` preserves it, the same holds in the submodule.

Base ring: any commutative ring (for `ExpAt` a `ℚ`-algebra).
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MatrixFock

variable {R : Type*} [CommRing R] {m n : ℕ}

theorem rows_ext {ν : Fin (n + 1) → ℕ} {W : Type*} [AddCommGroup W] [Module R W] {F G : rows R m ν →ₗ[R] W}
    (h : ∀ M (hM : M ∈ rowSet m ν), F ⟨Finsupp.single M 1, mon_mem_rows hM⟩ = G ⟨Finsupp.single M 1, mon_mem_rows hM⟩) : F = G := by
  have h1 : rows R m ν ≤ (LinearMap.eqLocus F G).map (rows R m ν).subtype := by
    refine (Finsupp.supported_eq_span_single R (rowSet m ν)).trans_le (Submodule.span_le.2 ?_)
    rintro _ ⟨M, hM, rfl⟩
    exact ⟨_, h M hM, rfl⟩
  refine LinearMap.ext fun f => ?_
  obtain ⟨g, hg, e⟩ := h1 f.2
  rw [show f = g from Subtype.ext e.symm]
  exact hg

theorem ExpAt.restrict [Algebra ℚ R] {V : Type*} [AddCommGroup V] [Module R V] {x : Module.End R V} {S : Submodule R V}
    (hS : ∀ v ∈ S, x v ∈ S) {f g : V} (hf : f ∈ S) (h : ExpAt x f g) :
    ∃ hg : g ∈ S, ExpAt (x.restrict hS) ⟨f, hf⟩ ⟨g, hg⟩ := by
  obtain ⟨N, h⟩ := h
  have hp : ∀ (r : ℕ) (v : S), (((x.restrict hS) ^ r) v : V) = (x ^ r) v := fun r => by
    induction r with
    | zero => exact fun _ => rfl
    | succ r ih => intro v; rw [pow_succ, pow_succ, Module.End.mul_apply, Module.End.mul_apply, ih]; rfl
  have he : ∀ K, (expSum (x.restrict hS) K ⟨f, hf⟩ : V) = expSum x K f := fun K => by
    rw [expSum_eq, expSum_eq, LinearMap.sum_apply, LinearMap.sum_apply, AddSubmonoidClass.coe_finset_sum]
    exact Finset.sum_congr rfl fun r _ => by
      rw [LinearMap.smul_apply, LinearMap.smul_apply, Submodule.coe_smul, hp]
  exact ⟨by rw [← h N le_rfl, ← he]; exact Subtype.property _, N, fun K hK => Subtype.ext ((he K).trans (h K hK))⟩

end QOU.SchurWeyl.MatrixFock
