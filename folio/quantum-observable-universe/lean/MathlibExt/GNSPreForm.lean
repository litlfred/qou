import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.Algebra.Star.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Finsupp.Basic
import Mathlib.Algebra.BigOperators.Finprod
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Finsupp.Basic
import Mathlib.Tactic.Ring

/-!
# The Gelfand–Naimark–Segal pre-form over a commutative ring with an involution

Let `H` be a ring with an involution that is an algebra over `S`, and `R` a commutative ring with an
involution that is an `S`-algebra. For an `S`-linear `φ : H → R`, formal `R`-combinations of
elements of `H` carry the sesquilinear form `⟨u, v⟩ = Σ (u x)* (v y) φ (x* y)` (`form`), and `H` acts
on them by left multiplication (`lmul`), with `⟨a u, v⟩ = ⟨u, a* v⟩` (`form_lmul`). A family `F` of
such functionals gives the summed form `preForm F` on families of combinations (`Pre`), and the action
`act`. When every `F i` is hermitian and positive (`IsPositive`) the summed form is hermitian
(`star_preForm`) and positive (`preForm_self_nonneg`).

For `R = ℂ` with its order and `S = ℚ` this is the pre-Hilbert space of the Gelfand–Naimark–Segal
construction for all states at once (`QOU.Transcendental.MathlibExt.BostConnes.Enveloping`). Nothing
here uses a norm, a limit or the real numbers.

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace MathlibExt.GNS

open Finsupp

variable {ι S R H : Type*} [CommSemiring S] [CommRing R] [StarRing R] [Algebra S R]
  [Ring H] [StarRing H] [Algebra S H]

/-- A hermitian positive functional: `φ (x* y)` is hermitian in `x, y`, and
`Σ c_x* c_y φ (x* y) ≥ 0` over every finite set. -/
structure IsPositive [PartialOrder R] (φ : H →ₗ[S] R) : Prop where
  herm : ∀ x y : H, starRingEnd R (φ (star y * x)) = φ (star x * y)
  nonneg : ∀ (s : Finset H) (c : H → R),
    0 ≤ ∑ x ∈ s, ∑ y ∈ s, starRingEnd R (c x) * c y * φ (star x * y)

/-- The value of `φ` on `x* v` for a formal combination `v`. -/
noncomputable def pair (φ : H →ₗ[S] R) (x : H) : (H →₀ R) →ₗ[R] R :=
  linearCombination R fun y => φ (star x * y)

variable {φ : H →ₗ[S] R}

omit [StarRing R] in
theorem pair_apply (x : H) (v : H →₀ R) : pair φ x v = v.sum fun y d => d * φ (star x * y) := by
  simp only [pair, linearCombination_apply, smul_eq_mul]

/-- The form of one functional. -/
noncomputable def form (φ : H →ₗ[S] R) (u v : H →₀ R) : R :=
  u.sum fun x c => starRingEnd R c * pair φ x v

theorem form_add_left (u u' v : H →₀ R) : form φ (u + u') v = form φ u v + form φ u' v :=
  sum_add_index' (fun _ => by rw [map_zero, zero_mul]) fun _ _ _ => by rw [map_add, add_mul]

theorem form_smul_left (r : R) (u v : H →₀ R) :
    form φ (r • u) v = starRingEnd R r * form φ u v := by
  rw [form, sum_smul_index' fun _ => by rw [map_zero, zero_mul], form, Finsupp.mul_sum]
  exact Finset.sum_congr rfl fun x _ => by simp only [smul_eq_mul, map_mul]; ring

theorem form_add_right (u v v' : H →₀ R) : form φ u (v + v') = form φ u v + form φ u v' := by
  simp only [form, map_add, mul_add, sum_add]

theorem form_zero_left (v : H →₀ R) : form φ 0 v = 0 := rfl

theorem form_zero_right (u : H →₀ R) : form φ u 0 = 0 := by
  simp only [form, map_zero, mul_zero, Finset.sum_const_zero, Finsupp.sum]

theorem form_smul_right (r : R) (u v : H →₀ R) : form φ u (r • v) = r * form φ u v := by
  rw [form, form, Finsupp.mul_sum]
  exact Finset.sum_congr rfl fun x _ => by simp only [map_smul, smul_eq_mul]; ring

theorem form_eq_sum (u v : H →₀ R) : form φ u v =
    ∑ x ∈ u.support, ∑ y ∈ v.support, starRingEnd R (u x) * v y * φ (star x * y) := by
  refine Finset.sum_congr rfl fun x _ => ?_
  dsimp only
  rw [pair_apply, Finsupp.sum, Finset.mul_sum]
  exact Finset.sum_congr rfl fun y _ => by ring

theorem star_form [PartialOrder R] (hφ : IsPositive φ) (u v : H →₀ R) :
    starRingEnd R (form φ v u) = form φ u v := by
  rw [form_eq_sum, form_eq_sum, map_sum, Finset.sum_comm' (t' := v.support) (s' := fun _ => u.support)
    (by simp)]
  refine Finset.sum_congr rfl fun y _ => ?_
  rw [map_sum]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [map_mul, map_mul, starRingEnd_self_apply, hφ.herm]
  ring

theorem form_self_nonneg [PartialOrder R] (hφ : IsPositive φ) (u : H →₀ R) : 0 ≤ form φ u u := by
  rw [form_eq_sum]; exact hφ.nonneg _ _

/-- Left multiplication on formal combinations. -/
noncomputable def lmul (a : H) : (H →₀ R) →ₗ[R] (H →₀ R) := lmapDomain R R (a * ·)

omit [StarRing R] [Algebra S R] [StarRing H] [Algebra S H] in
theorem lmul_single (a x : H) (c : R) : lmul a (single x c) = single (a * x) c :=
  mapDomain_single

omit [StarRing R] in
theorem pair_lmul (a x : H) (v : H →₀ R) : pair φ x (lmul a v) = pair φ (star a * x) v := by
  induction v using Finsupp.induction_linear with
  | zero => rw [map_zero, map_zero, map_zero]
  | add v w hv hw => rw [map_add, map_add, map_add, hv, hw]
  | single y c =>
    rw [lmul_single, pair, pair, linearCombination_single, linearCombination_single,
      star_mul, star_star, mul_assoc]

theorem form_lmul (a : H) (u v : H →₀ R) : form φ (lmul a u) v = form φ u (lmul (star a) v) := by
  induction u using Finsupp.induction_linear with
  | zero => rw [map_zero]; rfl
  | add u w hu hw => rw [map_add, form_add_left, form_add_left, hu, hw]
  | single x c =>
    rw [lmul_single, form, form, sum_single_index (by rw [map_zero, zero_mul]),
      sum_single_index (by rw [map_zero, zero_mul]), pair_lmul, star_star]

theorem form_lmul_add (a b : H) (u v : H →₀ R) :
    form φ u (lmul (a + b) v) = form φ u (lmul a v) + form φ u (lmul b v) := by
  rw [← form_add_right]
  refine Finset.sum_congr rfl fun x _ => ?_
  dsimp only
  congr 1
  rw [map_add]
  induction v using Finsupp.induction_linear with
  | zero => simp only [map_zero, add_zero]
  | add v w hv hw => simp only [map_add, hv, hw]; ring
  | single y c =>
    simp only [lmul_single, pair, linearCombination_single, smul_eq_mul]
    rw [add_mul, mul_add, map_add, mul_add]

theorem form_lmul_smul (s : S) (a : H) (u v : H →₀ R) :
    form φ u (lmul (s • a) v) = algebraMap S R s * form φ u (lmul a v) := by
  rw [form, form, Finsupp.mul_sum]
  refine Finset.sum_congr rfl fun x _ => ?_
  have h1 : pair φ x (lmul (s • a) v) = algebraMap S R s * pair φ x (lmul a v) := by
    induction v using Finsupp.induction_linear with
    | zero => simp only [map_zero, mul_zero]
    | add v w hv hw => simp only [map_add, hv, hw]; ring
    | single y c =>
      simp only [lmul_single, pair, linearCombination_single, smul_eq_mul]
      rw [smul_mul_assoc, mul_smul_comm, map_smul, Algebra.smul_def]; ring
  dsimp only
  rw [h1]; ring

/-! ### Families of combinations -/

variable (ι R H) in
/-- Families of formal combinations, one for each index, almost all zero. -/
def Pre : Type _ := ι →₀ (H →₀ R)

noncomputable instance : AddCommGroup (Pre ι R H) := inferInstanceAs (AddCommGroup (ι →₀ (H →₀ R)))
noncomputable instance : Module R (Pre ι R H) := inferInstanceAs (Module R (ι →₀ (H →₀ R)))

/-- The component at an index. -/
def Pre.at (u : Pre ι R H) (i : ι) : H →₀ R := DFunLike.coe (F := ι →₀ (H →₀ R)) u i

/-- The indices with a nonzero component. -/
def Pre.supp (u : Pre ι R H) : Finset ι := Finsupp.support (α := ι) (M := H →₀ R) u

omit [StarRing R] [Algebra S R] [Ring H] [StarRing H] [Algebra S H] in
theorem Pre.ext' {u v : Pre ι R H} (h : ∀ i, u.at i = v.at i) : u = v := Finsupp.ext h
omit [StarRing R] [Algebra S R] [Ring H] [StarRing H] [Algebra S H] in
theorem Pre.at_add (u v : Pre ι R H) (i : ι) : (u + v).at i = u.at i + v.at i := rfl
omit [StarRing R] [Algebra S R] [Ring H] [StarRing H] [Algebra S H] in
theorem Pre.at_smul (r : R) (u : Pre ι R H) (i : ι) : (r • u).at i = r • u.at i := rfl
omit [StarRing R] [Algebra S R] [Ring H] [StarRing H] [Algebra S H] in
theorem Pre.at_eq_zero {u : Pre ι R H} {i : ι} (h : i ∉ u.supp) : u.at i = 0 :=
  Finsupp.notMem_support_iff.1 h

/-- The summed form on `Pre ι R H` of a family `F` of functionals. -/
noncomputable def preForm (F : ι → H →ₗ[S] R) (u v : Pre ι R H) : R :=
  ∑ i ∈ u.supp, form (F i) (u.at i) (v.at i)

variable {F : ι → H →ₗ[S] R}

theorem preForm_eq_sum {u v : Pre ι R H} {s : Finset ι} (h : u.supp ⊆ s) :
    preForm F u v = ∑ i ∈ s, form (F i) (u.at i) (v.at i) :=
  Finset.sum_subset h fun i _ hi => by rw [Pre.at_eq_zero hi, form_zero_left]

theorem star_preForm [PartialOrder R] (hF : ∀ i, IsPositive (F i)) (u v : Pre ι R H) :
    starRingEnd R (preForm F v u) = preForm F u v := by
  have h1 : preForm F u v = ∑ᶠ i, form (F i) (u.at i) (v.at i) :=
    (finsum_eq_sum_of_support_subset _ fun i hi => by
      by_contra h; exact hi (by dsimp only; rw [Pre.at_eq_zero h, form_zero_left])).symm
  have h2 : starRingEnd R (preForm F v u) = ∑ᶠ i, form (F i) (u.at i) (v.at i) := by
    rw [preForm, map_sum, Finset.sum_congr rfl fun i _ => star_form (hF i) _ _]
    exact (finsum_eq_sum_of_support_subset _ fun i hi => by
      by_contra h; exact hi (by dsimp only; rw [Pre.at_eq_zero h, form_zero_right])).symm
  rw [h1, h2]

theorem preForm_self_nonneg [PartialOrder R] [IsOrderedAddMonoid R] (hF : ∀ i, IsPositive (F i))
    (u : Pre ι R H) : 0 ≤ preForm F u u :=
  Finset.sum_nonneg fun i _ => form_self_nonneg (hF i) (u.at i)

theorem preForm_add_right (u v w : Pre ι R H) :
    preForm F u (v + w) = preForm F u v + preForm F u w := by
  rw [preForm, preForm, preForm, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun i _ => by rw [Pre.at_add, form_add_right]

theorem preForm_smul_right (r : R) (u v : Pre ι R H) :
    preForm F u (r • v) = r * preForm F u v := by
  rw [preForm, preForm, Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ => by rw [Pre.at_smul, form_smul_right]

/-- **Left multiplication on `Pre ι R H`.** -/
noncomputable def act (a : H) : Pre ι R H →ₗ[R] Pre ι R H :=
  Finsupp.mapRange.linearMap (α := ι) (lmul a)

omit [StarRing R] [Algebra S R] [StarRing H] [Algebra S H] in
theorem at_act (a : H) (u : Pre ι R H) (i : ι) : (act a u).at i = lmul a (u.at i) := rfl

omit [StarRing R] [Algebra S R] [StarRing H] [Algebra S H] in
theorem supp_act (a : H) (u : Pre ι R H) : (act a u).supp ⊆ u.supp :=
  Finsupp.support_mapRange (hf := map_zero (lmul a))

theorem preForm_act (a : H) (u v : Pre ι R H) :
    preForm F (act a u) v = preForm F u (act (star a) v) := by
  rw [preForm_eq_sum (supp_act a u), preForm]
  exact Finset.sum_congr rfl fun i _ => by rw [at_act, at_act, form_lmul]

omit [StarRing R] [Algebra S R] [StarRing H] [Algebra S H] in
theorem act_mul (a b : H) (u : Pre ι R H) : act (a * b) u = act a (act b u) := by
  refine Pre.ext' fun i => ?_
  show mapDomain _ _ = mapDomain _ (mapDomain _ _)
  rw [← mapDomain_comp]
  congr 1
  exact funext fun x => mul_assoc a b x

omit [StarRing R] [Algebra S R] [StarRing H] [Algebra S H] in
theorem act_one (u : Pre ι R H) : act 1 u = u := by
  refine Pre.ext' fun i => ?_
  show mapDomain _ _ = _
  simp only [one_mul]
  exact mapDomain_id

theorem preForm_act_add (a b : H) (u v : Pre ι R H) :
    preForm F u (act (a + b) v) = preForm F u (act a v) + preForm F u (act b v) := by
  rw [preForm, preForm, preForm, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun i _ => form_lmul_add a b (u.at i) (v.at i)

theorem preForm_act_smul (s : S) (a : H) (u v : Pre ι R H) :
    preForm F u (act (s • a) v) = algebraMap S R s * preForm F u (act a v) := by
  rw [preForm, preForm, Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ => form_lmul_smul s a (u.at i) (v.at i)

end MathlibExt.GNS
