import BraidKnotOctonion.SystoleTorusWeyl
import Mathlib.NumberTheory.LegendreSymbol.AddCharacter
import Mathlib.RingTheory.SimpleModule.Basic

/-!
# The quantum torus of the one-holed torus at a root of unity

`K` is a commutative ring, `N` an odd number, and `h` a unit of `K` that is a root of the cyclotomic polynomial `Φ_(2N)`. For units
`α, β, γ` the Weyl monomials act on the functions `ZMod N → K` by a character times a multiplication by powers of `h²` times a
shift (`rep`).

* `rep_central`: the values of `e(N,0,0)`, `e(0,N,0)`, `e(0,0,N)` are `α^N`, `β^N`, `-γ^N`, and `e(c,c,c) = (αβγ)^c`.
* `rep_span`: when `N` is a unit of `K`, the monomials span all endomorphisms; `rep_irreducible` is the consequence over a field.
-/

set_option autoImplicit false

namespace QOU.SystoleTorus

open QOU.BringSystoleSkein

section Root

variable {K : Type*} [CommRing K]

/-- Every root of `Φ_n` is the image of a primitive root of unity of a domain. -/
theorem exists_domain {n : ℕ} (hn : 0 < n) {h : K} (hc : (Polynomial.cyclotomic n K).IsRoot h) :
    ∃ (D : Type) (_ : CommRing D) (_ : IsDomain D) (f : D →+* K) (z : D), IsPrimitiveRoot z n ∧ f z = h ∧ CharZero D := by
  let P := Polynomial.cyclotomic n ℤ
  haveI : Fact (Irreducible P) := ⟨Polynomial.cyclotomic.irreducible hn⟩
  haveI : IsDomain (AdjoinRoot P) := AdjoinRoot.isDomain_of_prime (Polynomial.cyclotomic.irreducible hn).prime
  haveI cz : CharZero (AdjoinRoot P) :=
    charZero_of_injective_algebraMap (R := ℤ) (AdjoinRoot.of.injective_of_degree_ne_zero (Polynomial.degree_cyclotomic_pos n ℤ hn).ne')
  haveI : NeZero ((n : ℕ) : AdjoinRoot P) := ⟨Nat.cast_ne_zero.2 hn.ne'⟩
  have hr : (Polynomial.cyclotomic n (AdjoinRoot P)).IsRoot (AdjoinRoot.root P) := by
    have := AdjoinRoot.eval₂_root P
    rwa [Polynomial.IsRoot, ← Polynomial.map_cyclotomic n (AdjoinRoot.of P), Polynomial.eval_map]
  exact ⟨AdjoinRoot P, inferInstance, inferInstance, AdjoinRoot.lift (Int.castRingHom K) h (by
    rw [← Polynomial.eval_map, Polynomial.map_cyclotomic]; exact hc), AdjoinRoot.root P, (Polynomial.isRoot_cyclotomic_iff).1 hr,
    AdjoinRoot.lift_root _, cz⟩

/-- The three facts about `h` that are used. -/
theorem root_facts {N : ℕ} (ho : Odd N) {h : K} (hc : (Polynomial.cyclotomic (2 * N) K).IsRoot h) :
    h ^ N = -1 ∧ (Polynomial.cyclotomic N K).IsRoot (h ^ 4) ∧
      ∀ j, 0 < j → j < N → ∑ r ∈ Finset.range N, (h ^ 2) ^ (r * j) = 0 := by
  have hN : 0 < N := ho.pos
  obtain ⟨D, _, _, f, z, hz, rfl, _⟩ := exists_domain (by omega : 0 < 2 * N) hc
  have z2 : IsPrimitiveRoot (z ^ 2) N := hz.pow (by omega) rfl
  have z4 : IsPrimitiveRoot (z ^ 4) N := by
    have := z2.pow_of_coprime 2 (Nat.coprime_two_left.2 ho)
    rwa [← pow_mul] at this
  have zN : z ^ N = -1 := by
    have e : (z ^ N - 1) * (z ^ N + 1) = 0 := by
      have := hz.pow_eq_one
      rw [mul_comm 2 N, pow_mul] at this
      linear_combination this
    rcases mul_eq_zero.1 e with e | e
    · exact absurd (sub_eq_zero.1 e) (hz.pow_ne_one_of_pos_of_lt hN.ne' (by omega))
    · exact eq_neg_of_add_eq_zero_left e
  refine ⟨by rw [← map_pow, zN, map_neg, map_one], ?_, fun j h0 h1 => ?_⟩
  · haveI : NeZero ((N : ℕ) : D) := ⟨Nat.cast_ne_zero.2 hN.ne'⟩
    have := (Polynomial.isRoot_cyclotomic_iff).2 z4
    rw [Polynomial.IsRoot] at this ⊢
    have t := congrArg f this
    rwa [← Polynomial.eval₂_hom, ← Polynomial.eval_map, Polynomial.map_cyclotomic, map_zero, map_pow] at t
  · have e : ∑ r ∈ Finset.range N, (z ^ 2) ^ (r * j) = 0 := by
      have g := mul_geom_sum ((z ^ 2) ^ j) N
      rw [show ((z ^ 2) ^ j) ^ N = 1 by rw [← pow_mul, mul_comm j N, pow_mul, z2.pow_eq_one, one_pow], sub_self] at g
      have := (mul_eq_zero.1 g).resolve_left (sub_ne_zero.2 (z2.pow_ne_one_of_pos_of_lt h0.ne' h1))
      rw [← this]
      exact Finset.sum_congr rfl fun r _ => by ring
    have t := congrArg f e
    simpa using t

end Root

section Rep

variable {K : Type*} [CommRing K] {N : ℕ} [NeZero N]

/-- The function space. -/
abbrev Fn (K : Type*) (N : ℕ) := ZMod N → K

/-- `f ↦ (k ↦ c ψ(r k) f(k - s))`. -/
def op (ψ : AddChar (ZMod N) K) (c : K) (r s : ZMod N) : Module.End K (Fn K N) where
  toFun f k := c * ψ (r * k) * f (k - s)
  map_add' f g := by funext k; simp only [Pi.add_apply]; ring
  map_smul' a f := by funext k; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem op_mul (ψ : AddChar (ZMod N) K) (c d : K) (r s r' s' : ZMod N) :
    op ψ c r s * op ψ d r' s' = op ψ (c * d * ψ (-(r' * s))) (r + r') (s + s') := by
  refine LinearMap.ext fun f => funext fun k => ?_
  simp only [Module.End.mul_apply, op, LinearMap.coe_mk, AddHom.coe_mk]
  rw [show k - s - s' = k - (s + s') by ring, show r' * (k - s) = -(r' * s) + r' * k by ring, show (r + r') * k = r * k + r' * k by ring,
    ψ.map_add_eq_mul, ψ.map_add_eq_mul]
  ring

theorem op_smul (ψ : AddChar (ZMod N) K) (a c : K) (r s : ZMod N) : a • op ψ c r s = op ψ (a * c) r s := by
  refine LinearMap.ext fun f => funext fun k => ?_
  simp only [LinearMap.smul_apply, Pi.smul_apply, op, LinearMap.coe_mk, AddHom.coe_mk, smul_eq_mul]; ring

theorem op_zero (ψ : AddChar (ZMod N) K) (c : K) : op ψ c 0 0 = c • 1 := by
  refine LinearMap.ext fun f => funext fun k => ?_
  simp [op]

variable {h : Kˣ} (hh : ((h : K) ^ 2) ^ N = 1)

/-- The character `k ↦ h^(2k)` of `ZMod N`. -/
noncomputable def chr : AddChar (ZMod N) K := AddChar.zmodChar N hh

theorem chr_int (n : ℤ) : chr hh (n : ZMod N) = ((h ^ (2 * n) : Kˣ) : K) := by
  have hu : (h ^ 2) ^ N = 1 := Units.ext (by simpa using hh)
  obtain ⟨k, hk⟩ : ∃ k : ℕ, ∃ t : ℤ, n = k + N * t :=
    ⟨(n % N).toNat, n / N, by
      rw [Int.toNat_of_nonneg (Int.emod_nonneg _ (by exact_mod_cast NeZero.ne N))]; exact (Int.emod_add_mul_ediv n N).symm⟩
  obtain ⟨t, rfl⟩ := hk
  have : ((k + N * t : ℤ) : ZMod N) = (k : ZMod N) := by push_cast; simp
  rw [this, chr, AddChar.zmodChar_apply', mul_add, zpow_add, show 2 * ((N : ℤ) * t) = ((2 * N : ℕ) : ℤ) * t by push_cast; ring,
    zpow_mul h ((2 * N : ℕ) : ℤ), zpow_natCast, pow_mul, hu, one_zpow, mul_one, zpow_mul, zpow_natCast,
    show h ^ (2 : ℤ) = h ^ 2 from zpow_ofNat h 2, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val]

variable (α β γ : Kˣ)

/-- The character of the lattice. -/
def lam (m : Lat) : Kˣ := α ^ m.1 * β ^ m.2.1 * γ ^ m.2.2

theorem lam_add (m n : Lat) : lam α β γ (m + n) = lam α β γ m * lam α β γ n := by
  simp only [lam, Prod.fst_add, Prod.snd_add, zpow_add]
  rw [mul_mul_mul_comm (α ^ m.1), mul_mul_mul_comm (α ^ m.1 * β ^ m.2.1)]

/-- **The representation.** -/
noncomputable def rep : Weyl h (Module.End K (Fn K N)) where
  e m := op (chr hh) ((lam α β γ m * h ^ (-((m.1 - m.2.2) * (m.2.1 - m.2.2))) : Kˣ) : K) ((m.1 - m.2.2 : ℤ) : ZMod N)
    ((m.2.1 - m.2.2 : ℤ) : ZMod N)
  e_zero := by
    have : lam α β γ 0 = 1 := by simp [lam]
    simp [this, op_zero]
  e_mul m n := by
    rw [op_mul, op_smul]
    have e : -((((n.1 - n.2.2 : ℤ) : ZMod N)) * ((m.2.1 - m.2.2 : ℤ) : ZMod N)) = ((-((n.1 - n.2.2) * (m.2.1 - m.2.2)) : ℤ) : ZMod N) := by
      push_cast; ring
    rw [e, chr_int hh, ← Units.val_mul, ← Units.val_mul, ← Units.val_mul, lam_add]
    congr 1
    · congr 1
      rw [mul_mul_mul_comm, mul_assoc, ← zpow_add, ← zpow_add, mul_left_comm, ← zpow_add]
      congr 2
      simp only [ω, Prod.fst_add, Prod.snd_add]; ring
    · simp only [Prod.fst_add, Prod.snd_add]; push_cast; ring
    · simp only [Prod.fst_add, Prod.snd_add]; push_cast; ring

theorem rep_scalar (m : Lat) (h1 : ((m.1 - m.2.2 : ℤ) : ZMod N) = 0) (h2 : ((m.2.1 - m.2.2 : ℤ) : ZMod N) = 0) :
    (rep hh α β γ).e m = ((lam α β γ m * h ^ (-((m.1 - m.2.2) * (m.2.1 - m.2.2))) : Kˣ) : K) • 1 := by
  rw [← op_zero (chr hh)]
  change op _ _ _ _ = _
  rw [h2, h1]

/-- The central values. -/
theorem rep_central (ho : Odd N) (hN : (h : K) ^ N = -1) :
    (rep hh α β γ).e (N, 0, 0) = ((α ^ N : Kˣ) : K) • 1 ∧ (rep hh α β γ).e (-N, 0, 0) = (((α ^ N)⁻¹ : Kˣ) : K) • 1 ∧
    (rep hh α β γ).e (0, N, 0) = ((β ^ N : Kˣ) : K) • 1 ∧ (rep hh α β γ).e (0, -N, 0) = (((β ^ N)⁻¹ : Kˣ) : K) • 1 ∧
    (rep hh α β γ).e (0, 0, N) = ((-γ ^ N : Kˣ) : K) • 1 ∧ (rep hh α β γ).e (0, 0, -N) = (((-γ ^ N)⁻¹ : Kˣ) : K) • 1 ∧
    ∀ c : ℤ, (rep hh α β γ).e (c, c, c) = (((α * β * γ) ^ c : Kˣ) : K) • 1 := by
  have hu : h ^ N = -1 := Units.ext (by simpa using hN)
  have p : h ^ (-((N : ℤ) * N)) = -1 := by rw [zpow_neg, zpow_mul, zpow_natCast, zpow_natCast, hu, ho.neg_one_pow]; simp
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, fun c => ?_⟩ <;>
    rw [rep_scalar hh α β γ _ (by push_cast; simp) (by push_cast; simp)] <;> congr 2 <;> simp [lam, p, mul_zpow]

/-- The delta functions. -/
def dl (b : ZMod N) : Fn K N := Pi.single b 1

theorem sum_chr (hs : ∀ j, 0 < j → j < N → ∑ r ∈ Finset.range N, ((h : K) ^ 2) ^ (r * j) = 0) (j : ZMod N) :
    ∑ r ∈ Finset.range N, chr hh ((r : ZMod N) * j) = if j = 0 then (N : K) else 0 := by
  split_ifs with hj
  · subst hj; simp
  · rw [← hs j.val (Nat.pos_of_ne_zero fun e => hj ((ZMod.val_eq_zero j).1 e)) (ZMod.val_lt j)]
    refine Finset.sum_congr rfl fun r _ => ?_
    have : (r : ZMod N) * j = ((r * j.val : ℕ) : ZMod N) := by push_cast; rw [ZMod.natCast_zmod_val]
    rw [this, chr, AddChar.zmodChar_apply']

/-- The matrix units are combinations of the monomials. -/
theorem unit_mem (hs : ∀ j, 0 < j → j < N → ∑ r ∈ Finset.range N, ((h : K) ^ 2) ^ (r * j) = 0) (hN : IsUnit (N : K)) (a b : ZMod N) :
    (LinearMap.proj b : Fn K N →ₗ[K] K).smulRight (dl a) ∈ Submodule.span K (Set.range (rep hh α β γ).e) := by
  obtain ⟨n, hn⟩ := hN
  have key : (LinearMap.proj b : Fn K N →ₗ[K] K).smulRight (dl a) =
      ∑ r ∈ Finset.range N, ((n⁻¹ : Kˣ) : K) • op (chr hh) (chr hh ((r : ZMod N) * -a)) (r : ZMod N) (a - b) := by
    refine LinearMap.ext fun f => funext fun k => ?_
    rw [LinearMap.sum_apply, Finset.sum_apply]
    simp only [LinearMap.smulRight_apply, LinearMap.proj_apply, Pi.smul_apply, smul_eq_mul, LinearMap.smul_apply, op, LinearMap.coe_mk,
      AddHom.coe_mk, ← AddChar.map_add_eq_mul, ← mul_add]
    rw [← Finset.mul_sum, ← Finset.sum_mul, sum_chr hh hs, dl, Pi.single_apply]
    by_cases hk : k = a
    · subst hk; rw [if_pos rfl, if_pos (by ring), ← hn]; simp
    · rw [if_neg hk, if_neg fun e => hk (by linear_combination e)]; simp
  rw [key]
  refine Submodule.sum_mem _ fun r _ => Submodule.smul_mem _ _ ?_
  have : op (chr hh) (chr hh ((r : ZMod N) * -a)) (r : ZMod N) (a - b) =
      (chr hh ((r : ZMod N) * -a) * (((lam α β γ (r, ((a - b).val : ℤ), 0) * h ^ (-((r : ℤ) * ((a - b).val : ℤ))))⁻¹ : Kˣ) : K)) •
        (rep hh α β γ).e (r, ((a - b).val : ℤ), 0) := by
    change _ = _ • op _ _ _ _
    rw [op_smul]
    simp only [sub_zero, mul_assoc]
    rw [Units.inv_mul, mul_one]
    congr 1
    · simp
    · push_cast; rw [ZMod.natCast_zmod_val]
  rw [this]
  exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, rfl⟩)

/-- **The monomials span all endomorphisms.** -/
theorem rep_span (hs : ∀ j, 0 < j → j < N → ∑ r ∈ Finset.range N, ((h : K) ^ 2) ^ (r * j) = 0) (hN : IsUnit (N : K)) :
    Submodule.span K (Set.range (rep hh α β γ).e) = ⊤ := by
  refine eq_top_iff.2 fun T _ => ?_
  have : T = ∑ b : ZMod N, ∑ a : ZMod N, T (dl b) a • (LinearMap.proj b : Fn K N →ₗ[K] K).smulRight (dl a) := by
    refine LinearMap.pi_ext' fun b => LinearMap.ext_ring (funext fun k => ?_)
    change T (Pi.single b 1) k = (∑ b : ZMod N, ∑ a : ZMod N, T (dl b) a • (LinearMap.proj b : Fn K N →ₗ[K] K).smulRight (dl a))
      (Pi.single b 1) k
    rw [LinearMap.sum_apply, Finset.sum_apply, Finset.sum_eq_single b]
    · simp [LinearMap.sum_apply, Finset.sum_apply, dl, Pi.single_apply]
    · intro c _ hc
      simp [LinearMap.sum_apply, Finset.sum_apply, dl, Pi.single_apply, hc]
    · simp
  rw [this]
  exact Submodule.sum_mem _ fun b _ => Submodule.sum_mem _ fun a _ => Submodule.smul_mem _ _ (unit_mem hh α β γ hs hN a b)

/-- **Irreducibility over a field.** -/
theorem rep_irreducible (hK : IsField K) (hs : ∀ j, 0 < j → j < N → ∑ r ∈ Finset.range N, ((h : K) ^ 2) ^ (r * j) = 0)
    (hN : IsUnit (N : K)) (P : Submodule K (Fn K N)) (hP : ∀ m, ∀ x ∈ P, (rep hh α β γ).e m x ∈ P) : P = ⊥ ∨ P = ⊤ := by
  have all : ∀ T : Module.End K (Fn K N), ∀ x ∈ P, T x ∈ P := fun T x hx => by
    have : T ∈ Submodule.span K (Set.range (rep hh α β γ).e) := by rw [rep_span hh α β γ hs hN]; trivial
    refine Submodule.span_induction (p := fun T _ => T x ∈ P) ?_ ?_ ?_ ?_ this
    · rintro _ ⟨m, rfl⟩; exact hP m x hx
    · simp
    · intro S T _ _ a b; exact P.add_mem a b
    · intro c S _ a; exact P.smul_mem c a
  by_cases h0 : ∀ x ∈ P, x = 0
  · exact Or.inl ((Submodule.eq_bot_iff P).2 h0)
  · push_neg at h0
    obtain ⟨x, hx, hne⟩ := h0
    obtain ⟨b, hb⟩ := Function.ne_iff.1 hne
    obtain ⟨c, hc⟩ := hK.mul_inv_cancel hb
    refine Or.inr (eq_top_iff.2 fun y _ => ?_)
    have := P.smul_mem c (all ((LinearMap.proj b : Fn K N →ₗ[K] K).smulRight y) x hx)
    simp only [LinearMap.smulRight_apply, LinearMap.proj_apply, smul_smul, mul_comm c, hc, one_smul] at this
    exact this

end Rep

end QOU.SystoleTorus
