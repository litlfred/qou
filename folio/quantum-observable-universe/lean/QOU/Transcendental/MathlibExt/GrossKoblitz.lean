import QOU.Transcendental.MathlibExt.GrossKoblitz.ExistsEmbeddingComplete

/-!
# The Gross–Koblitz formula

**The Gross–Koblitz formula** (B. Gross, N. Koblitz, *Gauss sums and the p-adic Γ-function*,
Ann. of Math. 109 (1979) 569–581), over the prime field. Let `K` be an integral domain over `ℤ_p`,
`p` odd, `π ∈ K` with `π^{p-1} = -p`, `ψ` an additive character of `𝔽_p` with
`ψ(1) ≡ 1 + π` modulo `π² ℤ_p[π]`, and `ω` the Teichmüller character. For `0 ≤ a < p - 1` and
`(p - 1) t = a`,

  `g(ω^{-a}, ψ) = -π^a Γ_p(t)`  (`gaussSum_eq`).

If `p = 0` in `K`, then `π = 0` and both sides are computed directly. Otherwise `ℤ_p[π]` embeds in
the completion of an algebraic closure of `ℚ_p`, where `gaussSum_eq_of_normed` applies. No
primitivity of `ψ` is assumed.

The earlier steps are a chain of modules under `GrossKoblitz/`, one analytic step each; the
algebra is in `MathlibExt.GrossKoblitzAlgebra` and `MathlibExt.DworkExp`.
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]
variable {K : Type*} [CommRing K] [IsDomain K] [Algebra ℤ_[p] K]

/-- **Gross–Koblitz formula** (Gross–Koblitz, Ann. of Math. 109 (1979) 569–581), over the prime
field. -/
theorem gaussSum_eq (hp2 : p ≠ 2) {ϖ : K} (hϖ : ϖ ^ (p - 1) = -(p : K)) {ψ : AddChar (ZMod p) K}
    (hψ : ∃ r ∈ Algebra.adjoin ℤ_[p] ({ϖ} : Set K), ψ 1 = 1 + ϖ + ϖ ^ 2 * r)
    {ω : MulChar (ZMod p) ℤ_[p]} (hω : IsTeichmuller ω) {a : ℕ} (ha : a < p - 1) {t : ℤ_[p]}
    (ht : ((p - 1 : ℕ) : ℤ_[p]) * t = a) :
    gaussSum ((ω ^ a)⁻¹.ringHomComp (algebraMap ℤ_[p] K)) ψ
      = -(ϖ ^ a * algebraMap ℤ_[p] K (gammaZp hp2 t)) := by
  have hp1 := hp.out.one_lt
  obtain ⟨r, hr, h1⟩ := hψ
  by_cases hpK : (p : K) = 0
  · -- in characteristic `p` both sides are `-1` or `0`
    have hϖ0 : ϖ = 0 := by
      rw [hpK, neg_zero] at hϖ; exact (pow_eq_zero_iff (by omega)).mp hϖ
    have hψ1 : ∀ x, ψ x = 1 := fun x => by
      obtain ⟨m, rfl⟩ := ZMod.natCast_zmod_surjective x
      rw [← nsmul_one, AddChar.map_nsmul_eq_pow, h1, hϖ0]; simp
    have h2 := congrArg (algebraMap ℤ_[p] K) (hω.sum_inv_mul_pow a (p - 1))
    have h3 : ∀ x, (ω ^ a)⁻¹ x * ω x ^ (p - 1) = (ω ^ a)⁻¹ x := fun x => by
      by_cases hx : IsUnit x
      · obtain ⟨u, rfl⟩ := hx
        rw [← MulChar.pow_apply_coe, ← hω.orderOf, pow_orderOf_eq_one, MulChar.one_apply_coe, mul_one]
      · rw [MulChar.map_nonunit _ hx, zero_mul]
    rw [sum_congr rfl fun x _ => h3 x, map_sum] at h2
    rw [gaussSum, sum_congr rfl fun x _ => by rw [hψ1 x, mul_one, MulChar.ringHomComp_apply], h2, hϖ0]
    rcases Nat.eq_zero_or_pos a with rfl | ha0
    · have ht0 : t = 0 := by
        rw [Nat.cast_zero] at ht
        exact (mul_eq_zero.mp ht).resolve_left (Nat.cast_ne_zero.mpr (by omega))
      rw [if_pos (by rw [Nat.ModEq, Nat.mod_self, Nat.zero_mod]), ht0, gammaZp_zero, map_natCast,
        Nat.cast_sub hp1.le, hpK]; simp
    · rw [if_neg fun h => ?_, zero_pow ha0.ne', map_zero, zero_mul, neg_zero]
      rw [Nat.ModEq, Nat.mod_self, Nat.mod_eq_of_lt ha] at h; omega
  -- descend to `ℤ_p[π]` and embed it in a complete field
  obtain ⟨R, hR⟩ : ∃ R, R = Algebra.adjoin ℤ_[p] ({ϖ} : Set K) := ⟨_, rfl⟩
  obtain ⟨E, _, _, _, _, j, hj, hjx⟩ := exists_embedding_complete hpK hϖ hR
  rw [← hR] at hr
  have hϖR : ϖ ∈ R := hR ▸ Algebra.subset_adjoin rfl
  obtain ⟨ψR, rfl⟩ := Stickelberger.exists_addChar_lift R.val.toRingHom Subtype.val_injective ψ
    fun x => by
      obtain ⟨m, rfl⟩ := ZMod.natCast_zmod_surjective x
      rw [← nsmul_one, AddChar.map_nsmul_eq_pow, h1]
      exact ⟨⟨_, R.pow_mem (R.add_mem (R.add_mem R.one_mem hϖR) (R.mul_mem (R.pow_mem hϖR 2) hr)) m⟩, rfl⟩
  have hψR : ψR 1 = 1 + ⟨ϖ, hϖR⟩ + ⟨ϖ, hϖR⟩ ^ 2 * ⟨r, hr⟩ := Subtype.val_injective h1
  have hϖj : j ⟨ϖ, hϖR⟩ ^ (p - 1) = -(p : E) := by
    have : (⟨ϖ, hϖR⟩ : R) ^ (p - 1) = -(p : R) := Subtype.val_injective (by simpa using hϖ)
    rw [← map_pow, this, map_neg, map_natCast]
  have hlt := (norm_uniformizer_lt_one hϖj).le
  have hnorm : ∀ x ∈ R, ∀ hx : x ∈ R, ‖j ⟨x, hx⟩‖ ≤ 1 := fun x h => by
    rw [hR] at h
    induction h using Algebra.adjoin_induction with
    | mem x hx => intro h; rw [Set.mem_singleton_iff] at hx; subst hx; exact hlt
    | algebraMap x =>
      intro h
      change ‖j (algebraMap ℤ_[p] R x)‖ ≤ 1
      rw [hjx]
      change ‖algebraMap ℚ_[p] E (x : ℚ_[p])‖ ≤ 1
      rw [norm_algebraMap', padic_norm_e_of_padicInt]; exact norm_le_one x
    | add x y hx hy ihx ihy =>
      intro h
      rw [← hR] at hx hy
      rw [show (⟨x + y, h⟩ : R) = ⟨x, hx⟩ + ⟨y, hy⟩ from rfl, map_add]
      exact (IsUltrametricDist.norm_add_le_max _ _).trans (max_le (ihx hx) (ihy hy))
    | mul x y hx hy ihx ihy =>
      intro h
      rw [← hR] at hx hy
      rw [show (⟨x * y, h⟩ : R) = ⟨x, hx⟩ * ⟨y, hy⟩ from rfl, map_mul, norm_mul]
      exact mul_le_one₀ (ihx hx) (norm_nonneg _) (ihy hy)
  have key := gaussSum_eq_of_normed hp2 hϖj (ψ := (j : R →* E).compAddChar ψR) (by
    change ‖j (ψR 1) - _‖ ≤ _
    rw [hψR, map_add, map_add, map_one, map_mul, map_pow, add_sub_cancel_left, norm_mul, norm_pow]
    exact mul_le_of_le_one_right (by positivity) (hnorm r hr hr)) hω ha ht
  have hcomp : (ω ^ a)⁻¹.ringHomComp (intMap p E)
      = ((ω ^ a)⁻¹.ringHomComp (algebraMap ℤ_[p] R)).ringHomComp j := by
    ext x; exact (hjx _).symm
  rw [hcomp, Stickelberger.gaussSum_map, ← hjx, ← map_pow, ← map_mul, ← map_neg] at key
  have h4 := congrArg R.val.toRingHom (hj key)
  rw [← Stickelberger.gaussSum_map] at h4
  exact h4

end MoritaGamma
