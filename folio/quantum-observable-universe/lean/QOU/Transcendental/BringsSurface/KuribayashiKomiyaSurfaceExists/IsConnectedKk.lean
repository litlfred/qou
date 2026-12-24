/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.BringsSurface.KuribayashiKomiyaSurfaceExists.FinrankTangentKk
import QOU.MathlibExt.ProjectiveZeros.FiniteSets
import QOU.Transcendental.MathlibExt.ProjectiveZeros.EqEmptyOfQuotient
import QOU.Transcendental.MathlibExt.ProjectiveZeros.ExistsSignChange
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Topology.Connected.Clopen

set_option autoImplicit false

/-!
# Kuribayashi–Komiya quartics: `isConnected_kk`


Archimedean step: T3 `isConnected_kk`
-/

open MvPolynomial Topology ContDiff

namespace KuribayashiKomiya

open ProjectiveZeros QOU.BringsSurface.ReyesCaroccaWeierstrass

/-- **The quartic is connected.**

*Proof.* Let `s` be an open and closed part, not empty.
1. The part `s` has a point with `y = 0`. Otherwise `x / y` is holomorphic on `s` with finite fibres.
2. The change of sign of `y` keeps the points with `y = 0`, so by 1 it maps `s` to `s`.
3. Let `r² + t r + 1 = 0`. The conic `X² + Y² + Z² + t (XY + YZ + ZX) = 0` has at `[0 : r : 1]` the tangent line `M = 0`. The part `s` has a
point over `[0 : r : 1]`. Otherwise `x² / M` is holomorphic on `s` with finite fibres.
4. The points over `[0 : r : 1]` differ by the sign of `y`, so by 2 they are all in `s`. Hence by 3 the complement of `s` is empty. ∎ -/
theorem isConnected_kk {t : ℂ} (ht : KKAdmissible t) : IsConnected (zeros (Set.range (kkFamily t))) := by
  have hP := kkFamily_homogeneous t
  have hs : ∀ v : Fin 3 → ℂ, v ≠ 0 → (∀ j, eval v (kkFamily t j) = 0) → Module.finrank ℂ (tangent (kkFamily t) v) ≤ 2 :=
    fun v => finrank_tangent_kk ht
  have hrep : ∀ (x : zeros (Set.range (kkFamily t))) v, v ≠ 0 → x.1 = proj v →
      v 0 ^ 4 + v 1 ^ 4 + v 2 ^ 4 + t * (v 0 ^ 2 * v 1 ^ 2 + v 1 ^ 2 * v 2 ^ 2 + v 2 ^ 2 * v 0 ^ 2) = 0 := fun x v hv hx => by
    obtain ⟨l, hl⟩ := exists_ne_zero x
    have h1 := (aff_spec (Set.forall_mem_range.2 hP) hl).1
    have h2 := isZero_smul (Set.forall_mem_range.2 hP) h1 (v l) _ ⟨0, rfl⟩
    rw [← (aff_of_proj hl hv hx).2] at h2
    exact (eval_kkQuartic t v).symm.trans h2
  -- step 1
  have st1 : ∀ s : Set (zeros (Set.range (kkFamily t))), IsClopen s → s.Nonempty → ∃ x ∈ s, ∃ v, v ≠ 0 ∧ x.1 = proj v ∧ v 1 = 0 := by
    intro s hs1 hne
    by_contra hcon
    push_neg at hcon
    refine hne.ne_empty (eq_empty_of_quotient (m := 1) hP hs hs1 (d := 1) (N := X 0) (D := X 1) (isHomogeneous_X ℂ _) (isHomogeneous_X ℂ _)
      (fun x hx v h0 hv => by simpa using hcon x hx v h0 hv) fun c => ?_)
    refine (finite_of_quotients 1 (F := ![{c}, {1}, {T | T ^ 4 + t * (1 + c ^ 2) * T ^ 2 + (1 + c ^ 4 + t * c ^ 2) = 0}])
      (fun j => ?_)).subset ?_
    · fin_cases j
      · exact Set.finite_singleton _
      · exact Set.finite_singleton _
      · exact finite_quartic _ _
    · rintro x ⟨hx, v, h0, hv, h⟩
      have h1 := hcon x hx v h0 hv
      have h2 := hrep x v h0 hv
      have h' : v 0 = c * v 1 := by simpa using h
      refine ⟨v, h0, hv, h1, fun j => ?_⟩
      fin_cases j
      · change v 0 / v 1 = c
        rw [h', mul_div_cancel_right₀ _ h1]
      · exact div_self h1
      · change (v 2 / v 1) ^ 4 + t * (1 + c ^ 2) * (v 2 / v 1) ^ 2 + (1 + c ^ 4 + t * c ^ 2) = 0
        rw [h'] at h2
        field_simp
        linear_combination h2
  -- step 2
  obtain ⟨σ, hσ, hσ'⟩ := exists_sign_change (I := Set.range (kkFamily t)) (ε := ![1, -1, 1]) (fun i => by fin_cases i <;> simp)
    (fun v hv => Set.forall_mem_range.2 fun j => by
      have := hv _ ⟨j, rfl⟩
      change eval _ (kkQuartic t) = 0 at this ⊢
      rw [eval_kkQuartic] at this ⊢
      change (1 * v 0) ^ 4 + (-1 * v 1) ^ 4 + (1 * v 2) ^ 4 +
        t * ((1 * v 0) ^ 2 * (-1 * v 1) ^ 2 + (-1 * v 1) ^ 2 * (1 * v 2) ^ 2 + (1 * v 2) ^ 2 * (1 * v 0) ^ 2) = 0
      linear_combination this)
  have st2 : ∀ s : Set (zeros (Set.range (kkFamily t))), IsClopen s → ∀ x ∈ s, σ x ∈ s := by
    intro s hs1 x hx
    by_contra hcon
    obtain ⟨y, hy, v, h0, hv, h1⟩ := st1 (s ∩ (σ ⁻¹' s)ᶜ) (hs1.inter (hs1.preimage hσ).compl) ⟨x, hx, hcon⟩
    refine hy.2 ?_
    have : σ y = y := Subtype.ext (by
      rw [hσ' y v h0 hv, hv]
      refine congrArg proj (funext fun i => ?_)
      fin_cases i <;> simp [h1])
    change σ y ∈ s
    rw [this]; exact hy.1
  -- step 3
  obtain ⟨r, hr⟩ : ∃ r : ℂ, r ^ 2 + t * r + 1 = 0 := by
    obtain ⟨d, hd⟩ := IsAlgClosed.exists_pow_nat_eq (t ^ 2 - 4) two_pos
    exact ⟨(d - t) / 2, by linear_combination hd / 4⟩
  obtain ⟨r0, r1, hK⟩ := const_ne_zero ht hr
  have r2 : r + 1 ≠ 0 := fun h => ht.2.1 (by linear_combination -hr + (r - 1 + t) * h)
  have st3 : ∀ s : Set (zeros (Set.range (kkFamily t))), IsClopen s → s.Nonempty →
      ∃ x ∈ s, ∃ v, v ≠ 0 ∧ x.1 = proj v ∧ v 0 = 0 ∧ v 1 ^ 2 = r * v 2 ^ 2 := by
    intro s hs1 hne
    by_contra hcon
    push_neg at hcon
    have hsq : ∀ i : Fin 3, (X i ^ 2 : MvPolynomial (Fin 3) ℂ).IsHomogeneous 2 := fun i => by simpa using (isHomogeneous_X ℂ i).pow 2
    have hC : ∀ (c : ℂ) {p : MvPolynomial (Fin 3) ℂ}, p.IsHomogeneous 2 → (C c * p).IsHomogeneous 2 := fun c p hp => by
      simpa using (isHomogeneous_C _ c).mul hp
    have hM : ∀ x ∈ s, ∀ v, v ≠ 0 → x.1 = proj v → (r - 1) * (v 1 ^ 2 - r * v 2 ^ 2) - (r ^ 2 + 1) * v 0 ^ 2 ≠ 0 := fun x hx v h0 hv h => by
      obtain ⟨h1, h2⟩ := tangent_line ht hr (by linear_combination hrep x v h0 hv) h
      exact hcon x hx v h0 hv (pow_eq_zero_iff two_ne_zero |>.1 h1) h2
    refine hne.ne_empty (eq_empty_of_quotient (m := 1) hP hs hs1 (d := 2) (N := X 0 ^ 2)
      (D := C (r - 1) * (X 1 ^ 2 - C r * X 2 ^ 2) - C (r ^ 2 + 1) * X 0 ^ 2) (hsq 0)
      ((hC _ ((hsq 1).sub (hC _ (hsq 2)))).sub (hC _ (hsq 0))) (fun x hx v h0 hv => by simpa using hM x hx v h0 hv) fun c => ?_)
    refine (finite_of_squares (δ := (r - 1) * (1 - r ^ 2)) (mul_ne_zero r1 fun h => ?_)
      ![(r - 1) * (1 - r ^ 2) * c,
        1 + (r ^ 2 + 1) * c + r * (((r ^ 2 + 1) ^ 2 + r * (r - 1) ^ 2) * c ^ 2 + (r ^ 2 + 1) * c),
        r * (1 + (r ^ 2 + 1) * c) + (((r ^ 2 + 1) ^ 2 + r * (r - 1) ^ 2) * c ^ 2 + (r ^ 2 + 1) * c)]).subset ?_
    · exact mul_ne_zero r1 r2 (by linear_combination -h)
    · rintro x ⟨hx, v, h0, hv, h⟩
      have h1 := hM x hx v h0 hv
      have h2 := hrep x v h0 hv
      have h' : v 0 ^ 2 = c * ((r - 1) * (v 1 ^ 2 - r * v 2 ^ 2) - (r ^ 2 + 1) * v 0 ^ 2) := by simpa using h
      obtain ⟨m, hm⟩ : ∃ m, m = (r - 1) * (v 1 ^ 2 - r * v 2 ^ 2) - (r ^ 2 + 1) * v 0 ^ 2 := ⟨_, rfl⟩
      rw [← hm] at h' h1
      have h3 : (r - 1) * (r * v 1 ^ 2 - v 2 ^ 2) + (r ^ 2 + 1) * v 0 ^ 2 = -((r ^ 2 + 1) ^ 2 + r * (r - 1) ^ 2) * c ^ 2 * m := by
        refine mul_right_cancel₀ h1 ?_
        have h4 : ((r ^ 2 + 1) ^ 2 + r * (r - 1) ^ 2) * (v 0 ^ 2) ^ 2 =
            -((r - 1) * (r * v 1 ^ 2 - v 2 ^ 2) + (r ^ 2 + 1) * v 0 ^ 2) * m := by
          rw [hm]
          linear_combination (r - 1) ^ 2 * r * h2 -
            (r - 1) ^ 2 * (v 0 ^ 2 * v 1 ^ 2 + v 1 ^ 2 * v 2 ^ 2 + v 2 ^ 2 * v 0 ^ 2) * hr
        rw [h'] at h4 ⊢
        linear_combination h4
      refine ⟨v, m, h0, hv, fun j => ?_⟩
      fin_cases j
      · change (r - 1) * (1 - r ^ 2) * v 0 ^ 2 = m * ((r - 1) * (1 - r ^ 2) * c)
        rw [h']; ring
      · change (r - 1) * (1 - r ^ 2) * v 1 ^ 2 = m * (1 + (r ^ 2 + 1) * c + r * (((r ^ 2 + 1) ^ 2 + r * (r - 1) ^ 2) * c ^ 2 + (r ^ 2 + 1) * c))
        linear_combination -hm - r * h3 + ((r ^ 2 + 1) + r * (r ^ 2 + 1)) * h'
      · change (r - 1) * (1 - r ^ 2) * v 2 ^ 2 = m * (r * (1 + (r ^ 2 + 1) * c) + (((r ^ 2 + 1) ^ 2 + r * (r - 1) ^ 2) * c ^ 2 + (r ^ 2 + 1) * c))
        linear_combination -r * hm - h3 + (r * (r ^ 2 + 1) + (r ^ 2 + 1)) * h'
  -- step 4
  have st4 : ∀ s : Set (zeros (Set.range (kkFamily t))), IsClopen s → s.Nonempty → sᶜ.Nonempty → False := by
    intro s hs1 h1 h2
    obtain ⟨x, hx, v, v0, hv, a0, a1⟩ := st3 s hs1 h1
    obtain ⟨y, hy, w, w0, hw, b0, b1⟩ := st3 sᶜ hs1.compl h2
    have a2 : v 2 ≠ 0 := fun h => v0 (funext fun i => by
      have : v 1 = 0 := pow_eq_zero_iff two_ne_zero |>.1 (by rw [a1, h]; ring)
      fin_cases i <;> assumption)
    have b2 : w 2 ≠ 0 := fun h => w0 (funext fun i => by
      have : w 1 = 0 := pow_eq_zero_iff two_ne_zero |>.1 (by rw [b1, h]; ring)
      fin_cases i <;> assumption)
    have h3 : (w 1 * v 2 - v 1 * w 2) * (w 1 * v 2 + v 1 * w 2) = 0 := by linear_combination v 2 ^ 2 * b1 - w 2 ^ 2 * a1
    rcases mul_eq_zero.1 h3 with h4 | h4
    · refine hy ?_
      have : y = x := Subtype.ext (by
        rw [hv, hw, ← proj_smul (div_ne_zero b2 a2) v]
        refine congrArg proj (funext fun i => ?_)
        rw [Pi.smul_apply, smul_eq_mul]
        fin_cases i
        · change w 0 = _ * v 0; rw [a0, b0, mul_zero]
        · change w 1 = _ * v 1; field_simp; linear_combination h4
        · change w 2 = _ * v 2; field_simp)
      rw [this]; exact hx
    · refine hy ?_
      have : y = σ x := Subtype.ext (by
        rw [hσ' x v v0 hv, hw, ← proj_smul (div_ne_zero b2 a2) (fun i => ![1, -1, 1] i * v i)]
        refine congrArg proj (funext fun i => ?_)
        rw [Pi.smul_apply, smul_eq_mul]
        fin_cases i
        · change w 0 = _ * (1 * v 0); rw [a0, b0]; ring
        · change w 1 = _ * (-1 * v 1); field_simp; linear_combination h4
        · change w 2 = _ * (1 * v 2); field_simp)
      rw [this]; exact st2 s hs1 x hx
  obtain ⟨q, hq⟩ := IsAlgClosed.exists_pow_nat_eq r two_pos
  obtain ⟨x, -⟩ : ∃ x : zeros (Set.range (kkFamily t)), x.1 = proj ![0, q, 1] := by
    refine exists_point (fun h => by simpa using congrFun h 2) (Set.forall_mem_range.2 fun j => (eval_kkQuartic t _).trans ?_)
    change 0 ^ 4 + q ^ 4 + 1 ^ 4 + t * (0 ^ 2 * q ^ 2 + q ^ 2 * 1 ^ 2 + 1 ^ 2 * 0 ^ 2) = 0
    linear_combination (q ^ 2 + r + t) * hq + hr
  refine isConnected_iff_connectedSpace.2 { toPreconnectedSpace := preconnectedSpace_iff_clopen.2 fun s hs1 => ?_, toNonempty := ⟨x⟩ }
  rcases s.eq_empty_or_nonempty with h | h
  · exact .inl h
  · exact .inr (Set.compl_empty_iff.1 (Set.not_nonempty_iff_eq_empty.1 fun h' => st4 s hs1 h h'))

end KuribayashiKomiya
