import BraidKnotOctonion.CentralIdempotentSignTwist
import BraidKnotOctonion.HashBlockIdempotent
import HeckeTemperleyLieb.SytRowSuperstandard

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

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

Base ring (§7c, ring first).  The centre argument is stated over any commutative ring with the
Wedderburn split as a hypothesis (`central_block_scalar_of_split`, `central_eq_sum_of_split`).
The instantiation needs a field: the split `H_{n+1}(q) ≅ Π_λ End(S_λ)` fails over
`ℤ[q, q⁻¹]` (already for `n + 1 = 2` the idempotent `(T + q⁻¹)/(q + q⁻¹)` needs `[2]_q` to be
a unit) and at roots of unity, and primitivity uses `c² = c ⇒ c ∈ {0, 1}`, false in a
non-domain such as `ℤ × ℤ`.

Scope of the instantiation: a field `K` of any characteristic, `q ≠ 0`, `q` not a root of
unity; `H_{n+1}(q)` is `Hecke K q q⁻¹ n`.  Nothing is assumed; no `sorry`.
-/

namespace QOU.BraidKnot.ExplicitCentralIdempotentCentreBasis

open QOU.SchurWeyl QOU.SchurWeyl.JMProjector
open QOU.BraidKnot.ExplicitCentralIdempotentGeneral QOU.BraidKnot.CentralIdempotentInvolution

/-! ## Ring core: a Wedderburn split, taken as a hypothesis

Over any commutative ring `R`, an `R`-algebra `A` with an algebra isomorphism
`W : A ≃ₐ[R] Π λ, Matrix (d λ) (d λ) R` has its centre spanned by the block units
`W⁻¹(1_λ)`.  The split is the named hypothesis (§7c ring-first); over a field at generic `q`
it is `AnyChar.heckeWedderburnF`, below. -/

section RingCore

variable {R A ι : Type*} [CommRing R] [Ring A] [Algebra R A] [DecidableEq ι] [Fintype ι]
  {d : ι → Type*} [∀ i, Fintype (d i)] [∀ i, DecidableEq (d i)]

omit [Fintype ι] in
/-- A central element of `A` is a scalar on every block of a Wedderburn split. -/
theorem central_block_scalar_of_split (W : A ≃ₐ[R] ((i : ι) → Matrix (d i) (d i) R))
    (z : A) (hz : ∀ x : A, z * x = x * z) (i : ι) :
    ∃ c : R, W z i = c • (1 : Matrix (d i) (d i) R) := by
  have hcomm : ∀ M : Matrix (d i) (d i) R, M * W z i = W z i * M := by
    intro M
    have h' := congrArg (fun y => W y i) (hz (W.symm (Pi.single i M)))
    simp only [map_mul, AlgEquiv.apply_symm_apply, Pi.mul_apply, Pi.single_eq_same] at h'
    exact h'.symm
  obtain ⟨c, hc⟩ := Matrix.mem_range_scalar_of_commute_single
    (M := W z i) (fun _ _ _ => hcomm _)
  exact ⟨c, by rw [← hc, Matrix.scalar_apply, Matrix.smul_one_eq_diagonal]⟩

/-- Every central element of `A` is `Σ_λ c_λ W⁻¹(1_λ)`. -/
theorem central_eq_sum_of_split (W : A ≃ₐ[R] ((i : ι) → Matrix (d i) (d i) R))
    (z : A) (hz : ∀ x : A, z * x = x * z) :
    ∃ c : ι → R, z = ∑ i, c i • W.symm (Pi.single i 1) := by
  choose c hc using central_block_scalar_of_split W z hz
  refine ⟨c, W.injective ?_⟩
  simp only [map_sum, map_smul, AlgEquiv.apply_symm_apply]
  funext mu
  rw [Finset.sum_apply, Finset.sum_eq_single mu (fun b _ hb => by
      simp [Pi.single_eq_of_ne' hb]) (by simp), hc mu]
  simp

end RingCore

/-! ## Field instantiation: `H_{n+1}(q)` at generic `q` -/

variable {K : Type*} [Field K] (q : K) (hq0 : q ≠ 0)
  (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)

local notation "W" => AnyChar.heckeWedderburnF q hq0 hq2 n

include hq0 hq2 in
/-- A central element of `H_{n+1}(q)` is a scalar on every Wedderburn block. -/
theorem wedderburn_central_block_scalar (z : Hecke K q q⁻¹ n)
    (hz : ∀ x : Hecke K q q⁻¹ n, z * x = x * z) (lam : Nat.Partition (n + 1)) :
    ∃ c : K, (W z) lam = c • (1 : Matrix _ _ K) :=
  central_block_scalar_of_split W z hz lam

include hq0 hq2 in
/-- **The `e_λ` span the centre**: every central element is `Σ_λ c_λ e_λ`. -/
theorem central_eq_sum_centralIdem (z : Hecke K q q⁻¹ n)
    (hz : ∀ x : Hecke K q q⁻¹ n, z * x = x * z) :
    ∃ c : Nat.Partition (n + 1) → K, z = ∑ lam, c lam • centralIdem q n lam := by
  obtain ⟨c, hc⟩ := central_eq_sum_of_split W z hz
  exact ⟨c, by simp only [centralIdem_eq_symm q hq0 hq2 n]; exact hc⟩

include hq0 hq2 in
/-- **Primitivity in the centre**: for every central idempotent `f`, `f e_λ ∈ {0, e_λ}`. -/
theorem centralIdem_primitive (f : Hecke K q q⁻¹ n)
    (hf : ∀ x : Hecke K q q⁻¹ n, f * x = x * f) (hff : f * f = f)
    (lam : Nat.Partition (n + 1)) :
    f * centralIdem q n lam = 0 ∨ f * centralIdem q n lam = centralIdem q n lam := by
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
    rcases eq_zero_or_eq_zero_of_smul_eq_zero h2 with h3 | h3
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

/-! ## The projectors in the uniform seminormal representations

The explicit projector `proj q n T` of a standard tableau `T`, a polynomial in the Jucys–Murphy elements,
acts in the seminormal representations `rep` of `HeckeSplittingUniform` as the projection to the basis
vector of `T`: its values vanish at every other tableau, of any shape (`rep_proj_apply_of_ne`), it does
not change the value at `T` (`rep_proj_apply_self`), and its trace is `1` on the block of `T` and `0` on
the others (`trace_rep_proj`).  Both sides are compared through the eigenvalues of the Jucys–Murphy
elements, which tell the tableaux apart. -/

section SeminormalProjectors

open QOU.SchurWeyl QOU.SchurWeyl.UniformSplitting QOU.Mathlib
  QOU.BraidKnot.ExplicitCentralIdempotentGeneral QOU.BraidKnot.CentralIdempotentInvolution
open QOU.SchurWeyl.JMProjector QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.HeckeSeparable
  QOU.BraidKnot.SeminormalGeneral
open QOU.BraidKnot
open QOU.SchurWeyl.SemisimpleCriterion (exists_cont_ne exists_cell_ne Blocks)

include hq2 in
/-- For `q` not a root of unity in a field, every `1 + q² + ⋯ + q^{2(k-1)}`, `k ≥ 1`, is a unit. -/
theorem qIntUnits_of_notRootOfUnity (N : ℕ) : QIntUnits (Units.mk0 q hq0) N := by
  intro k h1 _
  rw [isUnit_iff_ne_zero]
  intro h0
  have h := geom_sum_mul (q ^ 2) k
  rw [show ∑ i ∈ Finset.range k, (q ^ 2) ^ i = 0 from h0, zero_mul, ← pow_mul] at h
  exact hq2 (2 * k) (by omega) (sub_eq_zero.1 h.symm)

include hq2 in
theorem qz_eq_qInt2 (c : ℤ) : qz (Units.mk0 q hq0) c = qInt2 q c := by
  have hs : q ^ 2 - 1 ≠ 0 := sub_ne_zero.mpr (GenericParameter.sq_ne_one hq2)
  refine mul_left_cancel₀ hs ?_
  rw [sq_sub_one_mul_qInt2 q hq0]
  refine (sq_sub_one_mul_qz (Units.mk0 q hq0) c).trans ?_
  simp [QOU.BraidKnot.SeminormalGeneral.qpow2]

include hq0 in
theorem jm_eq_smul_jmAdd : ∀ k, jm q q⁻¹ n k = q • jmAdd q n k
  | 0 => by simp [jm, jmAdd, jmAddIn]
  | k + 1 => by
      by_cases hk : k < n
      · rw [jm, dif_pos hk, jm_eq_smul_jmAdd k,
          show jmAdd q n (k + 1) = _ from jmAddIn_succ q _ hk, smul_add, smul_smul,
          mul_inv_cancel₀ hq0, one_smul, mul_smul_comm, smul_mul_assoc, add_comm]
      · rw [jm, dif_neg hk, jm_eq_smul_jmAdd k,
          show jmAdd q n (k + 1) = _ from jmAddIn_succ_of_le q _ (by omega)]

include hq0 hq2 in
theorem jmAdd_mul_proj {lam : Nat.Partition (n + 1)}
    (T : QOU.Mathlib.StandardYoungTableau (partitionShape lam)) {k : ℕ} (hk : k ≤ n) :
    jmAdd q n k * proj q n T = qInt2 q (contentVec T k) • proj q n T := by
  refine (AnyChar.heckeWedderburnF q hq0 hq2 n).injective ?_
  rw [map_mul, map_smul, proj_eq_symm q hq0 hq2 n, AlgEquiv.apply_symm_apply]
  funext nu
  rw [Pi.mul_apply, Pi.smul_apply]
  by_cases hn : nu = lam
  · subst hn
    rw [Pi.single_eq_same]
    have e : AnyChar.heckeWedderburnF q hq0 hq2 n (jmAdd q n k) nu
        = seminormalRep q hq0 hq2 n (partitionShape_card_succ nu) (jmAdd q n k) := rfl
    rw [e, seminormalRep_jmAdd q hq0 hq2 n _ k hk]
    ext S U
    by_cases hS : T = S
    · subst hS; simp
    · simp [hS]
  · rw [Pi.single_eq_of_ne hn, mul_zero, smul_zero]
/-- The values of the projector of `T` vanish at every tableau other than `T`, of any shape. -/
theorem rep_proj_apply_of_ne {lam mu : Nat.Partition (n + 1)}
    (T : QOU.Mathlib.StandardYoungTableau (partitionShape lam))
    (S : SeminormalGeneral.SYT (partitionShape mu) (n + 1))
    (hne : (⟨lam, SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam) T⟩ :
      Σ lam : Nat.Partition (n + 1), SeminormalGeneral.SYT (partitionShape lam) (n + 1)) ≠ ⟨mu, S⟩)
    (f : SeminormalGeneral.SYT (partitionShape mu) (n + 1) → K) :
    rep (qIntUnits_of_notRootOfUnity q hq0 hq2 (n + 1)) (partitionShape mu) (proj q n T) f S = 0 := by
  set h := qIntUnits_of_notRootOfUnity q hq0 hq2 (n + 1)
  let T' := SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam) T
  obtain ⟨k, hk0, hkn⟩ := exists_cont_ne T'.2 S.2
    (exists_cell_ne partitionShape_injective (U := ⟨lam, T'⟩) (V := ⟨mu, S⟩) hne)
  have hu : IsUnit (qz (Units.mk0 q hq0) (cont (T'.1 k).1) - qz (Units.mk0 q hq0) (cont (S.1 k).1)) := by
    rw [qz_sub]; exact (isUnit_qpow2 _ _).mul (h.isUnit hk0 hkn)
  have hc : cont (T'.1 k).1 = contentVec T k := rfl
  have h1 : jm q q⁻¹ n k * proj q n T = (q * qz (Units.mk0 q hq0) (cont (T'.1 k).1)) • proj q n T := by
    rw [jm_eq_smul_jmAdd q hq0 n, smul_mul_assoc, jmAdd_mul_proj q hq0 hq2 n T (Nat.lt_succ_iff.1 k.2),
      smul_smul, hc, qz_eq_qInt2 q hq0 hq2]
  have h2 := congrArg (fun y => rep h (partitionShape mu) y f S) h1
  have h3 : rep h (partitionShape mu) (jm q q⁻¹ n k * proj q n T) f S
      = q * qz (Units.mk0 q hq0) (cont (S.1 k).1) * rep h (partitionShape mu) (proj q n T) f S := by
    rw [map_mul, Module.End.mul_apply]
    exact rep_jm h _ k k.2 _ S
  have h4 : rep h (partitionShape mu)
        ((q * qz (Units.mk0 q hq0) (cont (T'.1 k).1)) • proj q n T) f S
      = q * qz (Units.mk0 q hq0) (cont (T'.1 k).1) * rep h (partitionShape mu) (proj q n T) f S := by
    rw [map_smul]; rfl
  have h5 : (q * (qz (Units.mk0 q hq0) (cont (T'.1 k).1) - qz (Units.mk0 q hq0) (cont (S.1 k).1)))
      * rep h (partitionShape mu) (proj q n T) f S = 0 := by
    linear_combination h3 - h4 - h2
  exact ((isUnit_iff_ne_zero.2 hq0).mul hu).mul_right_eq_zero.1 h5
/-- The projector of a tableau of shape `λ` vanishes on `V_μ`, `μ ≠ λ`. -/
theorem rep_proj_of_ne {lam mu : Nat.Partition (n + 1)} (hne : mu ≠ lam)
    (T : QOU.Mathlib.StandardYoungTableau (partitionShape lam)) :
    rep (qIntUnits_of_notRootOfUnity q hq0 hq2 (n + 1)) (partitionShape mu) (proj q n T) = 0 :=
  LinearMap.ext fun f => funext fun S => rep_proj_apply_of_ne q hq0 hq2 n T S
    (fun he => hne (congrArg Sigma.fst he).symm) f

/-- The projector of `T` does not change the value at `T`. -/
theorem rep_proj_apply_self {lam : Nat.Partition (n + 1)}
    (T : QOU.Mathlib.StandardYoungTableau (partitionShape lam))
    (f : SeminormalGeneral.SYT (partitionShape lam) (n + 1) → K) :
    rep (qIntUnits_of_notRootOfUnity q hq0 hq2 (n + 1)) (partitionShape lam) (proj q n T) f
        (SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam) T)
      = f (SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam) T) := by
  set h := qIntUnits_of_notRootOfUnity q hq0 hq2 (n + 1)
  have e := congrArg (fun y => rep h (partitionShape lam) y f
    (SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam) T)) (sum_centralIdem q hq0 hq2 n)
  simp only [centralIdem, map_sum, map_one, LinearMap.sum_apply, Finset.sum_apply,
    Module.End.one_apply] at e
  rw [Finset.sum_eq_single lam, Finset.sum_eq_single T] at e
  · exact e
  · intro U _ hU
    refine rep_proj_apply_of_ne q hq0 hq2 n U _ (fun he => hU ?_) f
    simpa using he
  · exact fun hS => absurd (Finset.mem_univ T) hS
  · intro mu _ hmu
    exact Finset.sum_eq_zero fun U _ => rep_proj_apply_of_ne q hq0 hq2 n U _
      (fun he => hmu (congrArg Sigma.fst he)) f
  · exact fun hS => absurd (Finset.mem_univ lam) hS

/-- The trace of a projector is `1` on its block and `0` on the others. -/
theorem trace_rep_proj {lam : Nat.Partition (n + 1)}
    (T : QOU.Mathlib.StandardYoungTableau (partitionShape lam)) (mu : Nat.Partition (n + 1)) :
    ∑ S, rep (qIntUnits_of_notRootOfUnity q hq0 hq2 (n + 1)) (partitionShape mu) (proj q n T)
        (Pi.single S 1) S = if mu = lam then 1 else 0 := by
  split_ifs with hm
  · subst hm
    rw [Finset.sum_eq_single (SeminormalBridge.sytEquivFilling (partitionShape_card_succ mu) T)
      (fun S _ hS => rep_proj_apply_of_ne q hq0 hq2 n T S (fun he => hS (by simpa using he.symm)) _)
      (fun hS => absurd (Finset.mem_univ _) hS), rep_proj_apply_self q hq0 hq2 n T, Pi.single_eq_same]
  · rw [rep_proj_of_ne q hq0 hq2 n hm T]; simp

end SeminormalProjectors

end QOU.BraidKnot.ExplicitCentralIdempotentCentreBasis
