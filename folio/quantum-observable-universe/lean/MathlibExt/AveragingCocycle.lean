import MathlibExt.AveragingZigzag

/-!
# The representative of a cocycle given by an averaging operator

Let `T` be a module with an endomorphism `D` such that `D² = 0`, and let `avg` be a linear map from
the functions `Γ → T` to `T` that fixes the constants, with the contracting homotopy `fill` of
`AveragingZigzag`.  Suppose that `u₀, …, u_q` are cochains with `D uₖ₊₁ = cobd uₖ`.  Then `u₀` is
the sum of an element `fill w` and of an element `D (fill ξ)`, where `w` is obtained from the
cocycle `cobd u_q` alone, by applying `D ∘ fill` to it `q` times.  So a property of cochains that is
kept by `D ∘ fill` passes from the cocycle to `w`, whatever the cochains `uₖ` are.

For differential forms and the averages against a cutoff function, `fill w` is the form
`∑ c(γ₀, …, γ_q) φ_{γ₀} dφ_{γ₁} ∧ … ∧ dφ_{γ_q}` of a cocycle `c`.

* `AveragingZigzag.exists_eq_fill_add`: the decomposition.
-/

namespace MathlibExt.AveragingZigzag

variable {R T Γ : Type*} [CommRing R] [AddCommGroup T] [Module R T]

/-- The last cochain determines `u₀` up to the image of `D`.  The sets `Q k` record a property of
the cochains obtained from the cocycle, and the subgroups `P k` a property of all cochains. -/
theorem exists_eq_fill_add {avg : (Γ → T) →ₗ[R] T} (havg : ∀ t : T, avg (fun _ => t) = t)
    {D : T →ₗ[R] T} (hD : ∀ t, D (D t) = 0) (P : ∀ k, AddSubgroup ((Fin k → Γ) → T))
    (hP : ∀ k, ∀ w ∈ P (k + 1), fill avg k w ∈ P k)
    (hPD : ∀ k, ∀ w ∈ P k, (fun γ => D (w γ)) ∈ P k) (Q : ∀ k, Set ((Fin k → Γ) → T))
    (hQ : ∀ k, ∀ w ∈ Q (k + 1), (fun γ => D (fill avg k w γ)) ∈ Q k) (q : ℕ)
    (u : ∀ k, (Fin k → Γ) → T) (hu : ∀ k < q, ∀ γ, D (u (k + 1) γ) = cobd (R := R) k (u k) γ)
    (huP : ∀ k, u k ∈ P k) (hc : cobd (R := R) q (u q) ∈ Q (q + 1))
    (hcP : cobd (R := R) q (u q) ∈ P (q + 1)) :
    ∃ w ∈ Q 1, w ∈ P 1 ∧ ∃ ξ ∈ P 1,
      u 0 Fin.elim0 = fill avg 0 w Fin.elim0 + D (fill avg 0 ξ Fin.elim0) := by
  induction q generalizing u with
  | zero =>
    refine ⟨_, hc, hcP, 0, zero_mem _, ?_⟩
    rw [map_zero, Pi.zero_apply, map_zero, add_zero]
    refine (havg _).symm.trans (congrArg avg (funext fun g => ?_))
    rw [cobd_apply, Fin.sum_univ_one, Fin.val_zero, pow_zero, one_smul]
    exact congrArg (u 0) (Subsingleton.elim _ _)
  | succ q ih =>
    have h₁ : cobd (R := R) q (fun γ => u q γ - D (fill avg q (u (q + 1)) γ)) =
        fun γ => D (fill avg (q + 1) (cobd (R := R) (q + 1) (u (q + 1))) γ) := by
      funext γ
      refine (congrFun (map_sub (cobd (R := R) q) (u q)
        fun γ => D (fill avg q (u (q + 1)) γ)) γ).trans ?_
      rw [Pi.sub_apply, cobd_comp, ← hu q q.lt_succ_self, ← map_sub]
      refine congrArg D (sub_eq_iff_eq_add'.2 ?_)
      exact (congrFun (cobd_fill_add (R := R) havg q (u (q + 1))) γ).symm
    let v : ∀ k, (Fin k → Γ) → T := fun k γ =>
      u k γ - if k = q then D (fill avg k (u (k + 1)) γ) else 0
    have hv : v q = fun γ => u q γ - D (fill avg q (u (q + 1)) γ) :=
      funext fun γ => by simp only [v, if_true]
    have hv' (k : ℕ) (hk : k ≠ q) : v k = u k :=
      funext fun γ => by simp only [v, if_neg hk, sub_zero]
    have hvP (k : ℕ) : v k ∈ P k := by
      by_cases hk : k = q
      · subst hk
        exact hv ▸ sub_mem (huP k) (hPD k _ (hP k _ (huP (k + 1))))
      · exact hv' k hk ▸ huP k
    have hvu (k : ℕ) (hk : k < q) (γ : Fin (k + 1) → Γ) :
        D (v (k + 1) γ) = cobd (R := R) k (v k) γ := by
      rw [hv' k hk.ne, ← hu k (hk.trans q.lt_succ_self)]
      change D (u (k + 1) γ - _) = _
      split_ifs
      · rw [map_sub, hD, sub_zero]
      · rw [sub_zero]
    obtain ⟨w, hw, hwP, ξ, hξ, h⟩ := ih v hvu hvP (hv ▸ h₁ ▸ hQ _ _ hc)
      (hv ▸ h₁ ▸ hPD _ _ (hP _ _ hcP))
    by_cases h₀ : 0 = q
    · subst h₀
      refine ⟨w, hw, hwP, ξ + u 1, add_mem hξ (huP 1), ?_⟩
      rw [hv] at h
      rw [map_add, Pi.add_apply, map_add, ← add_assoc, ← h, sub_add_cancel]
    · exact ⟨w, hw, hwP, ξ, hξ, (congrFun (hv' 0 h₀) _).symm.trans h⟩

end MathlibExt.AveragingZigzag
