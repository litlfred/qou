import MathlibExt.FormalNatural
import MathlibExt.GenericIntertwiner
import Mathlib.LinearAlgebra.Trace

/-!
# Natural families of operators with formal parameter

`expand c` is the operator `Σ c_n Xⁿ` over `k⟦X⟧`.

`formal_intertwine`: let `x_i`, `A_n` be operators on `k^ι` and `y_i`, `B_n` operators on `k^{ι'}`, such that every map with `G x_i = y_i G` for all `i` satisfies
`G A_n = B_n G` for all `n`. Then every map over the field of fractions of `k⟦X⟧` with `G x_i = y_i G` satisfies `G (Σ A_n Xⁿ) = (Σ B_n Xⁿ) G`.

`finrank_range_eq`: an idempotent matrix over a commutative ring has the same rank after all homomorphisms to fields of characteristic zero, if one of them is injective.

Base ring: any commutative ring `k`.
-/

set_option autoImplicit false

namespace GenericSolution

open PowerSeries

variable {ι ι' I : Type*} [Fintype ι] [DecidableEq ι] [Fintype ι'] [DecidableEq ι']

section Expand

variable {k : Type*} [CommRing k]

/-- The operator over `k⟦X⟧` with the coefficients `c n` of `Xⁿ`. -/
noncomputable def expand (c : ℕ → Module.End k (ι → k)) : Module.End k⟦X⟧ (ι → k⟦X⟧) := ofEnt fun a b => mk fun n => ent (c n) a b

theorem ent_expand (c : ℕ → Module.End k (ι → k)) (a b : ι) : ent (expand c) a b = mk fun n => ent (c n) a b := ent_ofEnt _ a b

theorem expand_mul (c d : ℕ → Module.End k (ι → k)) : expand c * expand d = expand fun n => ∑ p ∈ Finset.antidiagonal n, c p.1 * d p.2 :=
  ext_ent fun a b => PowerSeries.ext fun n => by
    rw [ent_mul, map_sum, ent_expand, coeff_mk]
    simp only [ent_expand, coeff_mul, coeff_mk]
    have h2 : ∀ (S : Finset (ℕ × ℕ)) (f : ℕ × ℕ → Module.End k (ι → k)), ent (∑ a ∈ S, f a) a b = ∑ p ∈ S, ent (f p) a b := fun S f => by
      rw [ent, LinearMap.sum_apply, Finset.sum_apply]; rfl
    rw [h2, Finset.sum_comm]
    simp only [ent_mul]

theorem expand_injective : Function.Injective (expand (ι := ι) (k := k)) := fun c d h => funext fun n => ext_ent fun a b => by
  have := congrArg (fun T => coeff n (ent T a b)) h
  simpa only [ent_expand, coeff_mk] using this

end Expand

omit [Fintype ι'] [DecidableEq ι'] in
/-- A map of free modules, in coordinates. -/
theorem apply_sum {A : Type*} [CommRing A] (g : (ι → A) →ₗ[A] (ι' → A)) (v : ι → A) (a : ι') : g v a = ∑ c, g (Pi.single c 1) a * v c := by
  conv_lhs => rw [pi_eq_sum_univ' v]
  rw [map_sum, Finset.sum_apply]
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [map_smul, Pi.smul_apply, smul_eq_mul, mul_comm]

theorem intertwine_iff {A : Type*} [CommRing A] (g : (ι → A) →ₗ[A] (ι' → A)) (S : Module.End A (ι → A)) (T : Module.End A (ι' → A)) :
    g ∘ₗ S = T ∘ₗ g ↔ ∀ a b, ∑ c, g (Pi.single c 1) a * ent S c b = ∑ c, ent T a c * g (Pi.single b 1) c := by
  constructor
  · intro h a b
    have h1 := congrFun (LinearMap.congr_fun h (Pi.single b 1)) a
    rw [LinearMap.comp_apply, LinearMap.comp_apply, apply_sum g, apply_ent] at h1
    exact h1
  · refine fun h => LinearMap.pi_ext' fun b => LinearMap.ext_ring (funext fun a => ?_)
    change g (S (Pi.single b 1)) a = T (g (Pi.single b 1)) a
    rw [apply_sum g, apply_ent]
    exact h a b

theorem formal_intertwine {k K : Type*} [CommRing k] [CommRing K] [Algebra k⟦X⟧ K] [IsFractionRing k⟦X⟧ K] {x : I → Module.End k (ι → k)}
    {y : I → Module.End k (ι' → k)} {A : ℕ → Module.End k (ι → k)} {B : ℕ → Module.End k (ι' → k)}
    (h : ∀ G : (ι → k) →ₗ[k] (ι' → k), (∀ i, G ∘ₗ x i = y i ∘ₗ G) → ∀ n, G ∘ₗ A n = B n ∘ₗ G) {g : (ι → K) →ₗ[K] (ι' → K)}
    (hg : ∀ i, g ∘ₗ mapEnd ((algebraMap k⟦X⟧ K).comp C) (x i) = mapEnd ((algebraMap k⟦X⟧ K).comp C) (y i) ∘ₗ g) :
    g ∘ₗ mapEnd (algebraMap k⟦X⟧ K) (expand A) = mapEnd (algebraMap k⟦X⟧ K) (expand B) ∘ₗ g := by
  refine (intertwine_iff g _ _).2 fun a b => ?_
  simp only [ent_mapEnd, ent_expand]
  refine formal_natural (x := fun i c b => ent (x i) c b) (y := fun i a c => ent (y i) a c) (A := fun n c b => ent (A n) c b) (B := fun n a c => ent (B n) a c)
    (F := fun a c => g (Pi.single c 1) a) (fun G hG n a b => ?_) (fun i a b => ?_) a b
  · let G' : (ι → k) →ₗ[k] (ι' → k) := LinearMap.pi fun a => ∑ c, G a c • LinearMap.proj c
    have hG' : ∀ a c, G' (Pi.single c 1) a = G a c := fun a c => by
      rw [LinearMap.pi_apply, LinearMap.sum_apply]
      simp [Pi.single_apply]
    have h1 := (intertwine_iff G' (A n) (B n)).1 (h G' (fun i => (intertwine_iff G' _ _).2 fun a b => by simpa only [hG'] using hG i a b) n) a b
    simpa only [hG'] using h1
  · have h1 := (intertwine_iff g _ _).1 (hg i) a b
    simpa only [ent_mapEnd] using h1

theorem trace_ent {A : Type*} [CommRing A] (T : Module.End A (ι → A)) : LinearMap.trace A (ι → A) T = ∑ a, ent T a a := by
  rw [LinearMap.trace_eq_matrix_trace A (Pi.basisFun A ι)]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Matrix.diag_apply, LinearMap.toMatrix_apply, Pi.basisFun_apply, Pi.basisFun_repr]; rfl

omit [DecidableEq ι] in
theorem trace_idempotent {F : Type*} [Field F] {T : Module.End F (ι → F)} (h : T * T = T) :
    LinearMap.trace F (ι → F) T = Module.finrank F (LinearMap.range T) :=
  LinearMap.IsProj.trace (p := LinearMap.range T) (f := T) ⟨fun v => ⟨v, rfl⟩, by rintro _ ⟨v, rfl⟩; exact LinearMap.congr_fun h v⟩

theorem cast_finrank {R F : Type*} [CommRing R] [Field F] (φ : R →+* F) {T : Module.End R (ι → R)} (h : T * T = T) :
    φ (∑ a, ent T a a) = (Module.finrank F (LinearMap.range (mapEnd φ T)) : F) := by
  rw [← trace_idempotent (T := mapEnd φ T) (by rw [← map_mul, h]), trace_ent, map_sum]
  exact Finset.sum_congr rfl fun a _ => (ent_mapEnd φ T a a).symm

theorem finrank_range_eq {R F F' : Type*} [CommRing R] [Field F] [CharZero F] [Field F'] [CharZero F'] {φ : R →+* F} (hφ : Function.Injective φ) (π : R →+* F')
    {T : Module.End R (ι → R)} (h : T * T = T) :
    Module.finrank F (LinearMap.range (mapEnd φ T)) = Module.finrank F' (LinearMap.range (mapEnd π T)) := by
  have h1 := cast_finrank φ h
  have h2 : ∑ a, ent T a a = (Module.finrank F (LinearMap.range (mapEnd φ T)) : R) := hφ (by rw [h1, map_natCast])
  have h4 := cast_finrank π h
  rw [h2, map_natCast] at h4
  exact_mod_cast h4

end GenericSolution
