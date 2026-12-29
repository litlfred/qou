import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.LinearAlgebra.Finsupp.LSum
import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.BigOperators.Finsupp.Basic

/-!
# Operators on one tensor factor, and the operator trace

`R` is a commutative ring and `J →₀ R` is the free module on `J`, so `(A × B) →₀ R` is the tensor
product of `A →₀ R` and `B →₀ R` with its product basis. This file gives

* `fib e g`: the operator `1 ⊗ g` on `L →₀ R`, for a splitting `e : L ≃ A × B` of the index set;
* `pTr f`: the operator trace `Sp` of Murakami–Murakami, `End (V ⊗ W) → End V`, for `W` of finite rank;
* `tr`: the trace, with `tr (f g) = tr (g f)` and `tr (pTr f) = tr f`;
* `mapE φ`: change of the ground ring along `φ`.

-- Ref: [murakami-murakami2001] §1
-/

namespace MathlibExt.KashaevJones

open Finsupp

variable {R S : Type*} [CommRing R] [CommRing S] {A B C D J K L ι : Type*}

/-- Operators on the free module with basis `J`. -/
abbrev Op (R J : Type*) [CommRing R] := Module.End R (J →₀ R)

theorem op_ext {f g : Op R J} (h : ∀ a, f (single a 1) = g (single a 1)) : f = g :=
  lhom_ext' fun a => LinearMap.ext_ring (h a)

/-- `1 ⊗ g`, where `e` splits the index set as `A × B` and `g` acts on the factor `B`. -/
noncomputable def fibL (e : L ≃ A × B) (g : Op R B) : Op R L :=
  linearCombination R fun l => mapDomain (fun b => e.symm ((e l).1, b)) (g (single (e l).2 1))

theorem fibL_map (e : L ≃ A × B) (g : Op R B) (a : A) (v : B →₀ R) :
    fibL e g (mapDomain (fun b => e.symm (a, b)) v) = mapDomain (fun b => e.symm (a, b)) (g v) := by
  suffices h : fibL e g ∘ₗ lmapDomain R R (fun b => e.symm (a, b)) =
      lmapDomain R R (fun b => e.symm (a, b)) ∘ₗ g from LinearMap.congr_fun h v
  refine lhom_ext' fun b => LinearMap.ext_ring ?_
  simp [fibL, linearCombination_single]

theorem fibL_single (e : L ≃ A × B) (g : Op R B) (l : L) :
    fibL e g (single l 1) = mapDomain (fun b => e.symm ((e l).1, b)) (g (single (e l).2 1)) := by
  simp [fibL, linearCombination_single]

/-- `1 ⊗ g` as a homomorphism of rings in `g`. -/
noncomputable def fib (e : L ≃ A × B) : Op R B →ₐ[R] Op R L :=
  AlgHom.ofLinearMap
    { toFun := fibL e
      map_add' := fun f g => op_ext fun l => by simp [fibL_single, mapDomain_add]
      map_smul' := fun c g => op_ext fun l => by simp [fibL_single, mapDomain_smul] }
    (op_ext fun l => by simp [fibL_single, mapDomain_single])
    (fun f g => op_ext fun l => by simp [fibL_single, fibL_map])

theorem fib_single (e : L ≃ A × B) (g : Op R B) (l : L) :
    fib e g (single l 1) = mapDomain (fun b => e.symm ((e l).1, b)) (g (single (e l).2 1)) :=
  fibL_single e g l

theorem fib_map (e : L ≃ A × B) (g : Op R B) (a : A) (v : B →₀ R) :
    fib e g (mapDomain (fun b => e.symm (a, b)) v) = mapDomain (fun b => e.symm (a, b)) (g v) :=
  fibL_map e g a v

/-- Operators on complementary factors commute. -/
theorem fib_comm (e : L ≃ A × B) (f : Op R A) (g : Op R B) :
    fib (e.trans (Equiv.prodComm A B)) f * fib e g = fib e g * fib (e.trans (Equiv.prodComm A B)) f := by
  refine op_ext fun l => ?_
  obtain ⟨⟨a, b⟩, rfl⟩ := e.symm.surjective l
  rw [Module.End.mul_apply, Module.End.mul_apply, fib_single, fib_single]
  simp only [Equiv.apply_symm_apply, Equiv.trans_apply, Equiv.prodComm_apply, Prod.swap,
    Equiv.symm_trans_apply, Equiv.prodComm_symm]
  have h1 : ∀ v : B →₀ R, fib (e.trans (Equiv.prodComm A B)) f (mapDomain (fun b => e.symm (a, b)) v) =
      v.sum fun b c => c • mapDomain (fun a => e.symm (a, b)) (f (single a 1)) := by
    intro v
    rw [mapDomain, map_finsuppSum]
    refine sum_congr fun b _ => ?_
    rw [← mul_one (v b), ← smul_eq_mul, ← smul_single, map_smul, fib_single]
    simp [Prod.swap]
  have h2 : ∀ u : A →₀ R, fib e g (mapDomain (fun a => e.symm (a, b)) u) =
      u.sum fun a c => c • mapDomain (fun b => e.symm (a, b)) (g (single b 1)) := by
    intro u
    rw [mapDomain, map_finsuppSum]
    refine sum_congr fun a _ => ?_
    rw [← mul_one (u a), ← smul_eq_mul, ← smul_single, map_smul, fib_single]
    simp
  rw [h1, h2]
  simp only [mapDomain, smul_sum, smul_single, smul_eq_mul]
  rw [sum_comm]
  exact sum_congr fun _ _ => sum_congr fun _ _ => by rw [mul_comm]

/-! ### The operator trace -/

section Trace

variable [Fintype ι]

/-- The part of a vector of `V ⊗ W` whose `W`-coordinate is `x`. -/
noncomputable def slice (x : ι) : (J × ι →₀ R) →ₗ[R] (J →₀ R) :=
  lcomapDomain (fun a => (a, x)) fun _ _ h => (Prod.mk.inj h).1

omit [Fintype ι] in
@[simp] theorem slice_apply (x : ι) (v : J × ι →₀ R) (a : J) : slice x v a = v (a, x) := rfl

/-- **The operator trace** `Sp : End (V ⊗ W) → End V`, `W` free with the finite basis `ι`. -/
noncomputable def pTr : Op R (J × ι) →ₗ[R] Op R J where
  toFun f := ∑ x, slice x ∘ₗ f ∘ₗ lmapDomain R R fun a => (a, x)
  map_add' f g := by simp [← Finset.sum_add_distrib, LinearMap.add_comp, LinearMap.comp_add]
  map_smul' c f := by simp [Finset.smul_sum, LinearMap.smul_comp, LinearMap.comp_smul]

theorem pTr_single (f : Op R (J × ι)) (a b : J) :
    pTr f (single a 1) b = ∑ x, f (single (a, x) 1) (b, x) := by
  simp [pTr, LinearMap.sum_apply, Finsupp.finset_sum_apply]

/-- `f ⊗ 1`. -/
noncomputable def ampL : Op R J →ₐ[R] Op R (J × K) := fib (Equiv.prodComm J K)

/-- `1 ⊗ g`. -/
noncomputable def ampR : Op R K →ₐ[R] Op R (J × K) := fib (Equiv.refl _)

/-- `1 ⊗ g`, for `g` on the last two of three factors. -/
noncomputable def last2 : Op R (K × L) →ₐ[R] Op R ((J × K) × L) := fib (Equiv.prodAssoc J K L)

theorem ampL_single (f : Op R J) (a : J) (x : K) :
    ampL f (single (a, x) 1) = mapDomain (fun a => (a, x)) (f (single a 1)) := fib_single _ _ _

theorem ampL_map (f : Op R J) (x : K) (v : J →₀ R) :
    ampL f (mapDomain (fun a => (a, x)) v) = mapDomain (fun a => (a, x)) (f v) :=
  fib_map (Equiv.prodComm J K) f x v

theorem ampR_single (f : Op R K) (a : J) (x : K) :
    ampR f (single (a, x) 1) = mapDomain (fun x => (a, x)) (f (single x 1)) := fib_single _ _ _

theorem ampR_map (f : Op R K) (a : J) (v : K →₀ R) :
    ampR f (mapDomain (fun x => (a, x)) v) = mapDomain (fun x => (a, x)) (f v) :=
  fib_map (Equiv.refl _) f a v

theorem last2_single (f : Op R (K × L)) (a : J) (x : K) (y : L) :
    last2 f (single ((a, x), y) 1) = mapDomain (fun p : K × L => ((a, p.1), p.2)) (f (single (x, y) 1)) :=
  fib_single _ _ _

theorem last2_map (f : Op R (K × L)) (a : J) (v : K × L →₀ R) :
    last2 f (mapDomain (fun p : K × L => ((a, p.1), p.2)) v) =
      mapDomain (fun p : K × L => ((a, p.1), p.2)) (f v) :=
  fib_map (Equiv.prodAssoc J K L) f a v

theorem ampL_ampL (f : Op R J) : (ampL (ampL f) : Op R ((J × K) × L)) =
    fib ((Equiv.prodAssoc J K L).trans (Equiv.prodComm J (K × L))) f := by
  refine op_ext fun ⟨⟨a, x⟩, y⟩ => ?_
  rw [ampL_single, ampL_single, fib_single, ← mapDomain_comp]
  rfl

/-- `f ⊗ 1 ⊗ 1` and `1 ⊗ g` commute. -/
theorem ampL_ampL_comm_last2 (f : Op R J) (g : Op R (K × L)) :
    ampL (ampL f) * last2 g = last2 g * ampL (ampL f) := by
  rw [ampL_ampL]; exact fib_comm _ f g

/-- `f ⊗ 1` and `1 ⊗ g` commute. -/
theorem ampL_comm_ampR (f : Op R J) (g : Op R K) : ampL f * ampR g = ampR g * ampL f :=
  fib_comm (Equiv.refl (J × K)) f g

/-- `1 ⊗ (1 ⊗ g) = 1 ⊗ g`. -/
theorem last2_ampR (g : Op R L) : (last2 (ampR g : Op R (K × L)) : Op R ((J × K) × L)) = ampR g := by
  refine op_ext fun ⟨⟨a, x⟩, y⟩ => ?_
  rw [last2_single, ampR_single, ampR_single, ← mapDomain_comp]
  rfl

/-- `1 ⊗ (g ⊗ 1) = (1 ⊗ g) ⊗ 1`. -/
theorem last2_ampL (g : Op R K) : (last2 (ampL g : Op R (K × L)) : Op R ((J × K) × L)) = ampL (ampR g) := by
  refine op_ext fun ⟨⟨a, x⟩, y⟩ => ?_
  rw [last2_single, ampL_single, ampL_single, ampR_single, ← mapDomain_comp, ← mapDomain_comp]
  rfl

theorem pTr_ampL_right (f : Op R (J × ι)) (g : Op R J) : pTr (f * ampL g) = pTr f * g := by
  refine LinearMap.ext fun v => ?_
  simp only [pTr, LinearMap.coe_mk, AddHom.coe_mk, LinearMap.sum_apply, Module.End.mul_apply,
    LinearMap.comp_apply, lmapDomain_apply, ampL_map]

omit [Fintype ι] in
theorem slice_ampL (g : Op R J) (x : ι) (v : J × ι →₀ R) : slice x (ampL g v) = g (slice x v) := by
  suffices h : slice x ∘ₗ ampL g = g ∘ₗ slice x from LinearMap.congr_fun h v
  refine lhom_ext' fun ⟨a, y⟩ => LinearMap.ext_ring ?_
  simp only [LinearMap.comp_apply, lsingle_apply, ampL_single]
  ext b
  rw [slice_apply]
  by_cases h : y = x
  · subst h
    have h1 : (slice y (single (a, y) 1) : J →₀ R) = single a 1 := by
      ext b
      by_cases h' : a = b <;> simp [h']
    rw [h1]
    exact mapDomain_apply_of_injective (f := fun a : J => (a, y)) (fun _ _ h => (Prod.mk.inj h).1) _ b
  · have h1 : (slice x (single (a, y) 1) : J →₀ R) = 0 := by
      ext b
      simp [h]
    rw [h1, map_zero, mapDomain_notin_range]
    · rfl
    · rintro ⟨c, hc⟩; exact h (Prod.mk.inj hc).2

theorem pTr_ampL_left (f : Op R (J × ι)) (g : Op R J) : pTr (ampL g * f) = g * pTr f := by
  refine LinearMap.ext fun v => ?_
  simp only [pTr, LinearMap.coe_mk, AddHom.coe_mk, LinearMap.sum_apply, Module.End.mul_apply,
    LinearMap.comp_apply, slice_ampL, map_sum]

/-- `Sp (1 ⊗ g) = 1 ⊗ Sp g`. -/
theorem pTr_last2 (g : Op R (K × ι)) : (pTr (last2 g) : Op R (J × K)) = ampR (pTr g) := by
  refine op_ext fun ⟨a, x⟩ => ?_
  ext ⟨b, y⟩
  rw [pTr_single, ampR_single]
  simp only [last2_single]
  by_cases h : a = b
  · subst h
    rw [mapDomain_apply_of_injective (f := fun x : K => (a, x)) (fun _ _ h => (Prod.mk.inj h).2), pTr_single]
    refine Finset.sum_congr rfl fun z _ => ?_
    exact mapDomain_apply_of_injective (f := fun p : K × ι => ((a, p.1), p.2))
      (fun p q h => by simpa [Prod.ext_iff] using h) _ (y, z)
  · rw [mapDomain_notin_range]
    · refine Finset.sum_eq_zero fun z _ => mapDomain_notin_range _ _ ?_
      rintro ⟨p, hp⟩; simp at hp; exact h hp.1.1
    · rintro ⟨p, hp⟩; simp at hp; exact h hp.1

/-- The trace of an operator. -/
noncomputable def tr [Fintype J] : Op R J →ₗ[R] R where
  toFun f := ∑ a, f (single a 1) a
  map_add' f g := by simp [Finset.sum_add_distrib]
  map_smul' c f := by simp [Finset.mul_sum]

theorem tr_apply [Fintype J] (f : Op R J) : tr f = ∑ a, f (single a 1) a := rfl

theorem mul_single_apply [Fintype J] (f g : Op R J) (a b : J) :
    (f * g) (single a 1) b = ∑ c, g (single a 1) c * f (single c 1) b := by
  rw [Module.End.mul_apply]
  conv_lhs => rw [← sum_single (g (single a 1))]
  rw [map_finsuppSum, Finsupp.sum_fintype _ _ (by simp), Finsupp.finset_sum_apply]
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [← mul_one (g (single a 1) c), ← smul_eq_mul, ← smul_single, map_smul]
  simp

theorem tr_mul_comm [Fintype J] (f g : Op R J) : tr (f * g) = tr (g * f) := by
  simp only [tr_apply, mul_single_apply]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => mul_comm _ _

theorem tr_pTr [Fintype J] (f : Op R (J × ι)) : tr (pTr f) = tr f := by
  simp only [tr_apply, pTr_single, Fintype.sum_prod_type]

end Trace

/-! ### Change of the ground ring -/

section MapE

variable (φ : R →+* S)

/-- `f ⊗_R S`. -/
noncomputable def mapF (f : Op R J) : Op S J :=
  linearCombination S fun a => (f (single a 1)).mapRange φ (map_zero φ)

theorem mapF_single (f : Op R J) (a : J) :
    mapF φ f (single a 1) = (f (single a 1)).mapRange φ (map_zero φ) := by
  simp [mapF, linearCombination_single]

theorem mapRange_smul' (c : R) (v : J →₀ R) :
    (c • v).mapRange φ (map_zero φ) = φ c • v.mapRange φ (map_zero φ) := by
  ext a; simp

theorem mapF_apply (f : Op R J) (v : J →₀ R) :
    mapF φ f (v.mapRange φ (map_zero φ)) = (f v).mapRange φ (map_zero φ) := by
  induction v using Finsupp.induction_linear with
  | zero => simp
  | add u v hu hv => rw [mapRange_add (map_add φ), map_add, map_add, hu, hv, mapRange_add (map_add φ)]
  | single a c =>
    have h1 : single a c = c • single a (1 : R) := by simp
    have h2 : single a (φ c) = φ c • single a (1 : S) := by simp
    rw [mapRange_single, h1, h2, map_smul, map_smul, mapF_single, mapRange_smul']

/-- **Change of the ground ring** `End_R (R^J) → End_S (S^J)`. -/
noncomputable def mapE : Op R J →+* Op S J where
  toFun := mapF φ
  map_one' := op_ext fun a => by simp [mapF_single]
  map_mul' f g := op_ext fun a => by
    rw [mapF_single, Module.End.mul_apply, Module.End.mul_apply, mapF_single, mapF_apply]
  map_zero' := op_ext fun a => by simp [mapF_single]
  map_add' f g := op_ext fun a => by
    rw [mapF_single, LinearMap.add_apply, LinearMap.add_apply, mapF_single, mapF_single,
      mapRange_add (map_add φ)]

theorem mapE_single (f : Op R J) (a : J) :
    mapE φ f (single a 1) = (f (single a 1)).mapRange φ (map_zero φ) := mapF_single φ f a

theorem mapE_fib (e : L ≃ A × B) (g : Op R B) : mapE φ (fib e g) = fib e (mapE φ g) := by
  refine op_ext fun l => ?_
  rw [mapE_single, fib_single, fib_single, mapE_single]
  generalize g (single (e l).2 1) = v
  induction v using Finsupp.induction_linear with
  | zero => simp
  | add u v hu hv =>
    rw [mapDomain_add, mapRange_add (map_add φ), hu, hv, mapRange_add (map_add φ), mapDomain_add]
  | single a c => simp [mapDomain_single, mapRange_single]

theorem mapE_pTr [Fintype ι] (f : Op R (J × ι)) : mapE φ (pTr f) = pTr (mapE φ f) := by
  refine op_ext fun a => ?_
  ext b
  rw [mapE_single, mapRange_apply, pTr_single, pTr_single, map_sum]
  simp only [mapE_single, mapRange_apply]

theorem mapE_smul (c : R) (f : Op R J) : mapE φ (c • f) = φ c • mapE φ f := by
  refine op_ext fun a => ?_
  rw [mapE_single, LinearMap.smul_apply, LinearMap.smul_apply, mapRange_smul', mapE_single]

end MapE

end MathlibExt.KashaevJones
