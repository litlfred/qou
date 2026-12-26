/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Module.Projective
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dual.Lemmas
import BraidKnotOctonion.Topology.PL.Seifert.EdgeJump

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# At most `1 - χ` independent colourings

Let a link bound a connected surface in general position over the plane, and let `K` be a commutative domain. If the space of all colourings with
functions `ℤ → K` that vanish on one strand is a finite module, then its rank plus the numbers of triangles and of interior
vertices is at most the number of interior edges plus one (`Star.finrank_le`). For a surface with boundary this is `1 - χ`.

The reason: the differences at the interior edges have sum zero around each interior vertex, and a colouring for which they are a difference
of constants has a potential, so it agrees far to the right with a colouring that vanishes far to the left. A finite module
that is invariant under the shift contains no one-sided function apart from zero (`eq_zero_of_oneSided`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set MathlibExt.LinkDiagram Sheets Strands

/-! ## One-sided functions in a shift-invariant space -/

section Shift

variable {K V : Type*} [CommRing K]

/-- The shift by `n`. -/
def shiftBy (n : ℤ) : (V → ℤ → K) →ₗ[K] (V → ℤ → K) where
  toFun y v k := y v (k + n)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- **A finite shift-invariant module of functions over a domain contains no one-sided function** apart from zero. The translates of a
one-sided function `y ≠ 0` are linearly independent, as one sees at the first place where a translate is not `0`. -/
theorem eq_zero_of_oneSided [IsDomain K] (C : Submodule K (V → ℤ → K)) [Module.Finite K C] (hC : ∀ n : ℤ, ∀ y ∈ C, shiftBy n y ∈ C)
    {s : ℤ} (hs : s = 1 ∨ s = -1) {M : ℤ} {y : V → ℤ → K} (hy : y ∈ C) (h : ∀ v k, s * k < -M → y v k = 0) : y = 0 := by
  have hs2 : s * s = 1 := by rcases hs with rfl | rfl <;> norm_num
  by_contra hne
  -- the first place where `y` is not zero
  obtain ⟨m, ⟨v, k, hk, hv⟩, hm⟩ : ∃ m : ℤ, (∃ v k, s * k = m ∧ y v k ≠ 0) ∧ ∀ v k, s * k < m → y v k = 0 := by
    have hex : ∃ n : ℕ, ∃ v k, s * k = -M + n ∧ y v k ≠ 0 := by
      by_contra hno
      push_neg at hno
      refine hne (funext fun v => funext fun k => ?_)
      rcases lt_or_ge (s * k) (-M) with hk | hk
      · exact h v k hk
      · exact hno (s * k + M).toNat v k (by rw [Int.toNat_of_nonneg (by linarith)]; ring)
    obtain ⟨n, hn, hmin⟩ := wellFounded_lt.has_min {n : ℕ | ∃ v k, s * k = -M + n ∧ y v k ≠ 0} hex
    refine ⟨-M + n, hn, fun v k hk => ?_⟩
    rcases lt_or_ge (s * k) (-M) with h' | h'
    · exact h v k h'
    · by_contra hc
      have e : ((s * k + M).toNat : ℤ) = s * k + M := Int.toNat_of_nonneg (by linarith)
      exact hmin (s * k + M).toNat ⟨v, k, by rw [e]; ring, hc⟩ (by zify; linarith)
  let f : ℕ → C := fun i => ⟨shiftBy (-(s * i)) y, hC _ _ hy⟩
  have hf : LinearIndependent K f := by
    rw [linearIndependent_iff']
    intro t g hg
    by_contra hno
    push_neg at hno
    obtain ⟨i, ⟨hi, hgi⟩, hmin⟩ := wellFounded_lt.has_min {i : ℕ | i ∈ t ∧ g i ≠ 0} hno
    have h0 : ∑ j ∈ t, g j * y v (k + s * i + -(s * j)) = 0 := by
      have h1 := congrArg (fun z : C => z.1 v (k + s * i)) hg
      simp only [Submodule.coe_sum, Finset.sum_apply, Submodule.coe_smul, Pi.smul_apply, smul_eq_mul] at h1
      exact h1
    rw [Finset.sum_eq_single i] at h0
    · rw [add_neg_cancel_right] at h0
      exact mul_ne_zero hgi hv h0
    · intro j hj hji
      rcases lt_or_gt_of_ne hji with hlt | hgt
      · rw [not_not.1 fun hgj => hmin j ⟨hj, hgj⟩ hlt, zero_mul]
      · have hlt : (i : ℤ) < j := by exact_mod_cast hgt
        rw [hm v _ (by rw [show s * (k + s * i + -(s * j)) = s * k + s * s * (i - j) by ring, hs2]; linarith), mul_zero]
    · exact fun hn => absurd hi hn
  obtain ⟨w, hw⟩ := Module.Finite.fg_top (R := K) (M := C)
  haveI : Finite ℕ := hf.finite_of_le_span_finite _ (w : Set C) (by rw [hw]; exact le_top)
  exact not_finite ℕ

end Shift

variable {τ V X E Vi K : Type*} [CommRing K] {S : Sheets τ (V × Bool)} {σ : Equiv.Perm V} {a c : X → V} {ε : X → Bool}

/-- **The interior vertices** of the surface over the plane, with their incidence numbers. -/
structure Star (D : EdgeData S E) (Vi : Type*) [Fintype E] [DecidableEq τ] where
  /-- The incidence number of a vertex and an interior edge. -/
  inc : Vi → E → ℤ
  /-- The position. -/
  pt : Vi → ℝ × ℝ
  off : ∀ v f, pt v ∉ segment ℝ (S.t f) (S.h f)
  ends : ∀ v e, inc v e ≠ 0 → pt v = D.u e ∨ pt v = D.w e
  bal : ∀ v T, ∑ e, inc v e * ((if D.l e = T then 1 else 0) - if D.r e = T then 1 else 0) = 0

/-- The colourings that vanish on the strand `v₀`. -/
def Col (K : Type*) [CommRing K] (σ : Equiv.Perm V) (a c : X → V) (ε : X → Bool) (v₀ : V) : Submodule K (V → ℤ → K) where
  carrier := {y | IsCol σ a c ε y ∧ y v₀ = 0}
  zero_mem' := ⟨⟨fun _ _ => rfl, fun _ => rfl, fun _ _ _ => rfl, fun _ _ _ => rfl⟩, rfl⟩
  add_mem' := by
    rintro y z ⟨h, h0⟩ ⟨h', h0'⟩
    refine ⟨⟨fun v hv => ?_, fun x => ?_, fun x hx k => ?_, fun x hx k => ?_⟩, ?_⟩
    · simp only [Pi.add_apply, h.off v hv, h'.off v hv]
    · simp only [Pi.add_apply, h.top x, h'.top x]
    · simp only [Pi.add_apply]; linear_combination h.pos x hx k + h'.pos x hx k
    · simp only [Pi.add_apply]; linear_combination h.neg x hx k + h'.neg x hx k
    · simp only [Pi.add_apply, h0, h0', add_zero]
  smul_mem' := by
    rintro r y ⟨h, h0⟩
    refine ⟨⟨fun v hv => ?_, fun x => ?_, fun x hx k => ?_, fun x hx k => ?_⟩, ?_⟩
    · simp only [Pi.smul_apply, h.off v hv]
    · simp only [Pi.smul_apply, h.top x]
    · simp only [Pi.smul_apply, smul_eq_mul]; linear_combination r * h.pos x hx k
    · simp only [Pi.smul_apply, smul_eq_mul]; linear_combination r * h.neg x hx k
    · simp only [Pi.smul_apply, h0, smul_zero]

/-- Subtract the colour of one strand from all colours. -/
lemma IsCol.sub_const {F : Type*} [AddCommGroup F] {y : V → ℤ → F} (h : IsCol σ a c ε y) (z : ℤ → F) :
    IsCol σ a c ε fun v => y v - z := by
  refine ⟨fun v hv => ?_, fun x => ?_, fun x hx k => ?_, fun x hx k => ?_⟩
  · simp only [h.off v hv]
  · simp only [h.top x]
  · simp only [Pi.sub_apply, sub_sub_sub_cancel_right]; exact h.pos x hx k
  · simp only [Pi.sub_apply, sub_sub_sub_cancel_right]; exact h.neg x hx k

lemma IsCol.shift {y : V → ℤ → K} (h : IsCol σ a c ε y) (n : ℤ) : IsCol σ a c ε (shiftBy n y) := by
  refine ⟨fun v hv => ?_, fun x => ?_, fun x hx k => ?_, fun x hx k => ?_⟩
  · funext k; exact congrFun (h.off v hv) (k + n)
  · funext k; exact congrFun (h.top x) (k + n)
  · have := h.pos x hx (k + n)
    change y _ (k + n) - y _ (k + n) = y _ (k + 1 + n) - y _ (k + 1 + n)
    rw [this, add_right_comm]
  · have := h.neg x hx (k + n)
    change y _ (k + n) - y _ (k + n) = y _ (k + 1 + n) - y _ (k + 1 + n)
    rw [this, add_right_comm]

/-- **A colouring that agrees far to the right with a one-sided colouring is zero.** -/
lemma eq_zero_of_agree [IsDomain K] {v₀ : V} [Module.Finite K (Col K σ a c ε v₀)] {y y' : V → ℤ → K} (hy : y ∈ Col K σ a c ε v₀)
    (hy' : IsCol σ a c ε y') {M : ℤ} (h : ∀ v k, (k < -M → y' v k = 0) ∧ (M < k → y' v k = y v k)) : y = 0 := by
  have hC : ∀ n : ℤ, ∀ y ∈ Col K σ a c ε v₀, shiftBy n y ∈ Col K σ a c ε v₀ := fun n y hy =>
    ⟨hy.1.shift n, by funext k; exact congrFun hy.2 (k + n)⟩
  have h1 : (fun v => y' v - y' v₀) = 0 := by
    refine eq_zero_of_oneSided (Col K σ a c ε v₀) hC (Or.inl rfl) (M := M) ⟨hy'.sub_const _, by simp⟩ fun v k hk => ?_
    rw [one_mul] at hk
    simp only [Pi.sub_apply, (h v k).1 hk, (h v₀ k).1 hk, sub_zero]
  refine eq_zero_of_oneSided (Col K σ a c ε v₀) hC (Or.inr rfl) (M := M) hy fun v k hk => ?_
  have hk : M < k := by linarith
  have h2 := congrFun (congrFun h1 v) k
  simp only [Pi.sub_apply, Pi.zero_apply] at h2
  rw [(h v k).2 hk, (h v₀ k).2 hk, congrFun hy.2 k] at h2
  simpa using h2

namespace Star

variable (H : Strands S σ a c ε) [Fintype V] [Fintype τ] [DecidableEq τ] [Fintype E] {D : EdgeData S E} (P : Star D Vi)

omit [DecidableEq τ] [Fintype E] in
/-- The collected value is linear in the colouring. -/
lemma omega_smul_add [DecidableEq τ] (T : τ) (p q : ℝ × ℝ) (r : K) (y z : V → ℤ → K) :
    H.omega T (r • y + z) p q = r * H.omega T y p q + H.omega T z p q := by
  have hv : ∀ f, H.val T (r • y + z) f = r * H.val T y f + H.val T z f := fun f => by
    unfold val half
    split_ifs <;> simp
  unfold omega
  rw [mul_neg, ← neg_add, Finset.mul_sum, ← Finset.sum_add_distrib]
  congr 1
  refine Finset.sum_congr rfl fun f _ => ?_
  rw [hv, zsmul_eq_mul, zsmul_eq_mul, zsmul_eq_mul]; ring

/-- Balanced sums over the edges at a vertex. -/
lemma bal' (v : Vi) (g : τ → K) : ∑ e, (P.inc v e : K) * (g (D.l e) - g (D.r e)) = 0 := by
  have h1 : ∀ e, (P.inc v e : K) * (g (D.l e) - g (D.r e)) =
      ∑ T, ((P.inc v e * ((if D.l e = T then 1 else 0) - if D.r e = T then 1 else 0) : ℤ) : K) * g T := fun e => by
    push_cast
    simp only [mul_assoc, ← Finset.mul_sum, sub_mul, Finset.sum_sub_distrib, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, if_true]
  rw [Finset.sum_congr rfl fun e _ => h1 e, Finset.sum_comm]
  refine Finset.sum_eq_zero fun T _ => ?_
  rw [← Finset.sum_mul, ← Int.cast_sum, P.bal, Int.cast_zero, zero_mul]

variable {b : τ → ℝ × ℝ}

/-- **Around an interior vertex the differences have sum zero.** -/
lemma sum_kappa (hb : ∀ T, b T ∈ S.R T) {y : V → ℤ → K} (hy : IsCol σ a c ε y) {k : E → K}
    (hk : ∀ e, ∃ x ∈ openSegment ℝ (D.u e) (D.w e), x ∉ S.Z ∧ D.Val H b y e x (k e)) (v : Vi) : ∑ e, (P.inc v e : K) * k e = 0 := by
  obtain ⟨δ, hδ, hm⟩ := exists_margin_point (t := S.t) (h := S.h) univ (x := P.pt v)
    fun g _ => P.off v g
  have hfree : ∀ T, ∀ p ∈ Metric.ball (P.pt v) δ, ∀ q ∈ Metric.ball (P.pt v) δ, Free S.t S.h (Above S T) p q := fun T p hp q hq g _ =>
    Set.disjoint_left.2 fun w hw hw' => hm w ((convex_ball _ _).segment_subset hp hq hw) g (mem_univ _) hw'
  -- the value of each triangle near the vertex
  have ex : ∀ T, ∃ g : K, ∀ p ∈ Metric.ball (P.pt v) δ, p ∈ S.R T → H.omega T y (b T) p = g := fun T => by
    by_cases h : ∃ p ∈ Metric.ball (P.pt v) δ, p ∈ S.R T
    · obtain ⟨p, hp, hpR⟩ := h
      exact ⟨H.omega T y (b T) p, fun q hq hqR => by rw [H.omega_add hy (hb T) hpR hqR, H.omega_free (hfree T p hp q hq), add_zero]⟩
    · exact ⟨0, fun p hp hpR => absurd ⟨p, hp, hpR⟩ h⟩
  choose g hg using ex
  rw [← P.bal' v g]
  refine Finset.sum_congr rfl fun e _ => ?_
  by_cases h0 : P.inc v e = 0
  · rw [h0]; simp
  congr 1
  -- a point of the edge near the vertex
  obtain ⟨x, hx, hxe, hxZ⟩ : ∃ x ∈ Metric.ball (P.pt v) δ, x ∈ openSegment ℝ (D.u e) (D.w e) ∧ x ∉ S.Z := by
    have hcl : P.pt v ∈ closure (openSegment ℝ (D.u e) (D.w e)) := by
      rw [closure_openSegment]
      rcases P.ends v e h0 with h | h <;> rw [h]
      exacts [left_mem_segment ℝ _ _, right_mem_segment ℝ _ _]
    obtain ⟨z, hz, hze⟩ := Around.meets hcl (Around.ball _ hδ)
    obtain ⟨x, h1, -, -, h2, -, h3, -⟩ := D.exists_near e hze (around_of_isOpen Metric.isOpen_ball hz)
    exact ⟨x, h1, h2, h3⟩
  obtain ⟨x', hx', hxZ', hv⟩ := hk e
  obtain ⟨O, hO, hv⟩ := D.val_const H hy hb e hx' hxe hxZ' hxZ hv
  obtain ⟨c0, c1⟩ := D.mem_closure e x hxe
  have hO' := Around.inter hO (around_of_isOpen Metric.isOpen_ball hx)
  obtain ⟨p, hp, hpR⟩ := Around.meets c0 hO'
  obtain ⟨q, hq, hqR⟩ := Around.meets c1 hO'
  rw [← hv p hp.1 q hq.1 hpR hqR, EdgeData.diff, hg _ p hp.2 hpR, hg _ q hq.2 hqR]

include H in
/-- **At most `1 - χ` independent colourings.** -/
theorem finrank_le [IsDomain K] [Fintype Vi] [DecidableEq Vi] [DecidableEq E] (hb : ∀ T, b T ∈ S.R T) {v₀ : V} [Module.Finite K (Col K σ a c ε v₀)]
    (hsurj : ∀ g : Vi → K, ∃ k : E → K, ∀ v, ∑ e, (P.inc v e : K) * k e = g v)
    (hconn : ∀ h : τ → K, (∀ e, h (D.l e) = h (D.r e)) → ∀ T T', h T = h T') :
    Module.finrank K (Col K σ a c ε v₀) + Fintype.card τ + Fintype.card Vi ≤ Fintype.card E + 1 := by
  choose x hx hxZ p p' hval using fun e => D.exists_kappa (F := K) H hb e
  let κ : Col K σ a c ε v₀ →ₗ[K] (E → K) :=
    { toFun := fun y e => D.diff H b y.1 e (p e) (p' e)
      map_add' := fun y z => by
        funext e
        have := fun T q q' => omega_smul_add H T q q' (1 : K) y.1 z.1
        simp only [one_smul, one_mul] at this
        change D.diff H b (y.1 + z.1) e _ _ = D.diff H b y.1 e _ _ + D.diff H b z.1 e _ _
        simp only [EdgeData.diff, this]; ring
      map_smul' := fun r y => by
        funext e
        have h0 : ∀ T q q', H.omega T (0 : V → ℤ → K) q q' = 0 := fun T q q' => by
          have := omega_smul_add H T q q' (1 : K) 0 0
          rw [smul_zero, add_zero, one_mul] at this
          exact left_eq_add.1 this
        have := fun T q q' => omega_smul_add H T q q' r y.1 0
        simp only [add_zero, h0] at this
        change D.diff H b (r • y.1) e _ _ = r * D.diff H b y.1 e _ _
        simp only [EdgeData.diff, this]; ring }
  let d : (τ → K) →ₗ[K] (E → K) := LinearMap.funLeft K K D.l - LinearMap.funLeft K K D.r
  let δ : (E → K) →ₗ[K] (Vi → K) := LinearMap.pi fun v => ∑ e, (P.inc v e : K) • LinearMap.proj e
  have hδ : ∀ k v, δ k v = ∑ e, (P.inc v e : K) * k e := fun k v => by simp [δ]
  let Φ : (Col K σ a c ε v₀ × (τ → K)) →ₗ[K] (E → K) := κ.coprod d
  -- the image
  have h1 : LinearMap.range Φ ≤ LinearMap.ker δ := by
    rintro _ ⟨⟨y, h⟩, rfl⟩
    rw [LinearMap.mem_ker]
    funext v
    rw [hδ]
    change ∑ e, (P.inc v e : K) * (κ y e + (h (D.l e) - h (D.r e))) = 0
    simp only [mul_add, Finset.sum_add_distrib]
    rw [P.bal', add_zero]
    exact P.sum_kappa H hb y.2.1 (fun e => ⟨x e, hx e, hxZ e, hval e y.1 y.2.1⟩) v
  -- the kernel
  have h2 : Module.finrank K (LinearMap.ker Φ) ≤ 1 := by
    have hk : LinearMap.ker Φ ≤ Submodule.span K {((0 : Col K σ a c ε v₀), fun _ : τ => (1 : K))} := by
      rintro ⟨y, h⟩ hyh
      have hyh : ∀ e, κ y e = h (D.r e) - h (D.l e) := fun e => by
        have : κ y e + (h (D.l e) - h (D.r e)) = 0 := congrFun (LinearMap.mem_ker.1 hyh) e
        linear_combination this
      have hP := D.potential H y.2.1 hb h fun e => ⟨x e, hx e, hxZ e, by rw [← hyh e]; exact hval e y.1 y.2.1⟩
      obtain ⟨y', hy', M, hM⟩ := H.exists_oneSided y.2.1 hP
      have hy0 : y = 0 := Subtype.ext (eq_zero_of_agree y.2 hy' hM)
      subst hy0
      have hc := hconn h fun e => by have := hyh e; rw [map_zero] at this; exact (sub_eq_zero.1 this.symm).symm
      by_cases hτ : Nonempty τ
      · obtain ⟨T⟩ := hτ
        refine Submodule.mem_span_singleton.2 ⟨h T, Prod.ext (by simp) (funext fun T' => ?_)⟩
        change h T * 1 = h T'; rw [mul_one, hc T T']
      · refine Submodule.mem_span_singleton.2 ⟨0, Prod.ext (by simp) (funext fun T' => absurd ⟨T'⟩ hτ)⟩
    exact (Submodule.finrank_mono hk).trans ((finrank_span_le_card _).trans (by simp))
  -- the incidence map is onto
  have h3 : LinearMap.range δ = ⊤ := LinearMap.range_eq_top.2 fun g => (hsurj g).imp fun k hk => funext fun v => (hδ k v).trans (hk v)
  have h4 := Submodule.finrank_quotient_add_finrank (LinearMap.ker Φ)
  have h5 := Submodule.finrank_quotient_add_finrank (LinearMap.ker δ)
  rw [Φ.quotKerEquivRange.finrank_eq] at h4
  rw [δ.quotKerEquivRange.finrank_eq] at h5
  haveI : Module.Finite K (LinearMap.ker δ) := by
    obtain ⟨s, hs⟩ := Module.projective_lifting_property δ LinearMap.id (LinearMap.range_eq_top.1 h3)
    have hs' : ∀ g, δ (s g) = g := fun g => LinearMap.congr_fun hs g
    refine Module.Finite.of_surjective ((LinearMap.id - s ∘ₗ δ).codRestrict (LinearMap.ker δ) fun k => ?_) fun k => ⟨k.1, Subtype.ext ?_⟩
    · change k.1 - s (δ k.1) = k.1
      rw [LinearMap.mem_ker.1 k.2, map_zero, sub_zero]
    · change δ (k - s (δ k)) = 0
      rw [map_sub, hs', sub_self]
  have h6 := Submodule.finrank_mono h1
  rw [h3, finrank_top] at h5
  have h7 := Submodule.finrank_quotient_add_finrank (LinearMap.ker (LinearMap.fst K (Col K σ a c ε v₀) (τ → K)))
  rw [((LinearMap.fst K (Col K σ a c ε v₀) (τ → K)).quotKerEquivOfSurjective LinearMap.fst_surjective).finrank_eq, LinearMap.ker_fst,
    ← (LinearEquiv.ofInjective _ (LinearMap.inr_injective (R := K) (M := Col K σ a c ε v₀) (M₂ := τ → K))).finrank_eq] at h7
  simp only [Module.finrank_fintype_fun_eq_card] at h5 h7
  omega

end Star

end QOU.MathlibExt.PL
