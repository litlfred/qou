import HeckeTemperleyLieb.TLNegligibleQuotient

/-!
# When a tower of representations of the Temperley–Lieb algebras kills the negligible elements

Let `ρ n : TL_{n+1}(δ) → B n` be algebra maps over a commutative ring such that `ρ (n+1) (ι x) = 0`
whenever `ρ n x = 0`. Suppose that the projectors `p_0, …, p_k` are defined, that the traces of
`p_0, …, p_{k-1}` are units and that `ρ k p_k = 0`.

* `eq_zero_of_negl`: then `ρ n x = 0` for every negligible `x`, on every number of strands. So the
  tower descends to the quotient by the negligible elements.

No nondegeneracy is assumed. The proof is an induction on the number of strands: `1` is a sum of an
element of the ideal of the generators and a projector, and on that ideal the cup–cap corner
passes to two strands fewer.

-- Ref: [jones1983] Index for subfactors, §4 (the basic construction and `e x e = E(x) e`).
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLNegligible

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLCable QOU.HeckeTemperleyLieb.TLSemisimpleQuotient
open QOU.HeckeTemperleyLieb.TLCupCap

variable {K : Type*} [CommRing K] {δ ε : K} (T : MarkovTower δ ε)
  {B : ℕ → Type*} [∀ n, Ring (B n)] [∀ n, Algebra K (B n)] (ρ : ∀ n, TLFin K δ n →ₐ[K] B n)
  (hρ : ∀ n x, ρ n x = 0 → ρ (n + 1) (incl δ n x) = 0)

include hρ in
theorem inclIter_eq_zero {r : ℕ} {x : TLFin K δ r} (hx : ρ r x = 0) :
    ∀ m, ρ (r + m) (inclIter (δ := δ) r m x) = 0
  | 0 => hx
  | m + 1 => hρ _ _ (inclIter_eq_zero hx m)

/-- If `ρ` kills `w · (a x b) · w` for all `a`, `b`, it kills `u x v` for `u`, `v` in the ideal of
`w`. -/
theorem map_J_mul_J {A C : Type*} [Ring A] [Algebra K A] [Ring C] [Algebra K C] (f : A →ₐ[K] C)
    {w x u v : A} (h : ∀ a b, f (w * (a * x * b) * w) = 0) (hu : u ∈ J K w) (hv : v ∈ J K w) :
    f (u * x * v) = 0 := by
  induction hu using Submodule.span_induction with
  | zero => simp
  | add a b _ _ ha hb => rw [add_mul, add_mul, map_add, ha, hb, add_zero]
  | smul c a _ ha => rw [smul_mul_assoc, smul_mul_assoc, map_smul, ha, smul_zero]
  | mem y hy =>
    obtain ⟨a, b, rfl⟩ := hy
    induction hv using Submodule.span_induction with
    | zero => simp
    | add c d _ _ hc hd => rw [mul_add, map_add, hc, hd, add_zero]
    | smul c d _ hd => rw [mul_smul_comm, map_smul, hd, smul_zero]
    | mem z hz =>
      obtain ⟨c, d, rfl⟩ := hz
      rw [show a * w * b * x * (c * w * d) = a * (w * (b * x * c) * w) * d by noncomm_ring,
        map_mul, map_mul, h, mul_zero, zero_mul]

include hρ in
/-- **A tower of representations that kills `p_k` kills every negligible element.** -/
theorem eq_zero_of_negl (hε : δ * ε = 1) {k : ℕ} (hS : ∀ m ≤ k, JWSpec δ m)
    (hτ : ∀ m < k, IsUnit (T.τ m (jw δ m))) (hk : ρ k (jw δ k) = 0) (N : ℕ) (x : TLFin K δ N)
    (hx : Negl T N x) : ρ N x = 0 := by
  have hδ : IsUnit δ := IsUnit.of_mul_eq_one (a := δ) ε hε
  induction N using Nat.strong_induction_on with
  | _ N ih =>
  -- the part in the ideal of the generators
  have key : ∀ u ∈ genIdeal K δ (adjFin (n := N)), ∀ v ∈ genIdeal K δ (adjFin (n := N)),
      ρ N (u * x * v) = 0 := by
    intro u hu v hv
    rcases N with _ | _ | n
    · rw [show u = 0 by rw [level_zero δ u, aug_eq_zero_of_mem_genIdeal hu, zero_smul]]
      simp
    · refine map_J_mul_J (ρ 1) (fun a b => ?_) (genIdeal_le_J δ 0 hu) (genIdeal_le_J δ 0 hv)
      obtain ⟨c, hc⟩ := corner_one δ (a * x * b)
      have h1 := negl_mul_right T (negl_mul_left T (negl_mul_right T (negl_mul_left T hx a) b)
        (e K δ adjFin (Fin.last 0))) (e K δ adjFin (Fin.last 0)) 1
      have h2 := T.tr_markov 0 1
      rw [map_one, one_mul, T.tr_one, mul_one] at h2
      rw [mul_one, hc, map_smul, h2, smul_eq_mul] at h1
      have h3 : c = 0 := by linear_combination δ * h1 - c * hε
      rw [hc, h3, zero_smul, map_zero]
    · refine map_J_mul_J (ρ _) (w := capEmb δ n 1) (fun a b => ?_) ?_ ?_
      · obtain ⟨c, hc⟩ := corner_surj δ n (a * x * b)
        have h1 : Negl T (n + 1 + 1) (capEmb δ n c) := hc ▸
          negl_mul_right T (negl_mul_left T (negl_mul_right T (negl_mul_left T hx a) b) _) _
        have h2 := ih n (by omega) c ((negl_capEmb_iff T hε c).1 h1)
        rw [hc, capEmb, map_smul, map_mul, hρ _ _ (hρ _ _ h2), zero_mul, smul_zero]
      · rw [capEmb_one]
        exact J_smul (isUnit_ringInverse.mpr hδ) (genIdeal_le_J δ (n + 1) hu)
      · rw [capEmb_one]
        exact J_smul (isUnit_ringInverse.mpr hδ) (genIdeal_le_J δ (n + 1) hv)
  by_cases hN : N < k
  · obtain ⟨h1, h2, h3, h4, -⟩ := hS N hN.le
    have ha : augmentation K δ adjFin x = 0 := by
      have h := negl_mul_left T hx (jw δ N) 1
      rw [mul_one, mul_eq_aug_smul h1, map_smul, smul_eq_mul] at h
      exact (hτ N hN).mul_left_eq_zero.1 h
    have hl : jw δ N * x = 0 := by rw [mul_eq_aug_smul h1, ha, zero_smul]
    have hr : x * jw δ N = 0 := by rw [mul_eq_aug_smul_left h2, ha, zero_smul]
    have h := key _ h4 _ h4
    rwa [show (1 - jw δ N) * x * (1 - jw δ N) =
      x - jw δ N * x - (x * jw δ N - jw δ N * x * jw δ N) by noncomm_ring, hl, hr, zero_mul,
      sub_zero, sub_zero, sub_zero] at h
  · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le (not_lt.1 hN)
    have hu := inclIter_genIdeal k j (hS k le_rfl).2.2.2.1
    have h := key _ hu _ hu
    rwa [map_mul, map_mul, map_sub, map_one, map_sub, map_one, inclIter_eq_zero ρ hρ hk, sub_zero,
      one_mul, mul_one] at h

end QOU.HeckeTemperleyLieb.TLNegligible
