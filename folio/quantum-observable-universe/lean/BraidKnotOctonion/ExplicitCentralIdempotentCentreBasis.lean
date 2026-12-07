import BraidKnotOctonion.CentralIdempotentSignTwist
import HeckeTemperleyLieb.SytRowSuperstandard

/-!
# The Murphy–Lagrange idempotents are the primitive idempotents of the centre

`QOU.BraidKnot.ExplicitCentralIdempotentGeneral` proves that the Murphy–Lagrange elements
`e_λ` of `H_{n+1}(q)` are central, idempotent, pairwise orthogonal and sum to `1`;
`CentralIdempotentInvolution` / `CentralIdempotentSignTwist` prove the bar and sign-twist
cross-checks.  Two claims of `prop:explicit-central-idempotent` and
`thm:explicit-central-idempotent-cross-checks` were not yet stated:

* **primitivity in the centre** (`centralIdem_primitive`): for every central idempotent `f`,
  `f e_λ` is `0` or `e_λ`;
* **the `e_λ` span the centre** (`central_eq_sum_centralIdem`): every central element is
  `Σ_λ c_λ e_λ`, and the `e_λ` are pairwise distinct and nonzero.

Both are read off the Wedderburn isomorphism `AnyChar.heckeWedderburnF`, under which `e_λ` is the
unit of the `λ`-block: a matrix that commutes with every matrix unit is scalar
(`Matrix.mem_range_scalar_of_commute_single`).

The two bundled theorems `explicit_central_idempotent` and
`explicit_central_idempotent_cross_checks_all` state the two blocks as one proposition each.

Scope: a field `K` of any characteristic, `q ≠ 0`, `q` not a root of unity; `H_{n+1}(q)` is
`Hecke K q q⁻¹ n`.  Nothing is assumed; no `sorry`.
-/

namespace QOU.BraidKnot.ExplicitCentralIdempotentCentreBasis

open QOU.SchurWeyl QOU.SchurWeyl.JMProjector
open QOU.BraidKnot.ExplicitCentralIdempotentGeneral QOU.BraidKnot.CentralIdempotentInvolution

variable {K : Type*} [Field K] (q : K) (hq0 : q ≠ 0)
  (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)

local notation "W" => AnyChar.heckeWedderburnF q hq0 hq2 n

include hq0 hq2 in
/-- A central element of `H_{n+1}(q)` is a scalar on every Wedderburn block. -/
theorem wedderburn_central_block_scalar (z : Hecke K q q⁻¹ n)
    (hz : ∀ x : Hecke K q q⁻¹ n, z * x = x * z) (lam : Nat.Partition (n + 1)) :
    ∃ c : K, (W z) lam = c • (1 : Matrix _ _ K) := by
  classical
  have hcomm : ∀ M : Matrix (QOU.Mathlib.StandardYoungTableau (QOU.Mathlib.partitionShape lam))
      (QOU.Mathlib.StandardYoungTableau (QOU.Mathlib.partitionShape lam)) K,
      M * (W z) lam = (W z) lam * M := by
    intro M
    have h := hz ((W).symm (Pi.single lam M))
    have h' := congrArg (fun y => (W y) lam) h
    simp only [map_mul, AlgEquiv.apply_symm_apply, Pi.mul_apply, Pi.single_eq_same] at h'
    exact h'.symm
  obtain ⟨c, hc⟩ := Matrix.mem_range_scalar_of_commute_single
    (M := (W z) lam) (fun i j _ => hcomm _)
  exact ⟨c, by rw [← hc, Matrix.scalar_apply, Matrix.smul_one_eq_diagonal]⟩

include hq0 hq2 in
/-- **The `e_λ` span the centre**: every central element is `Σ_λ c_λ e_λ`. -/
theorem central_eq_sum_centralIdem (z : Hecke K q q⁻¹ n)
    (hz : ∀ x : Hecke K q q⁻¹ n, z * x = x * z) :
    ∃ c : Nat.Partition (n + 1) → K, z = ∑ lam, c lam • centralIdem q n lam := by
  classical
  choose c hc using wedderburn_central_block_scalar q hq0 hq2 n z hz
  refine ⟨c, (W).injective ?_⟩
  simp only [map_sum, map_smul, centralIdem_eq_symm q hq0 hq2 n, AlgEquiv.apply_symm_apply]
  funext mu
  rw [Finset.sum_apply, Finset.sum_eq_single mu (fun b _ hb => by
      simp [Pi.single_eq_of_ne' hb]) (by simp), hc mu]
  simp

include hq0 hq2 in
/-- **Primitivity in the centre**: for every central idempotent `f`, `f e_λ ∈ {0, e_λ}`. -/
theorem centralIdem_primitive (f : Hecke K q q⁻¹ n)
    (hf : ∀ x : Hecke K q q⁻¹ n, f * x = x * f) (hff : f * f = f)
    (lam : Nat.Partition (n + 1)) :
    f * centralIdem q n lam = 0 ∨ f * centralIdem q n lam = centralIdem q n lam := by
  classical
  obtain ⟨c, hc⟩ := wedderburn_central_block_scalar q hq0 hq2 n f hf lam
  have hfe : f * centralIdem q n lam = c • centralIdem q n lam := by
    apply (W).injective
    rw [map_mul, map_smul, centralIdem_eq_symm q hq0 hq2 n, AlgEquiv.apply_symm_apply]
    funext mu
    by_cases h : mu = lam
    · subst h; simp [hc]
    · simp [Pi.single_eq_of_ne h]
  have hne := centralIdem_ne_zero q hq0 hq2 n lam
  have hc01 : c = 0 ∨ c = 1 := by
    have h1 : (f * f) * centralIdem q n lam = f * (f * centralIdem q n lam) := mul_assoc _ _ _
    rw [hff, hfe, mul_smul_comm, hfe, smul_smul] at h1
    have h2 : (c * c - c) • centralIdem q n lam = 0 := by rw [sub_smul, ← h1, sub_self]
    rcases smul_eq_zero.mp h2 with h3 | h3
    · have h4 : c * (c - 1) = 0 := by rw [mul_sub, mul_one]; exact h3
      rcases mul_eq_zero.mp h4 with h5 | h5
      · exact Or.inl h5
      · exact Or.inr (sub_eq_zero.mp h5)
    · exact absurd h3 hne
  rcases hc01 with h0 | h1
  · left; rw [hfe, h0, zero_smul]
  · right; rw [hfe, h1, one_smul]

include hq0 hq2 in
/-- The `e_λ` are pairwise distinct. -/
theorem centralIdem_injective : Function.Injective (centralIdem q n) := by
  intro lam mu h
  by_contra hne
  have h0 := centralIdem_orth q hq0 hq2 n hne
  rw [← h, centralIdem_idem q hq0 hq2 n] at h0
  exact centralIdem_ne_zero q hq0 hq2 n lam h0

include hq0 hq2 in
/-- **`prop:explicit-central-idempotent`.** The Jucys–Murphy elements `L_k = qJM k` commute
pairwise and act on the Hoefsmit seminormal basis of every `V_μ`, `|μ| = n+1`, by the diagonal
matrix of `q`-contents `q^{2 c_T(k)}`.  For every `λ ⊢ n+1`, the element `e_λ` defined by
the boxed formula — the sum over `T ∈ SYT(λ)` of the Lagrange products in the multiplicative
Jucys–Murphy elements `L_k` over the contents `|d| ≤ n` (`mulProj`) — is central, idempotent,
pairwise orthogonal, nonzero, primitive among central idempotents, and `Σ_λ e_λ = 1`; and
every central element is a `K`-combination of the `e_λ`. -/
theorem explicit_central_idempotent :
    (∀ i j : ℕ, i ≤ n → j ≤ n →
      qJM K q q⁻¹ n i * qJM K q q⁻¹ n j = qJM K q q⁻¹ n j * qJM K q q⁻¹ n i) ∧
    (∀ (μ : YoungDiagram) (hN : μ.cells.card = n + 1) (k : ℕ), k ≤ n →
      SeminormalRep.seminormalRep q hq0 hq2 n hN (qJM K q q⁻¹ n k)
        = Matrix.diagonal (fun T => q ^ (2 * contentVec T k))) ∧
    (∀ lam : Nat.Partition (n + 1), centralIdem q n lam = ∑ T, mulProj q n (lam := lam) T) ∧
    (∀ lam (x : Hecke K q q⁻¹ n), centralIdem q n lam * x = x * centralIdem q n lam) ∧
    (∀ lam, centralIdem q n lam * centralIdem q n lam = centralIdem q n lam) ∧
    (∀ lam mu, lam ≠ mu → centralIdem q n lam * centralIdem q n mu = 0) ∧
    (∑ lam, centralIdem q n lam = 1) ∧
    (∀ lam, centralIdem q n lam ≠ 0) ∧
    (∀ f : Hecke K q q⁻¹ n, (∀ x, f * x = x * f) → f * f = f →
      ∀ lam, f * centralIdem q n lam = 0 ∨ f * centralIdem q n lam = centralIdem q n lam) ∧
    (∀ z : Hecke K q q⁻¹ n, (∀ x, z * x = x * z) →
      ∃ c : Nat.Partition (n + 1) → K, z = ∑ lam, c lam • centralIdem q n lam) :=
  ⟨fun i j hi hj => qJM_commute K q q⁻¹ n i j hi hj,
    fun μ hN k hk => by rw [SeminormalRep.seminormalRep_qJM q hq0 hq2 n hN k hk]; rfl,
    fun _ => Finset.sum_congr rfl (fun T _ => (mulProj_eq_proj q hq0 hq2 n T).symm),
    centralIdem_central q hq0 hq2 n, centralIdem_idem q hq0 hq2 n,
    fun _ _ h => centralIdem_orth q hq0 hq2 n h, sum_centralIdem q hq0 hq2 n,
    fun lam => centralIdem_ne_zero q hq0 hq2 n lam,
    fun f hf hff lam => centralIdem_primitive q hq0 hq2 n f hf hff lam,
    central_eq_sum_centralIdem q hq0 hq2 n⟩

include hq0 hq2 in
/-- **`thm:explicit-central-idempotent-cross-checks`, all four, with primitivity.**

1. `Σ_λ e_λ = 1`;
2. `e_λ e_μ = δ_{λμ} e_λ`;
3. every bar map (a ring endomorphism, semilinear over a ring endomorphism `τ` of `K` with
   `τ q = q⁻¹`, sending `σ_i ↦ σ_i⁻¹`; `IsBar`) fixes every `e_λ`;
4. the sign twist `#` (`σ_i ↦ -σ_i⁻¹`, `K`-linear, constructed as `hashMap`) sends `e_λ` to
   `e_{λ'}`, and fixes `e_λ` exactly when `λ = λ'`;

and the `e_λ` are central, nonzero and primitive among central idempotents. -/
theorem explicit_central_idempotent_cross_checks_all :
    (∑ lam, centralIdem q n lam = 1) ∧
    (∀ lam mu, centralIdem q n lam * centralIdem q n mu
      = if lam = mu then centralIdem q n lam else 0) ∧
    (∀ (τ : K →+* K) (φ : Hecke K q q⁻¹ n →+* Hecke K q q⁻¹ n), IsBar q n τ φ →
      ∀ lam, φ (centralIdem q n lam) = centralIdem q n lam) ∧
    (∀ lam, hashMap q hq0 n (centralIdem q n lam) = centralIdem q n (conjPart n lam)) ∧
    (∀ lam, hashMap q hq0 n (centralIdem q n lam) = centralIdem q n lam ↔ conjPart n lam = lam) ∧
    (∀ lam (x : Hecke K q q⁻¹ n), centralIdem q n lam * x = x * centralIdem q n lam) ∧
    (∀ lam, centralIdem q n lam ≠ 0) ∧
    (∀ f : Hecke K q q⁻¹ n, (∀ x, f * x = x * f) → f * f = f →
      ∀ lam, f * centralIdem q n lam = 0 ∨ f * centralIdem q n lam = centralIdem q n lam) := by
  refine ⟨sum_centralIdem q hq0 hq2 n, fun lam mu => ?_,
    fun τ φ hφ lam => IsBar.fixes_centralIdem q hq0 hq2 n hφ lam,
    fun lam => hashMap_centralIdem q hq0 hq2 n lam, fun lam => ?_,
    centralIdem_central q hq0 hq2 n, fun lam => centralIdem_ne_zero q hq0 hq2 n lam,
    fun f hf hff lam => centralIdem_primitive q hq0 hq2 n f hf hff lam⟩
  · split_ifs with h
    · subst h; exact centralIdem_idem q hq0 hq2 n lam
    · exact centralIdem_orth q hq0 hq2 n h
  · rw [hashMap_centralIdem q hq0 hq2 n lam]
    exact (centralIdem_injective q hq0 hq2 n).eq_iff

end QOU.BraidKnot.ExplicitCentralIdempotentCentreBasis
