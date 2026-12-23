import QOU.Transcendental.HyperbolicVolume.Cusped.CuspSystem
import QOU.Transcendental.HyperbolicVolume.Cusped.CompactBox
import QOU.Transcendental.HyperbolicVolume.Cusped.HoroConvex
import QOU.Transcendental.HyperbolicVolume.Ideal.SumIVolFaces
import QOU.Transcendental.HyperbolicVolume.Smearing.StraightSystem
import QOU.Transcendental.MathlibExt.CuspSmearing.NormLe
import QOU.Transcendental.MathlibExt.CuspSmearing.DiscreteQuotient
import QOU.Transcendental.HyperbolicVolume.Cusped.FiniteVolume
import QOU.Transcendental.MathlibExt.StraightDegree.QuotientChart
import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.Geometry
import MathlibExt.OrbitChains

/-!
# Hyperbolic 3-manifolds with cusps: the norm of a cycle of ideal tetrahedra is its volume over `v₃`

Let `M = Γ\H³` be a hyperbolic 3-manifold of finite volume with cusps `S`, for example the complement of
a hyperbolic link. A chain of 4-tuples of cusps is a sum of ideal tetrahedra, with a signed volume. For
each cycle `z` modulo `Γ`, the infimum of the `ℓ¹` norm over all chains that differ from `z` by relations
and boundaries is `|vol z| / v₃`, where `v₃ = Cl₂(π/3)` is the volume of the regular ideal tetrahedron.

**Why.** Each ideal tetrahedron has volume at most `v₃`, and volume does not change on boundaries. For the
other inequality smear regular tetrahedra whose vertices are far out, and round the vertices to cusps
(`MathlibExt.CuspChains.Horo.exists_rep_le`).

Archimedean step: T3 isGLB_l1
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set Filter Topology MeasureTheory QOU.FluidDynamics MathlibExt.OrbitChains GromovNorm
  MathlibExt.StraightDegree
open MathlibExt.CuspChains (Horo)

/-- **The norm of a cycle of ideal tetrahedra is its volume divided by `v₃`**, for a hyperbolic
3-manifold `M = Γ\H³` with cusps: `Γ` acts freely and discretely on `H³`, with disjoint horoballs at the
cusps, and `H³` is compact modulo `Γ` outside them. -/
theorem CuspSystem.isGLB_l1 {Γ S : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3] {φ : Γ → SL2}
    {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ)
    (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1)
    (hd : ∀ r : ℝ, {γ : Γ | dist basePt (γ • basePt) ≤ r}.Finite)
    {z : C ℝ S 4} (hz : d ℝ S 3 z ∈ rel ℝ Γ S 3) :
    IsGLB (l1 '' {c : C ℝ S 4 | c - z ∈ bd ℝ Γ S 4})
      (|Finsupp.linearCombination ℝ (fun s : Fin 4 → S => iVol (pt ∘ s)) z| /
        ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)) := by
  set V := ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) with hVdef
  have hV0 : 0 < V := by rw [hVdef, ← blochD_ω_eq_Cl_2]; exact blochD_ω_pos
  have h1 : ∀ s : Fin 4 → S, ¬ Function.Injective s → iVol (pt ∘ s) = 0 := fun s hn =>
    (iVol_symmetry _).1 fun hi => hn hi.of_comp
  have h2 : ∀ (γ : Γ) (s : Fin 4 → S), iVol (pt ∘ (γ • s)) = iVol (pt ∘ s) := fun γ s => by
    have : pt ∘ (γ • s) = smulB (φ γ) ∘ (pt ∘ s) := funext fun i => h.toHoro.2.1 γ (s i)
    rw [this, (iVol_symmetry _).2.1]
  have h3 : ∀ (s : Fin 4 → S) (π : Equiv.Perm (Fin 4)),
      iVol (pt ∘ (s ∘ π)) = ((Equiv.Perm.sign π : ℤ) : ℝ) * iVol (pt ∘ s) := fun s π =>
    (iVol_symmetry (pt ∘ s)).2.2.1 π
  have h4 : ∀ s : Fin 5 → S, ∑ i : Fin 5, (-1 : ℝ) ^ (i : ℕ) * iVol (pt ∘ (s ∘ i.succAbove)) = 0 :=
    fun s => sum_iVol_faces (pt ∘ s)
  have h5 : ∀ s : Fin 4 → S, |iVol (pt ∘ s)| ≤ V := fun s => by
    rw [hVdef, ← blochD_ω_eq_Cl_2]; exact (iVol_symmetry _).2.2.2
  constructor
  · rintro _ ⟨c, hcz, rfl⟩
    rw [div_le_iff₀ hV0, mul_comm]
    exact abs_pairing_le (G := Γ) (fun s : Fin 4 → S => iVol (pt ∘ s)) h1 h2 h3 h4 h5 hcz
  intro b hb
  rw [le_div_iff₀ hV0]
  rcases isEmpty_or_nonempty S with hS | hS
  · have hz0 : z = 0 := Finsupp.ext fun s => (hS.false (s 0)).elim
    have := hb ⟨0, by rw [mem_setOf_eq, hz0, sub_zero]; exact Submodule.zero_mem _, rfl⟩
    rw [hz0, map_zero, abs_zero]
    exact mul_nonpos_of_nonpos_of_nonneg (by simpa [l1] using this) hV0.le
  -- the hypotheses of the general theorem
  haveI : IsIsometricSMul Γ H3 := ⟨fun γ => Isometry.of_dist_eq fun y y' => by
    rw [← h.act, ← h.act, dist_smulH]⟩
  -- the quotient, and a set of finite volume that meets every orbit
  obtain ⟨hT2, hcov⟩ := MathlibExt.CuspChains.isCoveringMap_of_finite_dist_le hfree hd
  let p : C(H3, Quotient (MulAction.orbitRel Γ H3)) := ⟨Quotient.mk _, continuous_quot_mk⟩
  have hc : IsCoveringMap p := hcov
  have hs : Function.Surjective p := Quotient.mk_surjective
  have hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y' := fun y y' =>
    eq_comm.trans (Quotient.eq.trans (MulAction.orbitRel_apply.trans MulAction.mem_orbit_iff))
  obtain ⟨F, hF, hfF, hFc⟩ := h.exists_finite_volume
  haveI : Countable Γ := by
    have hu : (univ : Set Γ) = ⋃ n : ℕ, {γ : Γ | dist basePt (γ • basePt) ≤ n} := by
      ext γ
      simpa using exists_nat_ge (dist basePt (γ • basePt))
    refine countable_univ_iff.1 (hu ▸ countable_iUnion fun n => ?_)
    exact (hd n).countable
  haveI : Countable S := by
    have hu : (univ : Set S) = ⋃ n : ℕ, {c | ∃ y ∈ Metric.closedBall basePt (n : ℝ),
        horo (cuspVec pt κ c) y < 0} := by
      ext c
      obtain ⟨y, -, hy⟩ := h.toHoro.1.ray c basePt (-1 - horo (cuspVec pt κ c) basePt)
      obtain ⟨n, hn⟩ := exists_nat_ge (dist y basePt)
      simp only [mem_univ, mem_iUnion, true_iff]
      exact ⟨n, y, hn, by linarith⟩
    exact countable_univ_iff.1 (hu ▸ countable_iUnion fun n =>
      (h.toHoro.1.finite_of_isCompact (isCompact_closedBall _ _)).countable)
  let η : Measure SL2 := Measure.haar
  haveI : η.IsMulRightInvariant := isMulRightInvariant_SL2 η
  have key : ∀ V₀, 0 ≤ V₀ → V₀ < V →
      V₀ * b ≤ |Finsupp.linearCombination ℝ (fun s : Fin 4 → S => iVol (pt ∘ s)) z| := by
    intro V₀ h0 hV₀
    obtain ⟨c, hcz, hle⟩ := MathlibExt.CuspChains.Horo.exists_rep_le (G := SL2) η h.toHoro.1
      (h.toHoro.2.2 hfree) hc hs hp hfree (straightH3 fun γ => ⟨φ γ, h.act γ⟩)
      (fun c r n v hv t => horo_straight_lt ((causal_liftB _).smul (h.pos c).le)
        (smul_ne_zero (h.pos c).ne' (liftB_ne_zero _)) hv t)
      (fun A hA => exists_isPreconnected_superset hA) (E := EuclideanSpace ℝ (Fin 3)) (n := 1)
      (by simp) (fun x => Hyperbolic.full.exists_chart_quot hc.isLocalHomeomorph hs x)
      (fun y => (continuous_smulH_left y).measurable) φ h.act
      (D := {g : SL2 | g • basePt ∈ F}) ((continuous_smulH_left basePt).measurable hF)
      (measure_smulH_mem_ne_top η hF hfF)
      (fun g => (hFc (g • basePt)).imp fun γ hγ => by
        show (φ γ * g) • basePt ∈ F
        rw [mul_smul]
        show smulH (φ γ) (g • basePt) ∈ F
        rwa [h.act])
      (y₀ := basePt) (fun r hr => by
        refine (isOpen_lt ((continuous_smulH_left basePt).dist continuous_const)
          continuous_const).measure_pos η ⟨1, ?_⟩
        show dist ((1 : SL2) • basePt) basePt < r
        rwa [one_smul, dist_self])
      h1 h2 h3 h4 h5 (σ := Equiv.swap (2 : Fin 4) 3) (Equiv.Perm.sign_swap (by decide))
      (cuspidal_iVol pt h.pos) hz h0 hV₀
    exact (mul_le_mul_of_nonneg_left (hb ⟨c, hcz, rfl⟩) h0).trans hle
  rw [mul_comm]
  refine le_of_tendsto (f := fun V₀ => V₀ * b) (x := 𝓝[<] V)
    (((continuous_id.mul continuous_const).tendsto V).mono_left nhdsWithin_le_nhds) ?_
  filter_upwards [Ioo_mem_nhdsLT hV0] with V₀ h0 using key V₀ h0.1.le h0.2

end QOU.HyperbolicVolume
