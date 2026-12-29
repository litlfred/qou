import QOU.Core.SDPStrongDuality
import Mathlib.Analysis.LocallyConvex.Separation
import Mathlib.Topology.Instances.Matrix
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.Analysis.Convex.Topology

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# SDP strong duality: the archimedean step

The algebra of SDP strong duality lives in `QOU.Core.SDPStrongDuality` (same namespace, same
declaration names): trace identities over a commutative ring, the symmetric part, PSD
self-duality, the reading of a separating functional, the duality bookkeeping and
complementary slackness. It is stated from the class `SlaterSeparation`, whose fields carry
no topology.

The real place enters once, here: `slaterSeparation_real` proves `SlaterSeparation` from
compactness of PSD sublevel sets (`isCompact_psd_sublevel`), closedness of the image cone under
dual Slater, Hahn–Banach separation in finite dimension (`geometric_hahn_banach_closed_point`,
`geometric_hahn_banach_open_point`) and order completeness of `ℝ` (`isGLB_csInf`). The
`instance` below makes every Core theorem available at `ℝ` with its old signature.

Archimedean step: T3 slaterSeparation_real
-/
-- Ref: [leitner2026] Boyd–Vandenberghe, Convex Optimization, §5.9; Ben-Tal–Nemirovski, Lectures on Modern Convex Optimization, Thm 1.4.2

open Matrix Finset

namespace QOU.Mathlib.SDPStrongDuality
open QOU.Mathlib.SDPDuality

variable {n m : ℕ}

/-- The sublevel set `{X ⪰ 0 : ⟨S, X⟩ ≤ R}` of a positive-definite `S` is compact: the PSD
cone is closed, and on it `S ⪰ ε 1` bounds the trace, which bounds every entry
(`exists_sub_smul_one_posSemidef`, `abs_entry_le_trace`). -/
lemma isCompact_psd_sublevel {S : Matrix (Fin n) (Fin n) ℝ} (hS : S.PosDef) (R : ℝ) :
    IsCompact {X : Matrix (Fin n) (Fin n) ℝ | X.PosSemidef ∧ traceInner S X ≤ R} := by
  have hcl : IsClosed {X : Matrix (Fin n) (Fin n) ℝ | X.PosSemidef} := by
    have h1 : IsClosed {X : Matrix (Fin n) (Fin n) ℝ | X.IsHermitian} :=
      isClosed_eq continuous_id.matrix_conjTranspose continuous_id
    have h2 : IsClosed {X : Matrix (Fin n) (Fin n) ℝ |
        ∀ x : Fin n →₀ ℝ, 0 ≤ x.sum fun i xi => x.sum fun j xj => star xi * X i j * xj} := by
      simp only [Set.setOf_forall]
      refine isClosed_iInter fun x => isClosed_le continuous_const ?_
      unfold Finsupp.sum
      exact continuous_finset_sum _ fun i _ => continuous_finset_sum _ fun j _ => by fun_prop
    exact h1.inter h2
  obtain ⟨ε, hε, hSε⟩ := exists_sub_smul_one_posSemidef hS
  have hbox : IsCompact (Set.pi Set.univ fun _ : Fin n =>
      Set.pi Set.univ fun _ : Fin n => Set.Icc (-(R / ε)) (R / ε) :
        Set (Fin n → Fin n → ℝ)) :=
    isCompact_univ_pi fun _ => isCompact_univ_pi fun _ => isCompact_Icc
  refine hbox.of_isClosed_subset
    (hcl.inter (isClosed_le (continuous_const.matrix_mul continuous_id).matrix_trace
      continuous_const)) ?_
  rintro (X : Matrix (Fin n) (Fin n) ℝ) ⟨hX, hXR⟩
  have h0 := traceInner_nonneg_of_posSemidef _ X hSε hX
  rw [traceInner_sub_left, traceInner_smul_left] at h0
  have htr : traceInner 1 X = X.trace := by simp [traceInner]
  rw [htr] at h0
  have htrle : X.trace ≤ R / ε := by
    rw [le_div_iff₀ hε]; nlinarith
  intro i _ j _
  have := abs_entry_le_trace hX i j
  exact abs_le.1 (this.trans htrle)

/-- **The archimedean step of SDP duality.** The real place satisfies `SlaterSeparation`:

* `attain`: the feasible part of a PSD sublevel set of the Slater slack is compact, so the
  continuous objective attains its minimum on it;
* `dualSep`: under dual Slater the image of the PSD cone under
  `X ↦ ((⟨Aᵢ, X⟩)ᵢ, ⟨C, X⟩)` is closed (a point of its closure lies in the image of a compact
  sublevel set), so `geometric_hahn_banach_closed_point` separates a point outside it;
* `glb`: `sInf` (`isGLB_csInf`);
* `boxSep`: the box is open, so `G` has interior; `geometric_hahn_banach_open_point` separates
  the origin from `interior G`, and `closure (interior G) = closure G` extends the inequality
  to `G`. -/
theorem slaterSeparation_real : SlaterSeparation := by
  have hcont : ∀ {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ),
      Continuous fun X : Matrix (Fin n) (Fin n) ℝ => traceInner A X := fun A =>
    (continuous_const.matrix_mul continuous_id).matrix_trace
  -- coefficients of a continuous linear functional on `ℝᵐ × ℝ`
  have hrep : ∀ {m : ℕ} (f : (Fin m → ℝ) × ℝ →L[ℝ] ℝ) (v : Fin m → ℝ) (s : ℝ),
      f (v, s) = ∑ i, v i * f ((fun j => if i = j then 1 else 0), 0) + s * f (0, 1) := by
    intro m f v s
    have hsplit : (v, s) = (v, (0:ℝ)) + s • ((0 : Fin m → ℝ), (1:ℝ)) := by
      ext <;> simp
    rw [hsplit, map_add, map_smul, smul_eq_mul]
    congr 1
    have := LinearMap.pi_apply_eq_sum_univ
      ((f : (Fin m → ℝ) × ℝ →L[ℝ] ℝ).toLinearMap.comp (LinearMap.inl ℝ (Fin m → ℝ) ℝ)) v
    simpa [smul_eq_mul] using this
  refine ⟨?_, ?_, fun S hne hbdd => ⟨sInf S, isGLB_csInf hne hbdd⟩, ?_⟩
  · -- primal attainment under dual Slater
    intro n m A b C hprimal hslater
    obtain ⟨X₀, hX₀, hX₀f⟩ := hprimal
    obtain ⟨ybar, hyb⟩ := hslater
    set Sb := C - ∑ i, ybar i • A i
    have hfeas : ∀ X, (∀ i, traceInner (A i) X = b i) →
        traceInner Sb X = traceInner C X - ∑ i, ybar i * b i := fun X hX => by
      simp only [Sb, traceInner_slack, hX]
    set R := traceInner Sb X₀
    let F := {X : Matrix (Fin n) (Fin n) ℝ | X.PosSemidef ∧ traceInner Sb X ≤ R} ∩
      {X | ∀ i, traceInner (A i) X = b i}
    have hFc : IsCompact F := by
      refine (isCompact_psd_sublevel hyb R).inter_right ?_
      simp only [Set.setOf_forall]
      exact isClosed_iInter fun i => isClosed_eq (hcont _) continuous_const
    have hX₀F : X₀ ∈ F := ⟨⟨hX₀, le_rfl⟩, hX₀f⟩
    obtain ⟨Xs, ⟨⟨hXs, _⟩, hXsf⟩, hmin⟩ :=
      hFc.exists_isMinOn ⟨X₀, hX₀F⟩ (hcont C).continuousOn
    refine ⟨Xs, hXs, hXsf, fun X hX hXf => ?_⟩
    by_cases hle : traceInner C X ≤ traceInner C X₀
    · refine hmin ⟨⟨hX, ?_⟩, hXf⟩
      simp only [R, hfeas X hXf, hfeas X₀ hX₀f]
      linarith
    · have := hmin hX₀F
      simp only [Set.mem_setOf_eq] at this
      linarith
  · -- strict separation from the (closed) image cone under dual Slater
    intro n m A C ybar hyb b t hnot
    set Sb := C - ∑ i, ybar i • A i
    set L := constraintMap A C
    set K := L '' {X : Matrix (Fin n) (Fin n) ℝ | X.PosSemidef}
    let ell : (Fin m → ℝ) × ℝ → ℝ := fun w => w.2 - ∑ i, ybar i * w.1 i
    have hell : Continuous ell :=
      continuous_snd.sub (continuous_finset_sum _ fun i _ =>
        continuous_const.mul ((continuous_apply i).comp continuous_fst))
    have hellL : ∀ X, ell (L X) = traceInner Sb X := fun X => by
      simp [ell, L, Sb, traceInner_slack]
    have hLc : Continuous L := LinearMap.continuous_of_finiteDimensional L
    have hKcl : IsClosed K := by
      refine isClosed_of_closure_subset fun w hw => ?_
      set R := ell w + 1
      have hKc : IsClosed (L '' {X | X.PosSemidef ∧ traceInner Sb X ≤ R}) :=
        ((isCompact_psd_sublevel hyb R).image hLc).isClosed
      have hwK : w ∈ closure (L '' {X | X.PosSemidef ∧ traceInner Sb X ≤ R}) := by
        rw [mem_closure_iff]
        intro o ho hwo
        have hU : IsOpen {w' | ell w' < R} := isOpen_lt hell continuous_const
        have hwU : w ∈ {w' | ell w' < R} := by simp [R]
        obtain ⟨_, ⟨hxo, hxU⟩, ⟨X, hX, rfl⟩⟩ :=
          (mem_closure_iff.1 hw) _ (ho.inter hU) ⟨hwo, hwU⟩
        refine ⟨L X, hxo, X, ⟨hX, ?_⟩, rfl⟩
        have : ell (L X) < R := hxU
        rw [hellL] at this
        exact this.le
      rw [hKc.closure_eq] at hwK
      obtain ⟨X, ⟨hX, _⟩, hXw⟩ := hwK
      exact ⟨X, hX, hXw⟩
    have hKcv : Convex ℝ K := convex_posSemidef.linear_image L
    have hbt : (b, t) ∉ K := by
      rintro ⟨X, hX, hXe⟩
      exact hnot ⟨X, hX, fun i => congrFun (congrArg Prod.fst hXe) i, congrArg Prod.snd hXe⟩
    obtain ⟨f, u, hfu, hu⟩ := geometric_hahn_banach_closed_point hKcv hKcl hbt
    refine ⟨fun i => f ((fun j => if i = j then 1 else 0), 0), f (0, 1), u, fun X hX => ?_, ?_⟩
    · have := hfu (L X) ⟨X, hX, rfl⟩
      rwa [constraintMap_apply, hrep] at this
    · rwa [hrep] at hu
  · -- a convex set containing a box and missing the origin lies in a half-space
    intro m G hGcv hnot0 r T hr hbox
    have hOsub : Metric.ball (0 : Fin m → ℝ) r ×ˢ Set.Ioi T ⊆ interior G := by
      refine interior_maximal (fun w ⟨h1, h2⟩ => hbox w.1 w.2 (fun i => ?_) h2)
        (Metric.isOpen_ball.prod isOpen_Ioi)
      have := (pi_norm_lt_iff hr).1 (mem_ball_zero_iff.1 h1) i
      simpa [Real.norm_eq_abs] using this
    have hint : ((0 : Fin m → ℝ), T + 1) ∈ interior G :=
      hOsub ⟨Metric.mem_ball_self hr, by simp⟩
    obtain ⟨f, hf⟩ := geometric_hahn_banach_open_point (hGcv.interior) isOpen_interior
      (fun h => hnot0 (interior_subset h))
    have hf0 : f ((0 : Fin m → ℝ), (0 : ℝ)) = 0 := by
      rw [show ((0 : Fin m → ℝ), (0 : ℝ)) = (0 : (Fin m → ℝ) × ℝ) from rfl, map_zero]
    have hfG : ∀ w ∈ G, f w ≤ 0 := by
      intro w hw
      have hcl : w ∈ closure (interior G) := by
        rw [hGcv.closure_interior_eq_closure_of_nonempty_interior ⟨_, hint⟩]
        exact subset_closure hw
      have : closure (interior G) ⊆ {x | f x ≤ 0} :=
        closure_minimal (fun x hx => by have := hf x hx; rw [hf0] at this; exact this.le)
          (isClosed_le f.continuous continuous_const)
      exact this hcl
    refine ⟨fun i => f ((fun j => if i = j then 1 else 0), 0), f (0, 1), ?_, fun w hw => ?_⟩
    · by_contra h
      push_neg at h
      obtain ⟨-, hσ⟩ := h
      have := hf _ hint
      rw [hf0, hrep, hσ] at this
      simp at this
    · have := hfG w hw
      rwa [show w = (w.1, w.2) from rfl, hrep] at this

/-- The real place satisfies `SlaterSeparation` (`slaterSeparation_real`), so every theorem of
`QOU.Core.SDPStrongDuality` holds over `ℝ` with its old signature. -/
instance : SlaterSeparation := slaterSeparation_real

end QOU.Mathlib.SDPStrongDuality
