import CompactQuantumMetrics.FourDCalculus.Action
import CompactQuantumMetrics.FourDCalculus.Braiding

set_option autoImplicit false

/-!
# The central metric and the Ricci lift

* `metric_iff`: the central bi-invariant metrics on `V` are the multiples of one form `capcap`.
* `lift_iff`: a Ricci lift `Ω² → Ω¹ ⊗ Ω¹` exists exactly when `[2]_q = q + q⁻¹` is a unit, and it
  is then unique.
-/

namespace QOU.FourDCalculus

open Finset QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "p" => ((q⁻¹ : Rˣ) : R)

/-- A central bi-invariant metric: the left-invariant part of a morphism of bicovariant bimodules
from `V ⊗ V` to the trivial bimodule. -/
structure IsMetric (g : (V × V → R) →ₗ[R] R) : Prop where
  act : ∀ i j t, g (actVV q i j t) = if i = j then g t else 0
  coact : ∀ x, ∑ x', g (sg x') • coVV q x' x = g (sg x) • (1 : OqSU2 R q)

/-- `cap ⊗ cap` in the separated frame. -/
def capcap : (V × V → R) →ₗ[R] R where
  toFun t := (mid q p t ((𝟏, 𝟎), (𝟏, 𝟎)) - p * mid q p t ((𝟎, 𝟏), (𝟏, 𝟎))) -
    p * (mid q p t ((𝟏, 𝟎), (𝟎, 𝟏)) - p * mid q p t ((𝟎, 𝟏), (𝟎, 𝟏)))
  map_add' s t := by simp only [map_add, Pi.add_apply]; ring
  map_smul' c t := by simp only [map_smul, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem capcap_apply (t : V × V → R) : capcap q t =
    (mid q p t ((𝟏, 𝟎), (𝟏, 𝟎)) - p * mid q p t ((𝟎, 𝟏), (𝟏, 𝟎))) -
      p * (mid q p t ((𝟏, 𝟎), (𝟎, 𝟏)) - p * mid q p t ((𝟎, 𝟏), (𝟎, 𝟏))) := rfl

/-- `cup ⊗ cup` in the separated frame. -/
def cc : P × P → R := fun x => cup q x.1 * cup q x.2

/-- The invariant element of `V ⊗ V`. -/
def ginv : V × V → R := mid q (q : R) (cc q)

theorem ginv_entry : ginv q ((𝟎, 𝟎), (𝟏, 𝟏)) = (1 : R) := by
  simp [ginv, cc, mid_apply, cup]

theorem tau_rank_one (t : V × V → R) : tau q 0 0 0 1 t = capcap q t • ginv q := by
  have : pairs q (0 : R) 0 0 1 (mid q p t) = capcap q t • cc q := by
    funext x; simp only [pairs_apply, capcap_apply, cc, Pi.smul_apply, smul_eq_mul]; ring
  rw [tau, LinearMap.comp_apply, LinearMap.comp_apply, this, map_smul, ginv]

theorem ginv_act (i j : E) : actVV q i j (ginv q) = if i = j then ginv q else (0 : V × V → R) := by
  have h : (q : R) * p = 1 := q.mul_inv
  have h1 : frameAct q i j (cc q) = if i = j then cc q else (0 : P × P → R) := by
    funext ⟨⟨a1, a2⟩, ⟨b1, b2⟩⟩
    cases i <;> cases j <;> cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;>
      simp [frameAct, cc, cup, Fr, Er, ones, pw_zero]
  have h2 := congrArg (mid q (q : R)) (frame_act q i j (cc q))
  rw [mid_mid, h1] at h2
  rw [ginv, h2]
  split_ifs <;> simp

theorem ginv_coact (y : V × V) :
    ∑ y', (ginv q y' : R) • coVV q y y' = (ginv q y : R) • (1 : OqSU2 R q) := by
  have hcup : ∀ a : P, ∑ b : P, (cup q b : R) • (u q a.1 b.1 * u q a.2 b.2) =
      (cup q a : R) • (1 : OqSU2 R q) := by
    rintro ⟨a, b⟩
    rw [← cup_inv]
    simp [Fintype.sum_prod_type, cup, sub_eq_add_neg, add_comm]
    exact neg_smul (q : R) (u q a 𝟏 * u q b 𝟎)
  have hcc : ∀ z : V × V, ∑ y', (cc q y' : R) • coVV q z y' =
      (cc q z : R) • (1 : OqSU2 R q) := by
    rintro ⟨a, b⟩
    calc ∑ y', (cc q y' : R) • coVV q (a, b) y'
        = (∑ c : P, (cup q c : R) • (u q a.1 c.1 * u q a.2 c.2)) *
          ∑ d : P, (cup q d : R) • (u q b.1 d.1 * u q b.2 d.2) := by
          rw [Fintype.sum_prod_type, Finset.sum_mul_sum]
          refine Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun d _ => ?_
          simp only [cc, coVV, coV, coT, smul_mul_smul_comm]
      _ = _ := by rw [hcup, hcup, smul_mul_smul_comm, one_mul, cc]
  have hm := colin_mid (q := q) (q : R) y
  have e : ∀ y', (ginv q y' : R) = ∑ x, cc q x * mid q (q : R) (sg x) y' := fun y' =>
    apply_sum _ _ _
  simp only [e, Finset.sum_smul, mul_smul]
  rw [Finset.sum_comm]
  simp only [← Finset.smul_sum, ← hm]
  simp only [Finset.smul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun x' _ => ?_
  have := congrArg (mid q (q : R) (sg x') y • ·) (hcc x')
  simp only [Finset.smul_sum] at this
  rw [smul_comm (cc q x') (mid q (q : R) (sg x') y), ← this]
  exact Finset.sum_congr rfl fun z _ => smul_comm _ _ _

theorem capcap_metric : IsMetric q (capcap (R := R) q) := by
  constructor
  · intro i j t
    have h := congrFun (tau_act q 0 0 0 1 i j t) ((𝟎, 𝟎), (𝟏, 𝟏))
    rw [tau_rank_one, tau_rank_one, map_smul, ginv_act] at h
    split_ifs at h ⊢ <;> simpa [ginv_entry] using h
  · intro x
    have h := colin_tau (q := q) 0 0 0 1 ((𝟎, 𝟎), (𝟏, 𝟏)) x
    simp only [tau_rank_one, Pi.smul_apply, smul_eq_mul, mul_smul] at h
    rw [← Finset.smul_sum, ginv_coact, ginv_entry, one_smul] at h
    simpa only [one_smul] using h

theorem capcap_ginv : capcap q (ginv q) = (q + p) ^ 2 := by
  have h : (q : R) * p = 1 := q.mul_inv
  simp only [capcap_apply, ginv, mid_mid', cc, cup]; grind

variable {q}

theorem IsMetric.smul {g : (V × V → R) →ₗ[R] R} (hg : IsMetric q g) (c : R) :
    IsMetric q (c • g) := by
  constructor
  · intro i j t; simp only [LinearMap.smul_apply, hg.act]; split_ifs <;> simp
  · intro x
    simp only [LinearMap.smul_apply, smul_eq_mul, mul_smul, ← Finset.smul_sum, hg.coact]

theorem IsMetric.hom {g : (V × V → R) →ₗ[R] R} (hg : IsMetric q g) :
    IsHom q (actVV q) (coVV q) (actVV q) (coVV q) (g.smulRight (ginv q)) := by
  constructor
  · intro i j t
    simp only [LinearMap.smulRight_apply, map_smul, hg.act, ginv_act]
    split_ifs <;> simp
  · intro y x
    simp only [LinearMap.smulRight_apply, Pi.smul_apply, smul_eq_mul, mul_smul]
    rw [← Finset.smul_sum, ginv_coact]
    have := congrArg (ginv q y • ·) (hg.coact x)
    simp only [Finset.smul_sum] at this
    rw [smul_comm, ← this]
    exact Finset.sum_congr rfl fun z _ => smul_comm _ _ _

/-- **The central bi-invariant metric is unique up to scale.** -/
theorem metric_iff (hq : Generic q) (g : (V × V → R) →ₗ[R] R) :
    IsMetric q g ↔ ∃ c : R, g = c • capcap q := by
  constructor
  · intro hg
    obtain ⟨A, B, C, D, h⟩ := hom_VV hq hg.hom
    have key : ∀ t x, g t * cc q x = pairs q A B C D (mid q p t) x := by
      intro t x
      have h1 := congrFun (congrArg (mid q p) (LinearMap.congr_fun h t)) x
      simpa [tau, ginv, mid_mid'] using h1
    have hA := key (mid q (q : R) (sg ((𝟎, 𝟎), (𝟎, 𝟎)))) ((𝟎, 𝟎), (𝟎, 𝟎))
    have hB := key (mid q (q : R) (sg ((𝟏, 𝟎), (𝟎, 𝟎)))) ((𝟎, 𝟏), (𝟎, 𝟎))
    have hC := key (mid q (q : R) (sg ((𝟎, 𝟎), (𝟏, 𝟎)))) ((𝟎, 𝟎), (𝟎, 𝟏))
    rw [mid_mid'] at hA hB hC
    simp [pairs_apply, cc, cup, sg] at hA hB hC
    refine ⟨D, LinearMap.ext fun t => ?_⟩
    have := key t ((𝟎, 𝟏), (𝟎, 𝟏))
    simp [pairs_apply, cc, cup, ← hA, ← hB, ← hC] at this
    rw [this, LinearMap.smul_apply, capcap_apply, smul_eq_mul]
  · rintro ⟨c, rfl⟩; exact (capcap_metric q).smul c

/-! ### The Ricci lift -/

variable (q) in
/-- Composition in the four-parameter family: `e = cup cap` satisfies `e² = -[2]_q e`. -/
theorem pairs_comp (A B C D A' B' C' D' : R) (s : P × P → R) :
    pairs q A B C D (pairs q A' B' C' D' s) = pairs q (A * A')
      (A * B' + B * A' - (q + p) * (B * B')) (A * C' + C * A' - (q + p) * (C * C'))
      (A * D' + D * A' + B * C' + C * B' - (q + p) * (B * D' + D * B' + C * D' + D * C') +
        (q + p) ^ 2 * (D * D')) s := by
  have h : (p : R) * q = 1 := q.inv_mul
  funext x
  simp only [pairs_apply, cup]
  grind

variable (q) in
theorem sig_sub (t : V × V → R) :
    sig q t - t = mid q (q : R) (pairs q 0 p (q : R) 1 (mid q p t)) := by
  have : pairs q 1 p (q : R) 1 (mid q p t) = mid q p t + pairs q 0 p (q : R) 1 (mid q p t) := by
    funext x; simp only [pairs_apply, Pi.add_apply]; ring
  rw [sig_eq, tau, LinearMap.comp_apply, LinearMap.comp_apply, this, map_add, mid_mid]
  abel

variable (q) in
theorem sig_fix_iff (t : V × V → R) :
    sig q t = t ↔ pairs q 0 p (q : R) 1 (mid q p t) = 0 := by
  rw [← sub_eq_zero, sig_sub]
  constructor
  · intro h; have := congrArg (mid q p) h; rwa [mid_mid', map_zero] at this
  · intro h; rw [h, map_zero]

/-- `T` is `i ∘ π`, where `π : V ⊗ V → Ω² = V ⊗ V / ker (σ - 1)` is the projection and
`i : Ω² → V ⊗ V` is a morphism of bicovariant bimodules with `π ∘ i = 1`. -/
structure IsLift (q : Rˣ) (T : (V × V → R) →ₗ[R] (V × V → R)) : Prop where
  hom : IsHom q (actVV q) (coVV q) (actVV q) (coVV q) T
  kills : ∀ t, sig q t = t → T t = 0
  section' : ∀ t, sig q (T t - t) = T t - t

/-- **The Ricci lift**: it exists exactly when `[2]_q` is a unit, and it is then unique. -/
theorem lift_iff (hq : Generic q) (T : (V × V → R) →ₗ[R] (V × V → R)) :
    IsLift q T ↔ ∃ e : R, (q + p) * e = 1 ∧ T = tau q 0 (-e) (-e) (-(2 * e ^ 2)) := by
  have h : (q : R) * p = 1 := q.mul_inv
  constructor
  · rintro ⟨hh, hk, hs⟩
    obtain ⟨A, B, C, D, rfl⟩ := hom_VV hq hh
    have fk : ∀ s, pairs q 0 p (q : R) 1 s = 0 → pairs q A B C D s = 0 := by
      intro s hs0
      have := congrArg (mid q p) (hk (mid q (q : R) s) ((sig_fix_iff q _).2 (by rwa [mid_mid'])))
      simpa [tau, mid_mid'] using this
    have fs : ∀ s, pairs q 0 p (q : R) 1 (pairs q A B C D s - s) = 0 := by
      intro s
      have := (sig_fix_iff q _).1 (hs (mid q (q : R) s))
      simpa [tau, mid_mid'] using this
    have hA : A = 0 := by
      have := congrFun (fk (sg ((𝟎, 𝟎), (𝟎, 𝟎))) (by
        funext x; simp [pairs_apply, sg])) ((𝟎, 𝟎), (𝟎, 𝟎))
      simpa [pairs_apply, sg, cup] using this
    subst hA
    have hB := congrFun (fs (sg ((𝟏, 𝟎), (𝟎, 𝟎)))) ((𝟎, 𝟏), (𝟎, 𝟎))
    have hC := congrFun (fs (sg ((𝟎, 𝟎), (𝟏, 𝟎)))) ((𝟎, 𝟎), (𝟎, 𝟏))
    have hD := congrFun (fk (cc q) (by
      funext ⟨⟨a, b⟩, ⟨c, d⟩⟩
      cases a <;> cases b <;> cases c <;> cases d <;> simp [pairs_apply, cc, cup] <;> grind))
      ((𝟎, 𝟏), (𝟎, 𝟏))
    simp [pairs_apply, sg, cup, cc] at hB hC hD
    have hB' : (q + p) * -B = 1 := by grind
    have hC' : (q + p) * -C = 1 := by grind
    have hBC : C = B := by linear_combination B * hC' - C * hB'
    subst hBC
    refine ⟨-C, hB', ?_⟩
    have : D = -(2 * (-C) ^ 2) := by grind
    rw [this, neg_neg]
  · rintro ⟨e, he, rfl⟩
    refine ⟨tau_hom q _ _ _ _, ?_, ?_⟩
    · intro t ht
      rw [sig_fix_iff] at ht
      have : pairs q 0 (-e) (-e) (-(2 * e ^ 2)) (mid q p t) = 0 := by
        have e1 := congrArg (pairs q 0 (e ^ 2 * q) (e ^ 2 * p) 0) ht
        rw [map_zero, pairs_comp] at e1
        rw [← e1]
        congr 2 <;> grind
      rw [tau, LinearMap.comp_apply, LinearMap.comp_apply, this, map_zero]
    · intro t
      have e1 : mid q p (tau q 0 (-e) (-e) (-(2 * e ^ 2)) t - t) =
          pairs q (-1) (-e) (-e) (-(2 * e ^ 2)) (mid q p t) := by
        rw [map_sub, tau, LinearMap.comp_apply, LinearMap.comp_apply, mid_mid']
        funext x; simp only [pairs_apply, Pi.sub_apply]; ring
      have e2 : ∀ s, pairs q (0 : R) 0 0 0 s = 0 := by intro s; funext x; simp [pairs_apply]
      rw [sig_fix_iff, e1, pairs_comp, ← e2 (mid q p t)]
      congr 2 <;> grind

/-- There is exactly one Ricci lift when `[2]_q` is a unit, and none otherwise. -/
theorem lift_existsUnique_iff (hq : Generic q) :
    (∃! T, IsLift q T) ↔ IsUnit ((q : R) + p) := by
  constructor
  · rintro ⟨T, hT, -⟩
    obtain ⟨e, he, -⟩ := (lift_iff hq T).1 hT
    exact isUnit_iff_exists_inv.2 ⟨e, he⟩
  · rintro ⟨w, hw⟩
    have he : (q + p) * ((w⁻¹ : Rˣ) : R) = 1 := by rw [← hw]; exact w.mul_inv
    refine ⟨_, (lift_iff hq _).2 ⟨_, he, rfl⟩, fun T hT => ?_⟩
    obtain ⟨e', he', rfl⟩ := (lift_iff hq T).1 hT
    have : e' = ((w⁻¹ : Rˣ) : R) := by
      linear_combination ((w⁻¹ : Rˣ) : R) * he' - e' * he
    rw [this]

end QOU.FourDCalculus
