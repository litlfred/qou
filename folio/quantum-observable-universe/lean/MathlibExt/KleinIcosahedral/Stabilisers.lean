/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.

# Stabilisers of the icosahedral action

A point of the projective line fixed by some element of `A₅` other than the identity lies over one
of three points of the quotient: `[1 : 0]` (the vertices, stabiliser of order 5), `[0 : 1]` (the
face centres, order 3) or `[1 : 1]` (the edge midpoints, order 2). This is the orbifold structure
`S²(2, 3, 5)` on the quotient.

Source: F. Klein, *Lectures on the Icosahedron* (1884), [klein1888].
-/
import MathlibExt.KleinIcosahedral.Quotient
import MathlibExt.KleinIcosahedral.Axes
import Mathlib.GroupTheory.PGroup

namespace KleinIcosahedral

variable {K : Type*} [Field K] {z : K}

/-- The point `[1 : 0]`, under the vertices. -/
def ptV (K : Type*) [Field K] : Line K := pt 1 0 (by simp)
/-- The point `[0 : 1]`, under the face centres. -/
def ptF (K : Type*) [Field K] : Line K := pt 0 1 (by simp)
/-- The point `[1 : 1]`, under the edge midpoints. -/
def ptE (K : Type*) [Field K] : Line K := pt 1 1 (by simp)

variable (h2 : (2 : K) ≠ 0) (h3 : (3 : K) ≠ 0)

theorem quot_eq_ptV (h5 : (5 : K) ≠ 0) {x y : K} (hv : (x, y) ≠ (0 : K × K)) :
    quot h2 h3 h5 (pt x y hv) = ptV K ↔ vtx x y = 0 := by
  rw [quot_pt, ptV, pt_eq_iff, mul_zero, mul_one, eq_comm]
  simp [c1728 h2 h3]

theorem quot_eq_ptF (h5 : (5 : K) ≠ 0) {x y : K} (hv : (x, y) ≠ (0 : K × K)) :
    quot h2 h3 h5 (pt x y hv) = ptF K ↔ face x y = 0 := by
  rw [quot_pt, ptF, pt_eq_iff]
  simp

theorem quot_eq_ptE (h5 : (5 : K) ≠ 0) {x y : K} (hv : (x, y) ≠ (0 : K × K)) :
    quot h2 h3 h5 (pt x y hv) = ptE K ↔ edge x y = 0 := by
  rw [quot_pt, ptE, pt_eq_iff, mul_one, mul_one, ← edge_sq_add_face_cube]
  simp

/-! ### Fixed points of the four representatives -/

theorem five_eq_zero {Q : K → K → K} {x y : K} (h : five z Q x y = 0) :
    ∃ k : ℕ, Q (z ^ k * x) y = 0 := by
  unfold five at h
  simp only [mul_eq_zero] at h
  rcases h with (((h | h) | h) | h) | h
  · exact ⟨0, by simpa using h⟩
  · exact ⟨1, by simpa using h⟩
  · exact ⟨2, h⟩
  · exact ⟨3, h⟩
  · exact ⟨4, h⟩

theorem fixS (hz : IsPrimitiveRoot z 5) {n : ℕ} (hn : z ^ n ≠ 1) (p : Line K)
    (h : act hz (aS ^ n) p = p) : quot h2 h3 (five_ne hz) p = ptV K := by
  induction p using Line.ind with | h x y hv => ?_
  obtain ⟨h1, e1⟩ := rS_pow_pt hz n x y hv
  rw [(act_word hz n).1, e1, pt_eq_iff] at h
  rw [quot_eq_ptV]
  have : (z ^ n - 1) * (x * y) = 0 := by linear_combination h
  have := (mul_eq_zero.mp this).resolve_left (sub_ne_zero.mpr hn)
  unfold vtx; rw [this, zero_mul]

theorem fixR_iff (hz : IsPrimitiveRoot z 5) {x y : K} (hv : (x, y) ≠ (0 : K × K)) :
    act hz (aS ^ 2 * aT) (pt x y hv) = pt x y hv ↔ axR z x y = 0 := by
  obtain ⟨h1, e1⟩ := rT_pt hz x y hv
  obtain ⟨h2, e2⟩ := rS_pow_pt hz 2 _ _ h1
  rw [map_mul, (act_word hz 2).1, (act_word hz 2).2.1, Equiv.Perm.mul_apply, e1, e2, pt_eq_iff,
    ← sub_eq_zero]
  unfold axR
  constructor <;> intro h <;> linear_combination h

theorem fixR'_iff (hz : IsPrimitiveRoot z 5) {x y : K} (hv : (x, y) ≠ (0 : K × K)) :
    act hz (aU * aS * aT) (pt x y hv) = pt x y hv ↔ axR' z x y = 0 := by
  obtain ⟨h1, e1⟩ := rT_pt hz x y hv
  obtain ⟨h2, e2⟩ := rS_pow_pt hz 1 _ _ h1
  obtain ⟨h3, e3⟩ := rU_pt _ _ h2
  have hS : act hz aS = rS hz ^ 1 := by rw [← (act_word hz 1).1, pow_one]
  rw [map_mul, map_mul, hS, (act_word hz 2).2.1, (act_word hz 2).2.2, Equiv.Perm.mul_apply,
    Equiv.Perm.mul_apply, e1, e2, e3, pt_eq_iff, ← sub_eq_zero]
  unfold axR'
  constructor <;> intro h <;> linear_combination h

theorem fixU_iff (hz : IsPrimitiveRoot z 5) {x y : K} (hv : (x, y) ≠ (0 : K × K)) :
    act hz aU (pt x y hv) = pt x y hv ↔ axU x y = 0 := by
  obtain ⟨h1, e1⟩ := rU_pt x y hv
  rw [(act_word hz 2).2.2, e1, pt_eq_iff, ← sub_eq_zero]
  unfold axU
  constructor <;> intro h <;> linear_combination -h

theorem fixT_iff (hz : IsPrimitiveRoot z 5) {x y : K} (hv : (x, y) ≠ (0 : K × K)) :
    act hz aT (pt x y hv) = pt x y hv ↔ axT (z + z ^ 4) x y = 0 := by
  obtain ⟨h1, e1⟩ := rT_pt hz x y hv
  rw [(act_word hz 2).2.1, e1, pt_eq_iff, ← sub_eq_zero]
  unfold axT
  constructor <;> intro h <;> linear_combination -h

theorem fixUT_iff (hz : IsPrimitiveRoot z 5) {x y : K} (hv : (x, y) ≠ (0 : K × K)) :
    act hz (aU * aT) (pt x y hv) = pt x y hv ↔ axUT (z + z ^ 4) x y = 0 := by
  obtain ⟨h1, e1⟩ := rT_pt hz x y hv
  obtain ⟨h2, e2⟩ := rU_pt _ _ h1
  rw [map_mul, (act_word hz 2).2.1, (act_word hz 2).2.2, Equiv.Perm.mul_apply, e1, e2, pt_eq_iff,
    ← sub_eq_zero]
  unfold axUT
  constructor <;> intro h <;> linear_combination -h

theorem act_conj (hz : IsPrimitiveRoot z 5) (c g : A5) (p : Line K) :
    act hz (c * g * c⁻¹) (act hz c p) = act hz c p ↔ act hz g p = p := by
  rw [← Equiv.Perm.mul_apply, ← map_mul, inv_mul_cancel_right, map_mul, Equiv.Perm.mul_apply]
  exact (act hz c).injective.eq_iff

theorem orderOf_conj (c g : A5) : orderOf (c * g * c⁻¹) = orderOf g :=
  (MulAut.conj c).orderOf_eq g

/-- An element other than the identity that fixes a point has order 5, 3 or 2, and the image of
the point in the quotient tells which. -/
theorem fixed_cases (hz : IsPrimitiveRoot z 5) {g : A5} (hg : g ≠ 1) {p : Line K}
    (h : act hz g p = p) :
    (orderOf g = 5 ∧ quot h2 h3 (five_ne hz) p = ptV K) ∨
    (orderOf g = 3 ∧ quot h2 h3 (five_ne hz) p = ptF K) ∨
    (orderOf g = 2 ∧ quot h2 h3 (five_ne hz) p = ptE K) := by
  obtain ⟨c, hc⟩ := (conj_class g).resolve_left hg
  have h' := (act_conj hz c g p).mpr h
  rw [← quot_act h2 h3 hz c p, ← orderOf_conj c g]
  rcases hc with hc | hc | hc | hc <;> rw [hc] at h' ⊢
  · refine Or.inl ⟨orderOf_aS, fixS h2 h3 hz (n := 1) ?_ _ (by rwa [pow_one])⟩
    rw [pow_one]; exact hz.ne_one (by decide)
  · exact Or.inl ⟨orderOf_aS2, fixS h2 h3 hz (n := 2)
      (hz.pow_ne_one_of_pos_of_lt (by decide) (by decide)) _ h'⟩
  · refine Or.inr (Or.inl ⟨orderOf_aR, ?_⟩)
    generalize act hz c p = q at *
    induction q using Line.ind with | h x y hv => ?_
    rw [quot_eq_ptF]
    have e := face_eq_prod (cyclo hz) x y
    rw [show five z (axR z) x y = 0 by unfold five; rw [(fixR_iff hz hv).mp h']; ring,
      zero_mul] at e
    refine (mul_eq_zero.mp e.symm).resolve_left fun e0 => unit_ne hz ?_
    linear_combination -e0
  · refine Or.inr (Or.inr ⟨orderOf_aU, ?_⟩)
    generalize act hz c p = q at *
    induction q using Line.ind with | h x y hv => ?_
    rw [quot_eq_ptE]
    have e := edge_eq_prod (cyclo hz) x y
    rw [show five z axU x y = 0 by unfold five; rw [(fixU_iff hz hv).mp h']; ring,
      zero_mul, zero_mul] at e
    exact (mul_eq_zero.mp e.symm).resolve_left (unit_ne hz)

/-! ### Existence of a stabilising element -/

theorem fix_rotate (hz : IsPrimitiveRoot z 5) {x y : K} (hv : (x, y) ≠ (0 : K × K)) (k : ℕ)
    {g : A5} (h : ∀ hw, act hz g (pt (z ^ k * x) y hw) = pt (z ^ k * x) y hw) :
    ∃ g' : A5, orderOf g' = orderOf g ∧ act hz g' (pt x y hv) = pt x y hv := by
  obtain ⟨h1, e1⟩ := rS_pow_pt hz k x y hv
  refine ⟨(aS ^ k)⁻¹ * g * (aS ^ k)⁻¹⁻¹, orderOf_conj _ _, ?_⟩
  rw [← act_conj hz (aS ^ k), (act_word hz k).1, e1]
  rw [show aS ^ k * ((aS ^ k)⁻¹ * g * (aS ^ k)⁻¹⁻¹) * (aS ^ k)⁻¹ = g by group]
  exact h h1

theorem exists_fix5 (hz : IsPrimitiveRoot z 5) (p : Line K)
    (h : quot h2 h3 (five_ne hz) p = ptV K) : ∃ g : A5, orderOf g = 5 ∧ act hz g p = p := by
  have e : quot h2 h3 (five_ne hz) (ptV K) = ptV K := by
    rw [show ptV K = pt 1 0 (by simp) from rfl]
    exact (quot_eq_ptV h2 h3 (five_ne hz) _).mpr (by simp [vtx])
  obtain ⟨c, hc⟩ := (quot_eq_iff h2 h3 hz p (ptV K)).mp (h.trans e.symm)
  refine ⟨c⁻¹ * aS * c⁻¹⁻¹, (orderOf_conj _ _).trans orderOf_aS, ?_⟩
  rw [← act_conj hz c, hc, show c * (c⁻¹ * aS * c⁻¹⁻¹) * c⁻¹ = aS ^ 1 by group,
    (act_word hz 1).1]
  obtain ⟨h1, e1⟩ := rS_pow_pt hz 1 1 0 (by simp)
  exact e1.trans (pt_congr (by ring))

theorem exists_fix3 (hz : IsPrimitiveRoot z 5) (p : Line K)
    (h : quot h2 h3 (five_ne hz) p = ptF K) : ∃ g : A5, orderOf g = 3 ∧ act hz g p = p := by
  induction p using Line.ind with | h x y hv => ?_
  rw [quot_eq_ptF] at h
  have e := face_eq_prod (cyclo hz) x y
  rw [h, mul_zero] at e
  rcases mul_eq_zero.mp e with e | e
  · obtain ⟨k, hk⟩ := five_eq_zero e
    rw [← orderOf_aR]
    exact fix_rotate hz hv k fun hw => (fixR_iff hz hw).mpr hk
  · obtain ⟨k, hk⟩ := five_eq_zero e
    rw [← orderOf_aR']
    exact fix_rotate hz hv k fun hw => (fixR'_iff hz hw).mpr hk

theorem exists_fix2 (hz : IsPrimitiveRoot z 5) (p : Line K)
    (h : quot h2 h3 (five_ne hz) p = ptE K) : ∃ g : A5, orderOf g = 2 ∧ act hz g p = p := by
  induction p using Line.ind with | h x y hv => ?_
  rw [quot_eq_ptE] at h
  have e := edge_eq_prod (cyclo hz) x y
  rw [h, mul_zero] at e
  rcases mul_eq_zero.mp e with e | e
  · rcases mul_eq_zero.mp e with e | e
    · obtain ⟨k, hk⟩ := five_eq_zero e
      rw [← orderOf_aU]
      exact fix_rotate hz hv k fun hw => (fixU_iff hz hw).mpr hk
    · obtain ⟨k, hk⟩ := five_eq_zero e
      rw [← orderOf_aT]
      exact fix_rotate hz hv k fun hw => (fixT_iff hz hw).mpr hk
  · obtain ⟨k, hk⟩ := five_eq_zero e
    rw [← orderOf_aUT]
    exact fix_rotate hz hv k fun hw => (fixUT_iff hz hw).mpr hk

include h2 in
/-- The two commuting half-turns `U` and `T` have no common fixed point. -/
theorem no_common_fix (hz : IsPrimitiveRoot z 5) (p : Line K) (hU : act hz aU p = p)
    (hT : act hz aT p = p) : False := by
  induction p using Line.ind with | h x y hv => ?_
  have eU := (fixU_iff hz hv).mp hU
  have eT := (fixT_iff hz hv).mp hT
  have hg := golden_ne hz
  unfold axU at eU
  unfold axT at eT
  generalize z + z ^ 4 = t at *
  have h1 : x * (x - t * y) = 0 := by
    refine (mul_eq_zero.mp (?_ : (2 : K) * _ = 0)).resolve_left h2
    linear_combination eT + eU
  apply hv
  rcases mul_eq_zero.mp h1 with h | h
  · have : y = 0 := by simpa [h] using eU
    rw [h, this]; rfl
  · have hx : x = t * y := sub_eq_zero.mp h
    have : (t ^ 2 + 1) * y ^ 2 = 0 := by rw [hx] at eU; linear_combination eU
    have hy : y = 0 := by simpa [hg] using this
    rw [hx, hy, mul_zero]; rfl

/-! ### Orders of the stabilisers -/

/-- The stabiliser of a point in `A₅`. -/
def stab (hz : IsPrimitiveRoot z 5) (p : Line K) : Subgroup A5 where
  carrier := {g | act hz g p = p}
  one_mem' := by simp
  mul_mem' := fun {a b} ha hb => by
    show act hz (a * b) p = p
    rw [map_mul, Equiv.Perm.mul_apply, show act hz b p = p from hb]; exact ha
  inv_mem' := fun {a} ha => by
    show act hz a⁻¹ p = p
    rw [map_inv, Equiv.Perm.inv_eq_iff_eq]; exact (show act hz a p = p from ha).symm

theorem card_A5 : Nat.card A5 = 60 := by
  rw [Nat.card_eq_fintype_card]; decide +kernel

/-- A subgroup of `A₅` in which every element other than the identity has prime order `q` has
order a power of `q` that divides 60. -/
theorem card_of_orders (H : Subgroup A5) (q : ℕ) [hq : Fact q.Prime]
    (h : ∀ g ∈ H, g ≠ 1 → orderOf g = q) {g : A5} (hg : g ∈ H) (ho : orderOf g = q) :
    Nat.card H = q ∨ q ^ 2 ∣ Nat.card H := by
  have hp : IsPGroup q H := by
    rintro ⟨a, ha⟩
    by_cases h1 : a = 1
    · exact ⟨0, by subst h1; ext; simp⟩
    · refine ⟨1, Subtype.ext ?_⟩
      show a ^ q ^ 1 = 1
      rw [pow_one, ← h a ha h1]; exact pow_orderOf_eq_one a
  obtain ⟨n, hn⟩ := IsPGroup.iff_card.mp hp
  have hd : q ∣ Nat.card H := by
    rw [← ho, ← Subgroup.orderOf_mk g hg]; exact orderOf_dvd_natCard _
  match n, hn with
  | 0, hn => rw [hn, pow_zero] at hd; exact absurd (Nat.dvd_one.mp hd) hq.out.ne_one
  | 1, hn => left; rw [hn, pow_one]
  | n + 2, hn => right; rw [hn]; exact pow_dvd_pow _ (by omega)

theorem ptV_ne_ptF : ptV K ≠ ptF K := by simp [ptV, ptF, pt_eq_iff]
theorem ptV_ne_ptE : ptV K ≠ ptE K := by simp [ptV, ptE, pt_eq_iff]
theorem ptF_ne_ptE : ptF K ≠ ptE K := by simp [ptF, ptE, pt_eq_iff]

theorem card_stab5 (hz : IsPrimitiveRoot z 5) (p : Line K)
    (h : quot h2 h3 (five_ne hz) p = ptV K) : Nat.card (stab hz p) = 5 := by
  obtain ⟨g, ho, hg⟩ := exists_fix5 h2 h3 hz p h
  haveI : Fact (Nat.Prime 5) := ⟨by decide⟩
  refine (card_of_orders (stab hz p) 5 (fun a ha h1 => ?_) hg ho).resolve_right fun hd => ?_
  · rcases fixed_cases h2 h3 hz h1 ha with e | e | e
    · exact e.1
    · exact absurd (h.symm.trans e.2) ptV_ne_ptF
    · exact absurd (h.symm.trans e.2) ptV_ne_ptE
  · have := hd.trans (Subgroup.card_subgroup_dvd_card (stab hz p))
    rw [card_A5] at this
    exact absurd this (by decide)

theorem card_stab3 (hz : IsPrimitiveRoot z 5) (p : Line K)
    (h : quot h2 h3 (five_ne hz) p = ptF K) : Nat.card (stab hz p) = 3 := by
  obtain ⟨g, ho, hg⟩ := exists_fix3 h2 h3 hz p h
  haveI : Fact (Nat.Prime 3) := ⟨by decide⟩
  refine (card_of_orders (stab hz p) 3 (fun a ha h1 => ?_) hg ho).resolve_right fun hd => ?_
  · rcases fixed_cases h2 h3 hz h1 ha with e | e | e
    · exact absurd (e.2.symm.trans h) ptV_ne_ptF
    · exact e.1
    · exact absurd (h.symm.trans e.2) ptF_ne_ptE
  · have := hd.trans (Subgroup.card_subgroup_dvd_card (stab hz p))
    rw [card_A5] at this
    exact absurd this (by decide)

theorem card_stab2 (hz : IsPrimitiveRoot z 5) (p : Line K)
    (h : quot h2 h3 (five_ne hz) p = ptE K) : Nat.card (stab hz p) = 2 := by
  obtain ⟨g, ho, hg⟩ := exists_fix2 h2 h3 hz p h
  haveI : Fact (Nat.Prime 2) := ⟨by decide⟩
  have hall : ∀ a ∈ stab hz p, a ≠ 1 → orderOf a = 2 := fun a ha h1 => by
    rcases fixed_cases h2 h3 hz h1 ha with e | e | e
    · exact absurd (e.2.symm.trans h) ptV_ne_ptE
    · exact absurd (e.2.symm.trans h) ptF_ne_ptE
    · exact e.1
  have hsq : ∀ a ∈ stab hz p, a * a = 1 := fun a ha => by
    by_cases h1 : a = 1
    · rw [h1, one_mul]
    · rw [← pow_two, ← hall a ha h1]; exact pow_orderOf_eq_one a
  have g1 : g ≠ 1 := by rintro rfl; rw [orderOf_one] at ho; omega
  -- every element of the stabiliser is `1` or `g`
  have hsub : ∀ a ∈ stab hz p, a = 1 ∨ a = g := by
    intro a ha
    by_contra hne
    rw [not_or] at hne
    obtain ⟨c, hc⟩ := (conj_class g).resolve_left g1
    have hc' : c * g * c⁻¹ = aU := by
      have hoc := (orderOf_conj c g).trans ho
      rcases hc with e | e | e | e
      · rw [e, orderOf_aS] at hoc; omega
      · rw [e, orderOf_aS2] at hoc; omega
      · rw [e, orderOf_aR] at hoc; omega
      · exact e
    have hcomm : a * g = g * a := by
      have h1 := hsq _ ((stab hz p).mul_mem ha hg)
      have h2 := hsq a ha
      have h3 := hsq g hg
      calc a * g = a * (a * g * (a * g)) * g := by rw [h1, mul_one]
        _ = a * a * g * a * (g * g) := by group
        _ = g * a := by rw [h2, h3, one_mul, mul_one]
    have hU : act hz aU (act hz c p) = act hz c p := by
      rw [← hc']; exact (act_conj hz c g p).mpr hg
    have hA : act hz (c * a * c⁻¹) (act hz c p) = act hz c p := (act_conj hz c a p).mpr ha
    have k1 : c * a * c⁻¹ * (c * a * c⁻¹) = 1 := by
      calc _ = c * (a * a) * c⁻¹ := by group
        _ = 1 := by rw [hsq a ha]; group
    have k2 : c * a * c⁻¹ * aU = aU * (c * a * c⁻¹) := by
      rw [← hc']
      calc _ = c * (a * g) * c⁻¹ := by group
        _ = _ := by rw [hcomm]; group
    rcases commute_u _ k1 k2 with e | e | e | e
    · exact hne.1 (by simpa using e)
    · rw [← hc'] at e; exact hne.2 (by simpa using e)
    · rw [e] at hA; exact no_common_fix h2 hz _ hU hA
    · rw [e, map_mul, Equiv.Perm.mul_apply] at hA
      refine no_common_fix h2 hz _ hU ((act hz aU).injective ?_)
      rw [hA, hU]
  have hz' : stab hz p = Subgroup.zpowers g := by
    apply le_antisymm
    · intro a ha
      rcases hsub a ha with rfl | rfl
      · exact Subgroup.one_mem _
      · exact Subgroup.mem_zpowers _
    · rw [Subgroup.zpowers_le]; exact hg
  rw [hz', Nat.card_zpowers, ho]

theorem card_stab1 (hz : IsPrimitiveRoot z 5) (p : Line K)
    (hV : quot h2 h3 (five_ne hz) p ≠ ptV K) (hF : quot h2 h3 (five_ne hz) p ≠ ptF K)
    (hE : quot h2 h3 (five_ne hz) p ≠ ptE K) : Nat.card (stab hz p) = 1 := by
  have : stab hz p = ⊥ := (Subgroup.eq_bot_iff_forall _).mpr fun a ha => by
    by_contra h1
    rcases fixed_cases h2 h3 hz h1 ha with e | e | e
    exacts [hV e.2, hF e.2, hE e.2]
  rw [this]; simp

end KleinIcosahedral
