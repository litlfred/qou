import CompactQuantumMetrics.FourDCalculus.Metric

set_option autoImplicit false

/-!
# Bicovariant bimodule connections on one-forms

`Ω¹ = A ⊗ V` with `v · u i j = ∑ k, u i k (v ◁ u k j)` and `d a = θ a - a θ`, `θ = cup`. A
bicovariant left connection sends left-invariant forms to left-invariant tensors, so it is a
colinear map `∇ : V → V ⊗ V`, extended by `∇ (a v) = d a ⊗ v + a ∇ v`. A bimodule connection has in
addition a morphism `S : V ⊗ V → V ⊗ V` with `∇ (v · a) = (∇ v) · a + S (v ⊗ d a)`. For `a = u i j`,
comparing the coefficients of `u i l`, this is the field `rule` of `IsConn`.

* `conn_iff`: `∇ v = θ ⊗ v - S (v ⊗ θ)` with `S = tau A B C D`, and every such pair occurs.
* `torsion_iff`: torsion-freeness is `B = C`, `A = [2]_q B - 1`.
-/

namespace QOU.FourDCalculus

open Finset QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "p" => ((q⁻¹ : Rˣ) : R)

/-- `v ⊗ w`. -/
def ten {I J : Type*} (v : I → R) (w : J → R) : I × J → R := fun x => v x.1 * w x.2

/-- `v ↦ θ ⊗ v`. -/
def thL : (V → R) →ₗ[R] (V × V → R) where
  toFun v := ten (cup q) v
  map_add' v w := by funext x; simp only [ten, Pi.add_apply]; ring
  map_smul' c v := by funext x; simp only [ten, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

/-- `v ↦ v ⊗ θ`. -/
def thR : (V → R) →ₗ[R] (V × V → R) where
  toFun v := ten v (cup q)
  map_add' v w := by funext x; simp only [ten, Pi.add_apply]; ring
  map_smul' c v := by funext x; simp only [ten, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem thL_apply (v : V → R) (x : V × V) : thL q v x = cup q x.1 * v x.2 := rfl
theorem thR_apply (v : V → R) (x : V × V) : thR q v x = v x.1 * cup q x.2 := rfl

/-- A bicovariant bimodule connection `nab` with generalised braiding `S`. -/
structure IsConn (nab : (V → R) →ₗ[R] (V × V → R)) (S : (V × V → R) →ₗ[R] (V × V → R)) :
    Prop where
  coact : IsColin q (coV q) (coVV q) nab
  braid : IsHom q (actVV q) (coVV q) (actVV q) (coVV q) S
  rule : ∀ i j v, nab (actV q i j v) + actVV q i j (thL q v) - thL q (actV q i j v) =
    actVV q i j (nab v) + S (actVV q i j (thR q v)) - S (thR q (actV q i j v))

/-- The connection `v ↦ θ ⊗ v - S (v ⊗ θ)`. -/
def conn (S : (V × V → R) →ₗ[R] (V × V → R)) : (V → R) →ₗ[R] (V × V → R) :=
  thL q - S ∘ₗ thR q

theorem conn_apply (S : (V × V → R) →ₗ[R] (V × V → R)) (v : V → R) :
    conn q S v = thL q v - S (thR q v) := rfl

variable {q}

omit q in
theorem IsColin.sub {q : Rˣ} {I J : Type*} [Fintype I] [Fintype J] [DecidableEq I]
    {U : Corep q I} {W : Corep q J} {S T : (I → R) →ₗ[R] (J → R)} (hS : IsColin q U W S)
    (hT : IsColin q U W T) : IsColin q U W (S - T) := by
  intro y x
  have hs : ∀ (a b : R) (z : OqSU2 R q), (a - b) • z = a • z - b • z := fun a b z => sub_smul a b z
  simp only [LinearMap.sub_apply, Pi.sub_apply, hs, Finset.sum_sub_distrib, hS y x, hT y x]

theorem cup_coact (a : P) : ∑ b : P, (cup q b : R) • coV q a b =
    (cup q a : R) • (1 : OqSU2 R q) := by
  obtain ⟨a, b⟩ := a
  rw [← cup_inv]
  simp [Fintype.sum_prod_type, cup, sub_eq_add_neg, add_comm, coV, coT]
  exact neg_smul (q : R) (u q a 𝟏 * u q b 𝟎)

theorem colin_thL : IsColin q (coV q) (coVV q) (thL (R := R) q) := by
  rintro ⟨a, b⟩ x
  have h : ∀ y : V, (sg y : V → R) b = if y = b then 1 else 0 := fun y => by simp [sg, eq_comm]
  simp only [thL_apply, h, mul_ite, mul_one, mul_zero, ite_smul, zero_smul, Finset.sum_ite_eq',
    Finset.mem_univ, if_true]
  rw [Fintype.sum_prod_type]
  have h2 : ∀ c : V, ∑ d : V, (cup q c * (sg x : V → R) d) • coVV q (a, b) (c, d) =
      ((cup q c : R) • coV q a c) * coV q b x := by
    intro c
    rw [Finset.sum_eq_single x]
    · simp [coVV, coT]
    · intro d _ hd; simp [sg_ne hd]
    · intro hx; exact absurd (Finset.mem_univ x) hx
  simp only [h2]
  rw [← Finset.sum_mul, cup_coact, smul_mul_assoc, one_mul]

theorem colin_thR : IsColin q (coV q) (coVV q) (thR (R := R) q) := by
  rintro ⟨a, b⟩ x
  have h : ∀ y : V, (sg y : V → R) a = if y = a then 1 else 0 := fun y => by simp [sg, eq_comm]
  simp only [thR_apply, h, ite_mul, one_mul, zero_mul, ite_smul, zero_smul, Finset.sum_ite_eq',
    Finset.mem_univ, if_true]
  rw [Fintype.sum_prod_type]
  rw [Finset.sum_eq_single x]
  · have h2 : ∀ d : V, ((sg x : V → R) x * cup q d) • coVV q (a, b) (x, d) =
        coV q a x * ((cup q d : R) • coV q b d) := by
      intro d; simp [coVV, coT]
    simp only [h2]
    rw [← Finset.mul_sum, cup_coact, mul_smul_comm, mul_one]
  · intro d _ hd; simp [sg_ne hd]
  · intro hx; exact absurd (Finset.mem_univ x) hx

theorem act11_V (v : V → R) (k : V) : actV q 𝟏 𝟏 v k =
    pw q ((if k.1 then 1 else 0) - (if k.2 then 1 else 0)) * v k := by
  obtain ⟨a, b⟩ := k
  cases a <;> cases b <;> simp [actV_apply, pw_zero, pw_one, pw_neg_one]

/-- There is no non-zero morphism `V → V ⊗ V`. -/
theorem hom_V_VV (hq : Generic q) {T : (V → R) →ₗ[R] (V × V → R)}
    (hT : IsHom q (actV q) (coV q) (actVV q) (coVV q) T) : T = 0 := by
  have key : ∀ x l, mid q p (T (sg x)) l = 0 := by
    intro x l
    have h1 : actV q 𝟏 𝟏 (sg x) =
        pw q ((if x.1 then 1 else 0) - (if x.2 then 1 else 0)) • (sg x : V → R) := by
      funext k; rw [act11_V]
      by_cases h : k = x
      · subst h; simp
      · simp [sg_ne h]
    have h2 := congrFun (congrArg (mid q p) (hT.act 𝟏 𝟏 (sg x))) l
    have h3 : actVV q 𝟏 𝟏 (T (sg x)) = actVV q 𝟏 𝟏 (mid q (q : R) (mid q p (T (sg x)))) := by
      rw [mid_mid]
    rw [h1, map_smul, map_smul, h3] at h2
    obtain ⟨a, b⟩ := l
    rw [frame_act11] at h2
    have h4 : Kop (q := q) (T (sg x)) = pw q (2 * ones x - 2) • T (sg x) := by
      funext y; have := hT.coact.weight weight_V weight_VV y x
      simp only [Kop, Pi.smul_apply, smul_eq_mul]; exact this.symm
    have h5 := congrFun (congrArg (mid q p) h4) (a, b)
    rw [mid_Kop, map_smul] at h5
    by_cases e : (((if x.1 then 1 else 0) - (if x.2 then 1 else 0) : ℤ)) = ones a - ones b
    · refine hq.eq_zero (m := 2 * ones x - 2)
        (n := (2 * ones a - 2) + (2 * ones b - 2)) ?_ h5.symm
      obtain ⟨x1, x2⟩ := x
      cases x1 <;> cases x2 <;> simp [ones] at e ⊢ <;> omega
    · exact hq.eq_zero e h2
  refine LinearMap.ext fun t => funext fun y => ?_
  rw [apply_sum]
  refine Finset.sum_eq_zero fun x _ => ?_
  have : T (sg x) = 0 := by
    rw [← mid_mid q (T (sg x)), show mid q p (T (sg x)) = 0 from funext (key x), map_zero]
  rw [this]; simp

theorem conn_isConn {S : (V × V → R) →ₗ[R] (V × V → R)}
    (hS : IsHom q (actVV q) (coVV q) (actVV q) (coVV q) S) : IsConn q (conn q S) S := by
  refine ⟨?_, hS, fun i j v => ?_⟩
  · exact colin_thL.sub (hS.coact.comp colin_thR)
  · simp only [conn_apply, map_sub, hS.act]; abel

/-- **Bicovariant bimodule connections.** They are the maps `v ↦ θ ⊗ v - S (v ⊗ θ)` with `S` in
the four-parameter family `tau`. -/
theorem conn_iff (hq : Generic q) (nab : (V → R) →ₗ[R] (V × V → R))
    (S : (V × V → R) →ₗ[R] (V × V → R)) :
    IsConn q nab S ↔ ∃ A B C D : R, S = tau q A B C D ∧ nab = conn q (tau q A B C D) := by
  constructor
  · intro h
    obtain ⟨A, B, C, D, hS⟩ := hom_VV hq h.braid
    refine ⟨A, B, C, D, hS, ?_⟩
    have h0 : IsHom q (actV q) (coV q) (actVV q) (coVV q) (nab - conn q S) := by
      refine ⟨fun i j v => ?_, h.coact.sub (conn_isConn h.braid).coact⟩
      have r1 := h.rule i j v
      have r2 := (conn_isConn h.braid).rule i j v
      simp only [LinearMap.sub_apply, map_sub]
      have e : ∀ a b c d f : V × V → R, ∀ a' d', a + b - c = d + f → a' + b - c = d' + f →
          a - a' = d - d' := by
        intro a b c d f a' d' h1 h2
        funext x
        have h1 := congrFun h1 x; have h2 := congrFun h2 x
        simp only [Pi.add_apply, Pi.sub_apply] at h1 h2 ⊢
        linear_combination h1 - h2
      exact e _ _ _ _ _ _ _ (by rw [r1, add_sub_assoc]) (by rw [r2, add_sub_assoc])
    have h1 := hom_V_VV hq h0
    rw [sub_eq_zero] at h1
    rw [h1, hS]
  · rintro ⟨A, B, C, D, rfl, rfl⟩
    exact conn_isConn (tau_hom q A B C D)

variable (q) in
/-- `∇` is torsion-free: `π (∇ v) = d v` in `Ω² = V ⊗ V / ker (σ - 1)`, where
`d v = θ ∧ v + v ∧ θ`. -/
def TorsionFree (nab : (V → R) →ₗ[R] (V × V → R)) : Prop :=
  ∀ v, sig q (nab v - (thL q v + thR q v)) = nab v - (thL q v + thR q v)

theorem torsion_iff (A B C D : R) : TorsionFree q (conn q (tau q A B C D)) ↔
    B = C ∧ A = (q + p) * B - 1 := by
  have h : (q : R) * p = 1 := q.mul_inv
  have e : ∀ v, conn q (tau q A B C D) v - (thL q v + thR q v) =
      -(tau q A B C D (thR q v) + thR q v) := by intro v; rw [conn_apply]; abel
  have e2 : TorsionFree q (conn q (tau q A B C D)) ↔
      ∀ v, pairs q 0 p (q : R) 1 (pairs q (A + 1) B C D (mid q p (thR q v))) = 0 := by
    refine forall_congr' fun v => ?_
    have e3 : pairs q (A + 1) B C D (mid q p (thR q v)) =
        mid q p (tau q A B C D (thR q v) + thR q v) := by
      simp only [tau, LinearMap.comp_apply, map_add, mid_mid']
      funext x; simp only [pairs_apply, Pi.add_apply]; ring
    rw [e, map_neg, neg_inj, sig_fix_iff, e3]
  rw [e2]
  constructor
  · intro ht
    have h1 := congrFun (ht (sg (𝟎, 𝟏))) ((𝟎, 𝟏), (𝟎, 𝟏))
    have h2 := congrFun (ht (sg (𝟎, 𝟎))) ((𝟎, 𝟏), (𝟎, 𝟎))
    simp [pairs_apply, mid_apply, thR_apply, cup, sg] at h1 h2
    constructor <;> grind
  · rintro ⟨rfl, rfl⟩ v
    funext ⟨⟨a, b⟩, ⟨c, d⟩⟩
    cases a <;> cases b <;> cases c <;> cases d <;>
      simp [pairs_apply, mid_apply, thR_apply, cup] <;> grind

end QOU.FourDCalculus
