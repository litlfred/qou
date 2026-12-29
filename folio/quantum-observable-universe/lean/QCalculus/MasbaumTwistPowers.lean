import MathlibExt.AnnularSkein.SolidTorus
import MathlibExt.AnnularSkein.Model
import QCalculus.MasbaumTwistCoefficients

/-!
# Masbaum's Theorem 3.2 for the powers of `ω`

Masbaum, *Skein-theoretical derivation of some formulas of Habiro*, Algebr. Geom. Topol. 3 (2003)
537–556, Theorem 3.2. `MasbaumTwistCoefficients.lean` proves that the coefficients (33) are the only
ones with the values `μ_{2m}^p` at the points `λ_{2m}`. This file starts one step earlier, as the
source does: `ω = ∑ d_n R_n` is defined by `⟨ω, x⟩ = ⟨t(x)⟩` for every even `x` (6), and `ω^p` is
its power in the completion of the skein module of the solid torus.

* `masbaum_theorem_3_2_skein`: `ω^p` has the coefficients (33), and `⟨ω^p, x⟩ = ⟨t^p(x)⟩` for every
  even `x` (24).
* `masbaum_powers_exist`: `ω` and its powers exist.
* `circling`: circling an even number of strands with `ω^p` gives `p` full twists.
* `circling_model`: the same in an explicit model, without a hypothesis on the closure.

The twist map `t` and the Hopf pairing are those of `MathlibExt.AnnularSkein`, where `twist_closure`
and `hopf_closure` prove from diagrams that they are the twist of the solid torus and the cabling
of the Hopf link.

-- Ref: [masbaum2003] Masbaum, Algebr. Geom. Topol. 3 (2003) 537–556, Thm 3.2, eqs. (6), (24), (33)
-/

set_option autoImplicit false

namespace QCalculus.MasbaumTwist

open Finset Polynomial MathlibExt.AnnularSkein RTL.JW

variable {K : Type*} [CommRing K] (A : Kˣ)

/-- `R_n = (z - λ_0)(z - λ_2) ⋯ (z - λ_{2n-2})`, as an element of the skein module `K[z]`. -/
noncomputable def Rpoly (n : ℕ) : K[X] := ∏ i ∈ range n, (X - C (node A i))

/-- The first `N` terms of the series `∑ d_n R_n`. -/
noncomputable def partialSum (d : ℕ → K) (N : ℕ) : K[X] := ∑ n ∈ range N, C (d n) * Rpoly A n

/-- `∑ d_n R_n` is the product of `∑ b_n R_n` and `∑ c_n R_n` in the completion
`lim K[z]/(R_N)`. -/
def IsSeriesMul (b c d : ℕ → K) : Prop :=
  ∀ N, Rpoly A N ∣ partialSum A b N * partialSum A c N - partialSum A d N

/-- The even part of the skein module, spanned by the even powers of `z`. -/
noncomputable def evenPart (K : Type*) [CommRing K] : Submodule K K[X] :=
  Submodule.span K (Set.range fun k : ℕ => (X : K[X]) ^ (2 * k))

/-- `⟨∑ d_n R_n, x⟩ = v` for the Hopf pairing: the sum has finitely many non-zero terms. -/
def Pairs (d : ℕ → K) (x : K[X]) (v : K) : Prop :=
  ∃ N₀, ∀ N, N₀ ≤ N → ∑ n ∈ range N, d n * hopf (A : K) (↑A⁻¹ : K) (Rpoly A n) x = v

/-- The `p`-th power of the twist map, `p ∈ ℤ`: `t^p(e_i) = μ_i^p e_i`. -/
noncomputable def twistPow (p : ℤ) : K[X] →ₗ[K] K[X] :=
  onEigen fun i => ((mu A i ^ p : Kˣ) : K) • eigen K i

theorem twistVal_eq_mu (i : ℕ) : twistVal (A : K) i = mu A i := by simp [twistVal, mu]

theorem twistPow_one : twistPow A 1 = twist (A : K) := by
  simp only [twistPow, twist, zpow_one, twistVal_eq_mu]

theorem twistPow_zero : twistPow A 0 = LinearMap.id :=
  ext_eigen fun n => by rw [twistPow, onEigen_eigen]; simp

theorem twistPow_add (p r : ℤ) : twistPow A (p + r) = (twistPow A p).comp (twistPow A r) :=
  ext_eigen fun n => by
    simp only [LinearMap.comp_apply, twistPow, onEigen_eigen, map_smul, smul_smul]
    rw [zpow_add, Units.val_mul, mul_comm]

variable {A}

theorem circleVal_eq_node (i : ℕ) : circleVal (A : K) (↑A⁻¹ : K) (2 * i) = node A i := by
  unfold circleVal node lam
  rw [← pow_mul, ← pow_mul]; ring_nf

theorem eval_Rpoly (n : ℕ) (z : K) : (Rpoly A n).eval z = R A n z := by
  simp [Rpoly, eval_prod, R, newtonP]

theorem R_node_eq_zero {n m : ℕ} (hmn : m < n) : R A n (node A m) = 0 :=
  prod_eq_zero (mem_range.2 hmn) (sub_self _)

theorem eval_partialSum (d : ℕ → K) {N m : ℕ} (hm : m < N) :
    (partialSum A d N).eval (node A m) = ∑ n ∈ range (m + 1), d n * R A n (node A m) := by
  rw [partialSum, eval_finset_sum]
  simp only [eval_mul, eval_C, eval_Rpoly]
  symm
  refine sum_subset (range_mono hm) fun n _ hn => ?_
  rw [R_node_eq_zero (by simpa using hn), mul_zero]

theorem IsSeriesMul.eval {b c d : ℕ → K} (hm : IsSeriesMul A b c d) (m : ℕ) :
    (∑ n ∈ range (m + 1), b n * R A n (node A m)) * ∑ n ∈ range (m + 1), c n * R A n (node A m) =
      ∑ n ∈ range (m + 1), d n * R A n (node A m) := by
  obtain ⟨g, hg⟩ := hm (m + 1)
  have := congrArg (Polynomial.eval (node A m)) hg
  rw [eval_sub, eval_mul, eval_mul, eval_Rpoly, R_node_eq_zero (Nat.lt_succ_self m), zero_mul,
    eval_partialSum b (Nat.lt_succ_self m), eval_partialSum c (Nat.lt_succ_self m),
    eval_partialSum d (Nat.lt_succ_self m)] at this
  exact sub_eq_zero.1 this

variable (hA : ∀ n : ℕ, 0 < n → IsUnit (br A n))
include hA

/-- A polynomial that vanishes at `λ_0, …, λ_{2N-2}` is a multiple of `R_N`. -/
theorem Rpoly_dvd {f : K[X]} : ∀ N, (∀ m < N, f.eval (node A m) = 0) → Rpoly A N ∣ f
  | 0, _ => by simp [Rpoly]
  | N + 1, hf => by
    obtain ⟨g, hg⟩ := Rpoly_dvd N fun m hm => hf m (by omega)
    have h0 := hf N (by omega)
    rw [hg, eval_mul, eval_Rpoly] at h0
    have hu : IsUnit (R A N (node A N)) :=
      IsUnit.prod_iff.2 fun i hi => node_sub_isUnit hA (mem_range.1 hi).ne'
    obtain ⟨g', hg'⟩ := dvd_iff_isRoot.2 (hu.mul_right_eq_zero.1 h0 : g.IsRoot (node A N))
    exact ⟨g', by rw [hg, hg', Rpoly, Rpoly, prod_range_succ, mul_assoc]⟩

theorem isUnit_Δ (j : ℕ) : IsUnit (Δ (loopVal (A : K) (↑A⁻¹ : K)) j) := by
  have h1 := Δ_qint (A ^ 2) j
  have e1 : loopVal (A : K) (↑A⁻¹ : K) = -(((A ^ 2 : Kˣ) : K) + ((A ^ 2)⁻¹ : Kˣ)) := by
    simp [loopVal]
  have e2 : ((A ^ 2 : Kˣ) : K) ^ (j + 1) - (((A ^ 2)⁻¹ : Kˣ) : K) ^ (j + 1) = br A (j + 1) := by
    simp [br]
  rw [← e1, e2] at h1
  exact isUnit_of_mul_isUnit_left
    (h1 ▸ ((isUnit_one.neg.pow j).mul (hA (j + 1) (Nat.succ_pos j))))

omit hA in
theorem bracket_eigen (n : ℕ) :
    bracket (A : K) (↑A⁻¹ : K) (eigen K n) = Δ (loopVal (A : K) (↑A⁻¹ : K)) n := by
  have key : ∀ n, bracket (A : K) (↑A⁻¹ : K) (eigen K n) = Δ (loopVal (A : K) (↑A⁻¹ : K)) n ∧
      bracket (A : K) (↑A⁻¹ : K) (eigen K (n + 1)) = Δ (loopVal (A : K) (↑A⁻¹ : K)) (n + 1) := by
    intro n
    induction n with
    | zero => constructor <;> simp [bracket, eigen, Δ]
    | succ n ih =>
      refine ⟨ih.2, ?_⟩
      rw [show eigen K (n + 1 + 1) = X * eigen K (n + 1) - eigen K n from rfl, map_sub, ih.1,
        show bracket (A : K) (↑A⁻¹ : K) (X * eigen K (n + 1)) = loopVal (A : K) (↑A⁻¹ : K) *
          bracket (A : K) (↑A⁻¹ : K) (eigen K (n + 1)) by simp [bracket], ih.2]
      rfl
  exact (key n).1

omit hA in
theorem hopf_Rpoly_even (n m : ℕ) : hopf (A : K) (↑A⁻¹ : K) (Rpoly A n) (eigen K (2 * m)) =
    R A n (node A m) * bracket (A : K) (↑A⁻¹ : K) (eigen K (2 * m)) := by
  rw [hopf, onEigen_eigen, circleVal_eq_node, eval_Rpoly]

omit hA in
theorem sum_hopf (d : ℕ → K) {N m : ℕ} (hm : m < N) :
    ∑ n ∈ range N, d n * hopf (A : K) (↑A⁻¹ : K) (Rpoly A n) (eigen K (2 * m)) =
      (∑ n ∈ range (m + 1), d n * R A n (node A m)) *
        bracket (A : K) (↑A⁻¹ : K) (eigen K (2 * m)) := by
  rw [← eval_partialSum d hm, partialSum, eval_finset_sum, sum_mul]
  refine sum_congr rfl fun n _ => ?_
  rw [hopf_Rpoly_even, eval_mul, eval_C, eval_Rpoly, mul_assoc]

omit hA in
theorem eigen_even_mem (m : ℕ) : eigen K (2 * m) ∈ evenPart K := by
  have hX : ∀ f ∈ evenPart K, X * (X * f) ∈ evenPart K := by
    intro f hf
    induction hf using Submodule.span_induction with
    | mem f hf =>
      obtain ⟨k, rfl⟩ := hf
      exact Submodule.subset_span ⟨k + 1, by ring⟩
    | zero => simp
    | add a b _ _ ha hb => rw [mul_add, mul_add]; exact add_mem ha hb
    | smul r a _ ha => rw [mul_smul_comm, mul_smul_comm]; exact Submodule.smul_mem _ r ha
  have key : ∀ m, eigen K (2 * m) ∈ evenPart K ∧ X * eigen K (2 * m + 1) ∈ evenPart K := by
    intro m
    induction m with
    | zero =>
      exact ⟨Submodule.subset_span ⟨0, by simp [eigen, Δ]⟩,
        Submodule.subset_span ⟨1, by simp [eigen, Δ]; ring⟩⟩
    | succ m ih =>
      have h1 : eigen K (2 * (m + 1)) ∈ evenPart K := by
        rw [show eigen K (2 * (m + 1)) = X * eigen K (2 * m + 1) - eigen K (2 * m) from rfl]
        exact sub_mem ih.2 ih.1
      refine ⟨h1, ?_⟩
      rw [show X * eigen K (2 * (m + 1) + 1) = X * (X * eigen K (2 * (m + 1))) -
        X * eigen K (2 * m + 1) by
          rw [show eigen K (2 * (m + 1) + 1) = X * eigen K (2 * (m + 1)) - eigen K (2 * m + 1)
            from rfl]; ring]
      exact sub_mem (hX _ h1) ih.2
  exact (key m).1

omit hA in
theorem evenPart_le : evenPart K ≤ Submodule.span K (Set.range fun m => eigen K (2 * m)) := by
  set S := Submodule.span K (Set.range fun m => eigen K (2 * m)) with hS
  have hm : ∀ m, eigen K (2 * m) ∈ S := fun m => Submodule.subset_span ⟨m, rfl⟩
  have hX : ∀ f ∈ S, X ^ 2 * f ∈ S := by
    intro f hf
    induction hf using Submodule.span_induction with
    | mem f hf =>
      obtain ⟨m, rfl⟩ := hf
      match m with
      | 0 =>
        have : X ^ 2 * eigen K (2 * 0) = eigen K (2 * 1) + eigen K (2 * 0) := by
          simp [eigen, Δ]; ring
        change X ^ 2 * eigen K (2 * 0) ∈ S
        rw [this]; exact add_mem (hm _) (hm _)
      | m + 1 =>
        have : X ^ 2 * eigen K (2 * (m + 1)) =
            eigen K (2 * (m + 2)) + (2 : K) • eigen K (2 * (m + 1)) + eigen K (2 * m) := by
          have e1 : eigen K (2 * (m + 2)) = X * eigen K (2 * m + 3) - eigen K (2 * (m + 1)) := rfl
          have e2 : eigen K (2 * m + 3) = X * eigen K (2 * (m + 1)) - eigen K (2 * m + 1) := rfl
          have e3 : eigen K (2 * (m + 1)) = X * eigen K (2 * m + 1) - eigen K (2 * m) := rfl
          rw [e1, e2, ofNat_smul_eq_nsmul K, nsmul_eq_mul]
          linear_combination -e3
        change X ^ 2 * eigen K (2 * (m + 1)) ∈ S
        rw [this]
        exact add_mem (add_mem (hm _) (Submodule.smul_mem _ _ (hm _))) (hm _)
    | zero => simp
    | add a b _ _ ha hb => rw [mul_add]; exact add_mem ha hb
    | smul r a _ ha => rw [mul_smul_comm]; exact Submodule.smul_mem _ r ha
  refine Submodule.span_le.2 ?_
  rintro _ ⟨k, rfl⟩
  change (X : K[X]) ^ (2 * k) ∈ S
  induction k with
  | zero => simpa [eigen, Δ] using hm 0
  | succ k ih => rw [show (X : K[X]) ^ (2 * (k + 1)) = X ^ 2 * X ^ (2 * k) by ring]; exact hX _ ih

/-- `⟨ω, x⟩ = ⟨t^p(x)⟩` for all even `x` says that `ω` takes the value `μ_{2m}^p` at `λ_{2m}`. -/
theorem pairs_iff (d : ℕ → K) (p : ℤ) :
    (∀ x ∈ evenPart K, Pairs A d x (bracket (A : K) (↑A⁻¹ : K) (twistPow A p x))) ↔
      ∀ m, ∑ n ∈ range (m + 1), d n * R A n (node A m) = ((mu A (2 * m) ^ p : Kˣ) : K) := by
  constructor
  · intro h m
    obtain ⟨N₀, hN⟩ := h _ (eigen_even_mem m)
    have h1 := hN (max N₀ (m + 1)) (le_max_left _ _)
    rw [sum_hopf d (lt_of_lt_of_le (Nat.lt_succ_self m) (le_max_right _ _)), twistPow,
      onEigen_eigen, map_smul, smul_eq_mul, bracket_eigen] at h1
    exact (isUnit_Δ hA (2 * m)).mul_right_cancel h1
  · intro h x hx
    have hx' := evenPart_le hx
    clear hx
    induction hx' using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨m, rfl⟩ := hx
      refine ⟨m + 1, fun N hN => ?_⟩
      change ∑ n ∈ range N, d n * hopf (A : K) (↑A⁻¹ : K) (Rpoly A n) (eigen K (2 * m)) = _
      rw [sum_hopf d hN, h m]
      change _ = bracket (A : K) (↑A⁻¹ : K) (twistPow A p (eigen K (2 * m)))
      rw [twistPow, onEigen_eigen, map_smul, smul_eq_mul]
    | zero => exact ⟨0, fun N _ => by simp⟩
    | add a b _ _ ha hb =>
      obtain ⟨N₁, h1⟩ := ha
      obtain ⟨N₂, h2⟩ := hb
      refine ⟨max N₁ N₂, fun N hN => ?_⟩
      simp only [map_add, mul_add, sum_add_distrib]
      rw [h1 N (le_trans (le_max_left _ _) hN), h2 N (le_trans (le_max_right _ _) hN)]
    | smul r a _ ha =>
      obtain ⟨N₁, h1⟩ := ha
      refine ⟨N₁, fun N hN => ?_⟩
      simp only [map_smul, smul_eq_mul]
      rw [← h1 N hN, mul_sum]
      exact sum_congr rfl fun n _ => by ring

/-- **Masbaum (2003), Theorem 3.2, eq. (33).** Let `ω = ∑ ω_n R_n` satisfy `⟨ω, x⟩ = ⟨t(x)⟩` for
every even `x` (6), where `t` is the twist of the solid torus and `⟨ , ⟩` the Hopf pairing. Let
`W p` be the powers of `ω`, `p ∈ ℤ`, in the completion `lim K[z]/(R_N)`: `W 0 = 1` and
`W p · ω = W (p + 1)`. Then
`ω^p = ∑ c_{n,p} R_n` with
`c_{n,p} = (a − a⁻¹)^{−2n} Σ_{k=0}^{n} (−1)ᵏ μ_{2k}^p [2k+1] / ([n+k+1]! [n−k]!)`,
and `⟨ω^p, x⟩ = ⟨t^p(x)⟩` for every even `x` (24).

`K` is a commutative ring with a unit `A` such that `{n} = A^{2n} - A^{-2n}` is a unit for `n ≥ 1`,
as the denominators in (33) require.

Cited result: agt-v3-n1-p17-p#theorem:3.2 -/
theorem masbaum_theorem_3_2_skein (ω : ℕ → K)
    (hω : ∀ x ∈ evenPart K, Pairs A ω x (bracket (A : K) (↑A⁻¹ : K) (twist (A : K) x)))
    (W : ℤ → ℕ → K) (h0 : W 0 = fun n => if n = 0 then 1 else 0)
    (hs : ∀ p, IsSeriesMul A (W p) ω (W (p + 1))) (p : ℤ) :
    (∀ n, W p n = coeff A n p) ∧
      ∀ x ∈ evenPart K, Pairs A (W p) x (bracket (A : K) (↑A⁻¹ : K) (twistPow A p x)) := by
  rw [← twistPow_one] at hω
  have h1 := (pairs_iff hA ω 1).1 hω
  have hW : ∀ p : ℤ, ∀ m, ∑ n ∈ range (m + 1), W p n * R A n (node A m) =
      ((mu A (2 * m) ^ p : Kˣ) : K) := by
    intro p m
    have step : ∀ p : ℤ, (∑ n ∈ range (m + 1), W p n * R A n (node A m)) *
        ((mu A (2 * m) : Kˣ) : K) = ∑ n ∈ range (m + 1), W (p + 1) n * R A n (node A m) := by
      intro p
      have := (hs p).eval m
      rwa [h1 m, zpow_one] at this
    induction p using Int.induction_on with
    | zero => rw [h0]; simp [R, newtonP]
    | succ i ih => rw [← step, ih, zpow_add_one, Units.val_mul]
    | pred i ih =>
      have := step (-(i : ℤ) - 1)
      rw [sub_add_cancel, ih] at this
      rw [zpow_sub_one, Units.val_mul, ← this, mul_assoc, Units.mul_inv, mul_one]
  exact ⟨masbaum_coeff_unique hA p (W p) (hW p), (pairs_iff hA (W p) p).2 (hW p)⟩

/-- The series `ω` and its powers exist: the coefficients (33) are such a family. -/
theorem masbaum_powers_exist :
    (∀ x ∈ evenPart K, Pairs A (fun n => coeff A n 1) x
      (bracket (A : K) (↑A⁻¹ : K) (twist (A : K) x))) ∧
    ((fun n => coeff A n 0) = fun n => if n = 0 then 1 else 0) ∧
    ∀ p : ℤ, IsSeriesMul A (fun n => coeff A n p) (fun n => coeff A n 1)
      fun n => coeff A n (p + 1) := by
  refine ⟨?_, ?_, fun p N => ?_⟩
  · rw [← twistPow_one]
    exact (pairs_iff hA _ 1).2 fun m => masbaum_coeff_eval hA 1 m
  · refine funext fun n => (masbaum_coeff_unique hA 0 (fun n => if n = 0 then 1 else 0) ?_ n).symm
    intro m; simp [R, newtonP]
  · refine Rpoly_dvd hA N fun m hm => ?_
    rw [eval_sub, eval_mul, eval_partialSum _ hm, eval_partialSum _ hm, eval_partialSum _ hm]
    have e := fun p => masbaum_coeff_eval hA p m
    change ∀ p, ∑ n ∈ range (m + 1), coeff A n p * R A n (node A m) = _ at e
    rw [e, e, e, zpow_add_one, zpow_one, Units.val_mul, sub_self]

section Circling

variable {T : Type*} [Ring T] [Algebra K T] {e : ℕ → T} {cl : ℕ → T →ₗ[K] K[X]}
  (h : TLRel (A : K) (↑A⁻¹ : K) e) (H : AnnularClosure (loopVal (A : K) (↑A⁻¹ : K)) e X cl)
include h H

/-- The closure of a diagram on an even number of strands is even. -/
theorem closure_mem_evenPart {n : ℕ} (hn : Even n) {x : T} (hx : x ∈ strands K e n) :
    cl n x ∈ evenPart K := by
  have key := cl_mul_central h H (isUnit_Δ hA) (u := fun n => (if Even n then (1 : K) else 0) • 1)
    (ν := fun n => if Even n then 1 else 0) (fun n => Subalgebra.smul_mem _ (one_mem _) _)
    (fun n x _ => (Commute.one_right x).smul_right _) (fun n => by simp [Nat.even_add])
    (fun n => by rw [smul_mul_assoc, one_mul])
    (onEigen fun n => (if Even n then (1 : K) else 0) • eigen K n)
    (fun n => onEigen_eigen _ n) n x hx
  simp only [if_pos hn, one_smul, mul_one] at key
  rw [key]
  have hall : ∀ f : K[X], onEigen (fun n => (if Even n then (1 : K) else 0) • eigen K n) f ∈
      evenPart K := by
    intro f
    have hf := eigen_span f
    induction hf using Submodule.span_induction with
    | mem f hf =>
      obtain ⟨m, rfl⟩ := hf
      rw [onEigen_eigen]
      split_ifs with hm
      · obtain ⟨k, rfl⟩ := hm
        rw [one_smul, ← two_mul]; exact eigen_even_mem k
      · rw [zero_smul]; exact zero_mem _
    | zero => simp
    | add a b _ _ ha hb => rw [map_add]; exact add_mem ha hb
    | smul r a _ ha => rw [map_smul]; exact Submodule.smul_mem _ r ha
  exact hall _

theorem twistPow_closure (n : ℕ) {x : T} (hx : x ∈ strands K e n) (q : ℕ) :
    twistPow A q (cl n x) = cl n (x * fullTwist (A : K) (↑A⁻¹ : K) e n ^ q) := by
  induction q with
  | zero => rw [Nat.cast_zero, twistPow_zero, pow_zero, mul_one]; rfl
  | succ q ih =>
    rw [Nat.cast_succ, add_comm, twistPow_add, LinearMap.comp_apply, ih, twistPow_one,
      twist_closure h A.mul_inv H (isUnit_Δ hA) n
        (mul_mem hx (pow_mem (fullTwist_mem n) q)), mul_assoc, ← pow_succ]

/-- **Circling an even number of strands with `ω^p` gives `p` full twists** (Masbaum (24), as
links). Here `p = q - r`, and the diagram `x` already carries `r` full twists. The strands of `x`
are circled by the cables `R_k` of a meridian, with the coefficients (33). -/
theorem circling {n : ℕ} (hn : Even n) {x : T} (hx : x ∈ strands K e n) (q r : ℕ) :
    ∃ N₀, ∀ N, N₀ ≤ N → ∑ k ∈ range N, coeff A k ((q : ℤ) - r) *
      bracket (A : K) (↑A⁻¹ : K) (cl n (x * fullTwist (A : K) (↑A⁻¹ : K) e n ^ r *
        aeval (meridian (A : K) (↑A⁻¹ : K) e n) (Rpoly A k))) =
      bracket (A : K) (↑A⁻¹ : K) (cl n (x * fullTwist (A : K) (↑A⁻¹ : K) e n ^ q)) := by
  have hy : x * fullTwist (A : K) (↑A⁻¹ : K) e n ^ r ∈ strands K e n :=
    mul_mem hx (pow_mem (fullTwist_mem n) r)
  obtain ⟨N₀, h0⟩ := (pairs_iff hA (fun k => coeff A k ((q : ℤ) - r)) ((q : ℤ) - r)).2
    (masbaum_coeff_eval hA _) _ (closure_mem_evenPart hA h H hn hy)
  refine ⟨N₀, fun N hN => ?_⟩
  have h1 := h0 N hN
  have h2 : twistPow A ((q : ℤ) - r) (cl n (x * fullTwist (A : K) (↑A⁻¹ : K) e n ^ r)) =
      cl n (x * fullTwist (A : K) (↑A⁻¹ : K) e n ^ q) := by
    rw [← twistPow_closure hA h H n hx r, ← twistPow_closure hA h H n hx q,
      ← LinearMap.comp_apply (f := twistPow A ((q : ℤ) - r)), ← twistPow_add, sub_add_cancel]
  rw [← h2, ← h1]
  exact sum_congr rfl fun k _ => by rw [hopf_closure h A.mul_inv H (isUnit_Δ hA) _ n hy]

end Circling

/-- `circling` in the explicit model: its hypotheses hold over every `K` in which the `{n}`,
`n ≥ 1`, are units. -/
theorem circling_model {n : ℕ} (hn : Even n) {x : Module.End K (Model.States K)}
    (hx : x ∈ strands K (Model.gen ((A : K) ^ 2) ((↑A⁻¹ : K) ^ 2)) n) (q r : ℕ) :
    ∃ N₀, ∀ N, N₀ ≤ N → ∑ k ∈ range N, coeff A k ((q : ℤ) - r) *
      bracket (A : K) (↑A⁻¹ : K) (Model.closure K n (x *
        fullTwist (A : K) (↑A⁻¹ : K) (Model.gen ((A : K) ^ 2) ((↑A⁻¹ : K) ^ 2)) n ^ r *
        aeval (meridian (A : K) (↑A⁻¹ : K) (Model.gen ((A : K) ^ 2) ((↑A⁻¹ : K) ^ 2)) n)
          (Rpoly A k))) =
      bracket (A : K) (↑A⁻¹ : K) (Model.closure K n (x *
        fullTwist (A : K) (↑A⁻¹ : K) (Model.gen ((A : K) ^ 2) ((↑A⁻¹ : K) ^ 2)) n ^ q)) :=
  circling hA (Model.tlRel _ _ (by rw [← mul_pow, A.mul_inv, one_pow]))
    (Model.annularClosure (A : K) (↑A⁻¹ : K)) hn hx q r

end QCalculus.MasbaumTwist
