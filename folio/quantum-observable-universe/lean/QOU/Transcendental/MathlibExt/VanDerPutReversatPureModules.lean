import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.LinearAlgebra.Dimension.Free
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Analysis.Complex.Basic
import Mathlib.Data.Int.GCD
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition

/-!
# van der Put–Reversat, Prop. 1.3: the irreducible `q`-difference modules over `ℂ((z))`

-- Ref: [afst-2007-6-16-3-665-0] van der Put, Reversat, *Galois theory of q-difference
--   equations*, Ann. Fac. Sci. Toulouse Math. (6) XVI:3 (2007) 665–718,
--   Prop. 1.3 (§1.4, p. 670 = paper p. 7), Cor. 1.5 (p. 671); notation §1.1 (p. 667).

## Scope modelled

* **Base field.** The source states Prop. 1.3 over `K = ℂ({z})` (convergent Laurent series) and
  Cor. 1.5 says it holds verbatim over `K̂ = ℂ((z))`.  Mathlib has no `ℂ({z})`; we work over
  `K̂`, which Cor. 1.5 makes a faithful setting.  `K̂` is written `HahnSeries ℤ ℂ`, which is the
  definition of `LaurentSeries ℂ`: the modules `Mathlib.RingTheory.LaurentSeries` and
  `…HahnSeries.Summable` (which carry the abbreviation and the `Field` instance) have no olean
  in this container's restored cache, so only the commutative-ring structure of `K̂` is used.
  That suffices: the source's §1.1 definition of a difference module is a *free finitely
  generated* module over the difference ring, which is what we encode.
* **The difference field** `φ f(z) = f(qz)`, i.e. `∑ aₘ zᵐ ↦ ∑ qᵐ aₘ zᵐ`: built here as a
  `RingEquiv` (`phi`), with `φ(a zᵐ) = qᵐ a zᵐ` and `φ|_ℂ = id` proved.
* **Difference modules, morphisms, isomorphisms, irreducibility**: `DiffStructure`,
  `DiffHom`, `DiffIso`, `DiffStructure.IsIrreducible` (§1.1 of the source).
* **The module `E = Res_{K̂_n/K̂} E(c z^{t/n})`**, built *without* `K̂_n = K̂(z^{1/n})` as an
  explicit structure on `K̂^n` (`resE`): `eᵢ` stands for `z^{i/n} e`, and
  `Φ eᵢ = pⁱ c z^{⌊(i+t)/n⌋} e_{(i+t) mod n}`, extended `φ`-semilinearly.  Here `p` is a fixed
  `n`-th root of `q`, standing for the source's `q^{1/n} := e^{2πiτ/n}` (§1.1: `τ` is fixed with
  `e^{2πiτ} = q` and `φ(z^λ) = q^λ z^λ`).  `p` is a parameter of the model; statement (1) is
  for a fixed `p`, as in the source.

## What is proved

* `phi` is a ring automorphism of `K̂`, `phi_mono`, `phi_C`, and `phi_ne_refl` (non-vacuity).
* `phi_fixed_eq_C`: for `0 < ‖q‖ < 1`, the `φ`-invariants of `K̂` are the constants `ℂ`
  (the ingredient behind "End = ℂ" in (2), applied to `q^n` it covers `φ^n`).
* `resE` is a difference module of dimension `n` (`finrank_resE`).
* **Part (1)**: `resE_isoRootOfUnity` is the explicit isomorphism
  `E(c z^{t/n}) ≅ E(c ζ^t z^{t/n})` for `ζⁿ = 1` (the Galois map `a(w)e ↦ a(ζw)e'`,
  `w = z^{1/n}`), and `resE_depends_only_on_pow` deduces, using `gcd(t, n) = 1` (Bézout), that
  `E` depends only on `(t, n, cⁿ)`.

## Named hypotheses (not proved)

* `Prop1_3_part2` — (2): `E` is irreducible, has slope `t/n` (encoded through its cyclic vector:
  `e, Φe, …, Φ^{n-1}e` is a basis and `Φⁿ e = a zᵗ e` with `a ∈ ℂ^*`, so the minimal operator is
  `L = Φⁿ − a zᵗ`, whose Newton polygon is the segment of slope `t/n`; the source has
  `a = q^{t(n−1)/2} cⁿ`), and every `Φ`-equivariant `K̂`-endomorphism is a scalar in `ℂ`.
  The source proves it via the Newton polygon of `L` and `gcd(t, n) = 1`; not formalised here
  (no Newton polygon / slope theory in Mathlib).
* `Prop1_3_part3` — (3): the classification of irreducible difference modules.  Needs the slope
  filtration (§1.3 of the source); out of reach.

## Readings and vacuity

* `q = 0` is excluded by hypothesis (`φ` is not even defined); `0 < ‖q‖ < 1` is imposed where
  the source uses it (`phi_fixed_eq_C`, parts (2), (3)).  `c = 0` and `p = 0` are excluded by
  hypotheses (they make `Φ` non-bijective), `n = 0` by `hn : n ≠ 0`.
* "Irreducible" is read as: nonzero, with no `R[Φ, Φ⁻¹]`-submodule other than `0` and `M`
  (submodules stable under `Φ` and `Φ⁻¹`).
* The source's range `|q|^{1/n} < |c| ≤ 1` plays no role in (1), (2); in (3) it appears as the
  source's `|q| < |cⁿ| ≤ 1`.
* No source error found.

§7c: the base ring is `ℂ` (and `ℂ((z))`), as in the source; `q` is a complex number with
`0 < |q| < 1` there.
-/

open HahnSeries

noncomputable section

namespace VanDerPutReversat

/-- `K̂ = ℂ((z))`, written as `HahnSeries ℤ ℂ` (this is the definition of
`LaurentSeries ℂ`; see the module docstring for why the abbreviation is not used). -/
abbrev Khat := HahnSeries ℤ ℂ

/-- The Laurent monomial `a z^m`. -/
abbrev mono (m : ℤ) (a : ℂ) : Khat := single m a

/-! ### The difference field `(K̂, φ)`, `φ f(z) = f(qz)` -/

/-- Coefficientwise twist `∑ a_m z^m ↦ ∑ q^m a_m z^m`. -/
def twistFun (q : ℂ) (f : Khat) : Khat where
  coeff m := q ^ m * f.coeff m
  isPWO_support' := f.isPWO_support.mono (by
    intro m hm
    simp only [Function.mem_support, ne_eq] at hm ⊢
    exact fun h => hm (by simp [h]))

@[simp] lemma twistFun_coeff (q : ℂ) (f : Khat) (m : ℤ) :
    (twistFun q f).coeff m = q ^ m * f.coeff m := rfl

lemma twistFun_support {q : ℂ} (hq : q ≠ 0) (f : Khat) :
    (twistFun q f).support = f.support := by
  ext m; simp only [HahnSeries.mem_support, twistFun_coeff, ne_eq, mul_eq_zero, not_or]
  exact ⟨fun h => h.2, fun h => ⟨zpow_ne_zero m hq, h⟩⟩

/-- The twist as a ring endomorphism of `K̂` (needs `q ≠ 0` for multiplicativity
only through `q^(i+j) = q^i q^j`). -/
def twistHom (q : ℂ) (hq : q ≠ 0) : Khat →+* Khat where
  toFun := twistFun q
  map_one' := by
    ext m; by_cases h : m = 0 <;> simp [h, HahnSeries.coeff_one]
  map_mul' f g := by
    ext m
    simp only [twistFun_coeff, coeff_mul, Finset.mul_sum]
    have hs : ∀ x, (twistFun q x).support = x.support := twistFun_support hq
    have hA : Finset.antidiagonal (twistFun q f).isPWO_support
        (twistFun q g).isPWO_support m =
        Finset.antidiagonal f.isPWO_support g.isPWO_support m := by
      ext ij; simp only [Finset.mem_antidiagonal, hs]
    rw [hA]
    refine Finset.sum_congr rfl fun ij hij => ?_
    rw [Finset.mem_antidiagonal] at hij
    rw [← hij.2.2, zpow_add₀ hq]; ring
  map_zero' := by ext; simp
  map_add' f g := by ext; simp [mul_add]

/-- **The difference automorphism** `φ` of `K̂ = ℂ((z))`, `φ f(z) = f(qz)`, for `q ≠ 0`. -/
def phi (q : ℂ) (hq : q ≠ 0) : Khat ≃+* Khat :=
  RingEquiv.ofRingHom (twistHom q hq) (twistHom q⁻¹ (inv_ne_zero hq))
    (by ext f m; simp [twistHom, ← mul_assoc, inv_mul_cancel₀ (zpow_ne_zero m hq),
      mul_inv_cancel₀ (zpow_ne_zero m hq)])
    (by ext f m; simp [twistHom, ← mul_assoc, inv_mul_cancel₀ (zpow_ne_zero m hq),
      mul_inv_cancel₀ (zpow_ne_zero m hq)])

@[simp] lemma phi_coeff (q : ℂ) (hq : q ≠ 0) (f : Khat) (m : ℤ) :
    (phi q hq f).coeff m = q ^ m * f.coeff m := rfl

/-- `φ(a z^m) = q^m a z^m`; in particular `φ(z) = q z`. -/
theorem phi_mono (q : ℂ) (hq : q ≠ 0) (m : ℤ) (a : ℂ) :
    phi q hq (mono m a) = mono m (q ^ m * a) := by
  ext k; by_cases h : k = m <;> simp [h]

/-- `φ` fixes the constants `ℂ ⊂ K̂`. -/
theorem phi_C (q : ℂ) (hq : q ≠ 0) (a : ℂ) : phi q hq (C a) = C a := by
  ext k; by_cases h : k = 0 <;> simp [h]

/-- Non-vacuity: for `q ≠ 1`, `φ` is not the identity (it moves `z`). -/
theorem phi_ne_refl (q : ℂ) (hq : q ≠ 0) (hq1 : q ≠ 1) : phi q hq ≠ RingEquiv.refl Khat := by
  intro h
  have := congrArg (fun e : Khat ≃+* Khat => (e (mono 1 1)).coeff 1) h
  simp [phi_mono] at this
  exact hq1 this

/-! ### Difference modules (source §1.1) -/

variable {R : Type*} [CommRing R]

/-- A difference-module structure on an `R`-module `M` over the difference ring `(R, φ)`
(source §1.1): an additive bijection `Φ` with `Φ(r m) = φ(r) Φ(m)`.  A *difference
module* is such an `M` which is free and finitely generated; that is imposed as the
instance hypotheses `[Module.Free R M] [Module.Finite R M]` wherever it is used. -/
structure DiffStructure (φ : R ≃+* R) (M : Type*) [AddCommGroup M] [Module R M] where
  /-- the action of `Φ` on `M` -/
  Φ : M ≃+ M
  /-- `φ`-semilinearity -/
  map_smul : ∀ (r : R) (m : M), Φ (r • m) = φ r • Φ m

variable {φ : R ≃+* R}

/-- A morphism of difference modules: an `R`-linear map commuting with `Φ`. -/
structure DiffHom {M N : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]
    (DM : DiffStructure φ M) (DN : DiffStructure φ N) where
  /-- the underlying linear map -/
  toLin : M →ₗ[R] N
  comm : ∀ m, toLin (DM.Φ m) = DN.Φ (toLin m)

/-- An isomorphism of difference modules: an `R`-linear equivalence commuting with `Φ`. -/
structure DiffIso {M N : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]
    (DM : DiffStructure φ M) (DN : DiffStructure φ N) where
  /-- the underlying linear equivalence -/
  toLinEquiv : M ≃ₗ[R] N
  comm : ∀ m, toLinEquiv (DM.Φ m) = DN.Φ (toLinEquiv m)

/-- `M` is *irreducible*: nonzero, and its only `R`-submodules stable under `Φ` and `Φ⁻¹`
(the `R[Φ,Φ⁻¹]`-submodules) are `⊥` and `⊤`. -/
def DiffStructure.IsIrreducible {M : Type*} [AddCommGroup M] [Module R M]
    (D : DiffStructure φ M) : Prop :=
  Nontrivial M ∧ ∀ W : Submodule R M, (∀ m, m ∈ W ↔ D.Φ m ∈ W) → W = ⊥ ∨ W = ⊤

/-! ### Monomial difference modules on `R^n` -/

/-- The difference structure on `Fin n → R` with `Φ(eᵢ) = uᵢ e_{σ i}` on the standard
basis, extended `φ`-semilinearly: `(Φ v)_{σ i} = uᵢ φ(vᵢ)`. -/
def monomialDiff (φ : R ≃+* R) {n : ℕ} (σ : Equiv.Perm (Fin n)) (u : Fin n → Rˣ) :
    DiffStructure φ (Fin n → R) where
  Φ :=
    { toFun := fun v j => (u (σ.symm j) : R) * φ (v (σ.symm j))
      invFun := fun w i => φ.symm (((u i)⁻¹ : Rˣ) * w (σ i))
      left_inv := fun v => by
        funext i; simp only [Equiv.symm_apply_apply, ← mul_assoc, Units.inv_mul, one_mul,
          RingEquiv.symm_apply_apply]
      right_inv := fun w => by
        funext j; simp only [RingEquiv.apply_symm_apply, Equiv.apply_symm_apply, ← mul_assoc,
          Units.mul_inv, one_mul]
      map_add' := fun v w => by funext j; simp [mul_add] }
  map_smul r v := by
    funext j; simp only [AddEquiv.coe_mk, Equiv.coe_fn_mk, Pi.smul_apply, smul_eq_mul, map_mul]
    ring

@[simp] lemma monomialDiff_Φ_apply (φ : R ≃+* R) {n : ℕ} (σ : Equiv.Perm (Fin n))
    (u : Fin n → Rˣ) (v : Fin n → R) (i : Fin n) :
    (monomialDiff φ σ u).Φ v (σ i) = (u i : R) * φ (v i) := by
  simp [monomialDiff]


/-! ### The model of `E = Res_{K̂_n/K̂} E(c z^{t/n})` -/

/-- `(i + t) mod n` as an element of `Fin n` (for `n ≠ 0`). -/
def shiftFun (n : ℕ) (hn : n ≠ 0) (t : ℤ) (i : Fin n) : Fin n :=
  ⟨(((i : ℤ) + t) % (n : ℤ)).toNat, by
    have hn' : (0 : ℤ) < n := by exact_mod_cast Nat.pos_of_ne_zero hn
    have h0 := Int.emod_nonneg ((i : ℤ) + t) hn'.ne'
    have h1 := Int.emod_lt_of_pos ((i : ℤ) + t) hn'
    omega⟩

lemma shiftFun_val (n : ℕ) (hn : n ≠ 0) (t : ℤ) (i : Fin n) :
    ((shiftFun n hn t i : ℕ) : ℤ) = ((i : ℤ) + t) % (n : ℤ) := by
  have hn' : (0 : ℤ) < n := by exact_mod_cast Nat.pos_of_ne_zero hn
  have h0 := Int.emod_nonneg ((i : ℤ) + t) hn'.ne'
  simp [shiftFun, Int.toNat_of_nonneg h0]

lemma shiftFun_injective (n : ℕ) (hn : n ≠ 0) (t : ℤ) :
    Function.Injective (shiftFun n hn t) := by
  intro i j h
  have h' := congrArg (fun x : Fin n => ((x : ℕ) : ℤ)) h
  simp only [shiftFun_val] at h'
  have hm : (i : ℤ) ≡ (j : ℤ) [ZMOD n] := Int.ModEq.add_right_cancel' t h'
  have hi := Int.emod_eq_of_lt (Int.natCast_nonneg i) (by exact_mod_cast i.isLt : (i : ℤ) < n)
  have hj := Int.emod_eq_of_lt (Int.natCast_nonneg j) (by exact_mod_cast j.isLt : (j : ℤ) < n)
  have : (i : ℤ) = j := by rw [← hi, ← hj]; exact hm
  exact Fin.ext (by exact_mod_cast this)

/-- The permutation `i ↦ (i + t) mod n` of `Fin n`. -/
def shiftPerm (n : ℕ) (hn : n ≠ 0) (t : ℤ) : Equiv.Perm (Fin n) :=
  Equiv.ofBijective _ (Finite.injective_iff_bijective.mp (shiftFun_injective n hn t))

@[simp] lemma shiftPerm_apply (n : ℕ) (hn : n ≠ 0) (t : ℤ) (i : Fin n) :
    shiftPerm n hn t i = shiftFun n hn t i := rfl

lemma mono_eq_C_mul (m : ℤ) (a : ℂ) : mono m a = C a * mono m 1 := by
  rw [C_apply, single_mul_single, zero_add, mul_one]

/-- The unit `p^i c z^{⌊(i+t)/n⌋}` of `K̂` (`p, c ≠ 0`). -/
def resCoeff (p c : ℂ) (hp : p ≠ 0) (hc : c ≠ 0) (n : ℕ) (t : ℤ) (i : Fin n) : Khatˣ where
  val := mono (((i : ℤ) + t) / (n : ℤ)) (p ^ (i : ℕ) * c)
  inv := mono (-(((i : ℤ) + t) / (n : ℤ))) (p ^ (i : ℕ) * c)⁻¹
  val_inv := by
    rw [single_mul_single, add_neg_cancel, mul_inv_cancel₀ (mul_ne_zero (pow_ne_zero _ hp) hc)]; rfl
  inv_val := by
    rw [single_mul_single, neg_add_cancel, inv_mul_cancel₀ (mul_ne_zero (pow_ne_zero _ hp) hc)]; rfl

/-- **The model of `E = Res_{K̂_n/K̂} E(c z^{t/n})`** as a difference module structure on
`K̂^n`, for a fixed `p` with `p^n = q` (the source's `q^{1/n} = e^{2πiτ/n}`).

`K̂_n = K̂(w)`, `w = z^{1/n}`, has `K̂`-basis `1, w, …, w^{n-1}`; the standard basis vector
`eᵢ` of `K̂^n` stands for `wⁱ e`.  With `φ(w) = p w` and `Φ e = c w^t e`,
`Φ(wⁱ e) = pⁱ c w^{i+t} e = pⁱ c z^{⌊(i+t)/n⌋} w^{(i+t) mod n} e`, which is
`Φ eᵢ = pⁱ c z^{⌊(i+t)/n⌋} e_{(i+t) mod n}`.  Extended `φ`-semilinearly this is exactly
the `K̂`-difference module obtained by restricting `K̂_n e` to `K̂`. -/
def resE (q : ℂ) (hq : q ≠ 0) (n : ℕ) (hn : n ≠ 0) (t : ℤ) (p c : ℂ) (hp : p ≠ 0)
    (hc : c ≠ 0) : DiffStructure (phi q hq) (Fin n → Khat) :=
  monomialDiff (phi q hq) (shiftPerm n hn t) (resCoeff p c hp hc n t)

/-- `dim_{K̂} E = n` (`= [K̂_n : K̂] · dim_{K̂_n} E(c z^{t/n})`). -/
theorem finrank_resE (n : ℕ) : Module.finrank Khat (Fin n → Khat) = n :=
  Module.finrank_fin_fun Khat

lemma zpow_shift (n : ℕ) (hn : n ≠ 0) (t : ℤ) {ζ : ℂ} (hζ : ζ ^ n = 1) (i : Fin n) :
    ζ ^ ((shiftPerm n hn t i : ℕ) : ℤ) = ζ ^ t * ζ ^ ((i : ℕ) : ℤ) := by
  have hζ0 : ζ ≠ 0 := by
    rintro rfl; simp [zero_pow hn] at hζ
  rw [shiftPerm_apply, shiftFun_val, ← zpow_add₀ hζ0]
  have h := Int.emod_add_mul_ediv ((i : ℤ) + t) (n : ℤ)
  conv_rhs => rw [add_comm t, ← h]
  rw [zpow_add₀ hζ0, zpow_mul, zpow_natCast, hζ, one_zpow, mul_one]

/-- The explicit isomorphism `E(c z^{t/n}) ≅ E(c ζ^t z^{t/n})` for `ζ^n = 1`: on `K̂_n` it is
the Galois automorphism `w ↦ ζ w` (`a(w) e ↦ a(ζ w) e'`), i.e. `eᵢ ↦ ζⁱ eᵢ` on `K̂^n`. -/
def resE_isoRootOfUnity (q : ℂ) (hq : q ≠ 0) (n : ℕ) (hn : n ≠ 0) (t : ℤ) (p c : ℂ)
    (hp : p ≠ 0) (hc : c ≠ 0) {ζ : ℂ} (hζ : ζ ^ n = 1) :
    DiffIso (resE q hq n hn t p c hp hc)
      (resE q hq n hn t p (c * ζ ^ t) hp
        (mul_ne_zero hc (zpow_ne_zero _ (by rintro rfl; simp [zero_pow hn] at hζ)))) where
  toLinEquiv :=
    { toFun := fun (v : Fin n → Khat) (i : Fin n) => C (ζ ^ (i : ℕ)) * v i
      invFun := fun (v : Fin n → Khat) (i : Fin n) => C ((ζ ^ (i : ℕ))⁻¹) * v i
      map_add' := fun v w => by funext i; simp only [Pi.add_apply]; ring
      map_smul' := fun r v => by
        funext i; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring
      left_inv := fun v => by
        have hζ0 : ζ ≠ 0 := by rintro rfl; simp [zero_pow hn] at hζ
        funext i
        show _ * (_ * _) = _
        rw [← mul_assoc, ← map_mul, inv_mul_cancel₀ (pow_ne_zero _ hζ0), map_one, one_mul]
      right_inv := fun v => by
        have hζ0 : ζ ≠ 0 := by rintro rfl; simp [zero_pow hn] at hζ
        funext i
        show _ * (_ * _) = _
        rw [← mul_assoc, ← map_mul, mul_inv_cancel₀ (pow_ne_zero _ hζ0), map_one, one_mul] }
  comm := fun v => by
    funext (j : Fin n)
    obtain ⟨i, rfl⟩ := (shiftPerm n hn t).surjective j
    simp only [LinearEquiv.coe_mk, LinearMap.coe_mk, AddHom.coe_mk, resE,
      monomialDiff_Φ_apply, map_mul, phi_C, resCoeff, Units.val_mk]
    have h := zpow_shift n hn t hζ i
    rw [zpow_natCast, zpow_natCast] at h
    rw [h]
    rw [mono_eq_C_mul _ (p ^ (i : ℕ) * c), mono_eq_C_mul _ (p ^ (i : ℕ) * (c * ζ ^ t))]
    simp only [map_mul]
    ring

/-- For `0 < ‖q‖ < 1`, an element of `K̂` fixed by `φ` is a constant.  (Applied to `qⁿ` this says
the `φⁿ`-invariants of `K̂` are `ℂ`.) -/
theorem phi_fixed_eq_C (q : ℂ) (hq : q ≠ 0) (hq1 : ‖q‖ < 1) (a : Khat)
    (ha : phi q hq a = a) : a = C (a.coeff 0) := by
  ext m
  by_cases hm : m = 0
  · subst hm; simp
  · have h := congrArg (fun f : Khat => f.coeff m) ha
    simp only [phi_coeff] at h
    have hqm : q ^ m ≠ 1 := by
      intro h1
      have hn := congrArg norm h1
      rw [norm_zpow, norm_one] at hn
      have hpos : 0 < ‖q‖ := norm_pos_iff.mpr hq
      exact hm ((zpow_right_injective₀ hpos hq1.ne) (by simpa using hn))
    have : (q ^ m - 1) * a.coeff m = 0 := by rw [sub_mul, h, one_mul, sub_self]
    rcases mul_eq_zero.mp this with h0 | h0
    · exact absurd (sub_eq_zero.mp h0) hqm
    · simp [h0, hm]

/-- **Prop. 1.3 (1)**: `E = Res(E(c z^{t/n}))` depends only on `t`, `n` and `cⁿ`
(for `gcd(t, n) = 1`, as in the source). -/
theorem resE_depends_only_on_pow (q : ℂ) (hq : q ≠ 0) (n : ℕ) (hn : n ≠ 0) (t : ℤ)
    (hgcd : Int.gcd t n = 1) (p c c' : ℂ) (hp : p ≠ 0) (hc : c ≠ 0) (hc' : c' ≠ 0)
    (hpow : c' ^ n = c ^ n) :
    Nonempty (DiffIso (resE q hq n hn t p c hp hc) (resE q hq n hn t p c' hp hc')) := by
  obtain ⟨ζ', hζ'n, hkey⟩ : ∃ ζ' : ℂ, ζ' ^ n = 1 ∧ c * ζ' ^ t = c' := by
    set ζ := c' / c with hζdef
    have hζ0 : ζ ≠ 0 := div_ne_zero hc' hc
    have hζn : ζ ^ n = 1 := by
      rw [hζdef, div_pow, hpow, div_self (pow_ne_zero _ hc)]
    have hb := Int.gcd_eq_gcd_ab t (n : ℤ)
    rw [hgcd, Nat.cast_one] at hb
    refine ⟨ζ ^ (Int.gcdA t n), ?_, ?_⟩
    · rw [← zpow_natCast, ← zpow_mul, mul_comm, zpow_mul, zpow_natCast, hζn, one_zpow]
    · have hz : ζ ^ (t * Int.gcdA t n) = ζ := by
        have h1 : t * Int.gcdA t n = 1 - (n : ℤ) * Int.gcdB t n := by linarith
        rw [h1, zpow_sub₀ hζ0, zpow_one, zpow_mul, zpow_natCast, hζn, one_zpow, div_one]
      rw [← zpow_mul, mul_comm (Int.gcdA t n) t, hz, hζdef]
      field_simp
  subst hkey
  exact ⟨resE_isoRootOfUnity q hq n hn t p c hp hc hζ'n⟩

/-! ### Parts (2) and (3), as named hypotheses -/

/-- `D` has *slope `t/n`, witnessed by a cyclic vector*: there is `e` with
`e, Φe, …, Φ^{n-1}e` a basis and `Φⁿ e = a zᵗ e` for some `a ∈ ℂ^*`; then the minimal monic
operator of `e` is `L = Φⁿ − a zᵗ`, whose Newton polygon is one segment of slope `t/n`. -/
def DiffStructure.HasCyclicSlope {M : Type*} [AddCommGroup M] [Module Khat M]
    {φ : Khat ≃+* Khat} (D : DiffStructure φ M) (t : ℤ) (n : ℕ) : Prop :=
  ∃ e : M, LinearIndependent Khat (fun k : Fin n => (⇑D.Φ)^[k] e) ∧
    Submodule.span Khat (Set.range fun k : Fin n => (⇑D.Φ)^[k] e) = ⊤ ∧
    ∃ a : ℂ, a ≠ 0 ∧ (⇑D.Φ)^[n] e = mono t a • e

/-- **Prop. 1.3 (2)** (named hypothesis): for `0 < |q| < 1`, `gcd(t, n) = 1`, `pⁿ = q` and
`c ≠ 0`, the module `E = Res(E(c z^{t/n}))` is irreducible, of dimension `n` (proved separately
as `finrank_resE`) and slope `t/n`, and every `K̂`-linear endomorphism of `E` commuting with `Φ`
is multiplication by a scalar in `ℂ`.
Cited result: afst-2007-6-16-3-665-0#proposition:1.3 -/
def Prop1_3_part2 : Prop :=
  ∀ (q : ℂ) (hq : q ≠ 0), ‖q‖ < 1 →
  ∀ (n : ℕ) (hn : n ≠ 0) (t : ℤ), Int.gcd t n = 1 →
  ∀ (p c : ℂ) (hp : p ≠ 0) (hc : c ≠ 0), p ^ n = q →
    (resE q hq n hn t p c hp hc).IsIrreducible ∧
    (resE q hq n hn t p c hp hc).HasCyclicSlope t n ∧
    ∀ f : DiffHom (resE q hq n hn t p c hp hc) (resE q hq n hn t p c hp hc),
      ∃ a : ℂ, ∀ v, f.toLin v = (C a : Khat) • v

/-- **Prop. 1.3 (3)** (named hypothesis): fix `0 < |q| < 1` and `n`-th roots `p n` of `q`
(the source's `e^{2πiτ/n}`).  Every irreducible difference module `M` over `K̂` is isomorphic to
`Res(E(c z^{t/n}))` for some `t`, `n ≥ 1`, `c` with `gcd(t, n) = 1` and `|q| < |cⁿ| ≤ 1`, and
`(t, n, cⁿ)` is unique.
Cited result: afst-2007-6-16-3-665-0#proposition:1.3 -/
def Prop1_3_part3 : Prop :=
  ∀ (q : ℂ) (hq : q ≠ 0), ‖q‖ < 1 →
  ∀ (p : ℕ → ℂ) (hp : ∀ n, p n ≠ 0), (∀ n, n ≠ 0 → p n ^ n = q) →
  ∀ (M : Type) [AddCommGroup M] [Module Khat M] [Module.Free Khat M] [Module.Finite Khat M]
    (D : DiffStructure (phi q hq) M), D.IsIrreducible →
    (∃ (n : ℕ) (hn : n ≠ 0) (t : ℤ) (c : ℂ) (hc : c ≠ 0),
        Int.gcd t n = 1 ∧ ‖q‖ < ‖c ^ n‖ ∧ ‖c ^ n‖ ≤ 1 ∧
        Nonempty (DiffIso D (resE q hq n hn t (p n) c (hp n) hc))) ∧
    (∀ (n : ℕ) (hn : n ≠ 0) (t : ℤ) (c : ℂ) (hc : c ≠ 0)
        (n' : ℕ) (hn' : n' ≠ 0) (t' : ℤ) (c' : ℂ) (hc' : c' ≠ 0),
        Int.gcd t n = 1 → ‖q‖ < ‖c ^ n‖ → ‖c ^ n‖ ≤ 1 →
        Int.gcd t' n' = 1 → ‖q‖ < ‖c' ^ n'‖ → ‖c' ^ n'‖ ≤ 1 →
        Nonempty (DiffIso D (resE q hq n hn t (p n) c (hp n) hc)) →
        Nonempty (DiffIso D (resE q hq n' hn' t' (p n') c' (hp n') hc')) →
        n = n' ∧ t = t' ∧ c ^ n = c' ^ n)

end VanDerPutReversat
