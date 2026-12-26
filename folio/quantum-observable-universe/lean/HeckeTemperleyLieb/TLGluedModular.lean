/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import HeckeTemperleyLieb.TLGluedSMatrix
import MathlibExt.RibbonModular
import MathlibExt.RigidTensorDual

set_option autoImplicit false

/-!
# The Temperley–Lieb ribbon category at a root of unity is modular

`TLMonObj T hε` is the ribbon category of the Temperley–Lieb quotient by the trace radical, with
`δ = A² + A⁻²` and `ι² = -1`. Over any commutative ring, assume for some `k` that

* `[1], …, [k + 1]` are units and `[k + 2] = 0`,
* `(-A²)^{k+2} = -1`, and `2 (k + 2)` is a unit.

Then the objects `V_0 = 𝟙, V_1 = p_0, …, V_k = p_{k-1}` form a modular family in Turaev's sense
(`isModularFamily`). The steps are:

* `id_mem_factoring_all`: they dominate the category. Fusion with a strand moves the index by one,
  and `p_k` is the zero object because its trace is `[k + 2] = 0`, so fusion never leaves the list;
* `nonempty_dual`: each is its own dual. Fusion with a strand and its dual have the same summands,
  and a one-strand circle separates them;
* `sR_obj` and `sum_S`: the Hopf links form the matrix `S_{ij} = (-1)^{ij} [(i+1)(j+1)]`, and
  `(A² - A⁻²)² S² = -2 (k + 2)`.

`braiding_sq_ne`: the braiding of the generating object does not square to the identity.

The condition is on `-A²`, not on `A²`: the sign `(-1)^{ij}` in `S` is what changes one into the
other. `isModularFamily_of_isPrimitiveRoot` is the case of a domain in which `-A²` is a primitive
`2 (k + 2)`-th root of unity.

-- Ref: [turaev1994] Turaev, Quantum Invariants of Knots and 3-Manifolds, de Gruyter 1994, II.1.4, XII
-- Ref: [reshetikhin-turaev1991] Reshetikhin–Turaev, Invent. Math. 103 (1991)
-/

namespace QOU.HeckeTemperleyLieb.TLGluedBraided

open CategoryTheory MonoidalCategory
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLQuotientModular QOU.HeckeTemperleyLieb.TLNegligible
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLGluedMonoidal QOU.HeckeTemperleyLieb.TLZigzag
open MathlibExt.RibbonTrace

/-! ## The inverse of `S` -/

section Arithmetic

variable {K : Type*} [CommRing K]

/-- `(u - w) [n] = u^n - w^n`. -/
theorem sub_mul_qint {u w : K} (h : u * w = 1) (n : ℕ) :
    (u - w) * qint (u + w) n = u ^ n - w ^ n := by
  linear_combination qint_succ_right h n - qint_succ_left h n

/-- A half-period sum of a character and its inverse. -/
theorem sum_pow_add_inv (p : Kˣ) (ℓ : ℕ) (s : K) (h : ((p ^ ℓ : Kˣ) : K) = s)
    (h' : ((p⁻¹ ^ ℓ : Kˣ) : K) = s) (hp : IsUnit ((p : K) - 1)) :
    ∑ c ∈ Finset.range ℓ, (((p ^ c : Kˣ) : K) + ((p⁻¹ ^ c : Kˣ) : K)) = 1 - s := by
  apply hp.mul_left_cancel
  have h1 := mul_geom_sum (p : K) ℓ
  have h2 := mul_geom_sum ((p⁻¹ : Kˣ) : K) ℓ
  rw [← Units.val_pow_eq_pow_val, h] at h1
  rw [← Units.val_pow_eq_pow_val, h'] at h2
  have h3 : (p : K) * ((p⁻¹ : Kˣ) : K) = 1 := p.mul_inv
  simp only [Units.val_pow_eq_pow_val] at h1 h2 ⊢
  rw [Finset.sum_add_distrib]
  linear_combination h1 - (p : K) * h2 +
    (∑ c ∈ Finset.range ℓ, ((p⁻¹ : Kˣ) : K) ^ c) * h3

variable {u w : K} {k : ℕ}

/-- `u - w` is a unit: `2 (k + 2)` is a multiple of `u² - 1`, because the powers of `u²` over a full
period add up to `0`. -/
theorem isUnit_sub (h : u * w = 1) (h0 : qint (u + w) (k + 2) = 0)
    (hℓ : IsUnit (2 * ((k : K) + 2))) : IsUnit (u - w) := by
  have key : ∀ n, u ^ (n + 1) * qint (u + w) (n + 2) = ∑ i ∈ Finset.range (n + 2), (u ^ 2) ^ i := by
    intro n
    induction n with
    | zero => rw [qint_two]; simp [Finset.sum_range_succ]; linear_combination h
    | succ n ih =>
      rw [Finset.sum_range_succ, ← ih, qint_succ_left h (n + 2)]
      have h2 := qint_succ_right h (n + 2)
      have h1 := qint_succ_left h (n + 2)
      have h3 : u ^ (n + 1) * w ^ (n + 1) = 1 := by rw [← mul_pow, h, one_pow]
      linear_combination u ^ (n + 2) * (h2 - h1) + u ^ (n + 1) * qint (u + w) (n + 2) * h
  have hs := key k
  rw [h0, mul_zero] at hs
  have hdvd : (u ^ 2 - 1) ∣ ((k + 2 : ℕ) : K) := by
    have : ((k + 2 : ℕ) : K) = -∑ i ∈ Finset.range (k + 2), ((u ^ 2) ^ i - 1) := by
      rw [Finset.sum_sub_distrib, ← hs]; simp
    rw [this]
    refine (Finset.dvd_sum fun i _ => ?_).neg_right
    simpa using sub_dvd_pow_sub_pow (u ^ 2) 1 i
  have h2 : (u - w) ∣ (2 * ((k : K) + 2)) := by
    refine Dvd.dvd.mul_left (dvd_trans ⟨u, ?_⟩ (by simpa using hdvd)) 2
    linear_combination h
  exact isUnit_of_dvd_unit h2 hℓ

/-- For `z = -u`, the element `z ^ r - 1` is a unit when `0 < r < 2 (k + 2)`. -/
theorem isUnit_pow_sub_one (h : u * w = 1) (hU : ∀ j ≤ k, IsUnit (qint (u + w) (j + 1)))
    (h0 : qint (u + w) (k + 2) = 0) (hℓ : IsUnit (2 * ((k : K) + 2))) (z : Kˣ) (hzv : (z : K) = -u)
    (hzℓ : z ^ (k + 2) = -1) : ∀ r, 0 < r → r < 2 * (k + 2) → IsUnit (((z ^ r : Kˣ) : K) - 1) := by
  have hd := isUnit_sub h h0 hℓ
  have hsq : ∀ r, 0 < r → r < k + 2 → IsUnit (((z ^ (2 * r) : Kˣ) : K) - 1) := by
    intro r hr0 hr1
    obtain ⟨r, rfl⟩ : ∃ s, r = s + 1 := ⟨r - 1, by omega⟩
    have e : ((z ^ (2 * (r + 1)) : Kˣ) : K) - 1 =
        u ^ (r + 1) * ((u - w) * qint (u + w) (r + 1)) := by
      rw [sub_mul_qint h, Units.val_pow_eq_pow_val, hzv, pow_mul, neg_sq, mul_sub, ← mul_pow,
        ← mul_pow, h, one_pow, sq]
    rw [e]
    exact ((IsUnit.of_mul_eq_one (a := u) w h).pow _).mul (hd.mul (hU r (by omega)))
  have hdvd : ∀ r, IsUnit (((z ^ (2 * r) : Kˣ) : K) - 1) → IsUnit (((z ^ r : Kˣ) : K) - 1) := by
    intro r h
    refine isUnit_of_dvd_unit ⟨((z ^ r : Kˣ) : K) + 1, ?_⟩ h
    rw [mul_comm 2 r, pow_mul]; push_cast; ring
  intro r hr0 hr1
  rcases lt_trichotomy r (k + 2) with hlt | rfl | hgt
  · exact hdvd r (hsq r hr0 hlt)
  · rw [hzℓ]
    have : IsUnit (2 : K) := isUnit_of_mul_isUnit_left hℓ
    convert this.neg using 1
    push_cast; ring
  · refine hdvd r ?_
    have : z ^ (2 * r) = z ^ (2 * (r - (k + 2))) := by
      rw [show 2 * r = (k + 2) * 2 + 2 * (r - (k + 2)) by omega, pow_add, pow_mul, hzℓ]; simp
    rw [this]
    exact hsq _ (by omega) (by omega)

/-- **`S² = D²` over a commutative ring**: with `S_{ab} = (-1)^{(a-1)(b-1)} [a b]`,
`(u - w)² Σ_c S_{ac} S_{cb} = -2 (k + 2) δ_{ab}` for `1 ≤ a, b ≤ k + 1`. -/
theorem sum_S (h : u * w = 1) (hz : (-u) ^ (k + 2) = -1)
    (hU : ∀ j ≤ k, IsUnit (qint (u + w) (j + 1))) (h0 : qint (u + w) (k + 2) = 0)
    (hℓ : IsUnit (2 * ((k : K) + 2))) {i m : ℕ} (hi : i ≤ k) (hm : m ≤ k) :
    (u - w) ^ 2 * ∑ j ∈ Finset.range (k + 1), ((-1) ^ (i * j) * qint (u + w) ((i + 1) * (j + 1))) *
      ((-1) ^ (j * m) * qint (u + w) ((j + 1) * (m + 1))) =
      if i = m then -(2 * ((k : K) + 2)) else 0 := by
  -- the unit `z = -u`
  let z : Kˣ := ⟨-u, -w, by linear_combination h, by linear_combination h⟩
  have hzv : (z : K) = -u := rfl
  have hziv : ((z⁻¹ : Kˣ) : K) = -w := rfl
  have hzℓ : z ^ (k + 2) = -1 := Units.ext (by simpa using hz)
  have hr := isUnit_pow_sub_one h hU h0 hℓ z hzv hzℓ
  have hw : u ^ (i + 1) * w ^ (i + 1) = 1 := by rw [← mul_pow, h, one_pow]
  set p : Kˣ := z ^ (i + 1) * z ^ (m + 1) with hp
  set r : Kˣ := z ^ (i + 1) * (z ^ (m + 1))⁻¹ with hrdef
  have hn1 : ((-1 : Kˣ)⁻¹) = -1 := by simp
  -- each summand in terms of the characters `p` and `r`
  have hterm : ∀ j, (u - w) ^ 2 * (((-1) ^ (i * j) * qint (u + w) ((i + 1) * (j + 1))) *
      ((-1) ^ (j * m) * qint (u + w) ((j + 1) * (m + 1)))) = (-1) ^ (i + m) *
        ((((p ^ (j + 1) : Kˣ) : K) + ((p⁻¹ ^ (j + 1) : Kˣ) : K)) -
          (((r ^ (j + 1) : Kˣ) : K) + ((r⁻¹ ^ (j + 1) : Kˣ) : K))) := by
    intro j
    have e1 := sub_mul_qint h ((i + 1) * (j + 1))
    have e2 := sub_mul_qint h ((j + 1) * (m + 1))
    calc _ = (-1) ^ (i * j + j * m) * (((u - w) * qint (u + w) ((i + 1) * (j + 1))) *
          ((u - w) * qint (u + w) ((j + 1) * (m + 1)))) := by rw [pow_add]; ring
      _ = (-1) ^ (i * j + j * m) * ((u ^ ((i + 1) * (j + 1)) - w ^ ((i + 1) * (j + 1))) *
          (u ^ ((j + 1) * (m + 1)) - w ^ ((j + 1) * (m + 1)))) := by rw [e1, e2]
      _ = _ := by
        simp only [hp, hrdef, mul_inv, inv_inv, mul_pow, Units.val_mul, ← inv_pow,
          Units.val_pow_eq_pow_val, hzv, hziv, ← pow_mul]
        rw [neg_pow u ((i + 1) * (j + 1)), neg_pow u ((m + 1) * (j + 1)),
          neg_pow w ((i + 1) * (j + 1)), neg_pow w ((m + 1) * (j + 1)), mul_comm (m + 1) (j + 1)]
        have hsgn : (-1 : K) ^ (i * j + j * m) =
            (-1) ^ (i + m) * ((-1) ^ ((i + 1) * (j + 1)) * (-1) ^ ((j + 1) * (m + 1))) := by
          rw [← pow_add, ← pow_add, show i + m + ((i + 1) * (j + 1) + (j + 1) * (m + 1)) =
            i * j + j * m + 2 * (i + m + j + 1) by ring, pow_add _ (i * j + j * m), pow_mul _ 2,
            neg_one_sq, one_pow, mul_one]
        rw [hsgn]; ring
  rw [Finset.mul_sum, Finset.sum_congr rfl fun j _ => hterm j, ← Finset.mul_sum]
  have hshift : ∑ j ∈ Finset.range (k + 1),
      ((((p ^ (j + 1) : Kˣ) : K) + ((p⁻¹ ^ (j + 1) : Kˣ) : K)) -
        (((r ^ (j + 1) : Kˣ) : K) + ((r⁻¹ ^ (j + 1) : Kˣ) : K))) =
      ∑ c ∈ Finset.range (k + 2), (((p ^ c : Kˣ) : K) + ((p⁻¹ ^ c : Kˣ) : K)) -
        ∑ c ∈ Finset.range (k + 2), (((r ^ c : Kˣ) : K) + ((r⁻¹ ^ c : Kˣ) : K)) := by
    rw [← Finset.sum_sub_distrib, Finset.sum_range_succ' _ (k + 1)]
    simp
  rw [hshift]
  have hpl : p ^ (k + 2) = (-1) ^ (i + m) := by
    rw [hp, ← pow_add, ← pow_mul, mul_comm, pow_mul, hzℓ,
      show i + 1 + (m + 1) = i + m + 2 by ring, pow_add]; simp
  have hrl : r ^ (k + 2) = (-1) ^ (i + m) := by
    rw [hrdef, mul_pow, inv_pow, ← pow_mul, ← pow_mul, mul_comm (i + 1), mul_comm (m + 1), pow_mul,
      pow_mul, hzℓ, ← inv_pow, hn1, ← pow_add, show i + 1 + (m + 1) = i + m + 2 by ring, pow_add]
    simp
  have hinv : ∀ x : Kˣ, x ^ (k + 2) = (-1) ^ (i + m) → x⁻¹ ^ (k + 2) = (-1) ^ (i + m) := by
    intro x hx; rw [inv_pow, hx, ← inv_pow, hn1]
  have hG := sum_pow_add_inv p (k + 2) _ rfl (by rw [hinv p hpl, hpl])
    (by rw [hp, ← pow_add]; exact hr _ (by omega) (by omega))
  rw [hG]
  split_ifs with him
  · subst him
    have hr1 : r = 1 := mul_inv_cancel _
    have hs : (-1 : Kˣ) ^ (i + i) = 1 := by rw [← two_mul, pow_mul]; simp
    have hs' : (-1 : K) ^ (i + i) = 1 := by rw [← two_mul, pow_mul]; simp
    rw [hpl, hr1, hs, hs']
    simp
    ring
  · have hru : IsUnit ((r : K) - 1) := by
      rcases lt_or_gt_of_ne him with hlt | hgt
      · have e : r = (z ^ (m - i))⁻¹ := by
          rw [hrdef, show m + 1 = (m - i) + (i + 1) by omega, pow_add z (m - i), mul_inv_rev, ← mul_assoc,
            mul_inv_cancel, one_mul]
        have e' : (r : K) - 1 = -(((z ^ (m - i))⁻¹ : Kˣ) : K) * (((z ^ (m - i) : Kˣ) : K) - 1) := by
          rw [e]; linear_combination (z ^ (m - i)).inv_mul
        rw [e']
        exact (Units.isUnit _).neg.mul (hr _ (by omega) (by omega))
      · have e : r = z ^ (i - m) := by
          rw [hrdef, show i + 1 = (i - m) + (m + 1) by omega, pow_add z (i - m), mul_assoc, mul_inv_cancel,
            mul_one]
        rw [e]; exact hr _ (by omega) (by omega)
    rw [sum_pow_add_inv r (k + 2) _ rfl (by rw [hinv r hrl, hrl]) hru, hpl, hrl, sub_self, mul_zero]

end Arithmetic

/-! ## Duals and splittings -/

section Dual

variable {C : Type*} [Category C] [Preadditive C] [MonoidalCategory C] [MonoidalPreadditive C]
  [RightRigidCategory C]

theorem rightAdjointMate_add {X Y : C} (f g : X ⟶ Y) : (f + g)ᘁ = fᘁ + gᘁ := by
  simp [rightAdjointMate, MonoidalPreadditive.whiskerLeft_add, MonoidalPreadditive.add_whiskerRight,
    Preadditive.comp_add, Preadditive.add_comp]

/-- The dual of a direct sum is the direct sum of the duals. -/
theorem isSplit_dual {W P Q : C} (h : IsSplit W P Q) : IsSplit Wᘁ Pᘁ Qᘁ := by
  obtain ⟨i₁, r₁, i₂, r₂, h₁, h₂, hW⟩ := h
  refine ⟨r₁ᘁ, i₁ᘁ, r₂ᘁ, i₂ᘁ, ?_, ?_, ?_⟩
  · rw [← comp_rightAdjointMate, h₁, rightAdjointMate_id]
  · rw [← comp_rightAdjointMate, h₂, rightAdjointMate_id]
  · rw [← comp_rightAdjointMate, ← comp_rightAdjointMate, ← rightAdjointMate_add, hW,
      rightAdjointMate_id]

omit [MonoidalPreadditive C] in
/-- If there are no morphisms `Q ⟶ P`, there are none `Pᘁ ⟶ Qᘁ`. -/
theorem dual_hom_eq_zero {P Q : C} (h : ∀ f : Q ⟶ P, f = 0) (g : (Pᘁ : C) ⟶ (Qᘁ : C)) : g = 0 := by
  let e : ((Pᘁ : C) ⊗ 𝟙_ C ⟶ (Qᘁ : C)) ≃ (𝟙_ C ⊗ Q ⟶ P) :=
    (tensorLeftHomEquiv (𝟙_ C) P (Pᘁ) (Qᘁ)).trans (tensorRightHomEquiv (𝟙_ C) Q (Qᘁ) P).symm
  have h0 : ∀ f : 𝟙_ C ⊗ Q ⟶ P, f = 0 := fun f => by
    have := congrArg (fun x => (λ_ Q).hom ≫ x) (h ((λ_ Q).inv ≫ f))
    simpa using this
  have h1 : (ρ_ (Pᘁ : C)).hom ≫ g = 0 := e.injective ((h0 _).trans (h0 _).symm)
  have := congrArg (fun x => (ρ_ (Pᘁ : C)).inv ≫ x) h1
  simpa using this

end Dual

/-! ## The objects -/

section Objects

variable {K : Type*} [CommRing K] {δ ε : K} {T : MarkovTower δ ε} {hε : δ * ε = 1} {k : ℕ}

variable (T hε) in
/-- `V_0 = 𝟙` and `V_{m+1} = p_m`, the Jones–Wenzl object on `m + 1` strands. The last one,
`V_{k+1} = p_k`, is defined too; it is the zero object when `[k + 2] = 0`. -/
noncomputable def obj (hU : ∀ j ≤ k, IsUnit (qint δ (j + 1))) : (i : ℕ) → i ≤ k + 1 → TLMonObj T hε
  | 0, _ => 𝟙_ _
  | m + 1, h => jwM T hε m fun j hj => hU j (by omega)

variable (hU : ∀ j ≤ k, IsUnit (qint δ (j + 1)))

theorem obj_one (h : 1 ≤ k + 1) : obj T hε hU 1 h = strand T hε :=
  jwM_zero fun j hj => hU j (by omega)

/-- **Fusion with a strand**: `V_{m+1} ⊗ V ≅ V_{m+2} ⊕ V_m`. -/
theorem isSplit_obj : ∀ (m : ℕ) (h : m + 2 ≤ k + 1),
    IsSplit (obj T hε hU (m + 1) (by omega) ⊗ strand T hε) (obj T hε hU (m + 2) h)
      (obj T hε hU m (by omega))
  | 0, h => isSplit_jw_zero (fun j hj => hU j (by omega)) fun j hj => hU j (by omega)
  | m + 1, h => isSplit_jw_succ m (fun j hj => hU j (by omega)) (fun j hj => hU j (by omega))
      fun j hj => hU j (by omega)

/-- `V_{k+1}` is the zero object when `[k + 2] = 0`: `p_k` lies in the trace radical. -/
theorem id_obj_last (h0 : qint δ (k + 2) = 0) : 𝟙 (obj T hε hU (k + 1) le_rfl) = 0 := by
  apply TLMonHom.ext
  show glE T hε k (jw δ k) = 0
  have hS : ∀ m ≤ k, JWSpec δ m := fun m hm => jw_spec_of_isUnit δ m fun j hj => hU j (by omega)
  have hneg : ((jw δ k : TLFin K δ k) : Q T k) = ((0 : TLFin K δ k) : Q T k) := by
    rw [RingCon.coe_zero, coe_eq_zero_iff]
    intro y
    have hp := KaroubiTLJW.jw_idem k hU
    calc T.τ k (jw δ k * y) = T.τ k (jw δ k * (jw δ k * y)) := by rw [← mul_assoc, hp]
      _ = T.τ k (jw δ k * y * jw δ k) := T.tr_comm _ _ _
      _ = 0 := by
        rw [KaroubiTLJW.jw_mul_mul_jw k hU, map_smul, tau_jw_of_isUnit T hε k hU hS, h0, zero_mul,
          smul_zero]
  rw [(glE_eq_iff k _ _).2 hneg]
  have := glE_smul (T := T) (hε := hε) k 0 0
  rwa [zero_smul, zero_smul] at this

/-- Every endomorphism of the unit is a scalar. -/
theorem end_unit (f : 𝟙_ (TLMonObj T hε) ⟶ 𝟙_ (TLMonObj T hε)) : ∃ c : K, f = c • 𝟙 _ := by
  have hδ : IsUnit δ := IsUnit.of_mul_eq_one (a := δ) ε hε
  have hv := vacTL_idem hδ
  have hall : ∀ x : TLFin K δ 1, ∃ a b : K, x = a • 1 + b • vacTL δ := by
    intro x
    have hx : x ∈ Algebra.adjoin K (Set.range (e K δ adjFin)) := by
      rw [adjoin_e_eq_top]; trivial
    induction hx using Algebra.adjoin_induction with
    | mem x hx =>
      obtain ⟨i, rfl⟩ := hx
      refine ⟨0, δ, ?_⟩
      have hg : gen δ 1 0 = e K δ adjFin (Fin.last 0) := gen_of_lt (by norm_num)
      rw [Subsingleton.elim i (Fin.last 0), zero_smul, zero_add, vacTL, smul_smul,
        Ring.mul_inverse_cancel _ hδ, one_smul, hg]
    | algebraMap r => exact ⟨r, 0, by rw [zero_smul, add_zero, Algebra.algebraMap_eq_smul_one]⟩
    | add x y _ _ hx hy =>
      obtain ⟨a, b, rfl⟩ := hx
      obtain ⟨c, d, rfl⟩ := hy
      exact ⟨a + c, b + d, by module⟩
    | mul x y _ _ hx hy =>
      obtain ⟨a, b, rfl⟩ := hx
      obtain ⟨c, d, rfl⟩ := hy
      refine ⟨a * c, a * d + b * c + b * d, ?_⟩
      simp only [mul_add, add_mul, smul_mul_smul_comm, one_mul, mul_one, hv]
      module
  obtain ⟨x, hx⟩ := exists_glE 1 f.f
  obtain ⟨a, b, rfl⟩ := hall x
  refine ⟨a + b, TLMonHom.ext ?_⟩
  have h : glE T hε 1 (vacTL δ) ≫ f.f ≫ glE T hε 1 (vacTL δ) = f.f := f.comm
  rw [smul_f, id_f, ← h, hx]; erw [glE_comp, glE_comp]
  have : vacTL δ * (a • 1 + b • vacTL δ) * vacTL δ = (a + b) • vacTL δ := by
    simp only [mul_add, add_mul, smul_mul_assoc, mul_smul_comm, mul_one, hv]; module
  rw [this, glE_smul]
  rfl

/-- **Every `V_i` has exactly the scalars as endomorphisms.** -/
theorem end_obj (i : ℕ) (hi : i ≤ k) :
    Function.Bijective fun r : K => r • 𝟙 (obj T hε hU i (by omega)) := by
  rcases i with _ | m
  · refine ⟨unit_scalar_injective, fun f => ?_⟩
    obtain ⟨c, hc⟩ := end_unit f
    exact ⟨c, hc.symm⟩
  · have hg : ∀ j ≤ m, IsUnit (qint δ (j + 1)) := fun j hj => hU j (by omega)
    refine ⟨corner_scalar_injective m _ (KaroubiTLJW.jw_idem m hg) ?_, fun f => ?_⟩
    · rw [tau_jw_of_isUnit T hε m hg fun l hl => jw_spec_of_isUnit δ l fun j hj => hU j (by omega)]
      exact (hU (m + 1) hi).mul ((IsUnit.of_mul_eq_one (a := ε) δ (by rw [mul_comm, hε])).pow _)
    · obtain ⟨c, hc⟩ := end_jw m hg f
      exact ⟨c, hc.symm⟩

/-- **The family dominates the category.** Every object is a retract of a tensor power of the strand,
and fusing with a strand keeps the index at most `k + 1`, where the object is zero. -/
theorem id_mem_factoring_all (h0 : qint δ (k + 2) = 0) (X : TLMonObj T hε) :
    𝟙 X ∈ MathlibExt.factoring (fun i : Fin (k + 1) => obj T hε hU i (by omega)) X := by
  set V := fun i : Fin (k + 1) => obj T hε hU i (by omega) with hV
  have hobj : ∀ (i : ℕ) (hi : i ≤ k + 1), 𝟙 (obj T hε hU i hi) ∈ MathlibExt.factoring V (obj T hε hU i hi) := by
    intro i hi
    rcases Nat.lt_or_ge i (k + 1) with h | h
    · exact MathlibExt.id_mem_factoring (V := V) ⟨i, h⟩
    · obtain rfl : i = k + 1 := by omega
      rw [id_obj_last hU h0]; exact (MathlibExt.factoring V _).zero_mem
  have hstr : 𝟙 (strand T hε) ∈ MathlibExt.factoring V (strand T hε) := by
    have := hobj 1 (by omega)
    rwa [obj_one] at this
  have hfus : ∀ i, 𝟙 (V i ⊗ strand T hε) ∈ MathlibExt.factoring V (V i ⊗ strand T hε) := by
    rintro ⟨i, hi⟩
    rcases i with _ | m
    · exact MathlibExt.id_mem_factoring_of_retract hstr (λ_ (strand T hε)).hom (λ_ (strand T hε)).inv
        (λ_ (strand T hε)).hom_inv_id
    · exact MathlibExt.id_mem_factoring_of_split (isSplit_obj hU m (by omega)) (hobj _ _) (hobj _ _)
  have hpow : ∀ n, 𝟙 (Vpow T hε n) ∈ MathlibExt.factoring V (Vpow T hε n) := by
    intro n
    induction n with
    | zero => exact hstr
    | succ n ih => exact MathlibExt.id_mem_factoring_tensor hfus ih
  exact MathlibExt.id_mem_factoring_of_retract (hpow _) (retI X) (retR X) (retI_retR X)

variable {A ι : K} (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (hι : ι ^ 2 = -1)
include hA hδ hι

/-- The dimension of `V_i` is `[i + 1]`. -/
theorem dimR_obj (i : ℕ) (hi : i ≤ k + 1) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    dimR (obj T hε hU i hi) = qint δ (i + 1) • 𝟙 (𝟙_ (TLMonObj T hε)) := by
  rcases i with _ | m
  · rw [zero_add, qint_one, one_smul]; exact dimR_unit hA hδ hι
  · exact dimR_jw hA hδ hι m fun j hj => hU j (by omega)

/-- A one-strand circle around `V_i` is the scalar `(-1)^i (A^{2(i+1)} + A^{-2(i+1)})`. -/
theorem openHopf_obj_strand (i : ℕ) (hi : i ≤ k) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    openHopf (obj T hε hU i (by omega)) (strand T hε) = circ A i • 𝟙 _ := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  rcases i with _ | m
  · obtain ⟨c, hc⟩ := end_unit (openHopf (𝟙_ (TLMonObj T hε)) (strand T hε))
    have h1 := sR_eq_smul_dimR hc
    have h2 := sR_eq_smul_dimR (R := K) (X := strand T hε) (Y := 𝟙_ _) (s := 1)
      (by rw [openHopf_unit, one_smul])
    rw [sR_comm, h2, dimR_strand hA hδ hι, dimR_unit hA hδ hι, one_smul] at h1
    have h3 : δ = c := unit_scalar_injective h1
    have h4 : circ A 0 = c := by rw [← h3, circ, zero_add, pow_zero, one_mul, pow_one, pow_one, ← hδ]
    rw [h4]; exact hc
  · exact openHopf_strand hA hδ hι m (fun j hj => hU j (by omega)) fun j hj => hU j (by omega)

/-- **The `S`-matrix**: `sR(V_i, V_j) = (-1)^{ij} [(i + 1)(j + 1)]`. -/
theorem sR_obj (i j : ℕ) (hi : i ≤ k) (hj : j ≤ k) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    sR (obj T hε hU i (by omega)) (obj T hε hU j (by omega)) =
      ((-1) ^ (i * j) * qint δ ((i + 1) * (j + 1))) • 𝟙 (𝟙_ (TLMonObj T hε)) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  have hz : ∀ (i : ℕ) (hi : i ≤ k), sR (obj T hε hU i (by omega)) (𝟙_ (TLMonObj T hε)) =
      qint δ (i + 1) • 𝟙 (𝟙_ (TLMonObj T hε)) := by
    intro i hi
    rw [sR_eq_smul_dimR (R := K) (s := 1) (by rw [openHopf_unit, one_smul]), one_smul,
      dimR_obj hU hA hδ hι]
  rcases j with _ | m
  · rw [mul_zero, pow_zero, one_mul, zero_add, mul_one]; exact hz i hi
  rcases i with _ | n
  · rw [zero_mul, pow_zero, one_mul, zero_add, one_mul, sR_comm]; exact hz (m + 1) hj
  · exact sR_jw_jw hA hδ hι n m (fun l hl => hU l (by omega)) (fun l hl => hU l (by omega))
      fun l hl => hU l (by omega)

/-- **`V_{m+2}` and `V_m` have no morphisms between them.** A one-strand circle acts on them by
scalars whose difference is `±(A² - A⁻²)² [m + 2]`. -/
theorem hom_obj_eq_zero (hd : IsUnit (A ^ 2 - Ring.inverse A ^ 2)) (m : ℕ) (hm : m + 2 ≤ k) :
    (∀ f : obj T hε hU (m + 2) (by omega) ⟶ obj T hε hU m (by omega), f = 0) ∧
      ∀ f : obj T hε hU m (by omega) ⟶ obj T hε hU (m + 2) (by omega), f = 0 := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  have huw : A ^ 2 * Ring.inverse A ^ 2 = 1 := by
    rw [← mul_pow, Ring.mul_inverse_cancel A hA, one_pow]
  have h1 := openHopf_obj_strand (T := T) (hε := hε) hU hA hδ hι (m + 2) hm
  have h2 := openHopf_obj_strand (T := T) (hε := hε) hU hA hδ hι m (by omega)
  have hu : IsUnit (circ A (m + 2) - circ A m) := by
    have e : circ A (m + 2) - circ A m =
        (-1) ^ m * ((A ^ 2 - Ring.inverse A ^ 2) *
          ((A ^ 2 - Ring.inverse A ^ 2) * qint δ (m + 2))) := by
      rw [hδ, sub_mul_qint huw]
      simp only [circ]
      generalize A ^ 2 = u at huw
      generalize Ring.inverse A ^ 2 = w at huw
      linear_combination (-1) ^ m * (u ^ (m + 1) + w ^ (m + 1)) * huw
    rw [e]
    exact ((isUnit_one.neg).pow m).mul (hd.mul (hd.mul (hU (m + 1) (by omega))))
  exact ⟨hom_eq_zero_of_openHopf h1 h2 hu,
    hom_eq_zero_of_openHopf h2 h1 (by rw [← neg_sub]; exact hu.neg)⟩

/-- **Each `V_i` is isomorphic to its dual**, if there are no morphisms between `V_{m+2}` and
`V_m`. -/
theorem nonempty_dual_of_hom (hz : ∀ (m : ℕ) (hm : m + 2 ≤ k),
    (∀ f : obj T hε hU (m + 2) (by omega) ⟶ obj T hε hU m (by omega), f = 0) ∧
      ∀ f : obj T hε hU m (by omega) ⟶ obj T hε hU (m + 2) (by omega), f = 0) :
    ∀ (i : ℕ) (hi : i ≤ k), Nonempty (obj T hε hU i (by omega) ≅ (obj T hε hU i (by omega))ᘁ) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  have hs : strand T hε ≅ (strand T hε)ᘁ := rightDualIso strandPairing HasRightDual.exact
  intro i
  induction i using Nat.twoStepInduction with
  | zero => 
    exact fun _ => ⟨@rightDualIso _ _ _ (𝟙_ (TLMonObj T hε)) (𝟙_ (TLMonObj T hε)) _ exactPairingUnit
      (RightRigidCategory.rightDual (𝟙_ (TLMonObj T hε))).exact⟩
  | one => intro hi; rw [obj_one]; exact ⟨hs⟩
  | more m ih0 ih1 =>
    intro hi
    obtain ⟨e0⟩ := ih0 (by omega)
    obtain ⟨e1⟩ := ih1 (by omega)
    have hz := hz m hi
    have h := isSplit_obj (T := T) (hε := hε) hU m (by omega)
    have h' : IsSplit (obj T hε hU (m + 1) (by omega) ⊗ strand T hε)
        ((obj T hε hU (m + 2) (by omega))ᘁ) ((obj T hε hU m (by omega))ᘁ) :=
      (isSplit_dual h).congr (MathlibExt.tensorRightDualIso _ _ ≪≫ (hs.symm ⊗ᵢ e1.symm) ≪≫ β_ _ _)
        (Iso.refl _) (Iso.refl _)
    refine h.cancel h' (fun f => ?_) fun f => ?_
    · have := hz.1 (f ≫ e0.inv)
      rw [← Category.comp_id f, ← e0.inv_hom_id, ← Category.assoc, this, Limits.zero_comp]
    · have := dual_hom_eq_zero hz.2 (f ≫ e0.hom)
      rw [← Category.comp_id f, ← e0.hom_inv_id, ← Category.assoc, this, Limits.zero_comp]

/-- **Each `V_i` is isomorphic to its dual.** -/
theorem nonempty_dual (hd : IsUnit (A ^ 2 - Ring.inverse A ^ 2)) (i : ℕ) (hi : i ≤ k) :
    Nonempty (obj T hε hU i (by omega) ≅ (obj T hε hU i (by omega))ᘁ) :=
  nonempty_dual_of_hom hU hA hδ hι (hom_obj_eq_zero hU hA hδ hι hd) i hi

/-- **The Temperley–Lieb ribbon category is modular**, over any commutative ring in which
`[1], …, [k + 1]` and `2 (k + 2)` are units, `[k + 2] = 0` and `(-A²)^{k+2} = -1`. -/
theorem isModularFamily (h0 : qint δ (k + 2) = 0) (hz : (-A ^ 2) ^ (k + 2) = -1)
    (hℓ : IsUnit (2 * ((k : K) + 2))) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.IsModularFamily K fun i : Fin (k + 1) => obj T hε hU i (by omega) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  have huw : A ^ 2 * Ring.inverse A ^ 2 = 1 := by
    rw [← mul_pow, Ring.mul_inverse_cancel A hA, one_pow]
  have hd : IsUnit (A ^ 2 - Ring.inverse A ^ 2) := isUnit_sub huw (hδ ▸ h0) hℓ
  refine ⟨fun i => end_obj hU i (by omega), ⟨0, ⟨Iso.refl _⟩⟩,
    fun i => ⟨i, nonempty_dual hU hA hδ hι hd i (by omega)⟩, id_mem_factoring_all hU h0,
    fun i j => (-1) ^ ((i : ℕ) * j) * qint δ ((i + 1) * (j + 1)),
    fun i j => Ring.inverse (-(2 * ((k : K) + 2))) * ((A ^ 2 - Ring.inverse A ^ 2) ^ 2 *
      ((-1) ^ ((i : ℕ) * j) * qint δ ((i + 1) * (j + 1)))),
    fun i j => sR_obj hU hA hδ hι i j (by omega) (by omega), fun i m => ?_⟩
  have h := sum_S huw hz (hδ ▸ hU) (hδ ▸ h0) hℓ (i := i) (m := m) (by omega) (by omega)
  rw [← hδ] at h
  calc _ = Ring.inverse (-(2 * ((k : K) + 2))) * ((A ^ 2 - Ring.inverse A ^ 2) ^ 2 *
        ∑ j ∈ Finset.range (k + 1), ((-1) ^ ((i : ℕ) * j) * qint δ ((i + 1) * (j + 1))) *
          ((-1) ^ (j * (m : ℕ)) * qint δ ((j + 1) * (m + 1)))) := by
        rw [Finset.mul_sum, Finset.mul_sum, Finset.sum_range]
        exact Finset.sum_congr rfl fun j _ => by ring
    _ = _ := by
        rw [h]
        by_cases him : i = m
        · rw [if_pos him, if_pos (congrArg _ him), Ring.inverse_mul_cancel _ hℓ.neg]
        · rw [if_neg him, if_neg fun e => him (Fin.ext e), mul_zero]

include hU in
/-- **The braiding of the generating object does not square to the identity.** If it did, a strand
circle around a strand would be the dimension `[2]`, so `z² + z⁻² = z + z⁻¹` for `z = -A²`; but
`z² (z² + z⁻² - z - z⁻¹) = (z³ - 1)(z - 1)` is a unit. -/
theorem braiding_sq_ne [Nontrivial K] (hk : 1 ≤ k) (h0 : qint δ (k + 2) = 0)
    (hz : (-A ^ 2) ^ (k + 2) = -1) (hℓ : IsUnit (2 * ((k : K) + 2))) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    (β_ (strand T hε) (strand T hε)).hom ≫ (β_ (strand T hε) (strand T hε)).hom ≠ 𝟙 _ := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  intro hsq
  have huw : A ^ 2 * Ring.inverse A ^ 2 = 1 := by
    rw [← mul_pow, Ring.mul_inverse_cancel A hA, one_pow]
  have h1 := sR_eq_smul_dimR (openHopf_obj_strand (T := T) (hε := hε) hU hA hδ hι 1 hk)
  rw [obj_one] at h1
  have h2 : sR (strand T hε) (strand T hε) = dimR (strand T hε ⊗ strand T hε) := congrArg trR hsq
  rw [h2, dimR_tensor, dimR_strand hA hδ hι, Linear.smul_comp, Category.id_comp, smul_smul,
    smul_smul] at h1
  have h3 : circ A 1 = δ :=
    ((IsUnit.of_mul_eq_one (a := δ) ε hε).mul_right_cancel (unit_scalar_injective h1)).symm
  let z : Kˣ := ⟨-A ^ 2, -Ring.inverse A ^ 2, by linear_combination huw, by linear_combination huw⟩
  have hzℓ : z ^ (k + 2) = -1 := Units.ext (by simpa using hz)
  have hr := isUnit_pow_sub_one huw (hδ ▸ hU) (hδ ▸ h0) hℓ z rfl hzℓ
  have hu := (hr 3 (by omega) (by omega)).mul (hr 1 (by omega) (by omega))
  refine hu.ne_zero ?_
  rw [Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val]
  show ((-A ^ 2) ^ 3 - 1) * ((-A ^ 2) ^ 1 - 1) = 0
  have key : ∀ u w : K, u * w = 1 → -(u ^ 2 + w ^ 2) = u + w → ((-u) ^ 3 - 1) * ((-u) ^ 1 - 1) = 0 :=
    fun u w h h' => by linear_combination -u ^ 2 * h' - (u * w + 1 + u) * h
  refine key _ _ huw ?_
  rw [← hδ, ← h3, circ]
  ring

include hU in
/-- The category is modular in the sense of Turaev, II.1.4. -/
theorem isModularCategory (h0 : qint δ (k + 2) = 0) (hz : (-A ^ 2) ^ (k + 2) = -1)
    (hℓ : IsUnit (2 * ((k : K) + 2))) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    MathlibExt.IsModularCategory K (TLMonObj T hε) :=
  ⟨k + 1, _, isModularFamily hU hA hδ hι h0 hz hℓ⟩

end Objects

end QOU.HeckeTemperleyLieb.TLGluedBraided
