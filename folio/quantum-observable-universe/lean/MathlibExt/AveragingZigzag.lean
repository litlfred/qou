import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Module.Submodule.Basic
import Mathlib.Algebra.Module.Pi
import Mathlib.Algebra.Module.BigOperators

/-!
# Descent along an averaging operator

Let `T` be a module with an endomorphism `D` such that `D² = 0`, for example the sum of the terms of
a cochain complex, and let `Γ` be a set.  A `T`-valued cochain of degree `k` is a function of `k`
elements of `Γ`, and `cobd` is the alternating sum over the omissions of one argument.  A linear
map `avg` from the functions `Γ → T` to `T` that fixes the constants gives a contracting homotopy
`fill` for `cobd`.

Suppose that `u₀, …, u_q` are cochains with `D uₖ₊₁ = cobd uₖ`, and that `v` is a cochain of degree
`q` with `cobd v = 0` and `D v = D u_q`.  Then `u₀ = D ξ`, where `ξ` is obtained from `v` and the
`uₖ` by applying `fill` and `D` finitely many times.  So each property of cochains that is kept by
these operations passes from `v` and the `uₖ` to `ξ`.

* `AveragingZigzag.cobd_fill_add`: the contracting homotopy.
* `AveragingZigzag.exists_eq_apply_fill`: the descent.
-/

namespace MathlibExt.AveragingZigzag

variable {R T Γ : Type*} [CommRing R] [AddCommGroup T] [Module R T]

/-- The alternating sum over the omissions of one argument. -/
def cobd (k : ℕ) : ((Fin k → Γ) → T) →ₗ[R] (Fin (k + 1) → Γ) → T where
  toFun c γ := ∑ i : Fin (k + 1), (-1 : ℤ) ^ (i : ℕ) • c (i.removeNth γ)
  map_add' c c' := funext fun γ => by
    simp only [Pi.add_apply, smul_add, Finset.sum_add_distrib]
  map_smul' r c := funext fun γ => by
    simp only [Pi.smul_apply, RingHom.id_apply, Finset.smul_sum]
    exact Finset.sum_congr rfl fun i _ => smul_comm _ _ _

theorem cobd_apply (k : ℕ) (c : (Fin k → Γ) → T) (γ : Fin (k + 1) → Γ) :
    cobd (R := R) k c γ = ∑ i : Fin (k + 1), (-1 : ℤ) ^ (i : ℕ) • c (i.removeNth γ) := rfl

/-- A linear map applied to the values commutes with `cobd`. -/
theorem cobd_comp (k : ℕ) (D : T →ₗ[R] T) (c : (Fin k → Γ) → T) (γ : Fin (k + 1) → Γ) :
    cobd (R := R) k (fun δ => D (c δ)) γ = D (cobd (R := R) k c γ) := by
  rw [cobd_apply, cobd_apply, map_sum]
  exact Finset.sum_congr rfl fun i _ => (map_zsmul D _ _).symm

variable (avg : (Γ → T) →ₗ[R] T)

/-- The average over the first argument. -/
def fill (k : ℕ) : ((Fin (k + 1) → Γ) → T) →ₗ[R] (Fin k → Γ) → T where
  toFun c γ := avg fun g => c (Fin.cons g γ)
  map_add' c _ := funext fun γ => map_add avg (fun g => c (Fin.cons g γ)) _
  map_smul' r c := funext fun γ => map_smul avg r fun g => c (Fin.cons g γ)

variable {avg}

/-- The average over the first argument is a contracting homotopy. -/
theorem cobd_fill_add (havg : ∀ t : T, avg (fun _ => t) = t) (k : ℕ) (c : (Fin (k + 1) → Γ) → T) :
    cobd (R := R) k (fill avg k c) + fill avg (k + 1) (cobd (R := R) (k + 1) c) = c := by
  funext γ
  have h : (fun g => cobd (R := R) (k + 1) c (Fin.cons g γ)) =
      (fun _ => c γ) - ∑ i : Fin (k + 1), (-1 : ℤ) ^ (i : ℕ) •
        fun g => c (Fin.cons g (i.removeNth γ)) := by
    funext g
    rw [cobd_apply, Fin.sum_univ_succ, Pi.sub_apply, Finset.sum_apply, sub_eq_add_neg,
      ← Finset.sum_neg_distrib]
    refine congrArg₂ (· + ·) (by simp) (Finset.sum_congr rfl fun i _ => ?_)
    rw [Fin.val_succ, pow_succ, mul_neg_one, neg_smul, Pi.smul_apply]
    refine congrArg (fun x => -((-1 : ℤ) ^ (i : ℕ) • c x)) (funext fun j => ?_)
    refine Fin.cases ?_ (fun j => ?_) j
    · simp [Fin.removeNth]
    · simp [Fin.removeNth]
  change cobd (R := R) k (fill avg k c) γ + avg (fun g => cobd (R := R) (k + 1) c (Fin.cons g γ)) = _
  rw [h, map_sub, havg, map_sum, cobd_apply]
  refine (congrArg (fun x => x + _) (Finset.sum_congr rfl fun i _ => (map_zsmul avg _ _).symm)).trans ?_
  exact add_sub_cancel _ _

/-- Descent: the last cochain `v` determines `ξ = fill w` with `D ξ = u₀`.  The sets `P k` record
a property that is kept at each step. -/
theorem exists_eq_apply_fill (havg : ∀ t : T, avg (fun _ => t) = t) {D : T →ₗ[R] T}
    (hD : ∀ t, D (D t) = 0) (u : ∀ k, (Fin k → Γ) → T) (P : ∀ k, Set ((Fin k → Γ) → T))
    (hP : ∀ k, ∀ w ∈ P (k + 1), (fun γ => u k γ - D (fill avg k w γ)) ∈ P k) (q : ℕ)
    (hu : ∀ k ≤ q, ∀ γ, D (u (k + 1) γ) = cobd (R := R) k (u k) γ) (v : (Fin (q + 1) → Γ) → T)
    (hv : v ∈ P (q + 1)) (hv₀ : cobd (R := R) (q + 1) v = 0)
    (hv₁ : ∀ γ, D (v γ) = D (u (q + 1) γ)) :
    ∃ w ∈ P 1, ∀ γ, u 0 γ = D (fill avg 0 w γ) := by
  have h (k : ℕ) (hk : k ≤ q) (w : (Fin (k + 1) → Γ) → T) (hw₀ : cobd (R := R) (k + 1) w = 0)
      (hw₁ : ∀ γ, D (w γ) = D (u (k + 1) γ)) :
      cobd (R := R) k (fun γ => u k γ - D (fill avg k w γ)) = 0 := by
    have h₁ : cobd (R := R) k (fill avg k w) = w := by
      have := cobd_fill_add (R := R) havg k w
      rwa [hw₀, map_zero, add_zero] at this
    funext γ
    refine (congrFun (map_sub (cobd (R := R) k) (u k) fun γ => D (fill avg k w γ)) γ).trans ?_
    rw [Pi.sub_apply, cobd_comp, h₁, hw₁, hu k hk]
    exact sub_self _
  induction q with
  | zero =>
    refine ⟨v, hv, fun γ => ?_⟩
    have h₁ := congrArg avg (funext fun g : Γ => congrFun (h 0 le_rfl v hv₀ hv₁) (Fin.cons g γ))
    have h₂ (g : Γ) : cobd (R := R) 0 (fun γ => u 0 γ - D (fill avg 0 v γ)) (Fin.cons g γ) =
        u 0 γ - D (fill avg 0 v γ) := by
      rw [cobd_apply, Fin.sum_univ_one]
      simp
    simp only [h₂] at h₁
    rw [havg] at h₁
    exact sub_eq_zero.1 (h₁.trans (map_zero avg))
  | succ q ih =>
    refine ih (fun k hk => hu k (hk.trans q.le_succ)) _ (hP _ v hv) (h _ le_rfl v hv₀ hv₁)
      (fun γ => ?_) fun k hk => h k (hk.trans q.le_succ)
    rw [map_sub, hD, sub_zero]

end MathlibExt.AveragingZigzag
