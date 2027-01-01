import MathlibExt.ThreeSymmetricSubalgebra
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.Tactic

/-!
# Maps of a module of rank three that commute with given maps

Let `V` be a free module of rank three over an integral domain `K`.

* `finrank_commutant_le_five`: the maps that commute with a map that is not a scalar form a space of
  rank at most five.
* `finrank_commutant_le_three`: the maps that commute with `p` and `q`, where `1`, `p`, `q` are
  independent, form a module of rank at most three, if `2 ≠ 0`.
* `IsRealForm.finrank_centralizer_le_four`, `IsRealForm.finrank_centralizer_le_one`: in a real form
  of the maps with trace zero, such as `𝔰𝔲(3)`, the centralizer of a non-zero element has rank
  at most four, and that of a submodule of rank three has rank at most one.

The last two are the facts about centralizers that `finrank_subalgebra_le` uses.

The base is an integral domain, and `V` is a free module. Over a ring with zero divisors the rank of a
kernel can be too large, and the bounds fail.
-/

namespace MathlibExt.ThreeSymmetric.Commutant

open Module Domain

variable {K V : Type*} [CommRing K] [IsDomain K] [AddCommGroup V] [Module K V] [Module.Free K V]
  [Module.Finite K V]

-- Lean v4.35 port: `Module.IsTorsionFree` replaced `NoZeroSMulDivisors` in Mathlib.
omit [Module.Free K V] [Module.Finite K V] in
/-- Over a domain, a torsion-free module has no zero scalar divisors. -/
local instance (priority := 50) instNoZeroSMulDivisors [IsTorsionFree K V] :
    NoZeroSMulDivisors K V := ⟨fun h => smul_eq_zero.1 h⟩

omit [IsDomain K] [Module.Free K V] [Module.Finite K V] in
theorem exists_smul_of_not_li [NoZeroSMulDivisors K V] {a b : V} (hb : b ≠ 0)
    (h : ¬ LinearIndependent K ![a, b]) : ∃ d c : K, d ≠ 0 ∧ d • a = c • b := by
  by_contra! H
  refine h (LinearIndependent.pair_iff.2 fun r s hrs => ?_)
  have h1 : r = 0 := by
    by_contra hr
    exact H r (-s) hr (by rw [neg_smul]; exact eq_neg_of_add_eq_zero_left hrs)
  rw [h1, zero_smul, zero_add] at hrs
  exact ⟨h1, (eq_zero_or_eq_zero_of_smul_eq_zero hrs).resolve_right hb⟩

/-- A map for which every vector is an eigenvector is a scalar, up to a non-zero factor. -/
theorem exists_eq_smul_one {p : End K V} (h : ∀ v, ¬ LinearIndependent K ![p v, v]) :
    ∃ d c : K, d ≠ 0 ∧ d • p = c • 1 := by
  by_cases h0 : ∀ v : V, v = 0
  · exact ⟨1, 0, one_ne_zero, LinearMap.ext fun v => by rw [h0 v]; simp⟩
  push_neg at h0
  obtain ⟨u, hu⟩ := h0
  obtain ⟨d, c, hd0, hc⟩ := exists_smul_of_not_li hu (h u)
  refine ⟨d, c, hd0, LinearMap.ext fun v => ?_⟩
  change d • p v = c • v
  by_cases hv : LinearIndependent K ![v, u]
  · have hv' := LinearIndependent.pair_iff.1 hv
    have hv0 : v ≠ 0 := fun H => one_ne_zero (hv' 1 0 (by simp [H])).1
    have huv : v + u ≠ 0 := fun H => one_ne_zero (hv' 1 1 (by simpa using H)).1
    obtain ⟨d₁, c₁, hd₁, h₁⟩ := exists_smul_of_not_li hv0 (h v)
    obtain ⟨d₂, c₂, hd₂, h₂⟩ := exists_smul_of_not_li huv (h (v + u))
    have h3 : (d₂ * d * c₁ - d * d₁ * c₂) • v + (d₂ * d₁ * c - d * d₁ * c₂) • u = 0 := by
      have e1 : (d₂ * d) • d₁ • p v = (d₂ * d) • c₁ • v := by rw [h₁]
      have e2 : (d₂ * d₁) • d • p u = (d₂ * d₁) • c • u := by rw [hc]
      have e3 : (d * d₁) • d₂ • p (v + u) = (d * d₁) • c₂ • (v + u) := by rw [h₂]
      rw [map_add] at e3
      calc _ = (d₂ * d) • c₁ • v + (d₂ * d₁) • c • u - (d * d₁) • c₂ • (v + u) := by module
        _ = 0 := by rw [← e1, ← e2, ← e3]; module
    obtain ⟨a1, a2⟩ := hv' _ _ h3
    have a3 : d₂ * (d * c₁ - d₁ * c) = 0 := by linear_combination a1 - a2
    have a4 : d * c₁ = d₁ * c := sub_eq_zero.1 ((mul_eq_zero.1 a3).resolve_left hd₂)
    refine smul_right_injective V hd₁ ?_
    change d₁ • d • p v = d₁ • c • v
    rw [smul_comm, h₁, smul_smul, smul_smul, a4]
  · obtain ⟨e, f, he, hef⟩ := exists_smul_of_not_li hu hv
    refine smul_right_injective V he ?_
    change e • d • p v = e • c • v
    rw [smul_comm e d, ← map_smul, hef, map_smul, smul_comm d f, hc, smul_comm f c, ← hef,
      smul_comm c e]

omit [IsDomain K] [Module.Free K V] [Module.Finite K V] in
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

omit [Module.Free K V] in
theorem eq_zero_of_kills (h3 : finrank K V = 3) {a b c : V} (h : LinearIndependent K ![a, b, c])
    {W : Type*} [AddCommGroup W] [Module K W] [NoZeroSMulDivisors K W] {x : V →ₗ[K] W}
    (ha : x a = 0) (hb : x b = 0) (hc : x c = 0) : x = 0 := by
  refine LinearMap.ext fun v => ?_
  obtain ⟨d, e, hd, hv⟩ := exists_smul_eq_sum (rank_lt_aleph0 K V) h3 h v
  have h1 := congrArg x hv
  rw [map_smul, map_sum] at h1
  refine (smul_eq_zero.1 (h1.trans (Finset.sum_eq_zero fun i _ => ?_))).resolve_left hd
  rw [map_smul]
  fin_cases i <;> simp [ha, hb, hc]

variable {C : Submodule K (End K V)}

theorem dual_finrank : finrank K (Dual K V) = finrank K V :=
  (Module.finrank_linearMap_self K K V)

omit [Module.Free K V] in
theorem finrank_le_of_vector (h3 : finrank K V = 3) (v : V) (h : ∀ x ∈ C, x v = 0 → x = 0) :
    finrank K C ≤ 3 := by
  let f : C →ₗ[K] V := (LinearMap.applyₗ v).comp C.subtype
  have hf : Function.Injective f := (injective_iff_map_eq_zero f).2 fun x hx =>
    Subtype.ext (h x x.2 hx)
  exact h3 ▸ Domain.finrank_le (rank_lt_aleph0 _ _) hf

theorem finrank_le_of_dual (h3 : finrank K V = 3) (t : Dual K V)
    (h : ∀ x ∈ C, t ∘ₗ x = 0 → x = 0) : finrank K C ≤ 3 := by
  let f : C →ₗ[K] Dual K V := (LinearMap.compRight K t).comp C.subtype
  have hf : Function.Injective f := (injective_iff_map_eq_zero f).2 fun x hx =>
    Subtype.ext (h x x.2 hx)
  have := Domain.finrank_le (rank_lt_aleph0 _ _) hf
  rwa [dual_finrank, h3] at this

theorem finrank_le_of_basis (h3 : finrank K V = 3) {p q : End K V}
    (hp : ∀ x ∈ C, x * p = p * x) (hq : ∀ x ∈ C, x * q = q * x) {v : V}
    (h : LinearIndependent K ![v, p v, q v]) : finrank K C ≤ 3 :=
  finrank_le_of_vector h3 v fun x hx hv => eq_zero_of_kills h3 h hv
    (by rw [← Module.End.mul_apply, hp x hx, Module.End.mul_apply, hv, map_zero])
    (by rw [← Module.End.mul_apply, hq x hx, Module.End.mul_apply, hv, map_zero])

theorem finrank_le_of_dual_basis (h3 : finrank K V = 3) {p q : End K V}
    (hp : ∀ x ∈ C, x * p = p * x) (hq : ∀ x ∈ C, x * q = q * x) {t : Dual K V}
    (h : LinearIndependent K ![t, t ∘ₗ p, t ∘ₗ q]) : finrank K C ≤ 3 := by
  refine finrank_le_of_dual h3 t fun x hx ht => ?_
  have h0 : ∀ v, t (x v) = 0 := fun v => LinearMap.congr_fun ht v
  have h1 : ∀ v, t (p (x v)) = 0 := fun v => by
    rw [← Module.End.mul_apply, ← hp x hx]; exact h0 _
  have h2 : ∀ v, t (q (x v)) = 0 := fun v => by
    rw [← Module.End.mul_apply, ← hq x hx]; exact h0 _
  ext v
  refine (forall_dual_apply_eq_zero_iff K (x v)).1 fun g => ?_
  have := eq_zero_of_kills (by rw [dual_finrank, h3]) h (x := Dual.eval K V (x v))
    (h0 v) (h1 v) (h2 v)
  exact LinearMap.congr_fun this g

omit [IsDomain K] [Module.Finite K V] in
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

/-- A non-zero map that vanishes on two independent vectors in rank 3 has rank one. -/
theorem exists_rank_one (h3 : finrank K V = 3) {n : End K V} (hn : n ≠ 0) {a b : V}
    (h : LinearIndependent K ![a, b]) (ha : n a = 0) (hb : n b = 0) :
    ∃ (l s : V) (f : Dual K V), l ≠ 0 ∧ f s ≠ 0 ∧ ∀ v, f s • n v = f v • l := by
  obtain ⟨s, hs⟩ : ∃ s, n s ≠ 0 := by
    by_contra! H
    exact hn (LinearMap.ext H)
  have hi : LinearIndependent K ![s, a, b] := li_iff.2 fun r u w H => by
    have h0 := congrArg n H
    simp only [map_add, map_smul, ha, hb, smul_zero, add_zero, map_zero, smul_eq_zero, hs,
      or_false] at h0
    rw [h0, zero_smul, zero_add] at H
    exact ⟨h0, LinearIndependent.pair_iff.1 h u w H⟩
  obtain ⟨g, hg, -⟩ := exists_dual_ne_zero (K := K) hs hs
  refine ⟨n s, s, g ∘ₗ n, hs, hg, fun v => ?_⟩
  obtain ⟨d, e, hd, hv⟩ := exists_smul_eq_sum (rank_lt_aleph0 K V) h3 hi v
  have h1 : d • n v = e 0 • n s := by
    have := congrArg n hv
    simpa [Fin.sum_univ_three, ha, hb] using this
  refine smul_right_injective V hd ?_
  change d • g (n s) • n v = d • g (n v) • n s
  have h2 : d * g (n v) = e 0 * g (n s) := by
    have := congrArg g h1
    simpa using this
  rw [smul_comm, h1, smul_smul, smul_smul, h2, mul_comm]

/-- A rank one map that commutes with `p` gives an eigenvector and an eigenfunctional. -/
theorem eigen_of_rank_one {p n : End K V} (h : n * p = p * n) {l s : V} {f : Dual K V}
    (hl : l ≠ 0) (hn : ∀ v, f s • n v = f v • l) :
    f s • p l = f (p s) • l ∧ ∀ v, f s * f (p v) = f (p s) * f v := by
  have H : ∀ v, f (p v) • l = f v • p l := fun v => by
    have h0 : n (p v) = p (n v) := LinearMap.congr_fun h v
    rw [← hn, h0, ← map_smul, hn, map_smul]
  refine ⟨(H s).symm, fun v => ?_⟩
  have h1 : (f s * f (p v)) • l = (f (p s) * f v) • l := by
    rw [mul_smul, H, smul_comm, ← H s, smul_smul, mul_comm]
  exact smul_left_injective K hl h1

/-- The vectors with a non-zero multiple on the line of `m`. -/
def line (m : V) : Submodule K V where
  carrier := {w | ∃ d e : K, d ≠ 0 ∧ d • w = e • m}
  add_mem' := by
    rintro a b ⟨d, e, hd, h⟩ ⟨d', e', hd', h'⟩
    refine ⟨d * d', d' * e + d * e', mul_ne_zero hd hd', ?_⟩
    calc _ = d' • d • a + d • d' • b := by module
      _ = _ := by rw [h, h']; module
  zero_mem' := ⟨1, 0, one_ne_zero, by simp⟩
  smul_mem' := by
    rintro c a ⟨d, e, hd, h⟩
    exact ⟨d, c * e, hd, by rw [smul_comm, h, smul_smul]⟩

omit [Module.Free K V] [Module.Finite K V] in
theorem mem_line_of_smul {m w : V} {d : K} (hd : d ≠ 0) (h : d • w ∈ line (K := K) m) :
    w ∈ line (K := K) m := by
  obtain ⟨d', e, hd', h'⟩ := h
  exact ⟨d' * d, e, mul_ne_zero hd' hd, by rw [mul_smul, h']⟩

/-- Two independent maps whose values at each vector are dependent have their images in one
line. -/
theorem exists_common_image {p q : End K V} (h : LinearIndependent K ![p, q])
    (hd : ∀ v, ¬ LinearIndependent K ![p v, q v]) :
    ∃ m : V, m ≠ 0 ∧ ∀ v, p v ∈ line (K := K) m ∧ q v ∈ line (K := K) m := by
  have h' := LinearIndependent.pair_iff.1 h
  obtain ⟨u, hu⟩ : ∃ u, p u ≠ 0 := by
    by_contra! H
    exact one_ne_zero (h' 1 0 (by rw [show p = 0 from LinearMap.ext H]; simp)).1
  obtain ⟨d, c, hd0, hc⟩ := exists_smul_of_not_li hu fun H =>
    hd u (LinearIndependent.pair_symm_iff.1 H)
  -- `r = d q - c p` vanishes at `u`
  obtain ⟨r, hr⟩ : ∃ r : End K V, r = d • q - c • p := ⟨_, rfl⟩
  have hrv : ∀ v, r v = d • q v - c • p v := fun v => by rw [hr]; rfl
  have hru : r u = 0 := by rw [hrv, hc, sub_self]
  have hdep : ∀ v, r v ≠ 0 → ∃ a b : K, a ≠ 0 ∧ a • p v = b • r v := fun v hv =>
    exists_smul_of_not_li hv fun hi => hd v (LinearIndependent.pair_iff.2 fun x y hxy => by
      obtain ⟨h1, h2⟩ := LinearIndependent.pair_iff.1 hi (d * x + c * y) y (by
        rw [hrv]
        calc _ = d • (x • p v + y • q v) := by module
          _ = 0 := by rw [hxy, smul_zero])
      rw [h2, mul_zero, add_zero] at h1
      exact ⟨(mul_eq_zero.1 h1).resolve_left hd0, h2⟩)
  have hrm : ∀ v, r v ∈ line (K := K) (p u) := by
    intro v
    by_cases hv : r v = 0
    · rw [hv]; exact zero_mem _
    obtain ⟨a, b, ha, h1⟩ := hdep v hv
    have hvu : r (v + u) = r v := by rw [map_add, hru, add_zero]
    obtain ⟨a', b', ha', h2⟩ := hdep (v + u) (by rwa [hvu])
    rw [hvu, map_add] at h2
    have h4 : (a * b' - a' * b) • r v = (a * a') • p u := by
      calc _ = a • b' • r v - a' • b • r v := by module
        _ = _ := by rw [← h2, ← h1]; module
    refine ⟨a * b' - a' * b, a * a', fun H => ?_, h4⟩
    rw [H, zero_smul] at h4
    exact (smul_ne_zero (mul_ne_zero ha ha') hu) h4.symm
  have hp0 : ∀ v, r v ≠ 0 → p v ∈ line (K := K) (p u) := fun v hv => by
    obtain ⟨a, b, ha, h1⟩ := hdep v hv
    exact mem_line_of_smul ha (h1 ▸ Submodule.smul_mem _ b (hrm v))
  obtain ⟨w, hw⟩ : ∃ w, r w ≠ 0 := by
    by_contra! H
    refine hd0 (h' (-c) d (LinearMap.ext fun v => ?_)).2
    have := H v
    rw [hrv] at this
    simp only [LinearMap.add_apply, LinearMap.smul_apply, LinearMap.zero_apply]
    rw [← this]; module
  have hp : ∀ v, p v ∈ line (K := K) (p u) := fun v => by
    by_cases hv : r v = 0
    · have h1 := hp0 (v + w) (by rwa [map_add, hv, zero_add])
      rw [map_add] at h1
      exact (Submodule.add_mem_iff_left _ (hp0 w hw)).1 h1
    · exact hp0 v hv
  refine ⟨p u, hu, fun v => ⟨hp v, mem_line_of_smul hd0 ?_⟩⟩
  rw [show d • q v = r v + c • p v by rw [hrv]; module]
  exact add_mem (hrm v) (Submodule.smul_mem _ c (hp v))

/-- The case of a common kernel vector `l` and a common functional `f` that vanishes on both
images. -/
theorem finrank_le_of_common (h3 : finrank K V = 3) (h2 : (2 : K) ≠ 0) {p q : End K V}
    (hp : ∀ x ∈ C, x * p = p * x) (hq : ∀ x ∈ C, x * q = q * x)
    (h : LinearIndependent K ![p, q]) {l s : V} (hl : l ≠ 0) (hpl : p l = 0) (hql : q l = 0)
    {f : Dual K V} (hs : f s ≠ 0) (hfp : ∀ v, f (p v) = 0) (hfq : ∀ v, f (q v) = 0) :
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
      simp only [map_add, map_smul, hfp, hfq, smul_eq_mul, mul_zero, add_zero, map_zero,
        mul_eq_zero, hs, or_false] at h0
      rw [h0, zero_smul, zero_add] at H
      exact ⟨h0, LinearIndependent.pair_iff.1 ht a b H⟩
    have hsp : ∀ w, f w = 0 → ∃ D a b : K, D ≠ 0 ∧ D • w = a • p t + b • q t := fun w hw => by
      obtain ⟨D, e, hD, hv⟩ := exists_smul_eq_sum (rank_lt_aleph0 K V) h3 hB w
      have hr : D • w = e 0 • s + e 1 • p t + e 2 • q t := by
        simpa [Fin.sum_univ_three] using hv
      have h0 := congrArg f hr
      simp only [map_add, map_smul, hfp, hfq, hw, smul_eq_mul, mul_zero, add_zero] at h0
      have h1 := (mul_eq_zero.1 h0.symm).resolve_right hs
      exact ⟨D, e 1, e 2, hD, by rw [hr, h1, zero_smul, zero_add]⟩
    obtain ⟨D₁, a₁, b₁, hD₁, hps⟩ := hsp _ (hfp s)
    obtain ⟨D₂, c₁, d₁, hD₂, hqs⟩ := hsp _ (hfq s)
    obtain ⟨D, a, b, c, d, hD, hps, hqs⟩ : ∃ D a b c d : K, D ≠ 0 ∧
        D • p s = a • p t + b • q t ∧ D • q s = c • p t + d • q t :=
      ⟨D₁ * D₂, D₂ * a₁, D₂ * b₁, D₁ * c₁, D₁ * d₁, mul_ne_zero hD₁ hD₂,
        by rw [mul_comm, mul_smul, hps]; module, by rw [mul_smul, hqs]; module⟩
    have hdet : ∀ e r : K, r ≠ 0 →
        (e * D + r * a) * (e * D + r * d) - r * b * (r * c) = 0 := by
      intro e r hr
      by_contra hd
      refine hcon (key (e • t + r • s) (by simpa [hft, hs] using hr) ?_)
      have := (LinearIndependent.pair_add_smul_add_smul_iff (a := e * D + r * a) (b := r * b)
        (c := r * c) (d := e * D + r * d) (x := p t) (y := q t)).2 ⟨ht, sub_ne_zero.1 hd⟩
      refine LinearIndependent.pair_iff.2 fun x y hxy =>
        LinearIndependent.pair_iff.1 this x y ?_
      have e1 : (e * D + r * a) • p t + (r * b) • q t = D • p (e • t + r • s) := by
        rw [map_add, map_smul, map_smul]
        calc _ = (e * D) • p t + r • (a • p t + b • q t) := by module
          _ = _ := by rw [← hps]; module
      have e2 : (r * c) • p t + (e * D + r * d) • q t = D • q (e • t + r • s) := by
        rw [map_add, map_smul, map_smul]
        calc _ = (e * D) • q t + r • (c • p t + d • q t) := by module
          _ = _ := by rw [← hqs]; module
      rw [e1, e2, smul_comm x, smul_comm y, ← smul_add, hxy, smul_zero]
    have e0 := hdet 0 1 one_ne_zero
    have e1 := hdet 1 1 one_ne_zero
    have e2 := hdet 1 (-1) (neg_ne_zero.2 one_ne_zero)
    exact mul_ne_zero h2 (mul_ne_zero hD hD) (by linear_combination e1 + e2 - 2 * e0)
  · push_neg at hb
    obtain ⟨m, hm, hpq⟩ := exists_common_image h hb
    obtain ⟨t, htm, htl⟩ := exists_dual_ne_zero (K := K) hm hl
    refine finrank_le_of_dual_basis h3 hp hq (t := t) (li_iff.2 fun r c d H => ?_)
    have h0 := LinearMap.congr_fun H l
    simp only [LinearMap.add_apply, LinearMap.smul_apply, LinearMap.comp_apply, hpl, hql, map_zero,
      LinearMap.zero_apply, smul_eq_mul, mul_zero, add_zero, mul_eq_zero, htl, or_false] at h0
    refine ⟨h0, LinearIndependent.pair_iff.1 h c d (LinearMap.ext fun v => ?_)⟩
    have h1 := LinearMap.congr_fun H v
    obtain ⟨D, e, hD, hv⟩ := add_mem (Submodule.smul_mem _ c (hpq v).1)
      (Submodule.smul_mem _ d (hpq v).2)
    have h4 : t (c • p v + d • q v) = 0 := by
      rw [map_add, map_smul, map_smul]
      simpa [h0] using h1
    have h5 := congrArg t hv
    rw [map_smul, h4, smul_zero, map_smul, smul_eq_mul] at h5
    rw [(mul_eq_zero.1 h5.symm).resolve_right htm, zero_smul] at hv
    exact (smul_eq_zero.1 hv).resolve_left hD

/-- The maps that commute with `p` and `q`, where `1`, `p`, `q` are independent, form a space of
rank at most three. -/
theorem finrank_commutant_le_three (h3 : finrank K V = 3) (h2 : (2 : K) ≠ 0) {p q : End K V}
    (hp : ∀ x ∈ C, x * p = p * x) (hq : ∀ x ∈ C, x * q = q * x)
    (h : LinearIndependent K ![1, p, q]) : finrank K C ≤ 3 := by
  have h' := li_iff.1 h
  obtain ⟨v, hv⟩ : ∃ v, LinearIndependent K ![v, p v] := by
    by_contra! H
    obtain ⟨d, c, hd, hc⟩ := exists_eq_smul_one fun v hi =>
      H v (LinearIndependent.pair_symm_iff.1 hi)
    exact hd (h' (-c) d 0 (by rw [hc]; module)).2.1
  by_cases hC : ∀ x ∈ C, x v = 0 → x = 0
  · exact finrank_le_of_vector h3 v hC
  push_neg at hC
  obtain ⟨n, hnC, hnv, hn0⟩ := hC
  obtain ⟨l, s, f, hl, hs, hn⟩ := exists_rank_one h3 hn0 hv hnv
    (by rw [← Module.End.mul_apply, hp n hnC, Module.End.mul_apply, hnv, map_zero])
  obtain ⟨hpl, hfp⟩ := eigen_of_rank_one (hp n hnC) hl hn
  obtain ⟨hql, hfq⟩ := eigen_of_rank_one (hq n hnC) hl hn
  refine finrank_le_of_common (p := f s • p - f (p s) • 1) (q := f s • q - f (q s) • 1) h3 h2
    ?_ ?_ ?_ hl ?_ ?_ hs ?_ ?_
  · intro x hx
    rw [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, hp x hx, mul_smul_comm, smul_mul_assoc,
      one_mul, mul_one]
  · intro x hx
    rw [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, hq x hx, mul_smul_comm, smul_mul_assoc,
      one_mul, mul_one]
  · refine LinearIndependent.pair_iff.2 fun a b H => ?_
    have := (h' (-(a * f (p s) + b * f (q s))) (a * f s) (b * f s) (by rw [← H]; module)).2
    exact ⟨(mul_eq_zero.1 this.1).resolve_right hs, (mul_eq_zero.1 this.2).resolve_right hs⟩
  · rw [LinearMap.sub_apply, LinearMap.smul_apply, hpl, LinearMap.smul_apply, Module.End.one_apply,
      sub_self]
  · rw [LinearMap.sub_apply, LinearMap.smul_apply, hql, LinearMap.smul_apply, Module.End.one_apply,
      sub_self]
  · intro v
    rw [LinearMap.sub_apply, map_sub, LinearMap.smul_apply, map_smul, smul_eq_mul, hfp,
      LinearMap.smul_apply, Module.End.one_apply, map_smul, smul_eq_mul, sub_self]
  · intro v
    rw [LinearMap.sub_apply, map_sub, LinearMap.smul_apply, map_smul, smul_eq_mul, hfq,
      LinearMap.smul_apply, Module.End.one_apply, map_smul, smul_eq_mul, sub_self]

/-- The maps that commute with a map `p` that is not a scalar form a space of rank at most
five. -/
theorem finrank_commutant_le_five (h3 : finrank K V = 3) {p : End K V}
    (hp : ∀ x ∈ C, x * p = p * x) (h : ∀ d c : K, d ≠ 0 → d • p ≠ c • 1) : finrank K C ≤ 5 := by
  obtain ⟨v, hv⟩ : ∃ v, LinearIndependent K ![v, p v] := by
    by_contra! H
    obtain ⟨d, c, hd, hc⟩ := exists_eq_smul_one fun v hi =>
      H v (LinearIndependent.pair_symm_iff.1 hi)
    exact h d c hd hc
  obtain ⟨w, hw⟩ := exists_linearIndependent_cons_of_lt_finrank hv (by omega)
  obtain ⟨d, c, hd, hc⟩ := exists_smul_eq_sum (rank_lt_aleph0 K V) h3 hw (p w)
  have hr : d • p w = c 0 • w + c 1 • v + c 2 • p v := by
    rw [Fin.sum_univ_three] at hc
    exact hc
  let e : C →ₗ[K] V := (LinearMap.applyₗ v).comp C.subtype
  let E : Submodule K V := LinearMap.ker (d • p - c 0 • 1)
  have hE : finrank K E ≤ 2 := by
    have := finrank_ker_lt (rank_lt_aleph0 K V) (f := d • p - c 0 • 1) (sub_ne_zero.2 (h _ _ hd))
    change finrank K E < _ at this
    omega
  have hpv : ∀ x : LinearMap.ker e, x.1.1 v = 0 ∧ x.1.1 (p v) = 0 := fun x => by
    have hx : x.1.1 v = 0 := x.2
    refine ⟨hx, ?_⟩
    rw [← Module.End.mul_apply, hp _ x.1.2, Module.End.mul_apply, hx, map_zero]
  let g : LinearMap.ker e →ₗ[K] E :=
    ((LinearMap.applyₗ w).comp (C.subtype.comp (LinearMap.ker e).subtype)).codRestrict E
      fun x => by
        change d • p (x.1.1 w) - c 0 • x.1.1 w = 0
        have h1 : p (x.1.1 w) = x.1.1 (p w) := by
          rw [← Module.End.mul_apply, ← hp _ x.1.2, Module.End.mul_apply]
        rw [h1, ← map_smul, hr, map_add, map_add, map_smul, map_smul, map_smul, (hpv x).1,
          (hpv x).2, smul_zero, smul_zero, add_zero, add_zero, sub_self]
  have hg : Function.Injective g := by
    intro x y hxy
    have hw0 : x.1.1 w = y.1.1 w := congrArg Subtype.val hxy
    have h0 : x.1.1 - y.1.1 = 0 := eq_zero_of_kills (K := K) (V := V) (W := V) h3 hw
      (by rw [LinearMap.sub_apply]; exact sub_eq_zero.2 hw0)
      (by rw [LinearMap.sub_apply]; exact sub_eq_zero.2 ((hpv x).1.trans (hpv y).1.symm))
      (by rw [LinearMap.sub_apply]; exact sub_eq_zero.2 ((hpv x).2.trans (hpv y).2.symm))
    exact Subtype.ext (Subtype.ext (sub_eq_zero.1 h0))
  have h1 : finrank K (LinearMap.ker e) ≤ finrank K E :=
    Domain.finrank_le (M := LinearMap.ker e) (N := E)
      (rank_submodule_lt (rank_lt_aleph0 _ _) E) (f := g) hg
  have := finrank_le_add (rank_submodule_lt (rank_lt_aleph0 _ _) C) e
  omega

omit [IsDomain K] [Module.Free K V] [Module.Finite K V] in
/-- The maps that commute with every map in `s`. -/
def commutant (s : Set (End K V)) : Submodule K (End K V) where
  carrier := {x | ∀ p ∈ s, x * p = p * x}
  add_mem' ha hb p hp := by rw [add_mul, mul_add, ha p hp, hb p hp]
  zero_mem' p _ := by rw [zero_mul, mul_zero]
  smul_mem' c x hx p hp := by rw [smul_mul_assoc, mul_smul_comm, hx p hp]

/-! ### Real forms -/

variable {R : Type*} [CommRing R] [Algebra R K] [Module R V] [IsScalarTower R K V]

/-- An `R`-space of maps that spans a `K`-space of the same rank, on which a functional `τ`
with `τ 1 ≠ 0` vanishes. The example is `𝔰𝔲(3)` in `𝔰𝔩(3)`, with the trace for `τ`. -/
structure IsRealForm (τ : End K V →ₗ[K] K) (L : Submodule R (End K V)) : Prop where
  one_ne_zero : τ 1 ≠ 0
  eq_zero : ∀ x ∈ L, τ x = 0
  linearIndependent : ∀ (n : ℕ) (x : Fin n → End K V), (∀ i, x i ∈ L) →
    LinearIndependent R x → LinearIndependent K x

variable {τ : End K V →ₗ[K] K} {L W P : Submodule R (End K V)}

theorem finrank_lt_of_commute (hL : IsRealForm τ L) (hW : W ≤ L) {s : Set (End K V)}
    (hs : ∀ x ∈ W, ∀ p ∈ s, x * p = p * x) : finrank R W < finrank K (commutant s) := by
  obtain ⟨x, hx⟩ := exists_linearIndependent_of_le_finrank (R := R) (M := W) le_rfl
  have hx' : LinearIndependent K (fun i => (x i : End K V)) := hL.linearIndependent _ _
    (fun i => hW (x i).2) (hx.map' W.subtype W.ker_subtype)
  -- the family with `1` added is independent in the commutant
  let y : Fin (finrank R W + 1) → commutant s :=
    Fin.cons ⟨1, fun p _ => by rw [one_mul, mul_one]⟩ fun i => ⟨x i, hs _ (x i).2⟩
  refine card_le (rank_submodule_lt (rank_lt_aleph0 _ _) _) (v := y)
    (Fintype.linearIndependent_iff.2 fun g hg => ?_)
  have hg' := congrArg Subtype.val hg
  rw [Fin.sum_univ_succ, Submodule.coe_add, Submodule.coe_sum] at hg'
  change g 0 • (1 : End K V) + ∑ i, g i.succ • (x i : End K V) = 0 at hg'
  have h0 := congrArg τ hg'
  rw [map_add, map_sum, Finset.sum_eq_zero fun i _ => by
    rw [map_smul, hL.eq_zero _ (hW (x i).2), smul_zero], add_zero, map_smul, map_zero,
    smul_eq_mul] at h0
  have h1 := (mul_eq_zero.1 h0).resolve_right hL.one_ne_zero
  rw [h1, zero_smul, zero_add] at hg'
  exact Fin.cases h1 (Fintype.linearIndependent_iff.1 hx' _ hg')

omit [Module.Free K V] [Module.Finite K V] in
theorem IsRealForm.eq_zero_of_scalar (hL : IsRealForm τ L) {r : K} (h : τ (r • 1) = 0) :
    r = 0 := by
  rw [map_smul, smul_eq_mul] at h
  exact (mul_eq_zero.1 h).resolve_right hL.one_ne_zero

/-- The centralizer of a non-zero element has rank at most four. -/
theorem IsRealForm.finrank_centralizer_le_four (hL : IsRealForm τ L)
    (h3 : finrank K V = 3) {z : End K V} (hz : z ∈ L) (hz0 : z ≠ 0)
    (hW : W ≤ L) (hc : ∀ x ∈ W, x * z = z * x) : finrank R W ≤ 4 := by
  have h1 := finrank_lt_of_commute (s := {z}) hL hW (by simpa using hc)
  have h2 := finrank_commutant_le_five (C := commutant {z}) (p := z) h3
    (fun x hx => hx z rfl) fun d c hd hc => hz0 (by
      have h4 := congrArg τ hc
      rw [map_smul, hL.eq_zero z hz, smul_zero] at h4
      rw [hL.eq_zero_of_scalar h4.symm, zero_smul] at hc
      exact (smul_eq_zero.1 hc).resolve_left hd)
  omega

/-- The centralizer of a subspace of rank at least two has rank at most two. -/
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
  have h1 := finrank_lt_of_commute (s := P) hL hW hc
  have := finrank_commutant_le_three (C := commutant (P : Set (End K V))) h3 h2
    (fun y hy => hy _ (x 0).2) (fun y hy => hy _ (x 1).2) hi
  omega

/-- The centralizer of a subspace of rank at least three has rank at most one. -/
theorem IsRealForm.finrank_centralizer_le_one (hL : IsRealForm τ L)
    (h3 : finrank K V = 3) (h2 : (2 : K) ≠ 0) (hP : P ≤ L)
    (hP3 : 3 ≤ finrank R P) (hW : W ≤ L) (hc : ∀ x ∈ W, ∀ p ∈ P, x * p = p * x) :
    finrank R W ≤ 1 := by
  by_contra H
  have := hL.finrank_centralizer_le_two h3 h2 hW (by omega) hP
    fun p hp x hx => (hc x hx p hp).symm
  omega

end MathlibExt.ThreeSymmetric.Commutant
