import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.RingTheory.HahnSeries.Summable
import QOU.Core.VanDerPutReversatAlgebra
import Mathlib.Tactic.LinearCombination
import Mathlib.LinearAlgebra.Dimension.OrzechProperty

/-!
# QCalculus.VanDerPutReversatIrreducible — the modules `Res E(c z^{t/n})`: irreducible, `End = K`, cyclic

van der Put–Reversat, Prop. 1.3 (2), over any field `K` and any unit `q` that is not a root of
unity, for `gcd(t, n) = 1` and `pⁿ = q`. The module is `resER` of
`QOU.Core.VanDerPutReversatAlgebra`: `K((w))`, `wⁿ = z`, in the basis `1, w, …, w^{n−1}` over
`K((z))`, with `Φ(a w^N) = c p^N a w^{N+t}` (`Phi_wmon`).

The reason all three statements hold: `Φⁿ` acts on the monomials `w^N` by `z^t` times distinct
scalars `β q^N` (`Phi_iter_apply`). So an element of a stable subspace with the fewest nonzero
coordinates is a multiple of one `w^i`, and since `gcd(t, n) = 1` the powers of `Φ` carry `w^i`
to a multiple of every other `w^j`.

* `irreducible`: a `Φ`-stable subspace is `⊥` or `⊤`;
* `endo_scalar`: every endomorphism commuting with `Φ` is a constant of `K`;
* `cyclic`: `1, Φ1, …, Φ^{n−1}1` is a basis and `Φⁿ1 = a z^t`.

-- Ref: [afst-2007-6-16-3-665-0] van der Put, Reversat, *Galois theory of q-difference
--   equations*, Ann. Fac. Sci. Toulouse Math. (6) XVI:3 (2007) 665–718, Prop. 1.3 (§1.4, p. 670).
-/

set_option autoImplicit false
namespace QCalculus.VanDerPutReversat
open HahnSeries QOU.Core.VanDerPutReversatAlgebra

variable {K : Type*} [Field K]

/-- The index `N mod n`. -/
def idx (n : ℕ) (hn : n ≠ 0) (N : ℤ) : Fin n := shiftFun n hn N ⟨0, Nat.pos_of_ne_zero hn⟩

theorem idx_val (n : ℕ) (hn : n ≠ 0) (N : ℤ) : ((idx n hn N : ℕ) : ℤ) = N % n := by
  rw [idx, shiftFun_val]; simp

theorem idx_natCast (n : ℕ) (hn : n ≠ 0) (i : Fin n) : idx n hn i = i := by
  apply Fin.ext
  have h := idx_val n hn i
  rw [Int.emod_eq_of_lt (by positivity) (by exact_mod_cast i.isLt)] at h
  exact_mod_cast h

theorem shiftPerm_idx (n : ℕ) (hn : n ≠ 0) (t N : ℤ) :
    shiftPerm n hn t (idx n hn N) = idx n hn (N + t) := by
  apply Fin.ext
  have h : ((shiftPerm n hn t (idx n hn N) : ℕ) : ℤ) = (idx n hn (N + t) : ℕ) := by
    rw [shiftPerm_apply, shiftFun_val, idx_val, idx_val, Int.add_emod,
      Int.emod_emod_of_dvd _ dvd_rfl, ← Int.add_emod]
  exact_mod_cast h

/-- The monomial `a w^N` of `K((w))`, `wⁿ = z`, in the basis `1, w, …, w^{n−1}` over `K((z))`. -/
noncomputable def wmon (n : ℕ) (hn : n ≠ 0) (N : ℤ) (a : K) : Fin n → KhatR K :=
  Pi.single (idx n hn N) (monoR (N / n) a)

theorem monoR_mul (m k : ℤ) (a b : K) : monoR m a * monoR k b = monoR (m + k) (a * b) :=
  single_mul_single

variable {q p c : Kˣ} {n : ℕ} {t : ℤ}

/-- `Φ(a w^N) = c p^N a w^{N+t}`. -/
theorem Phi_wmon (hn : n ≠ 0) (hp : p ^ n = q) (N : ℤ) (a : K) :
    (resER q n hn t p c).Φ (wmon n hn N a) =
      wmon n hn (N + t) (((c * p ^ N : Kˣ) : K) * a) := by
  have hn' : (n : ℤ) ≠ 0 := by exact_mod_cast hn
  funext j
  obtain ⟨i, rfl⟩ := (shiftPerm n hn t).surjective j
  rw [resER, monomialDiff_Φ_apply]
  by_cases hi : i = idx n hn N
  · subst hi
    rw [shiftPerm_idx, wmon, wmon, Pi.single_eq_same, Pi.single_eq_same, phiR_mono]
    simp only [resCoeffR]
    rw [monoR_mul, idx_val]
    have hd := Int.emod_add_mul_ediv N n
    congr 1
    · conv_rhs => rw [← hd]
      rw [show N % n + n * (N / n) + t = (N % n + t) + n * (N / n) by ring,
        Int.add_mul_ediv_left _ _ hn']
    · have e : p ^ N = p ^ (idx n hn N : ℕ) * q ^ (N / n) := by
        rw [← hp, ← zpow_natCast p (idx n hn N : ℕ), idx_val, ← zpow_natCast p n, ← zpow_mul,
          ← zpow_add, hd]
      rw [e]; push_cast; ring
  · have h2 : shiftPerm n hn t i ≠ idx n hn (N + t) := by
      rw [← shiftPerm_idx]; exact fun h => hi ((shiftPerm n hn t).injective h)
    rw [wmon, wmon, Pi.single_eq_of_ne hi, Pi.single_eq_of_ne h2, map_zero, mul_zero]

/-- The scalar `β_k`: `Φᵏ(a w^N) = β_k p^{kN} a w^{N+kt}`. -/
def beta (p c : Kˣ) (t : ℤ) : ℕ → Kˣ
  | 0 => 1
  | k + 1 => beta p c t k * (c * p ^ (k * t))

theorem Phi_iter_wmon (hn : n ≠ 0) (hp : p ^ n = q) (k : ℕ) (N : ℤ) (a : K) :
    (⇑(resER q n hn t p c).Φ)^[k] (wmon n hn N a) =
      wmon n hn (N + k * t) (((beta p c t k * (p ^ k) ^ N : Kˣ) : K) * a) := by
  induction k with
  | zero => simp [beta]
  | succ k ih =>
    rw [Function.iterate_succ_apply', ih, Phi_wmon hn hp, ← mul_assoc, ← Units.val_mul]
    congr 1
    · push_cast; ring
    · congr 2
      rw [beta, zpow_add, pow_succ, mul_zpow]
      simp only [mul_comm, mul_left_comm, mul_assoc]

theorem Phi_iter_smul {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] {φ : R ≃+* R}
    (D : DiffStructure φ M) (k : ℕ) (r : R) (m : M) :
    (⇑D.Φ)^[k] (r • m) = (⇑φ)^[k] r • (⇑D.Φ)^[k] m := by
  induction k with
  | zero => rfl
  | succ k ih => rw [Function.iterate_succ_apply', ih, D.map_smul,
      Function.iterate_succ_apply', Function.iterate_succ_apply']

theorem phiR_iter_coeff (k : ℕ) (f : KhatR K) (m : ℤ) :
    ((⇑(phiR q))^[k] f).coeff m = ((q ^ (k * m) : Kˣ) : K) * f.coeff m := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply', phiR_coeff, ih, ← mul_assoc, ← Units.val_mul, ← zpow_add]
    congr 3; push_cast; ring

/-- The basis vector `w^i`, `i < n`. -/
theorem wmon_basis (hn : n ≠ 0) (i : Fin n) : wmon n hn i (1 : K) = Pi.single i 1 := by
  have h0 : ((i : ℕ) : ℤ) / n = 0 :=
    Int.ediv_eq_zero_of_lt (by positivity) (by exact_mod_cast i.isLt)
  rw [wmon, idx_natCast, h0]; rfl

/-- A vector is the sum of its coordinates times the basis vectors. -/
theorem sum_smul_single {R : Type*} [CommRing R] (v : Fin n → R) :
    ∑ j, v j • (Pi.single j 1 : Fin n → R) = v := by
  funext i; simp [Finset.sum_apply, Pi.single_apply]

/-- `(Φⁿ v)_i = β_n q^i z^t φⁿ(v_i)`. -/
theorem Phi_iter_apply (hn : n ≠ 0) (hp : p ^ n = q) (v : Fin n → KhatR K) (i : Fin n) :
    (⇑(resER q n hn t p c).Φ)^[n] v i =
      monoR t ((beta p c t n * q ^ (i : ℤ) : Kˣ) : K) * (⇑(phiR q))^[n] (v i) := by
  have hn' : (n : ℤ) ≠ 0 := by exact_mod_cast hn
  have hv : v = ∑ j, v j • wmon n hn j (1 : K) := by
    simp only [wmon_basis]; exact (sum_smul_single v).symm
  have hadd : ∀ (s : Finset (Fin n)) (f : Fin n → Fin n → KhatR K),
      (⇑(resER q n hn t p c).Φ)^[n] (∑ j ∈ s, f j) =
        ∑ j ∈ s, (⇑(resER q n hn t p c).Φ)^[n] (f j) := fun s f => by
    exact map_sum (AddMonoidHom.mk' _ (iterate_map_add (resER q n hn t p c).Φ n)) f s
  have hj : ∀ j : Fin n, (⇑(resER q n hn t p c).Φ)^[n] (v j • wmon n hn j (1 : K)) =
      Pi.single j (monoR t ((beta p c t n * q ^ (j : ℤ) : Kˣ) : K) * (⇑(phiR q))^[n] (v j)) := by
    intro j
    have e1 : idx n hn ((j : ℤ) + n * t) = j := by
      apply Fin.ext
      have h := idx_val n hn ((j : ℤ) + n * t)
      rw [Int.add_mul_emod_self_left, Int.emod_eq_of_lt (by positivity)
        (by exact_mod_cast j.isLt)] at h
      exact_mod_cast h
    have e2 : ((j : ℤ) + n * t) / n = t := by
      rw [Int.add_mul_ediv_left _ _ hn',
        Int.ediv_eq_zero_of_lt (by positivity) (by exact_mod_cast j.isLt), zero_add]
    rw [Phi_iter_smul, Phi_iter_wmon hn hp, hp, wmon, e1, e2, mul_one, ← Pi.single_smul,
      smul_eq_mul, mul_comm]
  conv_lhs => rw [hv, hadd]
  simp only [hj, Finset.sum_apply]
  rw [Finset.sum_eq_single i (fun j _ h => Pi.single_eq_of_ne h.symm _) (by simp),
    Pi.single_eq_same]

/-- If `q^j φⁿ(f) = q^i f` with `i, j < n` and `q` not a root of unity, then `f = 0` unless
`i = j`, and then `f` is constant. -/
theorem eigen (hq : ∀ m : ℤ, m ≠ 0 → q ^ m ≠ 1) (i j : Fin n) {f : KhatR K}
    (h : ∀ m : ℤ, ((q ^ (j : ℤ) * q ^ (n * m) : Kˣ) : K) * f.coeff m =
      ((q ^ (i : ℤ) : Kˣ) : K) * f.coeff m) :
    f = if j = i then C (f.coeff 0) else 0 := by
  have key : ∀ m : ℤ, f.coeff m ≠ 0 → j = i ∧ m = 0 := by
    intro m hm
    have h1 := Units.ext (mul_right_cancel₀ hm (h m))
    have h2 : (j : ℤ) + n * m - i = 0 := by
      by_contra h3
      refine hq _ h3 ?_
      rw [zpow_sub, zpow_add, h1, mul_inv_cancel]
    have hi : (i : ℤ) < n := by exact_mod_cast i.isLt
    have hj : (j : ℤ) < n := by exact_mod_cast j.isLt
    have hm0 : m = 0 := by
      rcases lt_trichotomy m 0 with h4 | h4 | h4
      · nlinarith [Int.natCast_nonneg (i : ℕ)]
      · exact h4
      · nlinarith [Int.natCast_nonneg (j : ℕ)]
    subst hm0
    exact ⟨Fin.ext (by omega), rfl⟩
  ext m
  by_cases hm : f.coeff m = 0
  · split_ifs
    · by_cases h0 : m = 0
      · subst h0; simp
      · simp [h0, hm]
    · simpa using hm
  · obtain ⟨h1, rfl⟩ := key m hm
    simp [h1]

theorem phiR_iter_one (k : ℕ) : (⇑(phiR q))^[k] (1 : KhatR K) = 1 :=
  Function.iterate_fixed (map_one _) k

/-- Reaching every index from a given one by shifts, for `gcd(t, n) = 1`. -/
theorem exists_shift (hn : n ≠ 0) (hg : Int.gcd t n = 1) (i j : Fin n) :
    ∃ k : ℕ, k < n ∧ idx n hn ((i : ℤ) + k * t) = j := by
  have hn' : (n : ℤ) ≠ 0 := by exact_mod_cast hn
  have hb := Int.gcd_eq_gcd_ab t (n : ℤ)
  rw [hg, Nat.cast_one] at hb
  set k := (idx n hn (((j : ℤ) - i) * Int.gcdA t n)) with hk
  refine ⟨k, k.isLt, Fin.ext ?_⟩
  have h := idx_val n hn ((i : ℤ) + (k : ℕ) * t)
  have h2 : ((i : ℤ) + (k : ℕ) * t) % n = (j : ℤ) := by
    rw [hk, idx_val, Int.add_emod, Int.mul_emod, Int.emod_emod_of_dvd _ dvd_rfl, ← Int.mul_emod,
      ← Int.add_emod]
    have : (i : ℤ) + ((j : ℤ) - i) * Int.gcdA t n * t =
        j + n * (-(((j : ℤ) - i) * Int.gcdB t n)) := by linear_combination ((i : ℤ) - j) * hb
    rw [this, Int.add_mul_emod_self_left, Int.emod_eq_of_lt (by positivity)
      (by exact_mod_cast j.isLt)]
  rw [h2] at h
  exact_mod_cast h

theorem wmon_eq_smul (hn : n ≠ 0) (N : ℤ) (a : K) :
    wmon n hn N a = monoR (N / n) a • (Pi.single (idx n hn N) 1 : Fin n → KhatR K) := by
  rw [wmon, ← Pi.single_smul, smul_eq_mul, mul_one]

theorem monoR_ne_zero (m : ℤ) {a : K} (ha : a ≠ 0) : monoR m a ≠ 0 := single_ne_zero ha

/-- A `Φ`-stable subspace containing one basis vector is everything. -/
theorem eq_top_of_single_mem (hn : n ≠ 0) (hp : p ^ n = q) (hg : Int.gcd t n = 1)
    {W : Submodule (KhatR K) (Fin n → KhatR K)}
    (hW : ∀ v ∈ W, (resER q n hn t p c).Φ v ∈ W) {i : Fin n}
    (hi : (Pi.single i 1 : Fin n → KhatR K) ∈ W) : W = ⊤ := by
  have hit : ∀ (k : ℕ), ∀ v ∈ W, (⇑(resER q n hn t p c).Φ)^[k] v ∈ W := by
    intro k; induction k with
    | zero => exact fun v hv => hv
    | succ k ih => intro v hv; rw [Function.iterate_succ_apply']; exact hW _ (ih v hv)
  have hall : ∀ j : Fin n, (Pi.single j 1 : Fin n → KhatR K) ∈ W := by
    intro j
    obtain ⟨k, -, hk⟩ := exists_shift hn hg i j
    have h1 := hit k _ hi
    rw [← wmon_basis hn i, Phi_iter_wmon hn hp, wmon_eq_smul, hk, mul_one] at h1
    exact (W.smul_mem_iff (monoR_ne_zero _ (Units.ne_zero _))).mp h1
  rw [eq_top_iff]
  intro v _
  rw [← sum_smul_single v]
  exact W.sum_mem fun j _ => W.smul_mem _ (hall j)

/-- **Irreducibility**, Prop. 1.3 (2), over any field with `q` not a root of unity. -/
theorem irreducible (hn : n ≠ 0) (hq : ∀ m : ℤ, m ≠ 0 → q ^ m ≠ 1) (hp : p ^ n = q)
    (hg : Int.gcd t n = 1) (W : Submodule (KhatR K) (Fin n → KhatR K))
    (hW : ∀ v ∈ W, (resER q n hn t p c).Φ v ∈ W) : W = ⊥ ∨ W = ⊤ := by
  have hit : ∀ v ∈ W, (⇑(resER q n hn t p c).Φ)^[n] v ∈ W := by
    suffices ∀ (k : ℕ), ∀ v ∈ W, (⇑(resER q n hn t p c).Φ)^[k] v ∈ W from this n
    intro k; induction k with
    | zero => exact fun v hv => hv
    | succ k ih => intro v hv; rw [Function.iterate_succ_apply']; exact hW _ (ih v hv)
  have main : ∀ (s : Finset (Fin n)) (v : Fin n → KhatR K), v ∈ W → v ≠ 0 →
      (∀ j, v j ≠ 0 → j ∈ s) → ∃ i, (Pi.single i 1 : Fin n → KhatR K) ∈ W := by
    intro s
    induction s using Finset.strongInduction with
    | H s ih =>
      intro v hv hv0 hs
      obtain ⟨i, hi⟩ := Function.ne_iff.mp hv0
      simp only [Pi.zero_apply] at hi
      set v' := (v i)⁻¹ • v with hv'
      have hv'W : v' ∈ W := W.smul_mem _ hv
      have hv'i : v' i = 1 := by simp [hv', hi]
      set l : KhatR K := monoR t ((beta p c t n * q ^ (i : ℤ) : Kˣ) : K) with hl
      set u := (⇑(resER q n hn t p c).Φ)^[n] v' - l • v' with hu
      have huW : u ∈ W := W.sub_mem (hit _ hv'W) (W.smul_mem _ hv'W)
      have hui : ∀ j, u j = monoR t ((beta p c t n * q ^ (j : ℤ) : Kˣ) : K) *
          (⇑(phiR q))^[n] (v' j) - l * v' j := fun j => by
        rw [hu, Pi.sub_apply, Phi_iter_apply hn hp, Pi.smul_apply, smul_eq_mul]
      by_cases hu0 : u = 0
      · refine ⟨i, ?_⟩
        have : v' = Pi.single i 1 := by
          funext j
          have h1 := hui j
          rw [hu0, Pi.zero_apply, eq_comm, sub_eq_zero] at h1
          have h2 := eigen hq i j (f := v' j) (fun m => by
            have h3 := congrArg (fun f : KhatR K => f.coeff (m + t)) h1
            simp only [hl, monoR, coeff_single_mul_add, phiR_iter_coeff] at h3
            have hb : ((beta p c t n : Kˣ) : K) ≠ 0 := Units.ne_zero _
            apply mul_left_cancel₀ hb
            push_cast at h3 ⊢
            linear_combination h3)
          by_cases hji : j = i
          · subst hji; rw [hv'i, Pi.single_eq_same]
          · rw [h2, if_neg hji, Pi.single_eq_of_ne hji]
        rwa [← this]
      · refine ih (s.erase i) (Finset.erase_ssubset (hs i hi)) u huW hu0 fun j hj => ?_
        have hvj : v' j ≠ 0 := fun h0 => hj (by
          rw [hui, h0, mul_zero, Function.iterate_fixed (map_zero _), mul_zero, sub_zero])
        refine Finset.mem_erase.mpr ⟨?_, hs j fun h0 => hvj (by simp [hv', h0])⟩
        rintro rfl
        exact hj (by rw [hui, hv'i, phiR_iter_one, hl, sub_self])
  by_cases h : W = ⊥
  · exact Or.inl h
  · obtain ⟨v, hv, hv0⟩ := W.ne_bot_iff.mp h
    obtain ⟨i, hi⟩ := main Finset.univ v hv hv0 fun j _ => Finset.mem_univ j
    exact Or.inr (eq_top_of_single_mem hn hp hg hW hi)

/-- **`End = K`**, Prop. 1.3 (2), over any field with `q` not a root of unity. -/
theorem endo_scalar (hn : n ≠ 0) (hq : ∀ m : ℤ, m ≠ 0 → q ^ m ≠ 1) (hp : p ^ n = q)
    (hg : Int.gcd t n = 1) (f : DiffHom (resER q n hn t p c) (resER q n hn t p c)) :
    ∃ a : K, ∀ v, f.toAddHom v = (C a : KhatR K) • v := by
  have hcomm : ∀ (k : ℕ) v, f.toAddHom ((⇑(resER q n hn t p c).Φ)^[k] v) =
      (⇑(resER q n hn t p c).Φ)^[k] (f.toAddHom v) := by
    intro k; induction k with
    | zero => exact fun v => rfl
    | succ k ih => intro v; rw [Function.iterate_succ_apply', f.comm, ih,
        Function.iterate_succ_apply']
  let i0 : Fin n := ⟨0, Nat.pos_of_ne_zero hn⟩
  set v := f.toAddHom (Pi.single i0 1) with hv
  have h1 := hcomm n (Pi.single i0 1)
  have hΦ : (⇑(resER q n hn t p c).Φ)^[n] (Pi.single i0 1) =
      monoR t ((beta p c t n * q ^ (i0 : ℤ) : Kˣ) : K) • (Pi.single i0 1 : Fin n → KhatR K) := by
    funext j
    rw [Phi_iter_apply hn hp, Pi.smul_apply, smul_eq_mul]
    by_cases hj : j = i0
    · subst hj; rw [Pi.single_eq_same, phiR_iter_one]
    · rw [Pi.single_eq_of_ne hj, Function.iterate_fixed (map_zero _), mul_zero, mul_zero]
  rw [hΦ, f.map_smul, ← hv] at h1
  have hva : ∀ j, v j = if j = i0 then C ((v j).coeff 0) else 0 := fun j => by
    refine eigen hq i0 j fun m => ?_
    have h3 := congrArg (fun g : Fin n → KhatR K => (g j).coeff (m + t)) h1
    simp only [Phi_iter_apply hn hp, Pi.smul_apply, smul_eq_mul, monoR, coeff_single_mul_add,
      phiR_iter_coeff] at h3
    have hb : ((beta p c t n : Kˣ) : K) ≠ 0 := Units.ne_zero _
    apply mul_left_cancel₀ hb
    push_cast at h3 ⊢
    linear_combination -h3
  refine ⟨(v i0).coeff 0, ?_⟩
  have hvs : v = (C ((v i0).coeff 0) : KhatR K) • (Pi.single i0 1 : Fin n → KhatR K) := by
    funext j
    rw [Pi.smul_apply, smul_eq_mul]
    by_cases hj : j = i0
    · subst hj; rw [Pi.single_eq_same, mul_one]; simpa using hva i0
    · rw [Pi.single_eq_of_ne hj, mul_zero, hva j, if_neg hj]
  let W : Submodule (KhatR K) (Fin n → KhatR K) :=
    { carrier := {x | f.toAddHom x = (C ((v i0).coeff 0) : KhatR K) • x}
      zero_mem' := by simp
      add_mem' := fun {x y} hx hy => by
        simp only [Set.mem_setOf_eq] at *; rw [map_add, hx, hy, smul_add]
      smul_mem' := fun r x hx => by
        simp only [Set.mem_setOf_eq] at *; rw [f.map_smul, hx, smul_comm] }
  have hWt : W = ⊤ := eq_top_of_single_mem (i := i0) hn hp hg (W := W)
    (fun x hx => by
      change f.toAddHom _ = _ at hx ⊢
      rw [f.comm, hx, (resER q n hn t p c).map_smul, phiR_C]) hvs
  intro x
  exact (hWt ▸ Submodule.mem_top : x ∈ W)

/-- **The cyclic vector** `e = 1`: `e, Φe, …, Φ^{n−1}e` is a basis and `Φⁿ e = a z^t e`. -/
theorem cyclic (hn : n ≠ 0) (hp : p ^ n = q) (hg : Int.gcd t n = 1) :
    ∃ e : Fin n → KhatR K,
      LinearIndependent (KhatR K) (fun k : Fin n => (⇑(resER q n hn t p c).Φ)^[k] e) ∧
      Submodule.span (KhatR K) (Set.range fun k : Fin n => (⇑(resER q n hn t p c).Φ)^[k] e) = ⊤ ∧
      ∃ a : K, a ≠ 0 ∧ (⇑(resER q n hn t p c).Φ)^[n] e = monoR t a • e := by
  let i0 : Fin n := ⟨0, Nat.pos_of_ne_zero hn⟩
  have hspan : Submodule.span (KhatR K)
      (Set.range fun k : Fin n => (⇑(resER q n hn t p c).Φ)^[k] (Pi.single i0 1)) = ⊤ := by
    rw [eq_top_iff]
    intro v _
    rw [← sum_smul_single v]
    refine Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ ?_
    obtain ⟨k, hkn, hk⟩ := exists_shift hn hg i0 j
    have h1 : (⇑(resER q n hn t p c).Φ)^[k] (Pi.single i0 1) ∈ Submodule.span (KhatR K)
      (Set.range fun k : Fin n => (⇑(resER q n hn t p c).Φ)^[k] (Pi.single i0 1)) :=
      Submodule.subset_span ⟨⟨k, hkn⟩, rfl⟩
    rw [← wmon_basis hn i0, Phi_iter_wmon hn hp, wmon_eq_smul hn (_ + _), hk, mul_one, wmon_basis hn i0] at h1
    exact (Submodule.smul_mem_iff _ (monoR_ne_zero _ (Units.ne_zero _))).mp h1
  refine ⟨Pi.single i0 1, ?_, hspan, ((beta p c t n * q ^ (i0 : ℤ) : Kˣ) : K),
    Units.ne_zero _, ?_⟩
  · exact linearIndependent_of_top_le_span_of_card_eq_finrank hspan.ge (by simp)
  · funext j
    rw [Phi_iter_apply hn hp, Pi.smul_apply, smul_eq_mul]
    by_cases hj : j = i0
    · subst hj; rw [Pi.single_eq_same, phiR_iter_one]
    · rw [Pi.single_eq_of_ne hj, Function.iterate_fixed (map_zero _), mul_zero, mul_zero]

end QCalculus.VanDerPutReversat
