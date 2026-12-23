import QOU.Transcendental.MathlibExt.PrimitiveDescent.EvalProd

/-!
# An explicit primitive of a form with zero class

Let `Γ` act by smooth maps on a convex open set `U`, with a cutoff function, and let `x : Γ → U` be
a map.  A closed form `ω` of degree `q` has a homogeneous cocycle, `(γ₀, …, γ_q) ↦ ∫ ω` over the
straight simplex with vertices `x(γ₀), …, x(γ_q)`.  If this cocycle is the coboundary of a cochain
`b`, then `ω = dξ`, where `ξ` is given by finitely many cone operators, derivatives and averages
against the cutoff function, applied to `ω` and to `b`.  So properties kept by these operations
pass to `ξ`.

* `SmoothForms.totalD`, `SmoothForms.totalCone`: the operators on families of forms.
* `SmoothForms.Cutoff.exists_primitive`: the explicit primitive.

Archimedean step: T3 `SmoothForms.Cutoff.exists_primitive`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace

variable {Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

variable {x : Γ → U}

variable {A : SmoothAction Γ U}

namespace Cutoff

/-- The average of families of forms. -/
noncomputable def totalAvg (c : Cutoff A) (σ : Γ →* (F →L[ℝ] F)) :
    (Γ → TotalForms F U) →ₗ[ℝ] TotalForms F U :=
  LinearMap.pi fun n => (c.averaging σ n).avg ∘ₗ
    LinearMap.pi fun g => LinearMap.proj (φ := fun n => smoothForms F U n) n ∘ₗ LinearMap.proj g

/-- A form whose integrals over straight simplices are a coboundary is exact, with an explicit
primitive. -/
theorem exists_primitive (c : Cutoff A) (σ : Γ →* (F →L[ℝ] F)) (hU : Convex ℝ (U : Set E))
    (x : Γ → U) (q : ℕ) (ω : smoothForms F U (q + 1)) (hω : d ω = 0) (b : (Fin (q + 1) → Γ) → F)
    (hb : ∀ γ : Fin (q + 2) → Γ, simplexIntegral hU (q + 1) (x ∘ γ) ω =
      ∑ i : Fin (q + 2), (-1 : ℤ) ^ (i : ℕ) • b (i.removeNth γ))
    (S : ∀ k, Set ((Fin k → Γ) → TotalForms F U))
    (hS : ∀ k, ∀ w ∈ S (k + 1), (fun γ : Fin k → Γ => HomotopyDescent.sign k •
      coneProd F hU x k γ (homog U (q + 1) ω) -
        totalD (fill (c.totalAvg σ) k w γ)) ∈ S k)
    (hS' : (fun γ : Fin (q + 1) → Γ => HomotopyDescent.sign (q + 1) •
      (coneProd F hU x (q + 1) γ (homog U (q + 1) ω) -
        (-1 : ℤ) ^ (q + 1) • constTotal U (b γ))) ∈ S (q + 1)) :
    ∃ w ∈ S 1, ω = d (fill (c.totalAvg σ) 0 w Fin.elim0 q) := by
  let t : TotalForms F U := homog U (q + 1) ω
  have hs (n : ℕ) (h : n ≠ q + 1) : t n = 0 :=
    Pi.single_eq_of_ne (M := fun n => smoothForms F U n) h ω
  have hs' : t (q + 1) = ω :=
    Pi.single_eq_same (M := fun n => smoothForms F U n) (q + 1) ω
  have ht : totalD t = 0 := by
    funext n
    match n with
    | 0 => rfl
    | n + 1 =>
      by_cases h : n = q + 1
      · subst h
        exact (congrArg d hs').trans hω
      · exact (congrArg d (hs n h)).trans (map_zero _)
  have hε (k : ℕ) (hk : k ≤ q) (γ : Γ) (δ : Fin k → Γ) :
      totalEval (x γ) (coneProd F hU x k δ t) = 0 := by
    change constTotal U (eval (x γ) (coneProd F hU x k δ t 0)) = 0
    rw [prod_apply_eq_zero hU k δ 0 t (hs _ (by omega)), map_zero, map_zero]
  have hq (γ : Fin (q + 2) → Γ) : coneProd F hU x (q + 2) γ t = 0 :=
    funext fun n => prod_apply_eq_zero hU _ γ n t (hs _ (by omega))
  have hbt (γ : Fin (q + 2) → Γ) : totalEval (x (γ (Fin.last (q + 1))))
      (coneProd F hU x (q + 1) (Fin.init γ) t) =
        cobd (R := ℝ) (q + 1) (fun γ => constTotal U (b γ)) γ := by
    change constTotal U (eval (x (γ (Fin.last (q + 1))))
      (coneProd F hU x (q + 1) (Fin.init γ) t 0)) = _
    rw [eval_prod hU (q + 1) γ t, hs', hb, map_sum, cobd_apply]
    exact Finset.sum_congr rfl fun i _ => map_zsmul (constTotal U) _ _
  have havg (t : TotalForms F U) : c.totalAvg σ (fun _ => t) = t :=
    funext fun n => (c.averaging σ n).avg_const (t n)
  obtain ⟨w, hw, hw'⟩ := exists_eq_D (D := totalD) (P := fun g => totalCone hU (x g))
    (ε := fun g => totalEval (x g)) (avg := c.totalAvg σ)
    havg totalD_totalD
    (fun γ t => totalD_totalCone hU (x γ) t) (fun γ δ t => totalCone_totalEval hU _ _ t)
    ht q hε hq (fun γ => constTotal U (b γ)) (fun γ => totalD_constTotal _) hbt S hS hS'
  exact ⟨w, hw, hs'.symm.trans (congrFun hw' (q + 1))⟩

end Cutoff

end MathlibExt.SmoothForms
