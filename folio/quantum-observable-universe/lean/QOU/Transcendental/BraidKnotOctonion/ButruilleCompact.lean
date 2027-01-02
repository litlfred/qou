import QOU.Transcendental.BraidKnotOctonion.ButruilleCompact.Flag
import QOU.Transcendental.BraidKnotOctonion.ButruilleCompact.Product
import QOU.Transcendental.BraidKnotOctonion.ButruilleCompact.Sphere
import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorAlgebra.ExistsModelAlgebra

/-!
# The four homogeneous nearly Kähler models are compact

`S³ × S³`, the flag manifold and `S⁶` are compact because `SU(2)`, `SU(3)` and the unit sphere of
`ℝ⁷` are closed and bounded. The twistor space is the image of the group of the linear maps of
`ℂ⁴` that preserve the alternating form and the quaternionic structure, which is closed and bounded.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §§2–5.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.compactSpace_modelCP3`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open MathlibExt.TwistorFrame

/-- **The model `ℂP³` is compact.** -/
theorem compactSpace_modelCP3 : CompactSpace modelCP3.X.M := by
  let K : Set End4 := {A | (∀ x y, om (A x) (A y) = om x y) ∧ ∀ x, A (jhat x) = jhat (A x)}
  have ev (x : C4) (i : Fin 4) : Continuous fun A : End4 => A x i :=
    (continuous_apply i).comp (ContinuousLinearMap.apply ℂ C4 x).continuous
  have c1 : IsClosed {A : End4 | ∀ x y, om (A x) (A y) = om x y} := by
    simp only [Set.setOf_forall]
    refine isClosed_iInter fun x => isClosed_iInter fun y => isClosed_eq ?_ continuous_const
    exact (((ev x 0).mul (ev y 1)).sub ((ev x 1).mul (ev y 0))).add
      (((ev x 2).mul (ev y 3)).sub ((ev x 3).mul (ev y 2)))
  have c2 : IsClosed {A : End4 | ∀ x, A (jhat x) = jhat (A x)} := by
    simp only [Set.setOf_forall]
    refine isClosed_iInter fun x => isClosed_eq (ContinuousLinearMap.apply ℂ C4 _).continuous ?_
    refine continuous_pi fun i => ?_
    fin_cases i
    exacts [(ev x 1).star.neg, (ev x 0).star, (ev x 3).star.neg, (ev x 2).star]
  have hK : IsCompact K := by
    refine Metric.isCompact_of_isClosed_isBounded (c1.inter c2) ?_
    refine Metric.isBounded_iff_subset_closedBall 0 |>.mpr ⟨2, fun A hA => ?_⟩
    rw [mem_closedBall_zero_iff]
    refine A.opNorm_le_bound (by norm_num) fun x => ?_
    have h1 (z : C4) : om z (jhat z) =
        ((‖z 0‖ ^ 2 + ‖z 1‖ ^ 2 + (‖z 2‖ ^ 2 + ‖z 3‖ ^ 2) : ℝ) : ℂ) := by
      have e (w : ℂ) : ((‖w‖ : ℂ)) ^ 2 = star w * w := by
        rw [← Complex.ofReal_pow, ← Complex.normSq_eq_norm_sq, Complex.normSq_eq_conj_mul_self]
        rfl
      push_cast
      rw [e, e, e, e]
      simp [om, jhat]
      ring
    have h2 := hA.1 x (jhat x)
    rw [hA.2, h1, h1] at h2
    have h3 := Complex.ofReal_injective h2
    refine (pi_norm_le_iff_of_nonneg (by positivity)).mpr fun i => ?_
    have k (i : Fin 4) : ‖x i‖ ^ 2 ≤ ‖x‖ ^ 2 :=
      pow_le_pow_left₀ (norm_nonneg _) (norm_le_pi_norm x i) 2
    refine abs_le_of_sq_le_sq' ?_ (by positivity) |>.2
    have p0 := sq_nonneg ‖A x 0‖
    have p1 := sq_nonneg ‖A x 1‖
    have p2 := sq_nonneg ‖A x 2‖
    have p3 := sq_nonneg ‖A x 3‖
    fin_cases i <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk] <;>
      nlinarith [k 0, k 1, k 2, k 3]
  -- the first column of `A` gives the point of the group element
  let m : C4 → Fin 4 → Fin 4 → ℂ := fun z i j => z i * star (z j)
  have hm : Continuous fun A : End4 => m (A e0) :=
    continuous_pi fun i => continuous_pi fun j => (ev e0 i).mul (ev e0 j).star
  have hr : Set.range sepM = (fun A : End4 => m (A e0)) '' K := by
    refine Set.Subset.antisymm ?_ ?_
    · rintro _ ⟨x, rfl⟩
      obtain ⟨g, rfl⟩ := exists_point x
      refine ⟨rep4 g, ⟨om_lin4 g, lin4_jhat g⟩, ?_⟩
      funext i j
      rw [sepM_point, col4_eq]
      rfl
    · rintro _ ⟨A, hA, rfl⟩
      obtain ⟨g, hg⟩ := exists_lin4 (B := (A : C4 →ₗ[ℂ] C4)) hA.1 hA.2
      refine ⟨point g, ?_⟩
      funext i j
      rw [sepM_point, col4_eq, hg]
      rfl
  have hc : IsCompact (Set.range sepM) := by rw [hr]; exact hK.image hm
  haveI := isCompact_iff_compactSpace.mp hc
  exact isEmbedding_sepM.toHomeomorph.symm.compactSpace

end QOU.Eightfold.ButruilleNK.Twistor
