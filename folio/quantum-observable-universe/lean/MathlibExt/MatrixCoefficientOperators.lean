import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.LinearAlgebra.Basis.SMul
import Mathlib.LinearAlgebra.Pi
import Mathlib.Algebra.Algebra.Pi

/-!
# Operators that commute with left and right translations

Let `G` be a monoid, `R` a commutative ring, and `V` a module of functions `G → R` with a basis of matrix coefficients: functions
`t n i j`, `i, j ∈ d n`, with `t n i j (g h) = ∑ₖ t n i k (g) t n k j (h)` and `t n i j (1) = δᵢⱼ`. (Peter–Weyl gives such a basis of the
representative functions on a compact group.)

`invariant_operators_iff`: a linear operator on `V` commutes with all left and right translations if and only if it multiplies each
`t n i j` by a scalar `lₙ` that depends on `n` only. Every family of scalars occurs, and the operators form the algebra `I → R`.
-/

set_option autoImplicit false

namespace MathlibExt.MatrixCoefficients

variable {R G I : Type*} [CommRing R] [Monoid G] {d : I → Type*} [∀ n, Fintype (d n)] [∀ n, DecidableEq (d n)]

/-- An operator on a module of functions that commutes with left and right translations. -/
def Commutes (V : Submodule R (G → R)) (α : Module.End R V) : Prop :=
  (∀ (g : G) (f f' : V), (∀ x, f'.1 x = f.1 (g * x)) → ∀ x, (α f').1 x = (α f).1 (g * x)) ∧
  ∀ (g : G) (f f' : V), (∀ x, f'.1 x = f.1 (x * g)) → ∀ x, (α f').1 x = (α f).1 (x * g)

variable {t : ∀ n, d n → d n → G → R} {V : Submodule R (G → R)} (b : Module.Basis (Σ n, d n × d n) R V)

omit [Monoid G] [∀ n, Fintype (d n)] [∀ n, DecidableEq (d n)] in
/-- Multiplication of `t n i j` by `l n`, as a linear map. -/
noncomputable def dg (l : I → R) : Module.End R V := b.constr R fun p => l p.1 • b p

omit [Monoid G] [∀ n, Fintype (d n)] [∀ n, DecidableEq (d n)] in
theorem dg_apply (l : I → R) (p : Σ n, d n × d n) : dg b l (b p) = l p.1 • b p := b.constr_basis R _ p

omit [Monoid G] [∀ n, Fintype (d n)] [∀ n, DecidableEq (d n)] in
theorem dg_mul (l m : I → R) : dg b (l * m) = dg b l * dg b m := b.ext fun p => by
  rw [Module.End.mul_apply, dg_apply, dg_apply, map_smul, dg_apply, smul_smul, Pi.mul_apply, mul_comm]

/-- Multiplication of `t n i j` by `l n`. -/
noncomputable def diag : (I → R) →ₐ[R] Module.End R V :=
  AlgHom.ofLinearMap
    { toFun := dg b
      map_add' := fun l m => b.ext fun p => by
        rw [LinearMap.add_apply, dg_apply, dg_apply, dg_apply, Pi.add_apply, add_smul]
      map_smul' := fun r l => b.ext fun p => by
        rw [LinearMap.smul_apply, dg_apply, dg_apply, Pi.smul_apply, smul_assoc, RingHom.id_apply] }
    (b.ext fun p => (dg_apply b _ p).trans (one_smul R _)) (dg_mul b)

omit [Monoid G] [∀ n, Fintype (d n)] [∀ n, DecidableEq (d n)] in
theorem diag_apply (l : I → R) (p : Σ n, d n × d n) : diag b l (b p) = l p.1 • b p := dg_apply b l p

omit [Monoid G] in
theorem sum_val {ι : Type*} (s : Finset ι) (c : ι → R) (f : ι → V) (x : G) : (∑ k ∈ s, c k • f k : V).1 x = ∑ k ∈ s, c k * (f k).1 x := by
  induction s using Finset.cons_induction with
  | empty => rfl
  | cons a s ha ih => rw [Finset.sum_cons, Finset.sum_cons, ← ih]; rfl

omit [Monoid G] [∀ n, DecidableEq (d n)] in
theorem repr_row (n : I) (i k : d n) (c : d n → R) : b.repr (∑ k, c k • b ⟨n, i, k⟩) ⟨n, i, k⟩ = c k := by
  rw [map_sum, Finsupp.finset_sum_apply, Finset.sum_eq_single k]
  · rw [map_smul, b.repr_self, Finsupp.smul_apply, Finsupp.single_eq_same, smul_eq_mul, mul_one]
  · intro m _ hm
    rw [map_smul, b.repr_self, Finsupp.smul_apply, Finsupp.single_eq_of_ne, smul_zero]
    intro h; exact hm (by simpa using h.symm)
  · exact fun h => absurd (Finset.mem_univ k) h

omit [Monoid G] in
theorem repr_col (n : I) (i j k : d n) (c : d n → R) : b.repr (∑ k, c k • b ⟨n, k, j⟩) ⟨n, i, k⟩ = if k = j then c i else 0 := by
  rw [map_sum, Finsupp.finset_sum_apply, Finset.sum_eq_single i]
  · rw [map_smul, b.repr_self, Finsupp.smul_apply, smul_eq_mul]
    by_cases hk : k = j
    · subst hk; rw [Finsupp.single_eq_same, mul_one, if_pos rfl]
    · rw [Finsupp.single_eq_of_ne, mul_zero, if_neg hk]
      intro h; exact hk (by simpa using h)
  · intro m _ hm
    rw [map_smul, b.repr_self, Finsupp.smul_apply, Finsupp.single_eq_of_ne, smul_zero]
    intro h; exact hm (by simp at h; exact h.1.symm)
  · exact fun h => absurd (Finset.mem_univ i) h

variable (hb : ∀ n i j, (b ⟨n, i, j⟩ : G → R) = t n i j) (hmul : ∀ n i j g h, t n i j (g * h) = ∑ k, t n i k g * t n k j h)
  (hone : ∀ n i j, t n i j 1 = if i = j then 1 else 0)

omit [∀ n, DecidableEq (d n)] in
include hb hmul in
/-- An operator that commutes with a family of translations on the basis commutes with them. -/
theorem commutes_diag (l : I → R) : Commutes V (diag b l) := by
  constructor
  · intro g f f' h x
    let T : Module.End R V := b.constr R fun p => ∑ k, t p.1 p.2.1 k g • b ⟨p.1, k, p.2.2⟩
    have hT : ∀ f : V, ∀ x, (T f).1 x = f.1 (g * x) := fun f x => by
      have e : (LinearMap.proj x ∘ₗ V.subtype) ∘ₗ T = LinearMap.proj (R := R) (φ := fun _ => R) (g * x) ∘ₗ V.subtype :=
        b.ext fun p => by
          change (T (b p)).1 x = (b p).1 (g * x)
          rw [b.constr_basis, sum_val, hb p.1 p.2.1 p.2.2, hmul]
          exact Finset.sum_congr rfl fun k _ => by rw [hb]
      exact LinearMap.congr_fun e f
    have hc : diag b l ∘ₗ T = T ∘ₗ diag b l := b.ext fun p => by
      change diag b l (T (b p)) = T (diag b l (b p))
      rw [b.constr_basis, diag_apply, map_smul, b.constr_basis, map_sum, Finset.smul_sum]
      exact Finset.sum_congr rfl fun k _ => by rw [map_smul, diag_apply, smul_comm]
    have e : f' = T f := Subtype.ext (funext fun x => (h x).trans (hT f x).symm)
    rw [e, ← hT]
    exact congrArg (fun v : V => v.1 x) (LinearMap.congr_fun hc f)
  · intro g f f' h x
    let T : Module.End R V := b.constr R fun p => ∑ k, t p.1 k p.2.2 g • b ⟨p.1, p.2.1, k⟩
    have hT : ∀ f : V, ∀ x, (T f).1 x = f.1 (x * g) := fun f x => by
      have e : (LinearMap.proj x ∘ₗ V.subtype) ∘ₗ T = LinearMap.proj (R := R) (φ := fun _ => R) (x * g) ∘ₗ V.subtype :=
        b.ext fun p => by
          change (T (b p)).1 x = (b p).1 (x * g)
          rw [b.constr_basis, sum_val, hb p.1 p.2.1 p.2.2, hmul]
          exact Finset.sum_congr rfl fun k _ => by rw [hb, mul_comm]
      exact LinearMap.congr_fun e f
    have hc : diag b l ∘ₗ T = T ∘ₗ diag b l := b.ext fun p => by
      change diag b l (T (b p)) = T (diag b l (b p))
      rw [b.constr_basis, diag_apply, map_smul, b.constr_basis, map_sum, Finset.smul_sum]
      exact Finset.sum_congr rfl fun k _ => by rw [map_smul, diag_apply, smul_comm]
    have e : f' = T f := Subtype.ext (funext fun x => (h x).trans (hT f x).symm)
    rw [e, ← hT]
    exact congrArg (fun v : V => v.1 x) (LinearMap.congr_fun hc f)

include hb hmul hone in
/-- **Schur's lemma for the operators on the matrix coefficients.** -/
theorem invariant_operators_iff [∀ n, Nonempty (d n)] :
    ∃ e : (I → R) →ₐ[R] Module.End R V, Function.Injective e ∧ (∀ α, Commutes V α ↔ α ∈ e.range) ∧
      (∀ l n i j, e l (b ⟨n, i, j⟩) = l n • b ⟨n, i, j⟩) ∧ ∀ l n i, (e l (b ⟨n, i, i⟩)).1 1 = l n := by
  have h1 : ∀ n i j, (b ⟨n, i, j⟩).1 1 = if i = j then 1 else 0 := fun n i j => by rw [hb, hone]
  have h4 : ∀ l n i, (diag b l (b ⟨n, i, i⟩)).1 1 = l n := fun l n i => by
    rw [diag_apply]
    change l n * (b ⟨n, i, i⟩).1 1 = l n
    rw [h1, if_pos rfl, mul_one]
  refine ⟨diag b, fun l m h => funext fun n => ?_, fun α => ⟨fun h => ?_, ?_⟩, fun l n i j => diag_apply b l _, h4⟩
  · obtain ⟨i⟩ := ‹∀ n, Nonempty (d n)› n
    rw [← h4 l n i, h, h4]
  · have hl : ∀ n i j, α (b ⟨n, i, j⟩) = ∑ k, (α (b ⟨n, k, j⟩)).1 1 • b ⟨n, i, k⟩ := fun n i j => Subtype.ext (funext fun g => by
      have e := h.1 g (b ⟨n, i, j⟩) (∑ k, t n i k g • b ⟨n, k, j⟩) (fun x => by
        rw [sum_val, hb n i j, hmul]; exact Finset.sum_congr rfl fun k _ => by rw [hb]) 1
      rw [mul_one, map_sum] at e
      simp only [map_smul] at e
      rw [← e, sum_val, sum_val]
      exact Finset.sum_congr rfl fun k _ => by rw [hb n i k, mul_comm])
    have hr : ∀ n i j, α (b ⟨n, i, j⟩) = ∑ k, (α (b ⟨n, i, k⟩)).1 1 • b ⟨n, k, j⟩ := fun n i j => Subtype.ext (funext fun g => by
      have e := h.2 g (b ⟨n, i, j⟩) (∑ k, t n k j g • b ⟨n, i, k⟩) (fun x => by
        rw [sum_val, hb n i j, hmul]; exact Finset.sum_congr rfl fun k _ => by rw [hb, mul_comm]) 1
      rw [one_mul, map_sum] at e
      simp only [map_smul] at e
      rw [← e, sum_val, sum_val]
      exact Finset.sum_congr rfl fun k _ => by rw [hb n k j, mul_comm])
    have hs : ∀ n i j k, (α (b ⟨n, k, j⟩)).1 1 = if k = j then (α (b ⟨n, i, i⟩)).1 1 else 0 := fun n i j k => by
      have e := congrArg (fun v => b.repr v ⟨n, i, k⟩) ((hl n i j).symm.trans (hr n i j))
      exact (repr_row b n i k _).symm.trans (e.trans (repr_col b n i j k _))
    let l : I → R := fun n => (α (b ⟨n, (‹∀ n, Nonempty (d n)› n).some, (‹∀ n, Nonempty (d n)› n).some⟩)).1 1
    refine ⟨l, b.ext ?_⟩
    rintro ⟨n, i, j⟩
    change diag b l _ = _
    rw [diag_apply, hl]
    rw [Finset.sum_eq_single j (fun k _ hk => by rw [hs n i j k, if_neg hk, zero_smul]) fun h => absurd (Finset.mem_univ j) h]
    rw [hs n (‹∀ n, Nonempty (d n)› n).some j j, if_pos rfl]
  · rintro ⟨l, rfl⟩
    exact commutes_diag b hb hmul l

end MathlibExt.MatrixCoefficients
