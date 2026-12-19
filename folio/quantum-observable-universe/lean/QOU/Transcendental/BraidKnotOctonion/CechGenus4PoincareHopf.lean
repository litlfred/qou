/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.BraidKnotOctonion.CechGenus4Good
import QOU.Core.Cech.Genus4TriSurface
import QOU.Core.Cech.BringTriSurface

/-!
# The tangent `U(1)` cocycle of a triangulated surface and its degree

For a valid `S : TriSurface` this file builds the tangent cocycle of the realised
surface `S.Surf` on its open-star cover and computes its first Chern degree
(bean `qou-bvxd` item 4(d), generalised to any triangulated surface in `qou-mlo7`).

1. **Cone-chart tangent cocycle (`tangentCocycle`, `tangentRealLift`).** Flattening the
   `d_u`-triangle cone at a vertex `u` rescales corner angles by `6 / d_u`. Across each
   open diamond `S.U u ⊓ S.U v` the barycentric turn function
   `tauFn u v p = edgeBase + (p (oppPos u v) - p (oppPos v u)) * ((1/d_u - 1/6)/(1 - p u) + (1/d_v - 1/6)/(1 - p v))`
   is continuous and antisymmetric, so it is a real lift of a `U(1)`-valued 1-cocycle.
2. **Discrete Gauss–Bonnet (`deg_chern_tangentCocycle`).** On each face the barycentric
   fractions cancel, so the Čech coboundary of the lift is the constant integer
   `faceChernInt f`. Summed over faces the edge terms cancel and the cone defects give
   `V − E + F`, so `deg c₁(T) = ∑ f, S.faceChernInt f`.
3. **Kummer criterion (`tangent_kummer_trivial_iff`, `tangent_nthRoot_exists_iff`).** When
   that sum is `−6`, the tangent cocycle has an `n`-th root on a refinement iff `n ∣ 6`.

The genus-4 surface (`Genus4.genus4`, 19 vertices) and Bring's surface (`Bring.bring`,
24 vertices, 60 triangles) both have face sum `−6`; the examples at the end apply the
results to them. That `Bring.bring.Surf` is Bring's curve is a citation, not proved here.

Archimedean step: T3 tangentRealLift (the continuous real lift of the tangent cocycle
on the open diamonds; the degree then reduces to the integer face sum).

-- Ref: [yekutieli2010] A. Yekutieli, Central Extensions of Gerbes, Adv. Math. 225 (2010), arXiv:0801.0083.
-- Ref: [leitner2026] lifting-and-descent, thm:qu-to-qou items 2-3, route R3 (beans qou-bvxd, qou-mlo7)
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech.TriSurface

variable {nV nE nF : ℕ} (S : TriSurface nV nE nF) [NeZero nF] [hS : S.Valid]

open CechGerbe

/-! ## §2. Continuous Rational-Barycentric Turn Lift `S.tangentRealLift` and `S.tangentCocycle` -/

/-- Period `2π` extracted algebraically from `CechChernClass.intToReal` (`0` direct `Real.pi` tokens). -/
noncomputable def twoPi : ℝ :=
  Multiplicative.toAdd (intToReal (Multiplicative.ofAdd 1))

theorem intToReal_ofAdd_eq_mul_twoPi (k : ℤ) :
    Multiplicative.toAdd (intToReal (Multiplicative.ofAdd k)) = (k : ℝ) * twoPi := by
  rw [toAdd_intToReal, twoPi, toAdd_intToReal]
  simp

/-- Rational-barycentric turn transition function `τ_{uv}(p)` (in units of full turns `2π`). -/
noncomputable def tauFn (u v : Fin nV) (p : Fin nV → ℝ) : ℝ :=
  if S.isAdj u v then
    (S.edgeBase90 u v : ℝ) / 90 +
      (p (S.oppPos u v) - p (S.oppPos v u)) *
        (((S.coneDefect90 u : ℝ) / 90) / (1 - p u) + ((S.coneDefect90 v : ℝ) / 90) / (1 - p v))
  else 0

theorem tauFn_self (u : Fin nV) (p : Fin nV → ℝ) : S.tauFn u u p = 0 := by
  have h : S.isAdj u u = false := by
    by_contra ht
    simp only [Bool.not_eq_false] at ht
    exact hS.isAdj_ne u u ht rfl
  simp [TriSurface.tauFn, h]

theorem tauFn_antisymm (u v : Fin nV) (p : Fin nV → ℝ) :
    S.tauFn v u p = - S.tauFn u v p := by
  unfold TriSurface.tauFn
  rw [hS.isAdj_symm u v]
  by_cases h : S.isAdj u v = true
  · rw [if_pos h, if_pos h, hS.edgeBase90_antisymm u v]
    push_cast
    ring
  · simp [h]

/-- On `S.U u ⊓ S.U v` with `u ≠ v`, `1 - x.1 u ≠ 0`. -/
theorem one_sub_coord_ne_zero {u v : Fin nV} (huv : u ≠ v) (x : S.Surf)
    (hu : x ∈ S.U u) (hv : x ∈ S.U v) : 1 - x.1 u ≠ 0 := by
  have hpu : 0 < x.1 u := hu
  have hpv : 0 < x.1 v := hv
  have hle : x.1 u + x.1 v ≤ ∑ w : Fin nV, x.1 w := by
    have hsub : ({u, v} : Finset (Fin nV)) ⊆ Finset.univ := Finset.subset_univ _
    have hsum := Finset.sum_le_sum_of_subset_of_nonneg hsub fun w _ _ => x.2.1 w
    rwa [Finset.sum_pair huv] at hsum
  rw [x.2.2.1] at hle
  linarith

/-- On a face `f`, any point `x : S.Surf` in `S.U (S.fA f) ⊓ S.U (S.fB f) ⊓ S.U (S.fC f)` has coordinate `0`
at every vertex outside `S.face f`, and `x (S.fA f) + x (S.fB f) + x (S.fC f) = 1`. -/
theorem coord_zero_outside_face (f : Fin nF) (x : S.Surf)
    (ha : x ∈ S.U (S.fA f)) (hb : x ∈ S.U (S.fB f)) (hc : x ∈ S.U (S.fC f)) :
    (∀ w : Fin nV, w ∉ S.face f → x.1 w = 0) ∧
      x.1 (S.fA f) + x.1 (S.fB f) + x.1 (S.fC f) = 1 := by
  obtain ⟨hp0, hp1, g, hg⟩ := x.2
  have hsub : S.face f ⊆ S.face g := by
    intro v hv
    simp only [TriSurface.face, Finset.mem_insert, Finset.mem_singleton] at hv
    rcases hv with rfl | rfl | rfl
    · exact hg _ ha
    · exact hg _ hb
    · exact hg _ hc
  have hfg : f = g := hS.face_unique_of_subset f g hsub
  subst hfg
  have hout : ∀ w : Fin nV, w ∉ S.face f → x.1 w = 0 := by
    intro w hw
    by_contra hne
    exact hw (hg w (lt_of_le_of_ne (hp0 w) (Ne.symm hne)))
  refine ⟨hout, ?_⟩
  obtain ⟨dab, dbc, dac⟩ := hS.face_distinct f
  have hsum : ∑ w : Fin nV, x.1 w = ∑ w ∈ S.face f, x.1 w := by
    symm
    exact Finset.sum_subset (Finset.subset_univ _) fun w _ hw => hout w hw
  rw [← hp1, hsum]
  simp [TriSurface.face, dab, dbc, dac, add_assoc]

/-- **Key Exact Cancellation Lemma:** on every oriented face `f = (S.fA f, S.fB f, S.fC f)` and every
point `x ∈ S.U (S.fA f) ⊓ S.U (S.fB f) ⊓ S.U (S.fC f)`,
`S.tauFn (S.fA f) (S.fB f) x.1 + S.tauFn (S.fB f) (S.fC f) x.1 - S.tauFn (S.fA f) (S.fC f) x.1 = S.faceChernInt f`. -/
theorem tauFn_cob_on_face (f : Fin nF) (x : S.Surf)
    (ha : x ∈ S.U (S.fA f)) (hb : x ∈ S.U (S.fB f)) (hc : x ∈ S.U (S.fC f)) :
    S.tauFn (S.fA f) (S.fB f) x.1 + S.tauFn (S.fB f) (S.fC f) x.1 - S.tauFn (S.fA f) (S.fC f) x.1 =
      (S.faceChernInt f : ℝ) := by
  obtain ⟨dab, dbc, dac⟩ := hS.face_distinct f
  obtain ⟨hadj_ab, hadj_bc, hadj_ac, hopp_ab, hopp_ba, hopp_bc, hopp_cb, hopp_ca, hopp_ac⟩ :=
    hS.face_opp_props f
  obtain ⟨hout, hsum⟩ := S.coord_zero_outside_face f x ha hb hc
  have hna : 1 - x.1 (S.fA f) ≠ 0 := S.one_sub_coord_ne_zero dab x ha hb
  have hnb : 1 - x.1 (S.fB f) ≠ 0 := S.one_sub_coord_ne_zero dbc x hb hc
  have hnc : 1 - x.1 (S.fC f) ≠ 0 := S.one_sub_coord_ne_zero dac.symm x hc ha
  have hba0 : x.1 (S.oppPos (S.fB f) (S.fA f)) = 0 := hout _ hopp_ba
  have hcb0 : x.1 (S.oppPos (S.fC f) (S.fB f)) = 0 := hout _ hopp_cb
  have hac0 : x.1 (S.oppPos (S.fA f) (S.fC f)) = 0 := hout _ hopp_ac
  have hgb := congrArg (fun z : ℤ => (z : ℝ) / 90) (hS.face_gauss_bonnet_90 f)
  push_cast at hgb
  have hgb' :
      ((S.edgeBase90 (S.fA f) (S.fB f) : ℝ) / 90 + (S.edgeBase90 (S.fB f) (S.fC f) : ℝ) / 90 -
        (S.edgeBase90 (S.fA f) (S.fC f) : ℝ) / 90) +
      (S.coneDefect90 (S.fA f) : ℝ) / 90 + (S.coneDefect90 (S.fB f) : ℝ) / 90 +
        (S.coneDefect90 (S.fC f) : ℝ) / 90 = (S.faceChernInt f : ℝ) := by
    linarith [hgb]
  unfold TriSurface.tauFn
  rw [if_pos hadj_ab, if_pos hadj_bc, if_pos hadj_ac,
    hopp_ab, hba0, hopp_bc, hcb0, hac0, hopp_ca]
  have hbc_sum : x.1 (S.fC f) + x.1 (S.fB f) = 1 - x.1 (S.fA f) := by linarith [hsum]
  have hca_sum : x.1 (S.fC f) + x.1 (S.fA f) = 1 - x.1 (S.fB f) := by linarith [hsum]
  have hab_sum : x.1 (S.fA f) + x.1 (S.fB f) = 1 - x.1 (S.fC f) := by linarith [hsum]
  calc ((S.edgeBase90 (S.fA f) (S.fB f) : ℝ) / 90 +
          (x.1 (S.fC f) - 0) *
            (((S.coneDefect90 (S.fA f) : ℝ) / 90) / (1 - x.1 (S.fA f)) +
              ((S.coneDefect90 (S.fB f) : ℝ) / 90) / (1 - x.1 (S.fB f)))) +
        ((S.edgeBase90 (S.fB f) (S.fC f) : ℝ) / 90 +
          (x.1 (S.fA f) - 0) *
            (((S.coneDefect90 (S.fB f) : ℝ) / 90) / (1 - x.1 (S.fB f)) +
              ((S.coneDefect90 (S.fC f) : ℝ) / 90) / (1 - x.1 (S.fC f)))) -
        ((S.edgeBase90 (S.fA f) (S.fC f) : ℝ) / 90 +
          (0 - x.1 (S.fB f)) *
            (((S.coneDefect90 (S.fA f) : ℝ) / 90) / (1 - x.1 (S.fA f)) +
              ((S.coneDefect90 (S.fC f) : ℝ) / 90) / (1 - x.1 (S.fC f))))
      = ((S.edgeBase90 (S.fA f) (S.fB f) : ℝ) / 90 + (S.edgeBase90 (S.fB f) (S.fC f) : ℝ) / 90 -
          (S.edgeBase90 (S.fA f) (S.fC f) : ℝ) / 90) +
        ((S.coneDefect90 (S.fA f) : ℝ) / 90) * ((x.1 (S.fC f) + x.1 (S.fB f)) / (1 - x.1 (S.fA f))) +
        ((S.coneDefect90 (S.fB f) : ℝ) / 90) * ((x.1 (S.fC f) + x.1 (S.fA f)) / (1 - x.1 (S.fB f))) +
        ((S.coneDefect90 (S.fC f) : ℝ) / 90) * ((x.1 (S.fA f) + x.1 (S.fB f)) / (1 - x.1 (S.fC f))) := by
          ring
    _ = ((S.edgeBase90 (S.fA f) (S.fB f) : ℝ) / 90 + (S.edgeBase90 (S.fB f) (S.fC f) : ℝ) / 90 -
          (S.edgeBase90 (S.fA f) (S.fC f) : ℝ) / 90) +
        (S.coneDefect90 (S.fA f) : ℝ) / 90 + (S.coneDefect90 (S.fB f) : ℝ) / 90 +
          (S.coneDefect90 (S.fC f) : ℝ) / 90 := by
          rw [hbc_sum, div_self hna, mul_one, hca_sum, div_self hnb, mul_one,
            hab_sum, div_self hnc, mul_one]
    _ = (S.faceChernInt f : ℝ) := hgb'

/-- Integer value of `S.tauFn i j + S.tauFn j k - S.tauFn i k` on any triple `(i, j, k)` lying inside a
face `f`: `0` on degenerate triples, `± S.faceChernInt f` on permutations of `(S.fA f, S.fB f, S.fC f)`. -/
def tripleChernOnFace (f : Fin nF) (i j k : Fin nV) : ℤ :=
  if i = j ∨ j = k ∨ i = k then 0
  else if (i = S.fA f ∧ j = S.fB f ∧ k = S.fC f) ∨
          (i = S.fB f ∧ j = S.fC f ∧ k = S.fA f) ∨
          (i = S.fC f ∧ j = S.fA f ∧ k = S.fB f) then
    S.faceChernInt f
  else - S.faceChernInt f

theorem tauFn_cob_any_triple_of_face (f : Fin nF) {i j k : Fin nV}
    (hi : i ∈ S.face f) (hj : j ∈ S.face f) (hk : k ∈ S.face f)
    (x : S.Surf) (hxi : x ∈ S.U i) (hxj : x ∈ S.U j) (hxk : x ∈ S.U k) :
    S.tauFn i j x.1 + S.tauFn j k x.1 - S.tauFn i k x.1 = (S.tripleChernOnFace f i j k : ℝ) := by
  by_cases hdeg : i = j ∨ j = k ∨ i = k
  · rw [TriSurface.tripleChernOnFace, if_pos hdeg, Int.cast_zero]
    rcases hdeg with rfl | rfl | rfl
    · rw [S.tauFn_self]; ring
    · rw [S.tauFn_self]; ring
    · rw [S.tauFn_antisymm j i, S.tauFn_self]; ring
  · rw [TriSurface.tripleChernOnFace, if_neg hdeg]
    push_neg at hdeg
    obtain ⟨hij, hjk, hik⟩ := hdeg
    simp only [TriSurface.face, Finset.mem_insert, Finset.mem_singleton] at hi hj hk
    rcases hi with rfl | rfl | rfl <;> rcases hj with rfl | rfl | rfl <;>
      rcases hk with rfl | rfl | rfl
    all_goals (try exact absurd rfl hij)
    all_goals (try exact absurd rfl hjk)
    all_goals (try exact absurd rfl hik)
    -- 6 permutations of (S.fA f, S.fB f, S.fC f):
    · -- (A, B, C)
      rw [if_pos (Or.inl ⟨rfl, rfl, rfl⟩)]
      exact S.tauFn_cob_on_face f x hxi hxj hxk
    · -- (A, C, B)
      obtain ⟨dab, dbc, dac⟩ := hS.face_distinct f
      have hf : ¬ ((S.fA f = S.fA f ∧ S.fC f = S.fB f ∧ S.fB f = S.fC f) ∨
          (S.fA f = S.fB f ∧ S.fC f = S.fC f ∧ S.fB f = S.fA f) ∨
          (S.fA f = S.fC f ∧ S.fC f = S.fA f ∧ S.fB f = S.fB f)) := by
        rintro (⟨_, h, _⟩ | ⟨h, _, _⟩ | ⟨h, _, _⟩)
        · exact dbc h.symm
        · exact dab h
        · exact dac h
      rw [if_neg hf, Int.cast_neg]
      have hbase := S.tauFn_cob_on_face f x hxi hxk hxj
      rw [S.tauFn_antisymm (S.fB f) (S.fC f)]
      linarith
    · -- (B, A, C)
      obtain ⟨dab, dbc, dac⟩ := hS.face_distinct f
      have hf : ¬ ((S.fB f = S.fA f ∧ S.fA f = S.fB f ∧ S.fC f = S.fC f) ∨
          (S.fB f = S.fB f ∧ S.fA f = S.fC f ∧ S.fC f = S.fA f) ∨
          (S.fB f = S.fC f ∧ S.fA f = S.fA f ∧ S.fC f = S.fB f)) := by
        rintro (⟨h, _, _⟩ | ⟨_, h, _⟩ | ⟨h, _, _⟩)
        · exact dab h.symm
        · exact dac h
        · exact dbc h
      rw [if_neg hf, Int.cast_neg]
      have hbase := S.tauFn_cob_on_face f x hxj hxi hxk
      rw [S.tauFn_antisymm (S.fA f) (S.fB f)]
      linarith
    · -- (B, C, A)
      rw [if_pos (Or.inr (Or.inl ⟨rfl, rfl, rfl⟩))]
      have hbase := S.tauFn_cob_on_face f x hxk hxi hxj
      rw [S.tauFn_antisymm (S.fA f) (S.fC f), S.tauFn_antisymm (S.fA f) (S.fB f)]
      linarith
    · -- (C, A, B)
      rw [if_pos (Or.inr (Or.inr ⟨rfl, rfl, rfl⟩))]
      have hbase := S.tauFn_cob_on_face f x hxj hxk hxi
      rw [S.tauFn_antisymm (S.fA f) (S.fC f), S.tauFn_antisymm (S.fB f) (S.fC f)]
      linarith
    · -- (C, B, A)
      obtain ⟨dab, dbc, dac⟩ := hS.face_distinct f
      have hf : ¬ ((S.fC f = S.fA f ∧ S.fB f = S.fB f ∧ S.fA f = S.fC f) ∨
          (S.fC f = S.fB f ∧ S.fB f = S.fC f ∧ S.fA f = S.fA f) ∨
          (S.fC f = S.fC f ∧ S.fB f = S.fA f ∧ S.fA f = S.fB f)) := by
        rintro (⟨h, _, _⟩ | ⟨h, _, _⟩ | ⟨_, h, _⟩)
        · exact dac h.symm
        · exact dbc h.symm
        · exact dab h.symm
      rw [if_neg hf, Int.cast_neg]
      have hbase := S.tauFn_cob_on_face f x hxk hxj hxi
      rw [S.tauFn_antisymm (S.fB f) (S.fC f), S.tauFn_antisymm (S.fA f) (S.fB f), S.tauFn_antisymm (S.fA f) (S.fC f)]
      linarith

/-- Continuous real lift section `x ↦ ofAdd(S.tauFn i j x.1 * 2π)` on any test open `T` with
`a : T ⟶ S.U i` and `b : T ⟶ S.U j`. -/
noncomputable def tangentRealSection (i j : Fin nV) {T : Opens S.Surf}
    (a : T ⟶ S.U i) (b : T ⟶ S.U j) : C(T, Multiplicative ℝ) :=
  ⟨fun x => Multiplicative.ofAdd (S.tauFn i j x.1.1 * twoPi), by
    have coord := fun w : Fin nV =>
      (continuous_apply (A := fun _ : Fin nV => ℝ) w).comp
        (continuous_subtype_val.comp (continuous_subtype_val (p := fun y : S.Surf => y ∈ T)))
    unfold TriSurface.tauFn
    by_cases h : S.isAdj i j = true
    · simp only [h, ↓reduceIte]
      have hij : i ≠ j := hS.isAdj_ne i j h
      have hni : ∀ x : T, 1 - x.1.1 i ≠ 0 := fun x =>
        S.one_sub_coord_ne_zero hij x.1 (a.le x.2) (b.le x.2)
      have hnj : ∀ x : T, 1 - x.1.1 j ≠ 0 := fun x =>
        S.one_sub_coord_ne_zero hij.symm x.1 (b.le x.2) (a.le x.2)
      exact continuous_ofAdd.comp ((continuous_const.add
        (((coord (S.oppPos i j)).sub (coord (S.oppPos j i))).mul
          ((continuous_const.div (continuous_const.sub (coord i)) hni).add
            (continuous_const.div (continuous_const.sub (coord j)) hnj)))).mul continuous_const)
    · simp only [h, Bool.false_eq_true, ↓reduceIte]
      exact continuous_ofAdd.comp (continuous_const.mul continuous_const)⟩

/-- **Explicit local real lift `S.tangentRealLift`** of the genus-4 tangent cocycle on `S.U`. -/
noncomputable def tangentRealLift :
    PresheafOfGroups.OneCochain (contPresheaf S.Surf (Multiplicative ℝ)) S.U where
  ev i j _ a b := S.tangentRealSection i j a b
  ev_precomp _ _ _ _ _ _ _ := ContinuousMap.ext fun _ => rfl

/-- **Explicit `U(1)`-valued tangent 1-cocycle `S.tangentCocycle`** on the open-star cover `S.U` of
`Genus4.Surf`. -/
noncomputable def tangentCocycle :
    PresheafOfGroups.OneCocycle (contPresheaf S.Surf Circle) S.U where
  ev i j T a b := (expExtension S.Surf).π.app (op T) (S.tangentRealLift.ev i j a b)
  ev_precomp i j T T' φ a b := by
    rw [← NatTrans.naturality_apply, S.tangentRealLift.ev_precomp]
  ev_trans i j k T a b c := by
    -- On empty `T`, `C(T, Circle)` is subsingleton; on nonempty `T`, `{i, j, k}` lies in a face `f`
    -- and the real coboundary is a constant multiple of `2π`!
    by_cases hne : Nonempty T
    · obtain ⟨x₀⟩ := hne
      have hstar3 : ((S.U i ⊓ S.U j ⊓ S.U k : Opens S.Surf) : Set S.Surf).Nonempty :=
        ⟨x₀.1, ⟨a.le x₀.2, b.le x₀.2⟩, c.le x₀.2⟩
      obtain ⟨f, hf⟩ := (S.star3_nonempty_iff i j k).mp hstar3
      have hi : i ∈ S.face f := hf (by simp)
      have hj : j ∈ S.face f := hf (by simp)
      have hk : k ∈ S.face f := hf (by simp)
      let zInt : (contPresheaf S.Surf (Multiplicative ℤ)).obj (op T) :=
        ContinuousMap.const T (Multiplicative.ofAdd (S.tripleChernOnFace f i j k))
      have hcob : S.tangentRealLift.ev i j a b * S.tangentRealLift.ev j k b c *
          (S.tangentRealLift.ev i k a c)⁻¹ =
          (expExtension S.Surf).ι.app (op T) zInt := by
        apply ContinuousMap.ext
        intro x
        apply Multiplicative.toAdd.injective
        change (S.tauFn i j x.1.1 * twoPi + S.tauFn j k x.1.1 * twoPi) - S.tauFn i k x.1.1 * twoPi =
          Multiplicative.toAdd (intToReal (Multiplicative.ofAdd (S.tripleChernOnFace f i j k)))
        rw [intToReal_ofAdd_eq_mul_twoPi]
        have htri := S.tauFn_cob_any_triple_of_face f hi hj hk x.1 (a.le x.2) (b.le x.2) (c.le x.2)
        calc (S.tauFn i j x.1.1 * twoPi + S.tauFn j k x.1.1 * twoPi) - S.tauFn i k x.1.1 * twoPi
            = (S.tauFn i j x.1.1 + S.tauFn j k x.1.1 - S.tauFn i k x.1.1) * twoPi := by ring
          _ = (S.tripleChernOnFace f i j k : ℝ) * twoPi := by rw [htri]
      have hexact : (expExtension S.Surf).π.app (op T) ((expExtension S.Surf).ι.app (op T) zInt) = 1 :=
        ((expExtension S.Surf).exact (op T) _).mpr ⟨zInt, rfl⟩
      have hmul : (expExtension S.Surf).π.app (op T)
          (S.tangentRealLift.ev i j a b * S.tangentRealLift.ev j k b c *
            (S.tangentRealLift.ev i k a c)⁻¹) = 1 := by
        rw [hcob, hexact]
      rw [map_mul, map_mul, map_inv] at hmul
      exact mul_inv_eq_one.mp hmul
    · haveI : IsEmpty T := not_nonempty_iff.mp hne
      exact ContinuousMap.ext fun x => isEmptyElim x

/-- `S.tangentRealLift` is a genuine `IsRealLift` of `S.tangentCocycle` (by definition). -/
theorem isRealLift_tangent : IsRealLift S.tangentCocycle S.tangentRealLift :=
  fun _ _ _ _ _ => rfl

/-! ## §3. Exact Evaluation of `chernClass`, `S.deg_chern_tangentCocycle = -6`, and Kummer `n ∣ 6` -/

/-- Exact evaluation of the Čech first Chern 2-cochain on every nonempty triple `(i, j, k)` inside a
face `f`. -/
theorem chernClass_tangent_ev_of_face (f : Fin nF) {i j k : Fin nV}
    (hi : i ∈ S.face f) (hj : j ∈ S.face f) (hk : k ∈ S.face f)
    {T : Opens S.Surf} (a : T ⟶ S.U i) (b : T ⟶ S.U j) (c : T ⟶ S.U k) :
    (chernClass S.tangentCocycle S.tangentRealLift S.isRealLift_tangent).ev i j k a b c =
      (ContinuousMap.const T (Multiplicative.ofAdd (S.tripleChernOnFace f i j k)) :
        C(T, Multiplicative ℤ)) := by
  apply (expExtension S.Surf).injective (op T)
  unfold chernClass
  rw [(expExtension S.Surf).ι_obstruction S.tangentCocycle S.tangentRealLift S.isRealLift_tangent
    i j k a b c]
  apply ContinuousMap.ext
  intro x
  apply Multiplicative.toAdd.injective
  change (S.tauFn i j x.1.1 * twoPi + S.tauFn j k x.1.1 * twoPi) - S.tauFn i k x.1.1 * twoPi =
    Multiplicative.toAdd (intToReal (Multiplicative.ofAdd (S.tripleChernOnFace f i j k)))
  rw [intToReal_ofAdd_eq_mul_twoPi]
  have htri := S.tauFn_cob_any_triple_of_face f hi hj hk x.1 (a.le x.2) (b.le x.2) (c.le x.2)
  calc (S.tauFn i j x.1.1 * twoPi + S.tauFn j k x.1.1 * twoPi) - S.tauFn i k x.1.1 * twoPi
      = (S.tauFn i j x.1.1 + S.tauFn j k x.1.1 - S.tauFn i k x.1.1) * twoPi := by ring
    _ = (S.tripleChernOnFace f i j k : ℝ) * twoPi := by rw [htri]

theorem vals_chernClass_tangent_deg1 (x y : Fin nV) :
    S.vals (chernClass S.tangentCocycle S.tangentRealLift S.isRealLift_tangent) x x y = 0 := by
  simp only [vals, nval]
  split_ifs with hne
  · obtain ⟨f, hf⟩ := (S.star3_nonempty_iff x x y).mp hne
    have hx : x ∈ S.face f := hf (by simp)
    have hy : y ∈ S.face f := hf (by simp)
    rw [S.chernClass_tangent_ev_of_face f hx hx hy]
    change Multiplicative.toAdd (Multiplicative.ofAdd (S.tripleChernOnFace f x x y)) = 0
    simp [TriSurface.tripleChernOnFace]
  · rfl

theorem vals_chernClass_tangent_deg2 (x y : Fin nV) :
    S.vals (chernClass S.tangentCocycle S.tangentRealLift S.isRealLift_tangent) y x y = 0 := by
  simp only [vals, nval]
  split_ifs with hne
  · obtain ⟨f, hf⟩ := (S.star3_nonempty_iff y x y).mp hne
    have hx : x ∈ S.face f := hf (by simp)
    have hy : y ∈ S.face f := hf (by simp)
    rw [S.chernClass_tangent_ev_of_face f hy hx hy]
    change Multiplicative.toAdd (Multiplicative.ofAdd (S.tripleChernOnFace f y x y)) = 0
    simp [TriSurface.tripleChernOnFace]
  · rfl

theorem vals_chernClass_tangent_face (f : Fin nF) :
    S.vals (chernClass S.tangentCocycle S.tangentRealLift S.isRealLift_tangent)
        (S.fA f) (S.fB f) (S.fC f) =
      S.faceChernInt f := by
  have hne : ((S.U (S.fA f) ⊓ S.U (S.fB f) ⊓ S.U (S.fC f) : Opens S.Surf) : Set S.Surf).Nonempty :=
    (S.star3_nonempty_iff (S.fA f) (S.fB f) (S.fC f)).mpr ⟨f, subset_rfl⟩
  simp only [vals, nval, dif_pos hne]
  obtain ⟨ma, mb, mc⟩ := mem_face (S := S) f
  rw [S.chernClass_tangent_ev_of_face f ma mb mc]
  obtain ⟨dab, dbc, dac⟩ := hS.face_distinct f
  change Multiplicative.toAdd
      (Multiplicative.ofAdd (S.tripleChernOnFace f (S.fA f) (S.fB f) (S.fC f))) = S.faceChernInt f
  simp [TriSurface.tripleChernOnFace, dab, dbc, dac]

/-- **`degS` of the Čech first Chern cochain of `S.tangentCocycle` is the face sum.** -/
theorem degS_chernClass_tangent :
    S.degS (chernClass S.tangentCocycle S.tangentRealLift S.isRealLift_tangent) =
      Multiplicative.ofAdd (∑ f, S.faceChernInt f) := by
  set V := S.vals (chernClass S.tangentCocycle S.tangentRealLift S.isRealLift_tangent)
  have hw1 : NerveNormalize.w1 V = fun _ _ => 0 := by
    funext x y; exact S.vals_chernClass_tangent_deg1 x y
  have hV1 : NerveNormalize.V1 V = V := by
    funext a b c; simp [NerveNormalize.V1, NerveNormalize.cob, hw1]
  have hw2 : NerveNormalize.w2 V = fun _ _ => 0 := by
    funext x y
    unfold NerveNormalize.w2
    rw [hV1]
    split_ifs
    · rfl
    · exact S.vals_chernClass_tangent_deg2 x y
  have hV2 : ∀ a b c : Fin nV, NerveNormalize.V2 V a b c = V a b c := by
    intro a b c
    simp [NerveNormalize.V2, hV1, NerveNormalize.cob, hw2]
  unfold TriSurface.degS deg
  have hsum : (∑ f : Fin nF, NerveNormalize.V2 V (S.fA f) (S.fB f) (S.fC f)) =
      ∑ f, S.faceChernInt f := by
    simp only [hV2, V, S.vals_chernClass_tangent_face]
  exact congrArg Multiplicative.ofAdd hsum

/-- **Discrete Gauss–Bonnet / Poincaré–Hopf on `S.Surf` (bean `qou-bvxd` 4d, `qou-mlo7`):**
for every `n ≥ 1`, the colimit degree `(S.kummerSurfaceData n).deg` of the Čech first Chern
class of `S.tangentCocycle` is the face sum `∑ f, S.faceChernInt f`, which the combinatorics
evaluates to `V − E + F = χ(S.Surf)`. -/
theorem deg_chern_tangentCocycle (n : ℕ) [NeZero n] :
    (S.kummerSurfaceData n).deg
        (cechClass (Cov := SupForm.IsOpenCover (X := S.Surf)) S.cover S.cover_isOpenCover
          (chernTwoCocycle S.tangentCocycle S.tangentRealLift S.isRealLift_tangent)) =
      ∑ f, S.faceChernInt f := by
  change Multiplicative.toAdd
      (S.cechEquiv
        (cechClass (Cov := SupForm.IsOpenCover (X := S.Surf)) S.cover S.cover_isOpenCover
          (chernTwoCocycle S.tangentCocycle S.tangentRealLift S.isRealLift_tangent))) =
      ∑ f, S.faceChernInt f
  rw [S.cechEquiv_cechClass]
  change Multiplicative.toAdd
      (S.degS (chernClass S.tangentCocycle S.tangentRealLift S.isRealLift_tangent)) =
      ∑ f, S.faceChernInt f
  rw [S.degS_chernClass_tangent]
  rfl

/-- **Kummer Class Criterion on `S.Surf` when `χ = −6` (discharging `hχ` of `CechGenus4Good`):**
the `μₙ`-Kummer obstruction class of `S.tangentCocycle` in `Ȟ²(S.Surf; C(-, μₙ))` is trivial if and
only if `n ∣ 6`. -/
theorem tangent_kummer_trivial_iff (hχ : ∑ f, S.faceChernInt f = -6) (n : ℕ) [NeZero n] :
    (kummerExtension n S.Surf).cechObstruction S.cover S.cover_isOpenCover S.tangentCocycle
        (localRoot n S.tangentRealLift)
        (localRoot_lift n S.tangentCocycle S.tangentRealLift S.isRealLift_tangent) =
      cechClass S.cover S.cover_isOpenCover TwoCocycle.one ↔ n ∣ 6 :=
  S.kummer_trivial_iff n S.cover S.cover_isOpenCover S.tangentCocycle S.tangentRealLift
    S.isRealLift_tangent ((S.deg_chern_tangentCocycle n).trans hχ)

/-- **`n`-th Root Existence Criterion on `S.Surf` when `χ = −6` (`S.tangent_nthRoot_exists_iff`,
Bean `qou-bvxd` 4d):**
`S.tangentCocycle` admits an `n`-th root `U(1)` 1-cocycle on an open refinement of `S.cover` if and
only if `(n : ℤ) ∣ 6` (`n ∈ {1, 2, 3, 6}`). -/
theorem tangent_nthRoot_exists_iff (hχ : ∑ f, S.faceChernInt f = -6) (n : ℕ) [NeZero n] :
    (∃ (𝒲 : Cover.{0} (⊤ : Opens S.Surf)) (_ : SupForm.IsOpenCover 𝒲) (ρ : 𝒲.Refines S.cover)
        (η : PresheafOfGroups.OneCocycle (contPresheaf S.Surf Circle) 𝒲.obj),
        ∀ (j j' : 𝒲.ι) ⦃T : Opens S.Surf⦄ (a : T ⟶ 𝒲.obj j) (b : T ⟶ 𝒲.obj j'),
          η.ev j j' a b ^ n = (pullOneCocycle S.cover.obj ρ.r ρ.f S.tangentCocycle).ev j j' a b) ↔
      (n : ℤ) ∣ 6 := by
  have h := exists_nthRoot_on_refinement_iff (D := S.kummerSurfaceData n) n S.cover
    S.cover_isOpenCover S.tangentCocycle S.tangentRealLift S.isRealLift_tangent
    isCoverDirected_isOpenCover (-6) ((S.deg_chern_tangentCocycle n).trans hχ)
  rwa [dvd_neg] at h

/-- **Spin Structure (`n = 2`) Existence on `S.Surf` when `χ = −6`:**
because `(2 : ℤ) ∣ 6`, `S.tangentCocycle` admits a square-root `U(1)` 1-cocycle on
an open refinement of `S.cover`. -/
theorem tangent_spin_sqrt_exists (hχ : ∑ f, S.faceChernInt f = -6) :
    ∃ (𝒲 : Cover.{0} (⊤ : Opens S.Surf)) (_ : SupForm.IsOpenCover 𝒲) (ρ : 𝒲.Refines S.cover)
      (η : PresheafOfGroups.OneCocycle (contPresheaf S.Surf Circle) 𝒲.obj),
      ∀ (j j' : 𝒲.ι) ⦃T : Opens S.Surf⦄ (a : T ⟶ 𝒲.obj j) (b : T ⟶ 𝒲.obj j'),
        η.ev j j' a b ^ 2 = (pullOneCocycle S.cover.obj ρ.r ρ.f S.tangentCocycle).ev j j' a b :=
  (S.tangent_nthRoot_exists_iff hχ 2).mpr ⟨3, by norm_num⟩

/-! ## §4. The genus-4 and Bring surfaces -/

/-- The 19-vertex genus-4 surface: `deg c₁(T) = −6`. -/
example (n : ℕ) [NeZero n] :
    (Genus4.genus4.kummerSurfaceData n).deg
        (cechClass (Cov := SupForm.IsOpenCover (X := Genus4.genus4.Surf)) Genus4.genus4.cover
          Genus4.genus4.cover_isOpenCover
          (chernTwoCocycle Genus4.genus4.tangentCocycle Genus4.genus4.tangentRealLift
            Genus4.genus4.isRealLift_tangent)) = -6 :=
  (Genus4.genus4.deg_chern_tangentCocycle n).trans Genus4.sum_faceChernInt

/-- Bring's 24-vertex, 60-triangle surface: `deg c₁(T) = −6`. -/
example (n : ℕ) [NeZero n] :
    (Bring.bring.kummerSurfaceData n).deg
        (cechClass (Cov := SupForm.IsOpenCover (X := Bring.bring.Surf)) Bring.bring.cover
          Bring.bring.cover_isOpenCover
          (chernTwoCocycle Bring.bring.tangentCocycle Bring.bring.tangentRealLift
            Bring.bring.isRealLift_tangent)) = -6 :=
  (Bring.bring.deg_chern_tangentCocycle n).trans (by rw [Bring.bring_sum_faceChernInt]; norm_num)

end CentralExtension.Cech.TriSurface
