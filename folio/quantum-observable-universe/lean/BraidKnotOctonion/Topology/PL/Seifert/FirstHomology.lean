import BraidKnotOctonion.Topology.PL.Seifert.Surface
import Mathlib.LinearAlgebra.Dimension.Localization
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition

/-!
# The first homology of a Seifert surface

Let `S` be a connected Seifert surface of a link with a boundary edge, and orient its edges in any way. The chain groups over a
commutative ring `R` are the functions on the triangles, on the edges and on the vertices, with the boundary maps `d₂`
and `d₁`.

* `d₁_d₂`: the composite of the boundary maps is zero, so `H₁ = ker d₁ / range d₂` is defined.
* `d₂_injective`: there is no second homology. If a 2-chain has no boundary, two triangles with a common edge have the
  same coefficient. The triangles at a vertex form one fan, so all coefficients agree, and a triangle with a boundary
  edge has the coefficient zero.
* `range_d₁`: the image of `d₁` is the group of the 0-chains of total zero.
* `finrank_H₁`: over a domain, the rank of `H₁` is `1 - χ`.
-/

set_option autoImplicit false

open Finset

namespace QOU.MathlibExt.PL.SeifertSurface

variable {L : PolygonalLink ℝ (Fin 3 → ℝ)} (S : SeifertSurface L) (R : Type*) [CommRing R]

/-- The directed edge `k` of the triangle `i`. -/
def side (x : S.T × Fin 3) : S.V × S.V := (S.tri x.1 x.2, S.tri x.1 (x.2 + 1))

/-- An orientation of the edges. -/
def IsOrientation (o : S.edges → S.V × S.V) : Prop := ∀ e, s((o e).1, (o e).2) = e.1

theorem exists_orientation : ∃ o, S.IsOrientation o := by
  have : ∀ e : S.edges, ∃ d : S.V × S.V, s(d.1, d.2) = e.1 := fun e => by
    obtain ⟨d, -, h⟩ := mem_image.1 e.2
    exact ⟨d, h⟩
  exact ⟨fun e => (this e).choose, fun e => (this e).choose_spec⟩

/-- The boundary of a 2-chain. -/
def d₂ (o : S.edges → S.V × S.V) : (S.T → R) →ₗ[R] (S.edges → R) where
  toFun z e := ∑ x : S.T × Fin 3, ((if S.side x = o e then z x.1 else 0) - if S.side x = (o e).swap then z x.1 else 0)
  map_add' z w := by
    funext e
    simp only [Pi.add_apply, ← sum_add_distrib]
    refine sum_congr rfl fun x _ => ?_
    split_ifs <;> ring
  map_smul' c z := by
    funext e
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, mul_sum]
    refine sum_congr rfl fun x _ => ?_
    split_ifs <;> ring

/-- The boundary of a 1-chain. -/
def d₁ (o : S.edges → S.V × S.V) : (S.edges → R) →ₗ[R] (S.V → R) where
  toFun f v := ∑ e, f e * ((if (o e).2 = v then 1 else 0) - if (o e).1 = v then 1 else 0)
  map_add' z w := by
    funext e
    simp only [Pi.add_apply, ← sum_add_distrib, add_mul]
  map_smul' c z := by
    funext e
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, mul_sum, mul_assoc]

theorem side_mem (x : S.T × Fin 3) : S.side x ∈ S.dir := mem_image_of_mem _ (mem_univ x)

theorem side_ne (x : S.T × Fin 3) : (S.side x).1 ≠ (S.side x).2 := S.ne_of_mem_dir (S.side_mem x)

/-- The edge of a side. -/
def edge (x : S.T × Fin 3) : S.edges := ⟨s((S.side x).1, (S.side x).2), mem_image_of_mem _ (S.side_mem x)⟩

variable {S} {o : S.edges → S.V × S.V}

theorem side_cases (ho : S.IsOrientation o) (x : S.T × Fin 3) (e : S.edges) :
    (S.side x = o e ∨ S.side x = (o e).swap) ↔ e = S.edge x := by
  rw [Subtype.ext_iff, ← ho e, edge, Sym2.eq_iff]
  constructor
  · rintro (h | h)
    · rw [h]; exact .inl ⟨rfl, rfl⟩
    · rw [h]; exact .inr ⟨rfl, rfl⟩
  · rintro (⟨h1, h2⟩ | ⟨h1, h2⟩)
    · exact .inl (Prod.ext h1.symm h2.symm)
    · exact .inr (Prod.ext h2.symm h1.symm)

/-- The boundary of the boundary, one side at a time. -/
theorem d₁_side (ho : S.IsOrientation o) (x : S.T × Fin 3) (v : S.V) (c : R) :
    ∑ e, ((if S.side x = o e then c else 0) - if S.side x = (o e).swap then c else 0) *
      ((if (o e).2 = v then 1 else 0) - if (o e).1 = v then 1 else 0) =
      c * ((if (S.side x).2 = v then 1 else 0) - if (S.side x).1 = v then 1 else 0) := by
  rw [sum_eq_single (S.edge x)]
  · rcases (side_cases ho x _).2 rfl with h | h
    · have h' : ¬ S.side x = (o (S.edge x)).swap := fun h2 => S.side_ne x (by
        have h3 : S.side x = (S.side x).swap := by nth_rw 2 [h]; exact h2
        exact congrArg Prod.fst h3)
      rw [if_pos h, if_neg h', ← h, sub_zero]
    · have h' : ¬ S.side x = o (S.edge x) := fun h2 => S.side_ne x (by
        have h3 : S.side x = (S.side x).swap := by nth_rw 2 [h2]; exact h
        exact congrArg Prod.fst h3)
      have h4 : o (S.edge x) = (S.side x).swap := by rw [h, Prod.swap_swap]
      rw [if_neg h', if_pos h, h4, Prod.fst_swap, Prod.snd_swap]; ring
  · intro e _ he
    have := mt (side_cases ho x e).1 he
    rw [not_or] at this
    rw [if_neg this.1, if_neg this.2, sub_self, zero_mul]
  · exact fun h => (h (mem_univ _)).elim

theorem d₁_d₂ (ho : S.IsOrientation o) (z : S.T → R) : S.d₁ R o (S.d₂ R o z) = 0 := by
  funext v
  show ∑ e, (∑ x : S.T × Fin 3, _) * _ = (0 : R)
  simp only [sum_mul]
  rw [sum_comm]
  rw [sum_congr rfl fun x _ => d₁_side R ho x v (z x.1), Fintype.sum_prod_type]
  refine sum_eq_zero fun i _ => ?_
  simp only [side, Fin.sum_univ_three, Fin.isValue, zero_add, Fin.reduceAdd]
  by_cases h0 : S.tri i 0 = v <;> by_cases h1 : S.tri i 1 = v <;> by_cases h2 : S.tri i 2 = v <;>
    simp [h0, h1, h2]

/-- The coefficient of a side in the boundary of a 2-chain, up to sign. -/
theorem d₂_edge (ho : S.IsOrientation o) {z : S.T → R} (hz : S.d₂ R o z = 0) (x : S.T × Fin 3) :
    (∀ y, S.side y = (S.side x).swap → z x.1 = z y.1) ∧ ((∀ y, S.side y ≠ (S.side x).swap) → z x.1 = 0) := by
  have h : ∑ y : S.T × Fin 3, ((if S.side y = S.side x then z y.1 else 0) -
      if S.side y = (S.side x).swap then z y.1 else 0) = 0 := by
    have h0 := congrFun hz (S.edge x)
    rcases (side_cases ho x _).2 rfl with h | h
    · rw [h]; exact h0
    · have h4 : o (S.edge x) = (S.side x).swap := by rw [h, Prod.swap_swap]
      have h1 : ∑ y : S.T × Fin 3, ((if S.side y = (S.side x).swap then z y.1 else 0) -
          if S.side y = (S.side x).swap.swap then z y.1 else 0) = 0 := by rw [← h4]; exact h0
      rw [Prod.swap_swap] at h1
      have h2 := congrArg Neg.neg h1
      rw [← sum_neg_distrib, neg_zero] at h2
      exact (sum_congr rfl fun y _ => (neg_sub _ _).symm).trans h2
  have hinj : Function.Injective S.side := S.coherent
  rw [sum_sub_distrib, sum_eq_single x (fun y _ hy => if_neg fun e => hy (hinj e)) (fun h => (h (mem_univ _)).elim), if_pos rfl] at h
  refine ⟨fun y hy => ?_, fun hn => ?_⟩
  · rw [sum_eq_single y (fun w _ hw => if_neg fun e => hw (hinj (e.trans hy.symm))) (fun h => (h (mem_univ _)).elim), if_pos hy] at h
    exact sub_eq_zero.1 h
  · rw [sum_eq_zero fun y _ => if_neg (hn y), sub_zero] at h
    exact h

/-- Two triangles with a common edge have the same coefficient in a 2-cycle. -/
theorem eq_of_common_edge (ho : S.IsOrientation o) {z : S.T → R} (hz : S.d₂ R o z = 0) {i j : S.T} {v w : S.V} (hw : w ≠ v)
    (h1 : ∃ k, S.tri i k = v) (h2 : ∃ k, S.tri i k = w) (h3 : ∃ k, S.tri j k = v) (h4 : ∃ k, S.tri j k = w) : z i = z j := by
  have key : ∀ t : S.T, (∃ k, S.tri t k = v) → (∃ k, S.tri t k = w) → ∃ k, S.side (t, k) = (v, w) ∨ S.side (t, k) = (w, v) := by
    rintro t ⟨a, ha⟩ ⟨b, hb⟩
    have hab : a ≠ b := fun h => hw (by rw [← hb, ← ha, h])
    have : b = a + 1 ∨ a = b + 1 := by clear ha hb; revert a b; decide
    rcases this with h | h
    · exact ⟨a, .inl (Prod.ext ha (by rw [← hb, h]; rfl))⟩
    · exact ⟨b, .inr (Prod.ext hb (by rw [← ha, h]; rfl))⟩
  have hinj : Function.Injective S.side := S.coherent
  obtain ⟨a, ha⟩ := key i h1 h2
  obtain ⟨b, hb⟩ := key j h3 h4
  rcases ha with ha | ha <;> rcases hb with hb | hb
  · exact congrArg (fun x : S.T × Fin 3 => z x.1) (hinj (ha.trans hb.symm))
  · exact (d₂_edge R ho hz (i, a)).1 (j, b) (by rw [ha, hb]; rfl)
  · exact (d₂_edge R ho hz (i, a)).1 (j, b) (by rw [ha, hb]; rfl)
  · exact congrArg (fun x : S.T × Fin 3 => z x.1) (hinj (ha.trans hb.symm))

/-- **No second homology.** -/
theorem d₂_injective (ho : S.IsOrientation o) (hc : S.Connected) (hb : S.bdry.Nonempty) : Function.Injective (S.d₂ R o) := by
  rw [injective_iff_map_eq_zero]
  intro z hz
  have vertex : ∀ (v : S.V) (i j : S.T), (∃ k, S.tri i k = v) → (∃ k, S.tri j k = v) → z i = z j := fun v i j hi hj => by
    have := S.fan v i j hi hj
    clear hi hj
    induction this with
    | refl => rfl
    | tail _ h ih =>
      obtain ⟨w, hw, h1, h2, h3, h4⟩ := h
      exact ih.trans (eq_of_common_edge R ho hz hw h1 h2 h3 h4)
  have const : ∀ i j, z i = z j := fun i j => by
    have := hc.2 i j
    induction this with
    | refl => rfl
    | tail _ h ih =>
      obtain ⟨k, l, h⟩ := h
      exact ih.trans (vertex _ _ _ ⟨k, rfl⟩ ⟨l, h.symm⟩)
  obtain ⟨d, hd⟩ := hb
  obtain ⟨hd, hn⟩ := mem_filter.1 hd
  obtain ⟨x, -, rfl⟩ := mem_image.1 hd
  have h0 : z x.1 = 0 := (d₂_edge R ho hz x).2 fun y hy => hn (by
    have : (S.side x).swap ∈ S.dir := hy ▸ S.side_mem y
    exact this)
  funext i
  exact (const i x.1).trans h0

/-- The total of a 0-chain. -/
def total : (S.V → R) →ₗ[R] R where
  toFun f := ∑ v, f v
  map_add' _ _ := sum_add_distrib
  map_smul' _ _ := (mul_sum _ _ _).symm

theorem range_d₁ (ho : S.IsOrientation o) (hc : S.Connected) :
    LinearMap.range (S.d₁ R o) = LinearMap.ker (total (S := S) R) := by
  refine le_antisymm ?_ fun f hf => ?_
  · rintro _ ⟨f, rfl⟩
    show ∑ v, ∑ e, f e * _ = (0 : R)
    rw [sum_comm]
    refine sum_eq_zero fun e _ => ?_
    rw [← mul_sum, sum_sub_distrib, sum_ite_eq, sum_ite_eq, if_pos (mem_univ _), if_pos (mem_univ _), sub_self, mul_zero]
  · let δ : S.V → S.V → R := fun a v => if a = v then 1 else 0
    have hside : ∀ x : S.T × Fin 3, δ (S.side x).2 - δ (S.side x).1 ∈ LinearMap.range (S.d₁ R o) := fun x => by
      refine ⟨fun e => (if S.side x = o e then 1 else 0) - if S.side x = (o e).swap then 1 else 0, ?_⟩
      funext v
      exact (d₁_side R ho x v 1).trans (one_mul _)
    have htri : ∀ i a b, δ (S.tri i a) - δ (S.tri i b) ∈ LinearMap.range (S.d₁ R o) := fun i a b => by
      have h0 := hside (i, 0)
      have h1 := hside (i, 1)
      have h2 := hside (i, 2)
      have e : ∀ a b, δ (S.tri i a) - δ (S.tri i b) =
          (δ (S.tri i a) - δ (S.tri i 0)) - (δ (S.tri i b) - δ (S.tri i 0)) := fun a b => by abel
      have z : ∀ a, δ (S.tri i a) - δ (S.tri i 0) ∈ LinearMap.range (S.d₁ R o) := fun a => by
        have : a = 0 ∨ a = 1 ∨ a = 2 := by revert a; decide
        rcases this with rfl | rfl | rfl
        · rw [sub_self]; exact Submodule.zero_mem _
        · exact h0
        · have := Submodule.neg_mem _ h2
          rw [neg_sub] at this
          exact this
      rw [e]; exact Submodule.sub_mem _ (z a) (z b)
    have hall : ∀ a b, δ a - δ b ∈ LinearMap.range (S.d₁ R o) := fun a b => by
      obtain ⟨i, k, rfl⟩ := S.used a
      obtain ⟨j, l, rfl⟩ := S.used b
      have := hc.2 i j
      induction this generalizing l with
      | refl => exact htri _ _ _
      | @tail b c _ h ih =>
        obtain ⟨k', l', h⟩ := h
        have := Submodule.add_mem _ (ih k') (htri c l' l)
        rwa [h, sub_add_sub_cancel] at this
    obtain ⟨i⟩ := hc.1
    let v₀ := S.tri i 0
    have hf0 : ∑ v, f v = 0 := hf
    have : f = ∑ v, f v • (δ v - δ v₀) := by
      funext w
      rw [Finset.sum_apply]
      simp only [Pi.smul_apply, Pi.sub_apply, smul_eq_mul, mul_sub, sum_sub_distrib]
      rw [← sum_mul, hf0, zero_mul, sub_zero]
      simp only [δ, mul_ite, mul_one, mul_zero]
      rw [sum_ite_eq' univ w f, if_pos (mem_univ _)]
    rw [this]
    exact Submodule.sum_mem _ fun v _ => Submodule.smul_mem _ _ (hall _ _)

/-- The boundary map from the 2-chains to the 1-cycles. -/
def d₂' (ho : S.IsOrientation o) : (S.T → R) →ₗ[R] LinearMap.ker (S.d₁ R o) :=
  (S.d₂ R o).codRestrict _ fun z => d₁_d₂ R ho z

/-- **The first homology group** of a Seifert surface: 1-cycles modulo boundaries. -/
abbrev H₁ (ho : S.IsOrientation o) : Type _ := LinearMap.ker (S.d₁ R o) ⧸ LinearMap.range (d₂' R ho)

theorem finrank_add [IsDomain R] {M : Type*} [AddCommGroup M] [Module R M] (N : Submodule R M)
    (h : Module.rank R M < Cardinal.aleph0) : Module.finrank R (M ⧸ N) + Module.finrank R N = Module.finrank R M := by
  have h1 := Submodule.rank_quotient_add_rank N
  have h2 := (Submodule.rank_le N).trans_lt h
  have h3 := (rank_quotient_le N).trans_lt h
  rw [Module.finrank, Module.finrank, Module.finrank, ← Cardinal.toNat_add h3 h2, h1]

/-- **The first Betti number of a connected Seifert surface** is `1 - χ`, over every commutative domain. -/
theorem finrank_H₁ [IsDomain R] (ho : S.IsOrientation o) (hc : S.Connected) (hb : S.bdry.Nonempty) :
    (Module.finrank R (H₁ R ho) : ℤ) = 1 - S.euler := by
  have hE : Module.rank R (S.edges → R) < Cardinal.aleph0 := Module.rank_lt_aleph0 R _
  have hV : Module.rank R (S.V → R) < Cardinal.aleph0 := Module.rank_lt_aleph0 R _
  have h1 := finrank_add R (LinearMap.range (d₂' R ho)) ((Submodule.rank_le (LinearMap.ker (S.d₁ R o))).trans_lt hE)
  have h2 : Module.finrank R (LinearMap.range (d₂' R ho)) = Fintype.card S.T := by
    rw [LinearMap.finrank_range_of_inj, Module.finrank_fintype_fun_eq_card]
    exact fun a b h => d₂_injective R ho hc hb (congrArg Subtype.val h)
  have h3 := finrank_add R (LinearMap.ker (S.d₁ R o)) hE
  have h4 := finrank_add R (LinearMap.ker (total (S := S) R)) hV
  rw [(LinearMap.quotKerEquivRange _).finrank_eq] at h3 h4
  obtain ⟨i⟩ := hc.1
  have h5 : LinearMap.range (total (S := S) R) = ⊤ := by
    rw [LinearMap.range_eq_top]
    intro r
    exact ⟨fun v => if v = S.tri i 0 then r else 0, by show ∑ v, _ = r; rw [sum_ite_eq' univ, if_pos (mem_univ _)]⟩
  rw [range_d₁ R ho hc, Module.finrank_fintype_fun_eq_card, Fintype.card_coe] at h3
  rw [h5, finrank_top, Module.finrank_self, Module.finrank_fintype_fun_eq_card] at h4
  unfold H₁ euler
  omega

end QOU.MathlibExt.PL.SeifertSurface
