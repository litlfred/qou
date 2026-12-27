import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic

/-!
# Maps of a three-dimensional space that commute with given maps

Let `V` be a space of dimension three over a field `K`.

* `finrank_commutant_le_five`: the maps that commute with a map that is not a scalar form a space of
  dimension at most five.
* `finrank_commutant_le_three`: the maps that commute with `p` and `q`, where `1`, `p`, `q` are
  independent, form a space of dimension at most three, if `2` is invertible.
* `IsRealForm.finrank_centralizer_le_four`, `IsRealForm.finrank_centralizer_le_one`: in a real form
  of the maps with trace zero, such as `𝔰𝔲(3)`, the centralizer of a non-zero element has dimension
  at most four, and that of a subspace of dimension three has dimension at most one.

The last two are the facts about centralizers that `finrank_subalgebra_le` uses.

The base is a field: over a commutative ring the kernels and images used here need not be free, and a
dimension count has no meaning.
-/

namespace MathlibExt.ThreeSymmetric.Commutant

open Module

variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V]

theorem exists_smul_of_not_li {a b : V} (hb : b ≠ 0) (h : ¬ LinearIndependent K ![a, b]) :
    ∃ c : K, a = c • b := by
  by_contra! H
  refine h (LinearIndependent.pair_symm_iff.1 ((LinearIndependent.pair_iff' hb).2 fun c hc => ?_))
  exact H c hc.symm

/-- A map for which every vector is an eigenvector is a scalar. -/
theorem exists_eq_smul_one {p : End K V} (h : ∀ v, ¬ LinearIndependent K ![p v, v]) :
    ∃ c : K, p = c • 1 := by
  by_cases h0 : ∀ v : V, v = 0
  · exact ⟨0, LinearMap.ext fun v => by rw [h0 v]; simp⟩
  push_neg at h0
  obtain ⟨u, hu⟩ := h0
  obtain ⟨c, hc⟩ := exists_smul_of_not_li hu (h u)
  refine ⟨c, LinearMap.ext fun v => ?_⟩
  change p v = c • v
  by_cases hv : ∃ e : K, v = e • u
  · obtain ⟨e, rfl⟩ := hv
    rw [map_smul, hc, smul_comm]
  have hv' : ∀ r s : K, r • u + s • v = 0 → r = 0 ∧ s = 0 := by
    refine LinearIndependent.pair_iff.1 ((LinearIndependent.pair_iff' hu).2 fun e he => ?_)
    exact hv ⟨e, he.symm⟩
  have hv0 : v ≠ 0 := fun H => hv ⟨0, by rw [H, zero_smul]⟩
  have huv : u + v ≠ 0 := fun H => one_ne_zero (hv' 1 1 (by simpa using H)).1
  obtain ⟨d, hd⟩ := exists_smul_of_not_li hv0 (h v)
  obtain ⟨e, he⟩ := exists_smul_of_not_li huv (h (u + v))
  rw [map_add, hc, hd] at he
  have := hv' (c - e) (d - e) (by rw [← sub_eq_zero.2 he]; module)
  rw [hd, sub_eq_zero.1 this.2, sub_eq_zero.1 this.1]

theorem li_iff {a b c : V} : LinearIndependent K ![a, b, c] ↔
    ∀ r s t : K, r • a + s • b + t • c = 0 → r = 0 ∧ s = 0 ∧ t = 0 := by
  rw [Fintype.linearIndependent_iff]
  constructor
  · intro h r s t H
    have := h ![r, s, t] (by simpa [Fin.sum_univ_three] using H)
    exact ⟨this 0, this 1, this 2⟩
  · intro h g H i
    have := h (g 0) (g 1) (g 2) (by simpa [Fin.sum_univ_three] using H)
    fin_cases i
    exacts [this.1, this.2.1, this.2.2]

theorem eq_zero_of_kills (h3 : finrank K V = 3) {a b c : V} (h : LinearIndependent K ![a, b, c])
    {W : Type*} [AddCommGroup W] [Module K W] {x : V →ₗ[K] W} (ha : x a = 0) (hb : x b = 0)
    (hc : x c = 0) : x = 0 := by
  have : FiniteDimensional K V := finite_of_finrank_eq_succ h3
  have hs := h.span_eq_top_of_card_eq_finrank' (by simp [h3])
  refine LinearMap.ext_on_range hs fun i => ?_
  fin_cases i <;> simp [ha, hb, hc]

variable {C : Submodule K (End K V)}

theorem finrank_le_of_vector (h3 : finrank K V = 3) (v : V) (h : ∀ x ∈ C, x v = 0 → x = 0) :
    finrank K C ≤ 3 := by
  have : FiniteDimensional K V := finite_of_finrank_eq_succ h3
  let f : C →ₗ[K] V := (LinearMap.applyₗ v).comp C.subtype
  have hf : Function.Injective f := (injective_iff_map_eq_zero f).2 fun x hx =>
    Subtype.ext (h x x.2 hx)
  exact h3 ▸ LinearMap.finrank_le_finrank_of_injective hf

theorem finrank_le_of_dual (h3 : finrank K V = 3) (t : Dual K V)
    (h : ∀ x ∈ C, t ∘ₗ x = 0 → x = 0) : finrank K C ≤ 3 := by
  have : FiniteDimensional K V := finite_of_finrank_eq_succ h3
  let f : C →ₗ[K] Dual K V := (LinearMap.compRight K t).comp C.subtype
  have hf : Function.Injective f := (injective_iff_map_eq_zero f).2 fun x hx =>
    Subtype.ext (h x x.2 hx)
  have := LinearMap.finrank_le_finrank_of_injective hf
  rwa [Subspace.dual_finrank_eq, h3] at this

theorem finrank_le_of_basis (h3 : finrank K V = 3) {p q : End K V}
    (hp : ∀ x ∈ C, x * p = p * x) (hq : ∀ x ∈ C, x * q = q * x) {v : V}
    (h : LinearIndependent K ![v, p v, q v]) : finrank K C ≤ 3 :=
  finrank_le_of_vector h3 v fun x hx hv => eq_zero_of_kills h3 h hv
    (by rw [← Module.End.mul_apply, hp x hx, Module.End.mul_apply, hv, map_zero])
    (by rw [← Module.End.mul_apply, hq x hx, Module.End.mul_apply, hv, map_zero])

theorem finrank_le_of_dual_basis (h3 : finrank K V = 3) {p q : End K V}
    (hp : ∀ x ∈ C, x * p = p * x) (hq : ∀ x ∈ C, x * q = q * x) {t : Dual K V}
    (h : LinearIndependent K ![t, t ∘ₗ p, t ∘ₗ q]) : finrank K C ≤ 3 := by
  have : FiniteDimensional K V := finite_of_finrank_eq_succ h3
  refine finrank_le_of_dual h3 t fun x hx ht => ?_
  have h0 : ∀ v, t (x v) = 0 := fun v => LinearMap.congr_fun ht v
  have h1 : ∀ v, t (p (x v)) = 0 := fun v => by
    rw [← Module.End.mul_apply, ← hp x hx]; exact h0 _
  have h2 : ∀ v, t (q (x v)) = 0 := fun v => by
    rw [← Module.End.mul_apply, ← hq x hx]; exact h0 _
  ext v
  refine (forall_dual_apply_eq_zero_iff K (x v)).1 fun g => ?_
  have := eq_zero_of_kills (by rw [Subspace.dual_finrank_eq, h3]) h (x := Dual.eval K V (x v))
    (h0 v) (h1 v) (h2 v)
  exact LinearMap.congr_fun this g

/-- A map with a non-zero kernel vector `v`, `p v` in dimension 3 has rank one. -/
theorem exists_rank_one (h3 : finrank K V = 3) {n : End K V} (hn : n ≠ 0) {a b : V}
    (h : LinearIndependent K ![a, b]) (ha : n a = 0) (hb : n b = 0) :
    ∃ (l s : V) (f : Dual K V), l ≠ 0 ∧ f s = 1 ∧ ∀ v, n v = f v • l := by
  obtain ⟨s, hs⟩ : ∃ s, n s ≠ 0 := by
    by_contra! H
    exact hn (LinearMap.ext H)
  have hi : LinearIndependent K ![s, a, b] := li_iff.2 fun r u w H => by
    have h0 := congrArg n H
    simp only [map_add, map_smul, ha, hb, smul_zero, add_zero, map_zero, smul_eq_zero, hs,
      or_false] at h0
    rw [h0, zero_smul, zero_add] at H
    exact ⟨h0, LinearIndependent.pair_iff.1 h u w H⟩
  let B := basisOfLinearIndependentOfCardEqFinrank hi (by simp [h3])
  have hB : ⇑B = ![s, a, b] := coe_basisOfLinearIndependentOfCardEqFinrank hi _
  have h0 : B 0 = s := by rw [hB]; rfl
  have h1 : B 1 = a := by rw [hB]; rfl
  have h2 : B 2 = b := by rw [hB]; rfl
  refine ⟨n s, s, B.coord 0, hs, by rw [← h0]; simp, fun v => ?_⟩
  have hk : ∀ i, B.coord 0 (B i) = if i = 0 then 1 else 0 := fun i => by
    simp [Finsupp.single_apply]
  have : n = (B.coord 0).smulRight (n s) := B.ext fun i => by
    rw [LinearMap.smulRight_apply, hk]
    fin_cases i <;> simp [h0, h1, h2, ha, hb]
  exact LinearMap.congr_fun this v

/-- A rank one map that commutes with `p` gives an eigenvector and an eigenfunctional. -/
theorem eigen_of_rank_one {p n : End K V} (h : n * p = p * n) {l s : V} {f : Dual K V}
    (hl : l ≠ 0) (hs : f s = 1) (hn : ∀ v, n v = f v • l) :
    p l = f (p s) • l ∧ ∀ v, f (p v) = f (p s) * f v := by
  have H : ∀ v, f (p v) • l = f v • p l := fun v => by
    have := LinearMap.congr_fun h v
    simpa [hn] using this
  have h1 : p l = f (p s) • l := by rw [H, hs, one_smul]
  refine ⟨h1, fun v => ?_⟩
  have := H v
  rw [h1, smul_smul] at this
  rw [smul_left_injective K hl this, mul_comm]

theorem exists_dual_ne_zero {m l : V} (hm : m ≠ 0) (hl : l ≠ 0) :
    ∃ t : Dual K V, t m ≠ 0 ∧ t l ≠ 0 := by
  obtain ⟨g, hg⟩ : ∃ g : Dual K V, g m ≠ 0 := by
    by_contra! H; exact hm ((forall_dual_apply_eq_zero_iff K m).1 H)
  obtain ⟨g', hg'⟩ : ∃ g : Dual K V, g l ≠ 0 := by
    by_contra! H; exact hl ((forall_dual_apply_eq_zero_iff K l).1 H)
  by_cases h1 : g l = 0
  · by_cases h2 : g' m = 0
    · exact ⟨g + g', by simpa [h2] using hg, by simpa [h1] using hg'⟩
    · exact ⟨g', h2, hg'⟩
  · exact ⟨g, hg, h1⟩

/-- Two independent maps whose values at each vector are dependent have their images in one
line. -/
theorem exists_common_image {p q : End K V} (h : LinearIndependent K ![p, q])
    (hd : ∀ v, ¬ LinearIndependent K ![p v, q v]) :
    ∃ m : V, m ≠ 0 ∧ ∃ a b : V → K, (∀ v, p v = a v • m) ∧ ∀ v, q v = b v • m := by
  have h' := LinearIndependent.pair_iff.1 h
  obtain ⟨u, hu⟩ : ∃ u, p u ≠ 0 := by
    by_contra! H
    exact one_ne_zero (h' 1 0 (by rw [show p = 0 from LinearMap.ext H]; simp)).1
  have hd' : ∀ v, ¬ LinearIndependent K ![q v, p v] := fun v H =>
    hd v (LinearIndependent.pair_symm_iff.1 H)
  obtain ⟨c, hc⟩ := exists_smul_of_not_li hu (hd' u)
  -- `r = q - c p` vanishes at `u`
  have hr : ∀ v, ∃ e : K, q v - c • p v = e • p u := by
    intro v
    by_cases hv : q v - c • p v = 0
    · exact ⟨0, by rw [hv, zero_smul]⟩
    obtain ⟨r, hrv⟩ : ∃ r, r = q v - c • p v := ⟨_, rfl⟩
    rw [← hrv] at hv ⊢
    have H : ∀ w, q w - c • p w = r → ∃ e : K, p w = e • r := by
      intro w hw
      refine exists_smul_of_not_li hv fun hi => hd w ?_
      rw [← hw] at hi
      refine LinearIndependent.pair_iff.2 fun x y hxy => ?_
      obtain ⟨h1, h2⟩ := LinearIndependent.pair_iff.1 hi (x + c * y) y (by rw [← hxy]; module)
      rw [h2, mul_zero, add_zero] at h1
      exact ⟨h1, h2⟩
    obtain ⟨e, he⟩ := H v hrv.symm
    obtain ⟨e', he'⟩ := H (v + u) (by rw [map_add, map_add, hc, hrv]; module)
    rw [map_add, he] at he'
    have h1 : p u = (e' - e) • r := by rw [sub_smul, ← he']; abel
    have h2 : e' - e ≠ 0 := fun H => hu (by rw [h1, H, zero_smul])
    exact ⟨(e' - e)⁻¹, by rw [h1, inv_smul_smul₀ h2]⟩
  obtain ⟨w, hw⟩ : ∃ w, q w - c • p w ≠ 0 := by
    by_contra! H
    refine one_ne_zero (h' (-c) 1 (LinearMap.ext fun v => ?_)).2
    have := H v
    simp only [LinearMap.add_apply, LinearMap.smul_apply, LinearMap.zero_apply]
    rw [← this]; module
  have hp0 : ∀ v, q v - c • p v ≠ 0 → ∃ e : K, p v = e • p u := by
    intro v hv
    obtain ⟨e, he⟩ := exists_smul_of_not_li hv (a := p v) fun hi => hd v (by
      refine LinearIndependent.pair_iff.2 fun x y hxy => ?_
      obtain ⟨h1, h2⟩ := LinearIndependent.pair_iff.1 hi (x + c * y) y (by rw [← hxy]; module)
      rw [h2, mul_zero, add_zero] at h1
      exact ⟨h1, h2⟩)
    obtain ⟨e', he'⟩ := hr v
    exact ⟨e * e', by rw [he, he', smul_smul]⟩
  have hp1 : ∀ v, ∃ e : K, p v = e • p u := by
    intro v
    by_cases hv : q v - c • p v = 0
    · obtain ⟨e, he⟩ := hp0 w hw
      obtain ⟨e', he'⟩ := hp0 (v + w) (by
        rw [map_add, map_add, show q v + q w - c • (p v + p w) =
          (q v - c • p v) + (q w - c • p w) by module, hv, zero_add]
        exact hw)
      exact ⟨e' - e, by rw [sub_smul, ← he', ← he, map_add]; abel⟩
    · exact hp0 v hv
  choose a ha using hp1
  choose b hb using hr
  exact ⟨p u, hu, a, fun v => b v + c * a v, ha, fun v => by
    rw [add_smul, ← hb, mul_smul, ← ha]; abel⟩

/-- The case of a common kernel vector `l` and a common functional `f` that vanishes on both
images. -/
theorem finrank_le_of_common (h3 : finrank K V = 3) (h2 : (2 : K) ≠ 0) {p q : End K V}
    (hp : ∀ x ∈ C, x * p = p * x) (hq : ∀ x ∈ C, x * q = q * x)
    (h : LinearIndependent K ![p, q]) {l s : V} (hl : l ≠ 0) (hpl : p l = 0) (hql : q l = 0)
    {f : Dual K V} (hs : f s = 1) (hfp : ∀ v, f (p v) = 0) (hfq : ∀ v, f (q v) = 0) :
    finrank K C ≤ 3 := by
  -- a vector outside the kernel of `f` with independent images finishes the proof
  have key : ∀ v, f v ≠ 0 → LinearIndependent K ![p v, q v] → finrank K C ≤ 3 := by
    intro v hv hi
    refine finrank_le_of_basis h3 hp hq (v := v) (li_iff.2 fun r a b H => ?_)
    have h0 := congrArg f H
    simp only [map_add, map_smul, hfp, hfq, smul_eq_mul, mul_zero, add_zero, map_zero,
      mul_eq_zero, hv, or_false] at h0
    rw [h0, zero_smul, zero_add] at H
    exact ⟨h0, LinearIndependent.pair_iff.1 hi a b H⟩
  by_cases hb : ∃ t, LinearIndependent K ![p t, q t]
  · obtain ⟨t, ht⟩ := hb
    by_cases hft : f t = 0
    swap
    · exact key t hft ht
    by_contra hcon
    have hB : LinearIndependent K ![s, p t, q t] := li_iff.2 fun r a b H => by
      have h0 := congrArg f H
      simp only [map_add, map_smul, hfp, hfq, hs, smul_eq_mul, mul_zero, add_zero, map_zero,
        mul_one] at h0
      rw [h0, zero_smul, zero_add] at H
      exact ⟨h0, LinearIndependent.pair_iff.1 ht a b H⟩
    have hsp : ∀ w, f w = 0 → ∃ a b : K, w = a • p t + b • q t := fun w hw => by
      let B := basisOfLinearIndependentOfCardEqFinrank hB (by simp [h3])
      have hc : ⇑B = ![s, p t, q t] := coe_basisOfLinearIndependentOfCardEqFinrank hB _
      have hr : B.repr w 0 • s + B.repr w 1 • p t + B.repr w 2 • q t = w := by
        simpa [Fin.sum_univ_three, hc] using B.sum_repr w
      have h0 := congrArg f hr
      simp only [map_add, map_smul, hfp, hfq, hs, hw, smul_eq_mul, mul_zero, add_zero,
        mul_one] at h0
      rw [h0, zero_smul, zero_add] at hr
      exact ⟨_, _, hr.symm⟩
    obtain ⟨a, b, hps⟩ := hsp _ (hfp s)
    obtain ⟨c, d, hqs⟩ := hsp _ (hfq s)
    have hdet : ∀ e r : K, r ≠ 0 → (e + r * a) * (e + r * d) - r * b * (r * c) = 0 := by
      intro e r hr
      by_contra hd
      refine hcon (key (e • t + r • s) (by simpa [hft, hs] using hr) ?_)
      have := (LinearIndependent.pair_add_smul_add_smul_iff (a := e + r * a) (b := r * b)
        (c := r * c) (d := e + r * d) (x := p t) (y := q t)).2 ⟨ht, sub_ne_zero.1 hd⟩
      convert this using 2
      · rw [map_add, map_smul, map_smul, hps]; module
      · congr 1
        rw [map_add, map_smul, map_smul, hqs]; module
    have e0 := hdet 0 1 one_ne_zero
    have e1 := hdet 1 1 one_ne_zero
    have e2 := hdet 1 (-1) (neg_ne_zero.2 one_ne_zero)
    exact h2 (by linear_combination e1 + e2 - 2 * e0)
  · push_neg at hb
    obtain ⟨m, hm, a, b, ha, hb⟩ := exists_common_image h hb
    obtain ⟨t, htm, htl⟩ := exists_dual_ne_zero (K := K) hm hl
    refine finrank_le_of_dual_basis h3 hp hq (t := t) (li_iff.2 fun r c d H => ?_)
    have h0 := LinearMap.congr_fun H l
    simp only [LinearMap.add_apply, LinearMap.smul_apply, LinearMap.comp_apply, hpl, hql, map_zero,
      LinearMap.zero_apply, smul_eq_mul, mul_zero, add_zero, mul_eq_zero, htl, or_false] at h0
    refine ⟨h0, LinearIndependent.pair_iff.1 h c d (LinearMap.ext fun v => ?_)⟩
    have h1 := LinearMap.congr_fun H v
    simp only [LinearMap.add_apply, LinearMap.smul_apply, LinearMap.comp_apply, h0, zero_mul,
      zero_add, LinearMap.zero_apply, ha, hb, map_smul, smul_eq_mul] at h1
    have h4 : c * a v + d * b v = 0 :=
      (mul_eq_zero.1 (show (c * a v + d * b v) * t m = 0 by linear_combination h1)).resolve_right
        htm
    simp only [LinearMap.add_apply, LinearMap.smul_apply, ha, hb, smul_smul, ← add_smul, h4,
      zero_smul, LinearMap.zero_apply]

/-- The maps that commute with `p` and `q`, where `1`, `p`, `q` are independent, form a space of
dimension at most three. -/
theorem finrank_commutant_le_three (h3 : finrank K V = 3) (h2 : (2 : K) ≠ 0) {p q : End K V}
    (hp : ∀ x ∈ C, x * p = p * x) (hq : ∀ x ∈ C, x * q = q * x)
    (h : LinearIndependent K ![1, p, q]) : finrank K C ≤ 3 := by
  have h' := li_iff.1 h
  obtain ⟨v, hv⟩ : ∃ v, LinearIndependent K ![v, p v] := by
    by_contra! H
    obtain ⟨c, hc⟩ := exists_eq_smul_one fun v hi => H v (LinearIndependent.pair_symm_iff.1 hi)
    exact one_ne_zero (h' (-c) 1 0 (by rw [hc]; module)).2.1
  by_cases hC : ∀ x ∈ C, x v = 0 → x = 0
  · exact finrank_le_of_vector h3 v hC
  push_neg at hC
  obtain ⟨n, hnC, hnv, hn0⟩ := hC
  obtain ⟨l, s, f, hl, hs, hn⟩ := exists_rank_one h3 hn0 hv hnv
    (by rw [← Module.End.mul_apply, hp n hnC, Module.End.mul_apply, hnv, map_zero])
  obtain ⟨hpl, hfp⟩ := eigen_of_rank_one (hp n hnC) hl hs hn
  obtain ⟨hql, hfq⟩ := eigen_of_rank_one (hq n hnC) hl hs hn
  refine finrank_le_of_common (p := p - f (p s) • 1) (q := q - f (q s) • 1) h3 h2 ?_ ?_ ?_ hl
    ?_ ?_ hs ?_ ?_
  · intro x hx
    rw [mul_sub, sub_mul, hp x hx, mul_smul_comm, smul_mul_assoc, one_mul, mul_one]
  · intro x hx
    rw [mul_sub, sub_mul, hq x hx, mul_smul_comm, smul_mul_assoc, one_mul, mul_one]
  · refine LinearIndependent.pair_iff.2 fun a b H => (h' (-(a * f (p s) + b * f (q s))) a b ?_).2
    rw [← H]
    module
  · simp [hpl]
  · simp [hql]
  · intro v
    rw [LinearMap.sub_apply, map_sub, hfp, LinearMap.smul_apply, Module.End.one_apply, map_smul,
      smul_eq_mul, sub_self]
  · intro v
    rw [LinearMap.sub_apply, map_sub, hfq, LinearMap.smul_apply, Module.End.one_apply, map_smul,
      smul_eq_mul, sub_self]

theorem exists_li_of_not_scalar {p : End K V} (h : ∀ c : K, p ≠ c • 1) :
    ∃ v, LinearIndependent K ![v, p v] := by
  by_contra! H
  obtain ⟨c, hc⟩ := exists_eq_smul_one fun v hi => H v (LinearIndependent.pair_symm_iff.1 hi)
  exact h c hc

/-- The maps that commute with a map `p` that is not a scalar form a space of dimension at most
five. -/
theorem finrank_commutant_le_five (h3 : finrank K V = 3) {p : End K V}
    (hp : ∀ x ∈ C, x * p = p * x) (h : ∀ c : K, p ≠ c • 1) : finrank K C ≤ 5 := by
  have : FiniteDimensional K V := finite_of_finrank_eq_succ h3
  obtain ⟨v, hv⟩ := exists_li_of_not_scalar h
  obtain ⟨w, hw⟩ := exists_linearIndependent_cons_of_lt_finrank hv (by omega)
  let B := basisOfLinearIndependentOfCardEqFinrank hw (by simp [h3])
  have hc : ⇑B = Fin.cons w ![v, p v] := coe_basisOfLinearIndependentOfCardEqFinrank hw _
  have hr : B.repr (p w) 0 • w + B.repr (p w) 1 • v + B.repr (p w) 2 • p v = p w := by
    have := B.sum_repr (p w)
    rw [Fin.sum_univ_three, hc] at this
    exact this
  let e : C →ₗ[K] V := (LinearMap.applyₗ v).comp C.subtype
  let E : Submodule K V := LinearMap.ker (p - B.repr (p w) 0 • 1)
  have hE : finrank K E ≤ 2 := by
    have : E < ⊤ := lt_top_iff_ne_top.2 fun H =>
      h _ (sub_eq_zero.1 (LinearMap.ker_eq_top.1 H))
    have := Submodule.finrank_lt this.ne
    omega
  have hpv : ∀ x : LinearMap.ker e, x.1.1 v = 0 ∧ x.1.1 (p v) = 0 := fun x => by
    have hx : x.1.1 v = 0 := x.2
    refine ⟨hx, ?_⟩
    rw [← Module.End.mul_apply, hp _ x.1.2, Module.End.mul_apply, hx, map_zero]
  let g : LinearMap.ker e →ₗ[K] E :=
    ((LinearMap.applyₗ w).comp (C.subtype.comp (LinearMap.ker e).subtype)).codRestrict E
      fun x => by
        change (p - B.repr (p w) 0 • 1) (x.1.1 w) = 0
        have h1 : p (x.1.1 w) = x.1.1 (p w) := by
          rw [← Module.End.mul_apply, ← hp _ x.1.2, Module.End.mul_apply]
        rw [LinearMap.sub_apply, h1]
        conv_lhs => enter [1]; rw [← hr]
        simp [(hpv x).1, (hpv x).2]
  have hg : Function.Injective g := by
    intro x y hxy
    have hw0 : x.1.1 w = y.1.1 w := congrArg Subtype.val hxy
    have h0 : x.1.1 - y.1.1 = 0 := eq_zero_of_kills (K := K) h3 hw
      (by rw [LinearMap.sub_apply, hw0, sub_self])
      (by rw [LinearMap.sub_apply, (hpv x).1, (hpv y).1, sub_self])
      (by rw [LinearMap.sub_apply, (hpv x).2, (hpv y).2, sub_self])
    exact Subtype.ext (Subtype.ext (sub_eq_zero.1 h0))
  have h1 := LinearMap.finrank_le_finrank_of_injective hg
  have h2 := Submodule.finrank_le (LinearMap.range e)
  have := e.finrank_range_add_finrank_ker
  omega

/-- The maps that commute with every map in `s`. -/
def commutant (s : Set (End K V)) : Submodule K (End K V) where
  carrier := {x | ∀ p ∈ s, x * p = p * x}
  add_mem' ha hb p hp := by rw [add_mul, mul_add, ha p hp, hb p hp]
  zero_mem' p _ := by rw [zero_mul, mul_zero]
  smul_mem' c x hx p hp := by rw [smul_mul_assoc, mul_smul_comm, hx p hp]

theorem finrank_lt_commutant (h3 : finrank K V = 3) {s : Set (End K V)}
    (hs : ∀ x ∈ C, ∀ p ∈ s, x * p = p * x) (h1 : (1 : End K V) ∉ C) :
    finrank K C < finrank K (commutant s) := by
  have : FiniteDimensional K V := finite_of_finrank_eq_succ h3
  refine Submodule.finrank_lt_finrank_of_lt (lt_of_le_of_ne hs fun H => h1 ?_)
  rw [H]
  exact fun p _ => by rw [one_mul, mul_one]

/-! ### Real forms -/

variable {R : Type*} [Field R] [Algebra R K] [Module R V] [IsScalarTower R K V]

/-- An `R`-space of maps that spans a `K`-space of the same dimension, on which a functional `τ`
with `τ 1 ≠ 0` vanishes. The example is `𝔰𝔲(3)` in `𝔰𝔩(3)`, with the trace for `τ`. -/
structure IsRealForm (τ : End K V →ₗ[K] K) (L : Submodule R (End K V)) : Prop where
  one_ne_zero : τ 1 ≠ 0
  eq_zero : ∀ x ∈ L, τ x = 0
  linearIndependent : ∀ (n : ℕ) (x : Fin n → End K V), (∀ i, x i ∈ L) →
    LinearIndependent R x → LinearIndependent K x

variable {τ : End K V →ₗ[K] K} {L W P : Submodule R (End K V)}

theorem finrank_lt_of_commute (hL : IsRealForm τ L) (h3 : finrank K V = 3) (hW : W ≤ L)
    {s : Set (End K V)} (hs : ∀ x ∈ W, ∀ p ∈ s, x * p = p * x) : finrank R W < finrank K (commutant s) := by
  have : FiniteDimensional K V := finite_of_finrank_eq_succ h3
  obtain ⟨x, hx⟩ := exists_linearIndependent_of_le_finrank (R := R) (M := W) le_rfl
  have hx' : LinearIndependent K (fun i => (x i : End K V)) := hL.linearIndependent _ _
    (fun i => hW (x i).2) (hx.map' W.subtype W.ker_subtype)
  have h := finrank_span_eq_card hx'
  rw [Fintype.card_fin] at h
  rw [← h]
  refine finrank_lt_commutant h3 (fun y hy => ?_) fun h1 => ?_
  · have : Submodule.span K (Set.range fun i => (x i : End K V)) ≤ commutant s :=
      Submodule.span_le.2 (by rintro _ ⟨i, rfl⟩; exact hs _ (x i).2)
    exact this hy
  · have : Submodule.span K (Set.range fun i => (x i : End K V)) ≤
        LinearMap.ker τ :=
      Submodule.span_le.2 (by rintro _ ⟨i, rfl⟩; exact hL.eq_zero _ (hW (x i).2))
    exact hL.one_ne_zero (this h1)

theorem IsRealForm.eq_zero_of_scalar (hL : IsRealForm τ L) {r : K} (h : τ (r • 1) = 0) :
    r = 0 := by
  rw [map_smul, smul_eq_mul] at h
  exact (mul_eq_zero.1 h).resolve_right hL.one_ne_zero

/-- The centralizer of a non-zero element has dimension at most four. -/
theorem IsRealForm.finrank_centralizer_le_four (hL : IsRealForm τ L)
    (h3 : finrank K V = 3) {z : End K V} (hz : z ∈ L) (hz0 : z ≠ 0)
    (hW : W ≤ L) (hc : ∀ x ∈ W, x * z = z * x) : finrank R W ≤ 4 := by
  have h1 := finrank_lt_of_commute (s := {z}) hL h3 hW (by simpa using hc)
  have h2 := finrank_commutant_le_five (C := commutant {z}) (p := z) h3
    (fun x hx => hx z rfl) fun c hc => hz0 (by
      have := hL.eq_zero z hz
      rw [hc] at this
      rw [hc, hL.eq_zero_of_scalar this, zero_smul])
  omega

/-- The centralizer of a subspace of dimension at least two has dimension at most two. -/
theorem IsRealForm.finrank_centralizer_le_two (hL : IsRealForm τ L)
    (h3 : finrank K V = 3) (h2 : (2 : K) ≠ 0) (hP : P ≤ L)
    (hP2 : 2 ≤ finrank R P) (hW : W ≤ L) (hc : ∀ x ∈ W, ∀ p ∈ P, x * p = p * x) :
    finrank R W ≤ 2 := by
  obtain ⟨x, hx⟩ := exists_linearIndependent_of_le_finrank (R := R) (M := P) hP2
  have hx' : LinearIndependent K (fun i => (x i : End K V)) := hL.linearIndependent _ _
    (fun i => hP (x i).2) (hx.map' P.subtype P.ker_subtype)
  have hi : LinearIndependent K ![1, (x 0 : End K V), (x 1 : End K V)] := li_iff.2 fun r a b H => by
    have ht := congrArg τ H
    rw [map_add, map_add, map_smul _ a, map_smul _ b, hL.eq_zero _ (hP (x 0).2),
      hL.eq_zero _ (hP (x 1).2), smul_zero, smul_zero, add_zero, add_zero, map_zero] at ht
    have h0 := hL.eq_zero_of_scalar ht
    rw [h0, zero_smul, zero_add] at H
    have := Fintype.linearIndependent_iff.1 hx' ![a, b] (by simpa [Fin.sum_univ_two] using H)
    exact ⟨h0, this 0, this 1⟩
  have h1 := finrank_lt_of_commute (s := P) hL h3 hW hc
  have := finrank_commutant_le_three (C := commutant (P : Set (End K V))) h3 h2
    (fun y hy => hy _ (x 0).2) (fun y hy => hy _ (x 1).2) hi
  omega

/-- The centralizer of a subspace of dimension at least three has dimension at most one. -/
theorem IsRealForm.finrank_centralizer_le_one (hL : IsRealForm τ L)
    (h3 : finrank K V = 3) (h2 : (2 : K) ≠ 0) (hP : P ≤ L)
    (hP3 : 3 ≤ finrank R P) (hW : W ≤ L) (hc : ∀ x ∈ W, ∀ p ∈ P, x * p = p * x) :
    finrank R W ≤ 1 := by
  by_contra H
  have := hL.finrank_centralizer_le_two h3 h2 hW (by omega) hP
    fun p hp x hx => (hc x hx p hp).symm
  omega

end MathlibExt.ThreeSymmetric.Commutant
