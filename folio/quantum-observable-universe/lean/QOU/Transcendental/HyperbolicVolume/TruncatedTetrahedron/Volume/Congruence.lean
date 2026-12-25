import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Congruence.BfVertSelfFacePos
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Congruence.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Congruence.ExistsIsTruncated
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Congruence.FormEq
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Congruence.MemHalfSpace
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Congruence.SndPosOfBfNonneg

/-!
# Truncated tetrahedra with the same angles are congruent

The scalar products of the faces determine a Lorentz transformation that takes the faces of the
explicit tetrahedron to those of any other with the same dihedral angles. It takes vertices to
vertices, since each vertex is the unit normal of the plane orthogonal to three faces.

The other steps are in the modules of `Congruence/`, one theorem in each.

Archimedean step: T3 vol_of_isTruncated
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

/-- **Truncated tetrahedra with the same angles have the same volume.** -/
theorem vol_of_isTruncated {α : Fin 6 → ℝ} (h : IsAngles α) {S : Set H3} (hS : IsTruncated α S) :
    H3.vol S = H3.vol (body (face (cosv α)) (vert (cosv α))) := by
  have hs : Signs (cosv α) := signs_cos h
  obtain ⟨P, K, h1, h2, h3, rfl, q, hq⟩ := hS
  set F := face (cosv α) with hF
  set p : Fin 4 → ℝ × ℂ × ℝ := fun i => toL (P i) with hp
  set k : Fin 4 → ℝ × ℂ × ℝ := fun i => toL (K i) with hk
  have hpp : ∀ i j, Bf (p i) (p j) = Bf (F i) (F j) := fun i j => by
    rw [hF, Bf_face hs.diag hs.det hs.pos]
    refine mat_of_edges (fun i => ?_) (fun e => ?_) i j
    · have := (h1 i).1; rw [form_eq] at this; simp only [hp]; linarith
    · show Bf (p (edgeFaces e).1) (p (edgeFaces e).2) = _
      have := h2 e; rw [form_eq] at this; simp only [hp, cosv]; linarith
  have hkk : ∀ i, Bf (k i) (k i) = -1 := fun i => by
    have := (h1 i).2.1; rw [form_eq] at this; simp only [hk]; linarith
  have hkp : ∀ i, 0 < Bf (k i) (p i) := fun i => by
    have := (h1 i).2.2; rw [form_eq] at this; simp only [hk, hp]; linarith
  have hkp0 : ∀ i j, i ≠ j → Bf (k i) (p j) = 0 := fun i j hij => by
    have := (h3 i j hij).1; rw [form_eq] at this; simp only [hk, hp]; linarith
  obtain ⟨w, hw, hw'⟩ := exists_dual (det4_face_ne_zero hs)
  let A : ℝ × ℂ × ℝ →ₗ[ℝ] ℝ × ℂ × ℝ :=
    { toFun := fun X => ∑ i, lin (w i) X • p i
      map_add' := fun X Y => by simp only [lin_add, add_smul, Finset.sum_add_distrib]
      map_smul' := fun r X => by
        simp only [lin_smul, mul_smul, Finset.smul_sum, RingHom.id_apply] }
  have hAX : ∀ X, A X = ∑ i, lin (w i) X • p i := fun X => rfl
  have hA : ∀ X Y, Bf (A X) (A Y) = Bf X Y := fun X Y => by
    conv_rhs => rw [hw X, hw Y]
    rw [hAX, hAX, Bf_sum, Bf_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Bf_comm _ (p j), Bf_comm _ (face (cosv α) j), Bf_sum, Bf_sum]
    refine congrArg _ (Finset.sum_congr rfl fun i _ => ?_)
    rw [hpp]
  have hAF : ∀ i, A (F i) = p i := fun i => by
    rw [hAX, Finset.sum_eq_single i (fun j _ hj => by rw [hw', if_neg (Ne.symm hj), zero_smul])
      (fun h => absurd (Finset.mem_univ i) h), hw', if_pos rfl, one_smul]
  have hinj : Function.Injective A := (injective_iff_map_eq_zero A).2 fun X hX =>
    eq_zero_of_Bf fun Y => by
      rw [← hA, hX]; simp [Bf]
  let B := (LinearEquiv.ofInjectiveEndo A hinj).symm
  have hAB : ∀ X, A (B X) = X := fun X =>
    (LinearEquiv.ofInjectiveEndo A hinj).apply_symm_apply X
  have hAV : ∀ i, A (vert (cosv α) i) = k i := fun i => by
    have hv := Bf_vert_self_face_pos hs i
    set c := Bf (k i) (p i) / Bf (vert (cosv α) i) (F i) with hcdef
    have hc : 0 < c := div_pos (hkp i) hv
    have e : B (k i) = c • vert (cosv α) i := eq_of_Bf_face hs fun j => by
      rw [Bf_smul_left, ← hA, hAB, hAF]
      by_cases hij : i = j
      · rw [← hij, hcdef, div_mul_cancel₀ _ hv.ne']
      · rw [hkp0 i j hij, Bf_vert_face hs.diag hs.det hs.pos, if_neg hij, mul_zero]
    have e2 : Bf (B (k i)) (B (k i)) = -1 := by rw [← hA, hAB, hkk]
    rw [e, Bf_smul_left, Bf_comm, Bf_smul_left, Bf_vert_vert hs.diag hs.det hs.pos,
      coshL_self hs.diag hs.det] at e2
    have hc1 : c = 1 := by nlinarith
    rw [hc1, one_smul] at e
    rw [← e, hAB]
  have hq1 : ∀ i, 0 ≤ Bf (k i) (liftH q) := fun i =>
    (mem_halfSpace _ _).1 (Set.mem_iInter.1 hq.2 i)
  obtain ⟨hcc, hQ⟩ := center_causal hs
  have hc2 : 0 < (center (cosv α)).2.2 := by
    refine lt_of_le_of_ne hcc.2.2 fun h0 => ?_
    rw [Q_eq, ← h0] at hQ
    nlinarith [sq_nonneg (center (cosv α)).2.1.re, sq_nonneg (center (cosv α)).2.1.im]
  obtain ⟨p₀, hp₀, -⟩ := exists_liftH_eq hQ hc2
  have h₀ : 0 < (A (liftH p₀)).2.2 := by
    have e : A (center (cosv α)) = k 0 + k 1 + k 2 + k 3 := by
      rw [center, map_add, map_add, map_add, hAV, hAV, hAV, hAV]
    have hpos : 0 < (A (center (cosv α))).2.2 := by
      refine snd_pos_of_Bf_nonneg (p := q) ?_ ?_
      · rw [← Bf_self, hA, Bf_self]; exact hQ
      · rw [e, Bf_add_left, Bf_add_left, Bf_add_left]
        exact add_nonneg (add_nonneg (add_nonneg (hq1 0) (hq1 1)) (hq1 2)) (hq1 3)
    rw [hp₀, map_smul]
    exact mul_pos (inv_pos.2 hc2) hpos
  have key := vol_preimage_lorentz (A := A) (B := B) hA hAB h₀
    (s := {X | (∀ i, 0 ≤ Bf (p i) X) ∧ ∀ i, 0 ≤ Bf (k i) X}) (fun X hX r hr =>
      ⟨fun i => by rw [Bf_comm, Bf_smul_left, Bf_comm]; exact mul_nonneg hr.le (hX.1 i),
        fun i => by rw [Bf_comm, Bf_smul_left, Bf_comm]; exact mul_nonneg hr.le (hX.2 i)⟩)
  have s1 : {r | A (liftH r) ∈ {X | (∀ i, 0 ≤ Bf (p i) X) ∧ ∀ i, 0 ≤ Bf (k i) X}} =
      body F (vert (cosv α)) := by
    ext r
    simp only [Set.mem_setOf_eq, body, ← hAF, ← hAV, hA]
  have s2 : {r | liftH r ∈ {X | (∀ i, 0 ≤ Bf (p i) X) ∧ ∀ i, 0 ≤ Bf (k i) X}} =
      (⋂ i, halfSpace (P i)) ∩ ⋂ i, halfSpace (K i) := by
    ext r
    simp only [Set.mem_setOf_eq, Set.mem_inter_iff, Set.mem_iInter, mem_halfSpace, hp, hk]
  rw [← s1, key, s2]

end QOU.HyperbolicVolume.TruncatedTetrahedron
