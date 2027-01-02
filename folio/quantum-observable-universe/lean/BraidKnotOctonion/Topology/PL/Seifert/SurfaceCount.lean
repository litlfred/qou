/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.EdgeCount
import BraidKnotOctonion.Topology.PL.Seifert.ColourCount

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# A Seifert surface bounds the number of colourings of its boundary

Let a connected Seifert surface be in general position over the plane, with a boundary cut into the halves of the edges of a link diagram. Then the
colourings of the diagram with functions on `ℤ` with values in a commutative domain, that vanish on one edge, form a module of rank at most `1 - χ` for the
Euler characteristic `χ` of the surface, if this module is finite (`Cut.On.finrank_le`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set MathlibExt.LinkDiagram

namespace SeifertSurface

variable {L : PolygonalLink ℝ (Fin 3 → ℝ)} {S : SeifertSurface L}

/-- The incidence number of a vertex and an interior edge. -/
def incn (v : S.V) (q : S.T × Fin 3) : ℤ := (if v = S.tri q.1 q.2 then 1 else 0) - if v = S.tri q.1 (q.2 + 1) then 1 else 0

lemma Opp.incn {T T' : S.T} {k l : Fin 3} (h : S.Opp T T' k l) (v : S.V) : incn v (T', l) = -incn v (T, k) := by
  unfold SeifertSurface.incn; simp only [h.1, h.2]; ring

lemma sum_incn (v : S.V) (T : S.T) : ∑ k, incn v (T, k) = 0 := by
  simp only [incn, Fin.sum_univ_three, Fin.isValue, zero_add, Fin.reduceAdd]; ring

/-- **Around an interior vertex** each triangle has two of the edges, with opposite signs. -/
lemma sum_IE (v : S.IV) (T : S.T) :
    ∑ e : S.IE, incn v.1 e.1 * ((if e.1.1 = T then (1 : ℤ) else 0) - if e.op = T then 1 else 0) = 0 := by
  have key : ∀ e : S.IE, incn v.1 e.1 * ((if e.1.1 = T then (1 : ℤ) else 0) - if e.op = T then 1 else 0) =
      ∑ k, if e.1 = (T, k) ∨ S.Opp T e.1.1 k e.1.2 then incn v.1 (T, k) else 0 := by
    intro e
    obtain ⟨l, hl⟩ := e.exists_opp
    by_cases h1 : e.1.1 = T
    · subst h1
      rw [if_pos rfl, if_neg hl.ne.symm, sub_zero, mul_one, Finset.sum_eq_single e.1.2]
      · rw [if_pos (Or.inl rfl)]
      · intro k _ hk
        exact if_neg fun h => h.elim (fun h => hk (congrArg Prod.snd h).symm) fun h => h.ne rfl
      · exact fun h => absurd (Finset.mem_univ _) h
    · rw [if_neg h1]
      by_cases h2 : e.op = T
      · subst h2
        rw [if_pos rfl, zero_sub, mul_neg_one, Finset.sum_eq_single l]
        · rw [if_pos (Or.inr hl.symm), hl.incn]
        · intro k _ hk
          exact if_neg fun h => h.elim (fun h => h1 (congrArg Prod.fst h)) fun h => hk (h.symm.unique hl).2
        · exact fun h => absurd (Finset.mem_univ _) h
      · rw [if_neg h2, sub_zero, mul_zero]
        exact (Finset.sum_eq_zero fun k _ => if_neg fun h =>
          h.elim (fun h => h1 (congrArg Prod.fst h)) fun h => h2 (hl.unique h.symm).1).symm
  simp only [key]
  rw [Finset.sum_comm]
  refine Eq.trans ?_ (sum_incn v.1 T)
  refine Finset.sum_congr rfl fun k _ => ?_
  by_cases hb : S.Bd T k
  · have h0 : incn v.1 (T, k) = 0 := by
      unfold incn
      rw [if_neg (v.ne_left (q := (T, k)) hb).symm, if_neg (v.ne_right (q := (T, k)) hb).symm, sub_zero]
    simp only [h0, ite_self, Finset.sum_const_zero]
  · unfold Bd at hb
    push_neg at hb
    obtain ⟨T', l, ho⟩ := hb
    have hun : ∃! e : S.IE, e.1 = (T, k) ∨ S.Opp T e.1.1 k e.1.2 := by
      obtain ⟨e, he⟩ := exists_IE ho
      have he' : e.1 = (T, k) ∨ S.Opp T e.1.1 k e.1.2 := he.imp And.left fun h => by rw [h.1]; exact ho
      refine ⟨e, he', fun e₁ h₁ => ?_⟩
      -- the two directions of one edge are not both chosen
      have hlt := e.2.2
      have hlt₁ := e₁.2.2
      rcases he' with h | h <;> rcases h₁ with h₁ | h₁
      · exact Subtype.ext (h₁.trans h.symm)
      · rw [h] at hlt; rw [h₁.1, h₁.2] at hlt₁; exact absurd hlt hlt₁.not_gt
      · rw [h₁] at hlt₁; rw [h.1, h.2] at hlt; exact absurd hlt hlt₁.not_gt
      · exact Subtype.ext (Prod.ext (h₁.unique h).1 (h₁.unique h).2)
    obtain ⟨e, he, hu⟩ := hun
    rw [Finset.sum_eq_single e (fun e₁ _ h => if_neg fun h₁ => h (hu e₁ h₁)) (fun h => absurd (Finset.mem_univ _) h), if_pos he]

namespace Cut

variable {W X : Type*} [Finite W] {C : S.Cut (W × Bool)} (hS : S.Generic)

/-- **The interior vertices.** -/
noncomputable def star (hn : ∀ (e : S.IE) f, C.t f ∉ S.ed e.1.1 e.1.2 ∧ C.h f ∉ S.ed e.1.1 e.1.2) : Star (edgeData hS hn) S.IV where
  inc := fun v e => incn v.1 e.1
  pt := fun v => S.P v.1
  off := fun v f hf => by
    have h1 := (convex_segment (𝕜 := ℝ) _ _).segment_subset (x := C.t f) (y := C.h f)
      (s := segment ℝ (S.P (S.tri (C.tr f) (C.ix f))) (S.P (S.tri (C.tr f) (C.ix f + 1))))
      ⟨1 - C.α f, C.α f, by linarith [C.lt f, C.β_le f], C.α_nonneg f, by ring, rfl⟩
      ⟨1 - C.β f, C.β f, by linarith [C.β_le f], by linarith [C.lt f, C.α_nonneg f], by ring, rfl⟩ hf
    exact hS.notMem_segment (S.tri_ne _ _) (v.ne_left (q := (_, _)) (C.bd f)).symm (v.ne_right (q := (_, _)) (C.bd f)).symm h1
  ends := fun v e h => by
    change S.P v.1 = S.P _ ∨ S.P v.1 = S.P _
    unfold incn at h
    by_cases h1 : v.1 = S.tri e.1.1 e.1.2
    · exact Or.inl (congrArg _ h1)
    · by_cases h2 : v.1 = S.tri e.1.1 (e.1.2 + 1)
      · exact Or.inr (congrArg _ h2)
      · rw [if_neg h1, if_neg h2] at h; exact absurd rfl h
  bal := fun v T => by
    have := sum_IE v T
    convert this
    all_goals (try rfl)

include hS in
/-- **At most `1 - χ` independent colourings.** -/
theorem On.finrank_le [Fintype W] {K : Type*} [CommRing K] [IsDomain K] {D : Shadow W X} {m : W → ℝ × ℝ} {ε : X → Bool} (H : C.On D m ε)
    (hn : ∀ (e : S.IE) f, C.t f ∉ S.ed e.1.1 e.1.2 ∧ C.h f ∉ S.ed e.1.1 e.1.2) (hc : S.Connected) (hL : L.dedges.Nonempty) (v₀ : W)
    [Module.Finite K (Col K D.σ D.a D.c ε v₀)] : (Module.finrank K (Col K D.σ D.a D.c ε v₀) : ℤ) ≤ 1 - S.euler := by
  have hb : ∀ T, ∃ b, b ∈ S.Rg T := fun T => by
    have h1 : S.P (S.tri T 0) ∈ S.Rc T := by
      have := hS.bary_edge T 0 1 0 (by norm_num)
      rw [one_smul, zero_smul, add_zero] at this
      exact (forall_fin 0 (p := fun j => 0 ≤ S.bary T j (S.P (S.tri T 0)))).2
        ⟨this.1 ▸ zero_le_one, this.2.1.ge, this.2.2.ge⟩
    exact closure_nonempty_iff.1 ⟨_, hS.Rc_subset_closure T h1⟩
  choose b hb using hb
  have h := Star.finrank_le (K := K) (H.strands hS) (star hS hn) (b := b) hb (v₀ := v₀) ?_
    (fun h hh T T' => hc.const_of_IE (h := h) hh T T')
  · rw [euler_eq]; push_cast at h ⊢; omega
  · -- the images of the basis functions in the cokernel of the incidence map, extended by zero to the boundary, agree along each edge
    let δ : (S.IE → K) →ₗ[K] (S.IV → K) := LinearMap.pi fun v => ∑ e : S.IE, ((incn v.1 e.1 : ℤ) : K) • LinearMap.proj e
    have hδ : ∀ k v, δ k v = ∑ e : S.IE, ((incn v.1 e.1 : ℤ) : K) * k e := fun k v => by simp [δ]
    let π := (LinearMap.range δ).mkQ
    let u : S.IV → (S.IV → K) ⧸ LinearMap.range δ := fun v => π fun w => if v = w then 1 else 0
    set U : S.V → (S.IV → K) ⧸ LinearMap.range δ := fun w => ∑ v : S.IV, if w = v.1 then u v else 0 with hU
    have hUv : ∀ v : S.IV, U v.1 = u v := fun v => by
      rw [hU]; dsimp only
      rw [Finset.sum_eq_single v (fun v' _ h => if_neg fun e => h (Subtype.ext e.symm)) (fun h => absurd (Finset.mem_univ _) h), if_pos rfl]
    have hπ : ∀ g : S.IV → K, π g = ∑ v, g v • u v := fun g => LinearMap.pi_apply_eq_sum_univ π g
    have h0 : ∀ w, U w = 0 := hc.zero_of_IE hL (fun q hq => Finset.sum_eq_zero fun v _ => if_neg (v.ne_left hq)) fun e => by
      have h1 : π (δ fun j => if j = e then 1 else 0) = 0 := (Submodule.Quotient.mk_eq_zero _).2 ⟨_, rfl⟩
      rw [hπ] at h1
      rw [← sub_eq_zero, ← h1, hU]
      dsimp only
      rw [← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl fun v _ => ?_
      rw [hδ, Finset.sum_eq_single e (fun j _ hj => by rw [if_neg hj, mul_zero]) (fun h => absurd (Finset.mem_univ _) h), if_pos rfl, mul_one]
      unfold incn
      push_cast
      rw [sub_smul, ite_smul, ite_smul, one_smul, zero_smul]
      simp only [eq_comm]
    intro g
    have h2 : π g = 0 := by
      rw [hπ]; exact Finset.sum_eq_zero fun v _ => by rw [← hUv, h0, smul_zero]
    obtain ⟨k, hk⟩ := (Submodule.Quotient.mk_eq_zero _).1 h2
    exact ⟨k, fun v => (hδ k v).symm.trans (congrFun hk v)⟩

end Cut

end SeifertSurface

end QOU.MathlibExt.PL
