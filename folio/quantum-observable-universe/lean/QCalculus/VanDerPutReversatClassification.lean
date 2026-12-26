import QCalculus.VanDerPutReversatSlopeFamily

/-!
# QCalculus.VanDerPutReversatClassification — irreducible `q`-difference modules

van der Put–Reversat, Prop. 1.3 (3), over an algebraically closed field.

* `iso_of_family`: the family of `exists_family` is a nonzero map from `Res E(c z^{t/n})`; both
  modules are irreducible, so it is an isomorphism.
* `exists_iso`: existence, with `c` replaced by `c p^k` for any `k`.
* `unique_of_iso`, `dim_of_iso`: an isomorphism fixes `n`, `t` and the class of `cⁿ` modulo `q^ℤ`,
  by comparing `Φⁿ` on the image of the first basis vector.

-- Ref: [afst-2007-6-16-3-665-0] van der Put, Reversat, *Galois theory of q-difference
--   equations*, Ann. Fac. Sci. Toulouse Math. (6) XVI:3 (2007) 665–718, Prop. 1.3 (§1.4, p. 670).
-/

set_option autoImplicit false
namespace QCalculus.VanDerPutReversat
open HahnSeries QOU.Core.VanDerPutReversatAlgebra Finset

variable {K : Type*} [Field K] {q : Kˣ}
variable {M : Type*} [AddCommGroup M] [Module (KhatR K) M]

/-- A family `V_N` with `V_{N+n} = z V_N` and `Φ V_N = c p^N V_{N+t}`, not all zero, in an
irreducible module gives an isomorphism with `Res E(c z^{t/n})`. -/
theorem iso_of_family (D : DiffStructure (phiR q) M)
    (hirr : ∀ W : Submodule (KhatR K) M, (∀ m, m ∈ W ↔ D.Φ m ∈ W) → W = ⊥ ∨ W = ⊤)
    (hq : ∀ m : ℤ, m ≠ 0 → q ^ m ≠ 1) {n : ℕ} (hn : n ≠ 0) {t : ℤ} (hg : Int.gcd t n = 1)
    {p c : Kˣ} (hp : p ^ n = q) (V : ℤ → M)
    (hV : ∀ N k : ℤ, V (N + n * k) = monoR k (1 : K) • V N)
    (hΦ : ∀ N : ℤ, D.Φ (V N) = (C ((c * p ^ N : Kˣ) : K) : KhatR K) • V (N + t))
    (hne : ∃ N, V N ≠ 0) : Nonempty (DiffIso D (resER q n hn t p c)) := by
  let F : (Fin n → KhatR K) →ₗ[KhatR K] M :=
    { toFun := fun v => ∑ j, v j • V j
      map_add' := fun v w => by simp [add_smul, sum_add_distrib]
      map_smul' := fun r v => by simp [mul_smul, smul_sum] }
  have hFs : ∀ (j : Fin n) (a : KhatR K), F (Pi.single j a) = a • V j := by
    intro j a
    change ∑ i, (Pi.single j a : Fin n → KhatR K) i • V i = _
    rw [sum_eq_single j (fun i _ hi => by rw [Pi.single_eq_of_ne hi, zero_smul]) (by simp),
      Pi.single_eq_same]
  have hFw : ∀ (N : ℤ) (a : K), F (wmon n hn N a) = (C a : KhatR K) • V N := by
    intro N a
    have h1 : V N = monoR (N / n) (1 : K) • V (idx n hn N) := by
      rw [← hV, idx_val, Int.emod_add_mul_ediv]
    rw [wmon, hFs, h1, smul_smul, ← monoR_eq_C_mul]
  have hcomm : ∀ v, F ((resER q n hn t p c).Φ v) = D.Φ (F v) := by
    intro v
    conv_lhs => rw [← sum_smul_single v]
    conv_rhs => rw [← sum_smul_single v]
    simp only [map_sum]
    refine sum_congr rfl fun j _ => ?_
    rw [(resER q n hn t p c).map_smul, F.map_smul, F.map_smul, D.map_smul, ← wmon_basis hn j,
      Phi_wmon hn hp, hFw, hFw, map_one, one_smul, hΦ, mul_one]
  have hker : LinearMap.ker F = ⊥ := by
    refine (irreducible (c := c) hn hq hp hg (LinearMap.ker F) fun v hv => ?_).resolve_right
      fun htop => ?_
    · rw [LinearMap.mem_ker] at hv ⊢; rw [hcomm, hv, map_zero]
    · obtain ⟨N, hN⟩ := hne
      have h1 : wmon n hn N (1 : K) ∈ LinearMap.ker F := htop ▸ Submodule.mem_top
      rw [LinearMap.mem_ker, hFw, map_one, one_smul] at h1
      exact hN h1
  have hran : LinearMap.range F = ⊤ := by
    refine (hirr (LinearMap.range F) fun m => ⟨?_, ?_⟩).resolve_left fun hbot => ?_
    · rintro ⟨v, rfl⟩; exact ⟨_, hcomm v⟩
    · rintro ⟨v, hv⟩
      obtain ⟨w, rfl⟩ := (resER q n hn t p c).Φ.surjective v
      rw [hcomm] at hv
      exact ⟨w, D.Φ.injective hv⟩
    · obtain ⟨N, hN⟩ := hne
      have h1 : F (wmon n hn N 1) ∈ LinearMap.range F := ⟨_, rfl⟩
      rw [hbot, Submodule.mem_bot, hFw, map_one, one_smul] at h1
      exact hN h1
  let e := LinearEquiv.ofBijective F ⟨LinearMap.ker_eq_bot.mp hker, LinearMap.range_eq_top.mp hran⟩
  refine ⟨⟨e.symm.toAddEquiv, fun r m => e.symm.map_smul r m, fun m => ?_⟩⟩
  apply e.injective
  change e (e.symm (D.Φ m)) = e ((resER q n hn t p c).Φ (e.symm m))
  rw [e.apply_symm_apply]
  change _ = F _
  rw [hcomm]
  exact congrArg D.Φ (e.apply_symm_apply m).symm

/-- **Existence**, Prop. 1.3 (3): an irreducible finite-dimensional difference module over
`K((z))` is `Res E(c z^{t/n})`, and `c` may be replaced by any `c p^k`. -/
theorem exists_iso [IsAlgClosed K] [DecidableEq K] [Module.Finite (KhatR K) M] [Nontrivial M]
    (D : DiffStructure (phiR q) M)
    (hirr : ∀ W : Submodule (KhatR K) M, (∀ m, m ∈ W ↔ D.Φ m ∈ W) → W = ⊥ ∨ W = ⊤)
    (hq : ∀ m : ℤ, m ≠ 0 → q ^ m ≠ 1) (p : ℕ → Kˣ) (hp : ∀ n, n ≠ 0 → p n ^ n = q)
    (hroot : ∀ n, n ≠ 0 → ∀ S : Finset Kˣ, S.Nonempty → ∃ ρ ∈ S, ∀ m : ℕ, m ≠ 0 →
      ρ * p n ^ m ∉ S) :
    ∃ (n : ℕ) (hn : n ≠ 0) (t : ℤ) (c : Kˣ), Int.gcd t n = 1 ∧
      ∀ k : ℤ, Nonempty (DiffIso D (resER q n hn t (p n) (c * p n ^ k))) := by
  obtain ⟨n, hn, t, c, V, hg, hV, hΦ, N0, hN0⟩ := exists_family D p hp hroot
  refine ⟨n, hn, t, c, hg, fun k => ?_⟩
  refine iso_of_family D hirr hq hn hg (hp n hn) (fun N => V (N + k)) (fun N m => ?_)
    (fun N => ?_) ⟨N0 - k, by simpa using hN0⟩
  · (try simp only); rw [← hV]; congr 1; ring
  · (try simp only)
    rw [hΦ, show N + k + t = N + t + k by ring]
    congr 3
    rw [mul_assoc, ← zpow_add, add_comm k]

/-- **Uniqueness**, Prop. 1.3 (3), for one `n`: an isomorphism forces `t = t'` and
`cⁿ = c'ⁿ q^N` for some `N`. -/
theorem unique_of_iso {n : ℕ} (hn : n ≠ 0) {t t' : ℤ} {p c c' : Kˣ} (hp : p ^ n = q)
    (e : DiffIso (resER q n hn t p c) (resER q n hn t' p c')) :
    t = t' ∧ ∃ N : ℤ, c ^ n = c' ^ n * q ^ N := by
  let i0 : Fin n := ⟨0, Nat.pos_of_ne_zero hn⟩
  have hbeta : ∀ (c : Kˣ) (t : ℤ) (k : ℕ), beta p c t k = c ^ k * beta p 1 t k := by
    intro c t k
    induction k with
    | zero => simp [beta]
    | succ k ih =>
      rw [beta, beta, ih, pow_succ, one_mul]
      simp only [mul_comm, mul_left_comm, mul_assoc]
  have hcomm : ∀ (k : ℕ) v, e.toAddEquiv ((⇑(resER q n hn t p c).Φ)^[k] v) =
      (⇑(resER q n hn t' p c').Φ)^[k] (e.toAddEquiv v) := by
    intro k; induction k with
    | zero => exact fun v => rfl
    | succ k ih => intro v; rw [Function.iterate_succ_apply', e.comm, ih,
        Function.iterate_succ_apply']
  set v := e.toAddEquiv (Pi.single i0 1) with hv
  have hv0 : v ≠ 0 := by
    rw [hv]; intro h
    have h1 := (map_eq_zero_iff e.toAddEquiv e.toAddEquiv.injective).mp h
    have h2 := congrFun h1 i0
    rw [Pi.single_eq_same] at h2
    exact one_ne_zero h2
  have hE : (⇑(resER q n hn t p c).Φ)^[n] (Pi.single i0 1) =
      monoR t ((beta p c t n * q ^ (i0 : ℤ) : Kˣ) : K) • (Pi.single i0 1 : Fin n → KhatR K) := by
    funext j
    rw [Phi_iter_apply hn hp, Pi.smul_apply, smul_eq_mul]
    by_cases hj : j = i0
    · subst hj; rw [Pi.single_eq_same, phiR_iter_one]
    · rw [Pi.single_eq_of_ne hj, Function.iterate_fixed (map_zero _), mul_zero, mul_zero]
  have h1 := hcomm n (Pi.single i0 1)
  rw [hE, e.map_smul, ← hv] at h1
  obtain ⟨j, hj⟩ := Function.ne_iff.mp hv0
  simp only [Pi.zero_apply] at hj
  have h2 := congrFun h1 j
  rw [Phi_iter_apply hn hp, Pi.smul_apply, smul_eq_mul] at h2
  have hcoef : ∀ m : ℤ, ((beta p c t n * q ^ (i0 : ℤ) : Kˣ) : K) * (v j).coeff (m - t) =
      ((beta p c' t' n * q ^ (j : ℤ) : Kˣ) : K) *
        (((q ^ (n * (m - t')) : Kˣ) : K) * (v j).coeff (m - t')) := fun m => by
    have h3 := congrArg (fun f : KhatR K => f.coeff m) h2
    have ea : ∀ (t : ℤ) (a : K) (f : KhatR K), (monoR t a * f).coeff m = a * f.coeff (m - t) :=
      fun t a f => by
        conv_lhs => rw [show m = (m - t) + t by ring, monoR, coeff_single_mul_add]
    simpa only [ea, phiR_iter_coeff] using h3
  have hord : (v j).coeff (v j).order ≠ 0 := HahnSeries.coeff_order_eq_zero.not.2 hj
  have ht : t = t' := by
    rcases lt_trichotomy t t' with h | h | h
    · exfalso
      have h3 := hcoef ((v j).order + t)
      rw [add_sub_cancel_right, coeff_eq_zero_of_lt_order (i := (v j).order + t - t')
        (by omega), mul_zero, mul_zero] at h3
      exact mul_ne_zero (Units.ne_zero _) hord h3
    · exact h
    · exfalso
      have h3 := hcoef ((v j).order + t')
      rw [add_sub_cancel_right, coeff_eq_zero_of_lt_order (i := (v j).order + t' - t)
        (by omega), mul_zero] at h3
      exact mul_ne_zero (Units.ne_zero _) (mul_ne_zero (Units.ne_zero _) hord) h3.symm
  subst ht
  refine ⟨rfl, (j : ℤ) + n * (v j).order, ?_⟩
  have h3 := hcoef ((v j).order + t)
  rw [add_sub_cancel_right, ← mul_assoc, ← Units.val_mul] at h3
  have h4 := Units.ext (mul_right_cancel₀ hord h3)
  rw [hbeta c, hbeta c'] at h4
  have h5 : ((i0 : ℕ) : ℤ) = 0 := rfl
  rw [h5, zpow_zero, mul_one] at h4
  rw [zpow_add]
  apply mul_right_cancel (b := beta p 1 t n)
  rw [h4]; simp only [mul_comm, mul_left_comm, mul_assoc]

/-- An isomorphism preserves the dimension `n`. -/
theorem dim_of_iso {n n' : ℕ} (hn : n ≠ 0) (hn' : n' ≠ 0) {t t' : ℤ} {p p' c c' : Kˣ}
    (e : DiffIso (resER q n hn t p c) (resER q n' hn' t' p' c')) : n = n' := by
  have h := LinearEquiv.finrank_eq
    ({ e.toAddEquiv with map_smul' := e.map_smul } : (Fin n → KhatR K) ≃ₗ[KhatR K] (Fin n' → KhatR K))
  simpa using h

/-- Two modules isomorphic to the same one are isomorphic. -/
def DiffIso.symmTrans {R M N P : Type*} [CommRing R] {φ : R ≃+* R}
    [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N] [AddCommGroup P] [Module R P]
    {DM : DiffStructure φ M} {DN : DiffStructure φ N} {DP : DiffStructure φ P}
    (e : DiffIso DM DN) (f : DiffIso DM DP) : DiffIso DN DP where
  toAddEquiv := e.toAddEquiv.symm.trans f.toAddEquiv
  map_smul r x := by
    obtain ⟨m, rfl⟩ := e.toAddEquiv.surjective x
    simp only [AddEquiv.trans_apply, ← e.map_smul, AddEquiv.symm_apply_apply, f.map_smul]
  comm x := by
    obtain ⟨m, rfl⟩ := e.toAddEquiv.surjective x
    simp only [AddEquiv.trans_apply, ← e.comm, AddEquiv.symm_apply_apply, f.comm]

end QCalculus.VanDerPutReversat
