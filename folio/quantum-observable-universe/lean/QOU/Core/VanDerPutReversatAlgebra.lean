import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.Data.Int.GCD
import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# QOU.Core.VanDerPutReversatAlgebra — pre-fibre (`T2`) `q`-difference algebra over `K((z))`

Algebraic definitions and theorems extracted from
`QOU.Transcendental.MathlibExt.VanDerPutReversatPureModules`
(per-theorem transcendental strangler, `skills/local/qou-lean-rules.md` §7c, §7e), formulated at
pre-transcription Stage `T2` (`[CommRing K]`, `[SMul R M]`, `AddMonoidHom` / `AddEquiv`, zero
`Module` / `LinearMap` / `Matrix` / `Field`).

-- Ref: [afst-2007-6-16-3-665-0] van der Put, Reversat, *Galois theory of q-difference
--   equations*, Ann. Fac. Sci. Toulouse Math. (6) XVI:3 (2007) 665–718,
--   §1.1 (p. 667), Prop. 1.3 (1) (§1.4, p. 670), Cor. 1.5 (p. 671).

Everything before the archimedean fixed-field lemma `0 < ‖q‖ < 1 ⇒ K̂^φ = K` (and the
post-transcription `finrank` specialization) holds over any commutative ring `K` with invertible
parameters `q, p, c ∈ Kˣ` and `K̂ = HahnSeries ℤ K`:

* `KhatR`, `monoR`, `twistFunR`, `twistHomR`, `phiR`: the difference automorphism
  `φ(∑ aₘ zᵐ) = ∑ qᵐ aₘ zᵐ` of `K((z))`, `phiR_mono`, `phiR_C`, `phiR_ne_refl`.
* `DiffStructure`, `DiffHom`, `DiffIso`, `monomialDiff`: difference structures and morphisms over
  `[CommRing R]` and `[AddCommGroup M] [SMul R M]`.
* `shiftFun`, `shiftPerm`, `resCoeffR`, `resER`: the restricted difference structure
  `Res_{K̂_n/K̂} E(c z^{t/n})` on `Fin n → K̂`.
* `resER_isoRootOfUnity`, `resER_depends_only_on_pow`: Prop. 1.3 (1) over any commutative ring `K`
  via Bézout (`gcd(t, n) = 1`) in the unit group `Kˣ`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.VanDerPutReversatAlgebra

open HahnSeries

noncomputable section

section DifferenceRing

variable {K : Type*} [CommRing K]

/-- `K̂ = K((z))`, written as `HahnSeries ℤ K`. -/
abbrev KhatR (K : Type*) [Zero K] := HahnSeries ℤ K

/-- The Laurent monomial `a z^m` in `HahnSeries ℤ K`. -/
abbrev monoR {K : Type*} [Zero K] (m : ℤ) (a : K) : KhatR K := single m a

private lemma unit_mul_eq_zero (u : Kˣ) (x : K) : (u : K) * x = 0 ↔ x = 0 := by
  constructor
  · intro h
    calc x = (↑u⁻¹ : K) * ((u : K) * x) := by rw [← mul_assoc, Units.inv_mul, one_mul]
      _ = 0 := by rw [h, mul_zero]
  · rintro rfl; exact mul_zero _

/-- Coefficientwise twist `∑ a_m z^m ↦ ∑ q^m a_m z^m` for a unit `q : Kˣ`. -/
def twistFunR (q : Kˣ) (f : KhatR K) : KhatR K where
  coeff m := ((q ^ m : Kˣ) : K) * f.coeff m
  isPWO_support' := f.isPWO_support.mono (by
    intro m hm
    simp only [Function.mem_support, ne_eq] at hm ⊢
    exact fun h => hm (by simp [h]))

@[simp] lemma twistFunR_coeff (q : Kˣ) (f : KhatR K) (m : ℤ) :
    (twistFunR q f).coeff m = ((q ^ m : Kˣ) : K) * f.coeff m := rfl

lemma twistFunR_support (q : Kˣ) (f : KhatR K) :
    (twistFunR q f).support = f.support := by
  ext m
  simp only [HahnSeries.mem_support, twistFunR_coeff, ne_eq, unit_mul_eq_zero]

/-- The twist as a ring endomorphism of `K̂`. -/
def twistHomR (q : Kˣ) : KhatR K →+* KhatR K where
  toFun := twistFunR q
  map_one' := by
    ext m; by_cases h : m = 0 <;> simp [h, HahnSeries.coeff_one]
  map_mul' f g := by
    ext m
    simp only [twistFunR_coeff, coeff_mul, Finset.mul_sum]
    have hs : ∀ x, (twistFunR q x).support = x.support := twistFunR_support q
    have hA : Finset.addAntidiagonal (twistFunR q f).isPWO_support
        (twistFunR q g).isPWO_support m =
        Finset.addAntidiagonal f.isPWO_support g.isPWO_support m := by
      ext ij; simp only [Finset.mem_addAntidiagonal, hs]
    rw [hA]
    refine Finset.sum_congr rfl fun ij hij => ?_
    rw [Finset.mem_addAntidiagonal] at hij
    have hpow : ((q ^ m : Kˣ) : K) = ((q ^ ij.1 : Kˣ) : K) * ((q ^ ij.2 : Kˣ) : K) := by
      rw [← hij.2.2, zpow_add, Units.val_mul]
    rw [hpow]
    ring
  map_zero' := by ext; simp
  map_add' f g := by ext; simp [mul_add]

/-- **The difference automorphism** `φ` of `K̂ = K((z))`, `φ f(z) = f(qz)`, for `q : Kˣ`. -/
def phiR (q : Kˣ) : KhatR K ≃+* KhatR K :=
  RingEquiv.ofHomInv (twistHomR q) (twistHomR q⁻¹)
    (by ext f m; simp [twistHomR, ← mul_assoc])
    (by ext f m; simp [twistHomR, ← mul_assoc])

@[simp] lemma phiR_coeff (q : Kˣ) (f : KhatR K) (m : ℤ) :
    (phiR q f).coeff m = ((q ^ m : Kˣ) : K) * f.coeff m := rfl

/-- `φ(a z^m) = q^m a z^m`; in particular `φ(z) = q z`. -/
theorem phiR_mono (q : Kˣ) (m : ℤ) (a : K) :
    phiR q (monoR m a) = monoR m (((q ^ m : Kˣ) : K) * a) := by
  ext k; by_cases h : k = m <;> simp [h, monoR]

/-- `φ` fixes the constants `K ⊂ K̂`. -/
theorem phiR_C (q : Kˣ) (a : K) : phiR q (C a) = C a := by
  ext k; by_cases h : k = 0 <;> simp [h]

/-- Non-vacuity: for `q ≠ 1` over a nontrivial commutative ring, `φ` is not the identity. -/
theorem phiR_ne_refl [Nontrivial K] (q : Kˣ) (hq1 : q ≠ 1) :
    phiR q ≠ RingEquiv.refl (KhatR K) := by
  intro h
  have := congrArg (fun e : KhatR K ≃+* KhatR K => (e (monoR 1 1)).coeff 1) h
  simp [phiR_mono, monoR] at this
  exact hq1 this

lemma monoR_eq_C_mul (m : ℤ) (a : K) : monoR m a = C a * monoR m (1 : K) := by
  rw [C_apply, monoR, single_mul_single, zero_add, mul_one]

end DifferenceRing

section DifferenceStructures

variable {R : Type*} [CommRing R]

/-- A difference structure on an additive group `M` with `R`-scaling over `(R, φ)` (source §1.1):
an additive bijection `Φ` with `Φ(r • m) = φ(r) • Φ(m)`. -/
structure DiffStructure (φ : R ≃+* R) (M : Type*) [AddCommGroup M] [SMul R M] where
  /-- the action of `Φ` on `M` -/
  Φ : M ≃+ M
  /-- `φ`-semilinearity -/
  map_smul : ∀ (r : R) (m : M), Φ (r • m) = φ r • Φ m

variable {φ : R ≃+* R}

/-- A morphism of difference structures: an `R`-equivariant additive homomorphism commuting with `Φ`. -/
structure DiffHom {M N : Type*} [AddCommGroup M] [SMul R M] [AddCommGroup N] [SMul R N]
    (DM : DiffStructure φ M) (DN : DiffStructure φ N) where
  /-- the underlying additive map -/
  toAddHom : M →+ N
  /-- `R`-scaling compatibility -/
  map_smul : ∀ (r : R) (m : M), toAddHom (r • m) = r • toAddHom m
  /-- equivariance with `Φ` -/
  comm : ∀ m, toAddHom (DM.Φ m) = DN.Φ (toAddHom m)

/-- An isomorphism of difference structures: an `R`-equivariant additive equivalence commuting with `Φ`. -/
structure DiffIso {M N : Type*} [AddCommGroup M] [SMul R M] [AddCommGroup N] [SMul R N]
    (DM : DiffStructure φ M) (DN : DiffStructure φ N) where
  /-- the underlying additive equivalence -/
  toAddEquiv : M ≃+ N
  /-- `R`-scaling compatibility -/
  map_smul : ∀ (r : R) (m : M), toAddEquiv (r • m) = r • toAddEquiv m
  /-- equivariance with `Φ` -/
  comm : ∀ m, toAddEquiv (DM.Φ m) = DN.Φ (toAddEquiv m)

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

end DifferenceStructures

section RestrictedModel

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

lemma zpow_shiftR {G : Type*} [CommGroup G] (n : ℕ) (hn : n ≠ 0) (t : ℤ) {ζ : G}
    (hζ : ζ ^ n = 1) (i : Fin n) :
    ζ ^ ((shiftPerm n hn t i : ℕ) : ℤ) = ζ ^ t * ζ ^ ((i : ℕ) : ℤ) := by
  rw [shiftPerm_apply, shiftFun_val, ← zpow_add]
  have h := Int.emod_add_mul_ediv ((i : ℤ) + t) (n : ℤ)
  conv_rhs => rw [add_comm t, ← h]
  rw [zpow_add, zpow_mul, zpow_natCast, hζ, one_zpow, mul_one]

variable {K : Type*} [CommRing K]

/-- The unit `p^i c z^{⌊(i+t)/n⌋}` of `K̂` (`p, c ∈ Kˣ`). -/
def resCoeffR (p c : Kˣ) (n : ℕ) (t : ℤ) (i : Fin n) : (KhatR K)ˣ where
  val := monoR (((i : ℤ) + t) / (n : ℤ)) (((p ^ (i : ℕ) * c : Kˣ) : K))
  inv := monoR (-(((i : ℤ) + t) / (n : ℤ))) ((↑(p ^ (i : ℕ) * c)⁻¹ : K))
  val_inv := by
    simp only [monoR, single_mul_single, add_neg_cancel, Units.mul_inv]; rfl
  inv_val := by
    simp only [monoR, single_mul_single, neg_add_cancel, Units.inv_mul]; rfl

/-- **The model of `E = Res_{K̂_n/K̂} E(c z^{t/n})`** over any commutative ring `K`. -/
def resER (q : Kˣ) (n : ℕ) (hn : n ≠ 0) (t : ℤ) (p c : Kˣ) :
    DiffStructure (phiR q) (Fin n → KhatR K) :=
  monomialDiff (phiR q) (shiftPerm n hn t) (resCoeffR p c n t)

/-- The explicit isomorphism `E(c z^{t/n}) ≅ E(c ζ^t z^{t/n})` for `ζ : Kˣ` with `ζ^n = 1`. -/
def resER_isoRootOfUnity (q : Kˣ) (n : ℕ) (hn : n ≠ 0) (t : ℤ) (p c : Kˣ)
    {ζ : Kˣ} (hζ : ζ ^ n = 1) :
    DiffIso (resER q n hn t p c) (resER q n hn t p (c * ζ ^ t)) where
  toAddEquiv :=
    { toFun := fun (v : Fin n → KhatR K) (i : Fin n) =>
        C (((ζ ^ (i : ℕ) : Kˣ) : K)) * v i
      invFun := fun (v : Fin n → KhatR K) (i : Fin n) =>
        C ((↑(ζ ^ (i : ℕ))⁻¹ : K)) * v i
      left_inv := fun v => by
        funext i
        show _ * (_ * _) = _
        rw [← mul_assoc, ← map_mul, Units.inv_mul, map_one, one_mul]
      right_inv := fun v => by
        funext i
        show _ * (_ * _) = _
        rw [← mul_assoc, ← map_mul, Units.mul_inv, map_one, one_mul]
      map_add' := fun v w => by funext i; simp only [Pi.add_apply]; ring }
  map_smul := fun r v => by
    funext i; simp only [AddEquiv.coe_mk, Equiv.coe_fn_mk, Pi.smul_apply, smul_eq_mul]; ring
  comm := fun v => by
    funext (j : Fin n)
    obtain ⟨i, rfl⟩ := (shiftPerm n hn t).surjective j
    simp only [AddEquiv.coe_mk, Equiv.coe_fn_mk, resER,
      monomialDiff_Φ_apply, map_mul, phiR_C, resCoeffR, Units.val_mk]
    have h := congrArg (Units.val : Kˣ → K) (zpow_shiftR n hn t hζ i)
    simp only [zpow_natCast, Units.val_mul] at h
    rw [h]
    rw [monoR_eq_C_mul _ (((p ^ (i : ℕ) * c : Kˣ) : K)),
      monoR_eq_C_mul _ (((p ^ (i : ℕ) * (c * ζ ^ t) : Kˣ) : K))]
    simp only [Units.val_mul, map_mul]
    ring

/-- **Prop. 1.3 (1)** over any commutative ring `K`: `Res(E(c z^{t/n}))` depends only on
`t`, `n` and `cⁿ` when `gcd(t, n) = 1`. -/
theorem resER_depends_only_on_pow (q : Kˣ) (n : ℕ) (hn : n ≠ 0) (t : ℤ)
    (hgcd : Int.gcd t n = 1) (p c c' : Kˣ) (hpow : c' ^ n = c ^ n) :
    Nonempty (DiffIso (resER q n hn t p c) (resER q n hn t p c')) := by
  obtain ⟨ζ', hζ'n, hkey⟩ : ∃ ζ' : Kˣ, ζ' ^ n = 1 ∧ c * ζ' ^ t = c' := by
    let ζ : Kˣ := c' * c⁻¹
    have hζn : ζ ^ n = 1 := by
      dsimp [ζ]
      rw [mul_pow, inv_pow, hpow, mul_inv_cancel]
    have hb := Int.gcd_eq_gcd_ab t (n : ℤ)
    rw [hgcd, Nat.cast_one] at hb
    refine ⟨ζ ^ (Int.gcdA t n), ?_, ?_⟩
    · rw [← zpow_natCast, ← zpow_mul, mul_comm, zpow_mul, zpow_natCast, hζn, one_zpow]
    · have hz : ζ ^ (t * Int.gcdA t n) = ζ := by
        have h1 : t * Int.gcdA t n = 1 - (n : ℤ) * Int.gcdB t n := by linarith
        rw [h1, zpow_sub, zpow_one, zpow_mul, zpow_natCast, hζn, one_zpow, inv_one, mul_one]
      have hzt : (ζ ^ Int.gcdA t n) ^ t = ζ := by
        rw [← zpow_mul, mul_comm (Int.gcdA t n) t, hz]
      rw [hzt]
      dsimp [ζ]
      calc c * (c' * c⁻¹) = c' * (c⁻¹ * c) := by rw [mul_comm c, mul_assoc]
        _ = c' := by rw [inv_mul_cancel, mul_one]
  subst hkey
  exact ⟨resER_isoRootOfUnity q n hn t p c hζ'n⟩

end RestrictedModel

end

end QOU.Core.VanDerPutReversatAlgebra
