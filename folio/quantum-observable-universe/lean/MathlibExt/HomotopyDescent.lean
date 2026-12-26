import MathlibExt.AveragingZigzag
import Mathlib.Tactic.Abel

/-!
# Descent through a family of homotopies

Let `T` be a module with `D² = 0`, and let `Pᵧ` and `εᵧ` be endomorphisms of `T`, for `γ ∈ Γ`, with

`D Pᵧ + Pᵧ D = 1 - εᵧ` and `Pᵧ ε_δ = 0`.

The example is the space of differential forms on a convex set, with the cone operators for the
vertices `xᵧ`, where `εᵧ` is the evaluation of a function at `xᵧ`.  The products
`P_{γₖ₋₁} ⋯ P_{γ₀}` satisfy a formula of Stokes type.  If `D ω = 0`, if the products of fewer than
`q` operators applied to `ω` are killed by each `ε`, and if the cochain
`(γ₀, …, γ_q) ↦ ε_{γ_q} P_{γ_{q-1}} ⋯ P_{γ₀} ω` is the coboundary of a cochain with values in the
kernel of `D`, then `ω = D ξ`, for an explicit `ξ` given by an averaging operator on `Γ`.

* `HomotopyDescent.prod`: the products.
* `HomotopyDescent.D_prod_succ`: the formula of Stokes type.
* `HomotopyDescent.exists_eq_D`: the descent.
-/

namespace MathlibExt.HomotopyDescent

open AveragingZigzag

variable {R T Γ : Type*} [CommRing R] [AddCommGroup T] [Module R T] (D : T →ₗ[R] T)
  (P ε : Γ → T →ₗ[R] T)

/-- The product `P_{γₖ₋₁} ⋯ P_{γ₀}`. -/
def prod : ∀ k, (Fin k → Γ) → T →ₗ[R] T
  | 0, _ => LinearMap.id
  | k + 1, γ => prod k (Fin.tail γ) ∘ₗ P (γ 0)

theorem prod_succ (k : ℕ) (γ : Fin (k + 1) → Γ) (t : T) :
    prod P (k + 1) γ t = prod P k (Fin.tail γ) (P (γ 0) t) := rfl

variable {D P ε}

/-- The formula of Stokes type for the products of the homotopies. -/
theorem D_prod_succ (h : ∀ γ t, D (P γ t) = t - P γ (D t) - ε γ t) (h₀ : ∀ γ δ t, P γ (ε δ t) = 0)
    (k : ℕ) (γ : Fin (k + 1) → Γ) (t : T) :
    D (prod P (k + 1) γ t) = (-1 : ℤ) ^ k • (cobd (R := R) k (fun δ => prod P k δ t) γ -
      prod P (k + 1) γ (D t)) - ε (γ (Fin.last k)) (prod P k (Fin.init γ) t) := by
  induction k generalizing t with
  | zero =>
    rw [cobd_apply, Fin.sum_univ_one]
    simp only [prod, LinearMap.comp_apply, LinearMap.id_apply, h]
    simp
  | succ k ih =>
    have h₁ (i : Fin (k + 1)) : prod P (k + 1) (i.succ.removeNth γ) t =
        prod P k (i.removeNth (Fin.tail γ)) (P (γ 0) t) := by
      have e₁ : Fin.tail (i.succ.removeNth γ) = i.removeNth (Fin.tail γ) :=
        funext fun j => congrArg γ (Fin.succ_succAbove_succ i j)
      have e₂ : (i.succ.removeNth γ : Fin (k + 1) → Γ) 0 = γ 0 :=
        congrArg γ (Fin.succ_succAbove_zero i)
      rw [prod_succ, e₁, e₂]
    have h₂ : prod P (k + 1) (Fin.tail γ) (ε (γ 0) t) = 0 := by
      rw [prod_succ, h₀, map_zero]
    have h₃ : cobd (R := R) (k + 1) (fun δ => prod P (k + 1) δ t) γ = prod P (k + 1) (Fin.tail γ) t -
        cobd (R := R) k (fun δ => prod P k δ (P (γ 0) t)) (Fin.tail γ) := by
      rw [cobd_apply, Fin.sum_univ_succ, cobd_apply, sub_eq_add_neg, ← Finset.sum_neg_distrib]
      refine congrArg₂ (· + ·) (by simp [Fin.removeNth_zero]) (Finset.sum_congr rfl fun i _ => ?_)
      rw [h₁, Fin.val_succ, pow_succ, mul_neg_one, neg_smul]
    rw [prod_succ, ih, h, map_sub, map_sub, h₂, h₃, pow_succ, mul_neg_one, neg_smul, ← smul_neg]
    refine congrArg₂ (· - ·) (congrArg ((-1 : ℤ) ^ k • ·) ?_) rfl
    rw [prod_succ P (k + 1) γ (D t)]
    abel

/-- The sign `(-1)^{k(k-1)/2}`. -/
def sign : ℕ → ℤ
  | 0 => 1
  | k + 1 => (-1) ^ k * sign k

/-- The descent: `ω` is `D ξ` with `ξ` obtained from the products applied to `ω` and from `b` by
finitely many averages and applications of `D`. -/
theorem exists_eq_D {avg : (Γ → T) →ₗ[R] T} (havg : ∀ t : T, avg (fun _ => t) = t)
    (hD : ∀ t, D (D t) = 0) (h : ∀ γ t, D (P γ t) = t - P γ (D t) - ε γ t)
    (h₀ : ∀ γ δ t, P γ (ε δ t) = 0) {ω : T} (hω : D ω = 0) (q : ℕ)
    (hε : ∀ k ≤ q, ∀ γ δ, ε γ (prod P k δ ω) = 0) (hq : ∀ γ, prod P (q + 2) γ ω = 0)
    (b : (Fin (q + 1) → Γ) → T) (hb : ∀ γ, D (b γ) = 0)
    (hbω : ∀ γ : Fin (q + 2) → Γ, ε (γ (Fin.last (q + 1))) (prod P (q + 1) (Fin.init γ) ω) =
      cobd (R := R) (q + 1) b γ)
    (S : ∀ k, Set ((Fin k → Γ) → T))
    (hS : ∀ k, ∀ w ∈ S (k + 1),
      (fun γ => sign k • prod P k γ ω - D (fill avg k w γ)) ∈ S k)
    (hS' : (fun γ => sign (q + 1) • (prod P (q + 1) γ ω - (-1 : ℤ) ^ (q + 1) • b γ)) ∈ S (q + 1)) :
    ∃ w ∈ S 1, ω = D (fill avg 0 w Fin.elim0) := by
  have h₁ (k : ℕ) (γ : Fin (k + 1) → Γ) : D (prod P (k + 1) γ ω) =
      (-1 : ℤ) ^ k • cobd (R := R) k (fun δ => prod P k δ ω) γ -
        ε (γ (Fin.last k)) (prod P k (Fin.init γ) ω) := by
    rw [D_prod_succ h h₀, hω, map_zero, sub_zero]
  have hs (k : ℕ) (n : ℤ) (c : (Fin k → Γ) → T) :
      cobd (R := R) k (fun γ => n • c γ) = n • cobd (R := R) k c := map_zsmul (cobd k) n c
  have hsq (k : ℕ) (t : T) : (-1 : ℤ) ^ k • (-1 : ℤ) ^ k • t = t := by
    rw [smul_smul, ← mul_pow, neg_one_mul, neg_neg, one_pow, one_smul]
  let u : ∀ k, (Fin k → Γ) → T := fun k γ => sign k • prod P k γ ω
  have hu (k : ℕ) (hk : k ≤ q) (γ : Fin (k + 1) → Γ) : D (u (k + 1) γ) = cobd (R := R) k (u k) γ := by
    refine (map_zsmul D _ _).trans ?_
    rw [h₁, hε k hk, sub_zero, hs, sign, mul_comm, mul_smul, hsq]
    rfl
  have hv₀ : cobd (R := R) (q + 1)
      (fun γ => sign (q + 1) • (prod P (q + 1) γ ω - (-1 : ℤ) ^ (q + 1) • b γ)) = 0 := by
    rw [hs]
    refine (congrArg (sign (q + 1) • ·) ?_).trans (smul_zero _)
    refine (map_sub (cobd (R := R) (q + 1)) (fun γ => prod P (q + 1) γ ω) _).trans ?_
    rw [hs, sub_eq_zero]
    funext γ
    have h₂ := h₁ (q + 1) γ
    rw [hq, map_zero, hbω, eq_comm, sub_eq_zero] at h₂
    rw [Pi.smul_apply, ← h₂, hsq]
  obtain ⟨w, hw, hw'⟩ := exists_eq_apply_fill havg hD u S hS q hu _ hS' hv₀ fun γ => by
    change D (_ • (_ - _)) = D (_ • _)
    rw [map_zsmul, map_zsmul, map_sub, map_zsmul, hb, smul_zero, sub_zero]
  exact ⟨w, hw, (one_smul ℤ ω).symm.trans (hw' Fin.elim0)⟩

end MathlibExt.HomotopyDescent
