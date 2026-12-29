/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import HeckeTemperleyLieb.BraidHeckeFactor
import HeckeTemperleyLieb.MalcevQuillenAndJucysMurphyDeformation
import Mathlib.Algebra.Algebra.Subalgebra.Basic

/-!
# General-`n` Braid & Iwahori–Hecke Jucys–Murphy Commutativity, Full-Twist Product, and Bernstein–Murphy Symmetric Center

Division-free `[CommRing R]` formalization of the general-`n` Jucys–Murphy / Gelfand–Tsetlin /
Bernstein–Zelevinsky algebraic tower across all Artin braid groups `B_{n+1}` (`Braid.BraidGroup n`)
and Iwahori–Hecke algebras `H_{n+1}(q)` (`Hecke R q qi n`) (`0 sorry`, `0` custom axioms,
`0 [Field]`, `0 Real.*`, `0` `QOU.*` file imports; `Refs: qou-ltwg, qou-oaex`):

1. **§1 — General-`n` Artin Braid Group Jucys–Murphy Monodromies & Garside Full Twist (`B_{n+1}`):**
   - Develops a monoid-generic Artin braid engine (`monoidJM`, `monoidGarside`) applicable
     simultaneously to `Braid.BraidGroup n` and `Hecke R q qi n` without requiring units or
     quadratic relations.
   - Defines `braidJM : Fin (n + 1) → Braid.BraidGroup n` (`J_0 = 1`, `J_{k+1} = σ_k J_k σ_k`).
   - Proves far commutation (`braidJM_comm_sigma_low`: `σ_m * J_j = J_j * σ_m` for `j < m`),
     high-index commutation (`braidJM_comm_sigma_high`: `σ_i * J_k = J_k * σ_i` for `i + 2 ≤ k`),
     adjacent conjugation identities (`J_m * J_{m+1} = σ_{m-1} σ_m (J_{m-1} * J_m) σ_m σ_{m-1}` and
     `J_{m+1} * J_m = σ_{m-1} σ_m (J_m * J_{m-1}) σ_m σ_{m-1}`), and **unconditional pairwise
     commutativity** `braidJM_comm : braidJM j * braidJM k = braidJM k * braidJM j` for all
     `n : ℕ` and `j, k : Fin (n + 1)`, endowing the generated pure-braid subgroup `braidJMSubgroup n`
     with a `CommGroup` structure.
   - Constructs the general-`n` Garside half-twist `braidGarside n` (`Δ_{n+1}`), proves the Garside
     reversal law `σ_i * Δ_k = Δ_k * σ_{k-1-i}`, and proves the **general-`n` full-twist product
     identity** `∏_{k=0}^n J_k = Δ_{n+1}²` (`braidJM_listProd_eq_fullTwist`,
     `braidJM_finsetProd_eq_fullTwist`) together with centrality of `Δ_{n+1}²` in `Braid.BraidGroup n`
     (`braidFullTwist_central`).

2. **§2 — General-`n` Iwahori–Hecke Gelfand–Tsetlin Commutative Subalgebra & Full Twist (`Hecke R q qi n`):**
   - Instantiates the monoid engine on `Hecke R q qi n` over **every** `[CommRing R]` (even before
     imposing `q * qi = 1`!), proving `heckeJM_comm : heckeJMFin R q qi n j * heckeJMFin R q qi n k =
     heckeJMFin R q qi n k * heckeJMFin R q qi n j` for all `n : ℕ` and `j, k : Fin (n + 1)`.
   - Defines the Gelfand–Tsetlin `R`-subalgebra `gelfandTsetlinSubalgebra R q qi n :=
     Algebra.adjoin R (Set.range (heckeJMFin R q qi n))` and equips it with an explicit `CommRing`
     instance (`instCommRingGelfandTsetlinSubalgebra`).
   - Proves the **general-`n` Hecke full-twist factorization**
     `∏_{k=0}^n J_k = heckeFullTwist R q qi n = Δ_{n+1}²` (`heckeJM_finsetProd_eq_fullTwist`) and
     unconditional centrality of `∏_{k=0}^n J_k` across all of `Hecke R q qi n` (`heckeJM_prod_central`).

3. **§3 — Bernstein–Zelevinsky Cross-Relations & Centrality of Power Sums and Elementary Symmetric Polynomials:**
   - When `q * qi = 1`, proves the exact **Bernstein–Zelevinsky cross-relations** for every `k : Fin n`:
     - `bernstein_cross_left`: `T_k * J_{k+1} - J_k * T_k = (q - qi) • J_{k+1}`
     - `bernstein_cross_right`: `J_{k+1} * T_k - T_k * J_k = (q - qi) • J_{k+1}`
   - Deduces `T_k * (J_k + J_{k+1}) = (J_k + J_{k+1}) * T_k` (`sigma_comm_jm_pair_sum`) and
     `T_k * (J_k * J_{k+1}) = (J_k * J_{k+1}) * T_k` (`sigma_comm_jm_pair_prod`).
   - Proves over **arbitrary `[CommRing R]`** (zero characteristic restrictions, valid in char `p`!):
     - **`heckeJM_powerSum_central`**: every power sum `∑_{k=0}^n J_k ^ r` (`r : ℕ`) lies in the
       center of `Hecke R q qi n` via the 2-variable recurrence
       `x^{r+2} + y^{r+2} = (x + y)(x^{r+1} + y^{r+1}) - (x y)(x^r + y^r)`;
     - **`heckeJM_elemSymm_central`**: every elementary symmetric polynomial `e_d(J_0, …, J_n)`
       (`d : ℕ`) lies in the center of `Hecke R q qi n` via the two-step Pascal jump across `{i, i+1}`.

Historical note: §1–§2 formalize the pure-braid and Hecke Jucys–Murphy monodromy tower (cf. Jucys 1974,
Murphy 1992, Ram 1997, Okounkov–Vershik, and Isaev–Ogievetsky); §3 formalizes the Bernstein–Zelevinsky
intertwining relations and Murphy's symmetric-polynomial center over arbitrary commutative rings.

-- Ref: [murphy1992] G. E. Murphy, On the representation theory of the symmetric groups and associated Hecke algebras, J. Algebra 152 (1992), 492–513.
-- Ref: [murphy1995] G. E. Murphy, The representations of Hecke algebras of type A_n, J. Algebra 173 (1995), 97–121.
-- Ref: [ram1997] A. Ram, Seminormal representations of Weyl groups and Iwahori–Hecke algebras, Proc. LMS 75 (1997), 99–133.
-- Ref: [mathas1999] A. Mathas, Iwahori–Hecke Algebras and Schur Algebras of the Symmetric Group, AMS (1999), Ch. 3.
-- Ref: [kassel1995] C. Kassel, Quantum Groups, Springer GTM 155 (1995), Ch. XII.
-- Ref: [kassel2008] C. Kassel and V. Turaev, Braid Groups, Springer GTM 247 (2008), Ch. 1.
-- Ref: [jucys1974] A.-A. A. Jucys, Symmetric polynomials and the center of the symmetric group ring, Rep. Math. Phys. 5 (1974), 107–112.
-- Ref: [vershik-kerov1977] A. M. Vershik and S. V. Kerov, Asymptotics of the Plancherel measure of the symmetric group, Soviet Math. Dokl. 18 (1977).
-/

set_option autoImplicit false

namespace HeckeTemperleyLieb.GeneralNJucysMurphyAndBernsteinCenter

open scoped BigOperators
open QOU.MathlibExt
open QOU.SchurWeyl
open HeckeTemperleyLieb.MalcevQuillenAndJucysMurphy

/-! ## §0. Monoid-Generic Artin Braid Engine (Shared by `BraidGroup n` and `Hecke R q qi n`) -/

section MonoidBraidEngine

/-- An `n`-generator Artin braid family in any monoid `M` (on `n + 1` strands), requiring only
the adjacent braid relation and far commutation (`j + 2 ≤ i`). -/
structure IsArtinBraidFamily {M : Type*} [Monoid M] {n : ℕ} (g : Fin n → M) : Prop where
  /-- Adjacent braid relation `g_i g_{i+1} g_i = g_{i+1} g_i g_{i+1}`. -/
  braid : ∀ (i : Fin n) (hi : (i : ℕ) + 1 < n),
    g i * g ⟨(i : ℕ) + 1, hi⟩ * g i = g ⟨(i : ℕ) + 1, hi⟩ * g i * g ⟨(i : ℕ) + 1, hi⟩
  /-- Far commutation `g_i g_j = g_j g_i` whenever `j + 2 ≤ i`. -/
  far_comm : ∀ (i j : Fin n), (j : ℕ) + 2 ≤ (i : ℕ) → g i * g j = g j * g i

variable {M : Type*} [Monoid M] {n : ℕ}

/-- Recursive multiplicative Jucys–Murphy family `monoidJM g k` (`J_0 = 1`, `J_{k+1} = g_k J_k g_k`
for `k < n`, frozen for `k ≥ n`) in an arbitrary monoid `M`. -/
def monoidJM (g : Fin n → M) : ℕ → M
  | 0 => 1
  | k + 1 =>
    if hk : k < n then
      g ⟨k, hk⟩ * monoidJM g k * g ⟨k, hk⟩
    else monoidJM g k

/-- `J_0 = 1` in any monoid `M`. -/
@[simp]
theorem monoidJM_zero (g : Fin n → M) : monoidJM g 0 = 1 := rfl

/-- Recursion step `J_{k+1} = g_k * J_k * g_k` for `k < n`. -/
theorem monoidJM_succ (g : Fin n → M) {k : ℕ} (hk : k < n) :
    monoidJM g (k + 1) = g ⟨k, hk⟩ * monoidJM g k * g ⟨k, hk⟩ :=
  dif_pos hk

/-- Freeze step `J_{k+1} = J_k` for `n ≤ k`. -/
theorem monoidJM_freeze (g : Fin n → M) {k : ℕ} (hk : ¬ k < n) :
    monoidJM g (k + 1) = monoidJM g k :=
  dif_neg hk

/-- **Low-index far commutation (`monoidJM_comm_gen_low`):**
Every generator `g_m` commutes with `J_j` whenever `j < m` (`j + 1 ≤ m.val`). -/
theorem monoidJM_comm_gen_low {g : Fin n → M} (hg : IsArtinBraidFamily g) (m : Fin n) :
    ∀ j : ℕ, j + 1 ≤ (m : ℕ) → g m * monoidJM g j = monoidJM g j * g m
  | 0, _ => by simp
  | j + 1, hjm => by
    have hj : j < n := Nat.lt_of_lt_of_le (by omega) (Nat.le_of_lt m.isLt)
    have hfar : g m * g ⟨j, hj⟩ = g ⟨j, hj⟩ * g m :=
      hg.far_comm m ⟨j, hj⟩ (by dsimp; omega)
    have ih := monoidJM_comm_gen_low hg m j (by omega)
    rw [monoidJM_succ g hj]
    calc g m * (g ⟨j, hj⟩ * monoidJM g j * g ⟨j, hj⟩)
        = (g m * g ⟨j, hj⟩) * monoidJM g j * g ⟨j, hj⟩ := by simp only [mul_assoc]
      _ = (g ⟨j, hj⟩ * g m) * monoidJM g j * g ⟨j, hj⟩ := by rw [hfar]
      _ = g ⟨j, hj⟩ * (g m * monoidJM g j) * g ⟨j, hj⟩ := by simp only [mul_assoc]
      _ = g ⟨j, hj⟩ * (monoidJM g j * g m) * g ⟨j, hj⟩ := by rw [ih]
      _ = g ⟨j, hj⟩ * monoidJM g j * (g m * g ⟨j, hj⟩) := by simp only [mul_assoc]
      _ = g ⟨j, hj⟩ * monoidJM g j * (g ⟨j, hj⟩ * g m) := by rw [hfar]
      _ = g ⟨j, hj⟩ * monoidJM g j * g ⟨j, hj⟩ * g m := by simp only [mul_assoc]

/-- **High-index commutation (`monoidJM_comm_gen_high`):**
Every generator `g_i` commutes with `J_k` whenever `i + 2 ≤ k` (base `k = i + 2` via the braid
relation, step via far commutation). -/
theorem monoidJM_comm_gen_high {g : Fin n → M} (hg : IsArtinBraidFamily g)
    (i : Fin n) (hi1 : (i : ℕ) + 1 < n) :
    ∀ k : ℕ, (i : ℕ) + 2 ≤ k → g i * monoidJM g k = monoidJM g k * g i := by
  intro k hk
  induction k, hk using Nat.le_induction with
  | base =>
    have hi0 : (i : ℕ) < n := i.isLt
    have e1 : monoidJM g ((i : ℕ) + 1) = g i * monoidJM g (i : ℕ) * g i := by
      simpa using monoidJM_succ g hi0
    have e2 : monoidJM g ((i : ℕ) + 2) =
        g ⟨(i : ℕ) + 1, hi1⟩ * monoidJM g ((i : ℕ) + 1) * g ⟨(i : ℕ) + 1, hi1⟩ :=
      monoidJM_succ g hi1
    have hbr := hg.braid i hi1
    have hcm := monoidJM_comm_gen_low hg ⟨(i : ℕ) + 1, hi1⟩ (i : ℕ) (by dsimp; omega)
    rw [e2, e1]
    set s := g i
    set t := g ⟨(i : ℕ) + 1, hi1⟩
    set B := monoidJM g (i : ℕ)
    calc s * (t * (s * B * s) * t)
        = (s * t * s) * B * s * t := by simp only [mul_assoc]
      _ = (t * s * t) * B * s * t := by rw [hbr]
      _ = t * s * (t * B) * s * t := by simp only [mul_assoc]
      _ = t * s * (B * t) * s * t := by rw [hcm]
      _ = t * s * B * (t * s * t) := by simp only [mul_assoc]
      _ = t * s * B * (s * t * s) := by rw [← hbr]
      _ = t * (s * B * s) * t * s := by simp only [mul_assoc]
  | succ k hk ih =>
    by_cases hkn : k < n
    · have hfar : g i * g ⟨k, hkn⟩ = g ⟨k, hkn⟩ * g i :=
        (hg.far_comm ⟨k, hkn⟩ i (by dsimp; omega)).symm
      rw [monoidJM_succ g hkn]
      calc g i * (g ⟨k, hkn⟩ * monoidJM g k * g ⟨k, hkn⟩)
          = (g i * g ⟨k, hkn⟩) * monoidJM g k * g ⟨k, hkn⟩ := by simp only [mul_assoc]
        _ = (g ⟨k, hkn⟩ * g i) * monoidJM g k * g ⟨k, hkn⟩ := by rw [hfar]
        _ = g ⟨k, hkn⟩ * (g i * monoidJM g k) * g ⟨k, hkn⟩ := by simp only [mul_assoc]
        _ = g ⟨k, hkn⟩ * (monoidJM g k * g i) * g ⟨k, hkn⟩ := by rw [ih]
        _ = g ⟨k, hkn⟩ * monoidJM g k * (g i * g ⟨k, hkn⟩) := by simp only [mul_assoc]
        _ = g ⟨k, hkn⟩ * monoidJM g k * (g ⟨k, hkn⟩ * g i) := by rw [hfar]
        _ = g ⟨k, hkn⟩ * monoidJM g k * g ⟨k, hkn⟩ * g i := by simp only [mul_assoc]
    · rw [monoidJM_freeze g hkn]
      exact ih

/-- **Left adjacent conjugation identity (`monoid_jm_adj_lhs`):**
For `J_m = t B t` and `J_{m+1} = s J_m s` (`t = g_{m-1}`, `s = g_m`, `B = J_{m-1}`),
`J_m * J_{m+1} = t * s * (B * J_m) * s * t` using only `t s t = s t s` and `s B = B s`. -/
theorem monoid_jm_adj_lhs (t s B : M)
    (hbr : t * s * t = s * t * s) (hcm : s * B = B * s) :
    (t * B * t) * (s * (t * B * t) * s) = t * s * (B * (t * B * t)) * s * t := by
  calc (t * B * t) * (s * (t * B * t) * s)
      = t * B * (t * s * t) * B * t * s := by simp only [mul_assoc]
    _ = t * B * (s * t * s) * B * t * s := by rw [hbr]
    _ = t * (B * s) * t * s * B * t * s := by simp only [mul_assoc]
    _ = t * (s * B) * t * s * B * t * s := by rw [← hcm]
    _ = t * s * B * t * (s * B) * t * s := by simp only [mul_assoc]
    _ = t * s * B * t * (B * s) * t * s := by rw [hcm]
    _ = t * s * B * t * B * (s * t * s) := by simp only [mul_assoc]
    _ = t * s * B * t * B * (t * s * t) := by rw [← hbr]
    _ = t * s * (B * (t * B * t)) * s * t := by simp only [mul_assoc]

/-- **Right adjacent conjugation identity (`monoid_jm_adj_rhs`):**
Symmetrically, `J_{m+1} * J_m = t * s * (J_m * B) * s * t`. -/
theorem monoid_jm_adj_rhs (t s B : M)
    (hbr : t * s * t = s * t * s) (hcm : s * B = B * s) :
    (s * (t * B * t) * s) * (t * B * t) = t * s * ((t * B * t) * B) * s * t := by
  calc (s * (t * B * t) * s) * (t * B * t)
      = s * t * B * (t * s * t) * B * t := by simp only [mul_assoc]
    _ = s * t * B * (s * t * s) * B * t := by rw [hbr]
    _ = s * t * (B * s) * t * s * B * t := by simp only [mul_assoc]
    _ = s * t * (s * B) * t * s * B * t := by rw [← hcm]
    _ = s * t * s * B * t * (s * B) * t := by simp only [mul_assoc]
    _ = s * t * s * B * t * (B * s) * t := by rw [hcm]
    _ = (s * t * s) * B * t * B * s * t := by simp only [mul_assoc]
    _ = (t * s * t) * B * t * B * s * t := by rw [← hbr]
    _ = t * s * ((t * B * t) * B) * s * t := by simp only [mul_assoc]

/-- **Adjacent Jucys–Murphy commutativity (`monoidJM_adjacent`):**
`J_m * J_{m+1} = J_{m+1} * J_m` for every `m : ℕ` in any Artin braid monoid. -/
theorem monoidJM_adjacent {g : Fin n → M} (hg : IsArtinBraidFamily g) :
    ∀ m : ℕ, monoidJM g m * monoidJM g (m + 1) = monoidJM g (m + 1) * monoidJM g m
  | 0 => by simp
  | m + 1 => by
    by_cases hm1 : m + 1 < n
    · have hm : m < n := Nat.lt_of_succ_lt hm1
      have hJm : monoidJM g (m + 1) = g ⟨m, hm⟩ * monoidJM g m * g ⟨m, hm⟩ :=
        monoidJM_succ g hm
      have hJm1 : monoidJM g (m + 2) = g ⟨m + 1, hm1⟩ * monoidJM g (m + 1) * g ⟨m + 1, hm1⟩ :=
        monoidJM_succ g hm1
      have hbr : g ⟨m, hm⟩ * g ⟨m + 1, hm1⟩ * g ⟨m, hm⟩ =
          g ⟨m + 1, hm1⟩ * g ⟨m, hm⟩ * g ⟨m + 1, hm1⟩ :=
        hg.braid ⟨m, hm⟩ hm1
      have hcm : g ⟨m + 1, hm1⟩ * monoidJM g m = monoidJM g m * g ⟨m + 1, hm1⟩ :=
        monoidJM_comm_gen_low hg ⟨m + 1, hm1⟩ m (by dsimp; omega)
      have ih := monoidJM_adjacent hg m
      rw [hJm1, hJm]
      rw [hJm] at ih
      rw [monoid_jm_adj_lhs _ _ _ hbr hcm, monoid_jm_adj_rhs _ _ _ hbr hcm, ih]
    · rw [monoidJM_freeze g hm1]

/-- Ordered pairwise commutativity `J_j * J_k = J_k * J_j` for `j ≤ k`. -/
theorem monoidJM_comm_of_le {g : Fin n → M} (hg : IsArtinBraidFamily g) :
    ∀ k j : ℕ, j ≤ k → monoidJM g j * monoidJM g k = monoidJM g k * monoidJM g j
  | 0, j, hj => by
    obtain rfl : j = 0 := Nat.eq_zero_of_le_zero hj
    rfl
  | k + 1, j, hj => by
    rcases Nat.eq_or_lt_of_le hj with rfl | hlt
    · rfl
    · have hjk : j ≤ k := Nat.lt_succ_iff.mp hlt
      rcases Nat.eq_or_lt_of_le hjk with rfl | hlt'
      · exact monoidJM_adjacent hg j
      · by_cases hkn : k < n
        · have hs := monoidJM_comm_gen_low hg ⟨k, hkn⟩ j (by dsimp; omega)
          have ih := monoidJM_comm_of_le hg k j (Nat.le_of_lt hlt')
          rw [monoidJM_succ g hkn]
          calc monoidJM g j * (g ⟨k, hkn⟩ * monoidJM g k * g ⟨k, hkn⟩)
              = (monoidJM g j * g ⟨k, hkn⟩) * monoidJM g k * g ⟨k, hkn⟩ := by simp only [mul_assoc]
            _ = (g ⟨k, hkn⟩ * monoidJM g j) * monoidJM g k * g ⟨k, hkn⟩ := by rw [← hs]
            _ = g ⟨k, hkn⟩ * (monoidJM g j * monoidJM g k) * g ⟨k, hkn⟩ := by simp only [mul_assoc]
            _ = g ⟨k, hkn⟩ * (monoidJM g k * monoidJM g j) * g ⟨k, hkn⟩ := by rw [ih]
            _ = g ⟨k, hkn⟩ * monoidJM g k * (monoidJM g j * g ⟨k, hkn⟩) := by simp only [mul_assoc]
            _ = g ⟨k, hkn⟩ * monoidJM g k * (g ⟨k, hkn⟩ * monoidJM g j) := by rw [hs]
            _ = g ⟨k, hkn⟩ * monoidJM g k * g ⟨k, hkn⟩ * monoidJM g j := by simp only [mul_assoc]
        · rw [monoidJM_freeze g hkn]
          exact monoidJM_comm_of_le hg k j (Nat.le_of_lt hlt')

/-- **General-`n` Monoid Jucys–Murphy Commutativity (`monoidJM_comm`):**
`J_j * J_k = J_k * J_j` for all `j, k : ℕ` in any Artin braid monoid. -/
theorem monoidJM_comm {g : Fin n → M} (hg : IsArtinBraidFamily g) (j k : ℕ) :
    monoidJM g j * monoidJM g k = monoidJM g k * monoidJM g j := by
  rcases le_total j k with h | h
  · exact monoidJM_comm_of_le hg k j h
  · exact (monoidJM_comm_of_le hg j k h).symm

/-! ### §0B. Garside Half-Twist `Δ_{k+1}`, Reversal Law, and Full-Twist Factorization `∏ J_j = Δ²` -/

/-- Safe total generator lookup `genAt g i` (`g ⟨i, hi⟩` for `i < n`, `1` outside). -/
def genAt (g : Fin n → M) (i : ℕ) : M :=
  if hi : i < n then g ⟨i, hi⟩ else 1

/-- Evaluation of `genAt g i` inside range `i < n`. -/
theorem genAt_of_lt (g : Fin n → M) {i : ℕ} (hi : i < n) :
    genAt g i = g ⟨i, hi⟩ :=
  dif_pos hi

/-- Descending sweep `descSweep g k = g_{k-1} ⋯ g_0` (`1` at `k = 0`). -/
def descSweep (g : Fin n → M) : ℕ → M
  | 0 => 1
  | k + 1 => genAt g k * descSweep g k

/-- Ascending sweep `ascSweep g k = g_0 ⋯ g_{k-1}` (`1` at `k = 0`). -/
def ascSweep (g : Fin n → M) : ℕ → M
  | 0 => 1
  | k + 1 => ascSweep g k * genAt g k

/-- Every Jucys–Murphy element factors as `J_k = descSweep g k * ascSweep g k` for `k ≤ n`. -/
theorem monoidJM_eq_desc_mul_asc (g : Fin n → M) :
    ∀ k : ℕ, k ≤ n → monoidJM g k = descSweep g k * ascSweep g k
  | 0, _ => by simp [descSweep, ascSweep]
  | k + 1, hk1 => by
    have hk : k < n := hk1
    rw [monoidJM_succ g hk, monoidJM_eq_desc_mul_asc g k (Nat.le_of_lt hk),
      descSweep, ascSweep, genAt_of_lt g hk]
    simp only [mul_assoc]

/-- Garside half-twist `monoidGarside g k` (`Δ_{k+1}` on the first `k + 1` strands; at `k = n`,
`monoidGarside g n` is the full-rank Garside fundamental element `Δ_{n+1}`). -/
def monoidGarside (g : Fin n → M) : ℕ → M
  | 0 => 1
  | k + 1 => monoidGarside g k * descSweep g (k + 1)

/-- Far commutation of `genAt g m` past `descSweep g k` when `k + 1 ≤ m < n`. -/
theorem descSweep_comm_far {g : Fin n → M} (hg : IsArtinBraidFamily g)
    {m : ℕ} (hm : m < n) :
    ∀ k : ℕ, k + 1 ≤ m → genAt g m * descSweep g k = descSweep g k * genAt g m
  | 0, _ => by simp [descSweep]
  | k + 1, hkm => by
    have hk : k < n := by omega
    have hfar : genAt g m * genAt g k = genAt g k * genAt g m := by
      rw [genAt_of_lt g hm, genAt_of_lt g hk]
      exact hg.far_comm ⟨m, hm⟩ ⟨k, hk⟩ (by dsimp; omega)
    have ih := descSweep_comm_far hg hm k (by omega)
    dsimp only [descSweep]
    calc genAt g m * (genAt g k * descSweep g k)
        = (genAt g m * genAt g k) * descSweep g k := by simp only [mul_assoc]
      _ = (genAt g k * genAt g m) * descSweep g k := by rw [hfar]
      _ = genAt g k * (genAt g m * descSweep g k) := by simp only [mul_assoc]
      _ = genAt g k * (descSweep g k * genAt g m) := by rw [ih]
      _ = (genAt g k * descSweep g k) * genAt g m := by simp only [mul_assoc]

/-- Far commutation of `genAt g m` past `ascSweep g k` when `k + 1 ≤ m < n`. -/
theorem ascSweep_comm_far {g : Fin n → M} (hg : IsArtinBraidFamily g)
    {m : ℕ} (hm : m < n) :
    ∀ k : ℕ, k + 1 ≤ m → genAt g m * ascSweep g k = ascSweep g k * genAt g m
  | 0, _ => by simp [ascSweep]
  | k + 1, hkm => by
    have hk : k < n := by omega
    have hfar : genAt g m * genAt g k = genAt g k * genAt g m := by
      rw [genAt_of_lt g hm, genAt_of_lt g hk]
      exact hg.far_comm ⟨m, hm⟩ ⟨k, hk⟩ (by dsimp; omega)
    have ih := ascSweep_comm_far hg hm k (by omega)
    dsimp only [ascSweep]
    calc genAt g m * (ascSweep g k * genAt g k)
        = (genAt g m * ascSweep g k) * genAt g k := by simp only [mul_assoc]
      _ = (ascSweep g k * genAt g m) * genAt g k := by rw [ih]
      _ = ascSweep g k * (genAt g m * genAt g k) := by simp only [mul_assoc]
      _ = ascSweep g k * (genAt g k * genAt g m) := by rw [hfar]
      _ = (ascSweep g k * genAt g k) * genAt g m := by simp only [mul_assoc]

/-- Far commutation of `genAt g m` past `monoidGarside g k` when `k + 1 ≤ m < n`. -/
theorem monoidGarside_comm_far {g : Fin n → M} (hg : IsArtinBraidFamily g)
    {m : ℕ} (hm : m < n) :
    ∀ k : ℕ, k + 1 ≤ m → genAt g m * monoidGarside g k = monoidGarside g k * genAt g m
  | 0, _ => by simp [monoidGarside]
  | k + 1, hkm => by
    have ih := monoidGarside_comm_far hg hm k (by omega)
    have hd := descSweep_comm_far hg hm (k + 1) hkm
    dsimp only [monoidGarside]
    calc genAt g m * (monoidGarside g k * descSweep g (k + 1))
        = (genAt g m * monoidGarside g k) * descSweep g (k + 1) := by simp only [mul_assoc]
      _ = (monoidGarside g k * genAt g m) * descSweep g (k + 1) := by rw [ih]
      _ = monoidGarside g k * (genAt g m * descSweep g (k + 1)) := by simp only [mul_assoc]
      _ = monoidGarside g k * (descSweep g (k + 1) * genAt g m) := by rw [hd]
      _ = (monoidGarside g k * descSweep g (k + 1)) * genAt g m := by simp only [mul_assoc]

/-- Left-right Garside decomposition: `Δ_{k+1} = Δ_k * D_{k+1} = A_{k+1} * Δ_k` for `k < n`. -/
theorem monoidGarside_succ_eq_asc_mul {g : Fin n → M} (hg : IsArtinBraidFamily g) :
    ∀ k : ℕ, k < n → monoidGarside g (k + 1) = ascSweep g (k + 1) * monoidGarside g k
  | 0, _ => by simp [monoidGarside, descSweep, ascSweep]
  | m + 1, hm1 => by
    have hm : m < n := Nat.lt_of_succ_lt hm1
    have ih := monoidGarside_succ_eq_asc_mul hg m hm
    have hfar := (monoidGarside_comm_far hg hm1 m (by omega)).symm
    dsimp only [monoidGarside, descSweep, ascSweep]
    calc monoidGarside g (m + 1) * (genAt g (m + 1) * descSweep g (m + 1))
        = (ascSweep g (m + 1) * monoidGarside g m) * (genAt g (m + 1) * descSweep g (m + 1)) := by
            rw [ih]
      _ = ascSweep g (m + 1) * (monoidGarside g m * genAt g (m + 1)) * descSweep g (m + 1) := by
            simp only [mul_assoc]
      _ = ascSweep g (m + 1) * (genAt g (m + 1) * monoidGarside g m) * descSweep g (m + 1) := by
            rw [hfar]
      _ = (ascSweep g (m + 1) * genAt g (m + 1)) * (monoidGarside g m * descSweep g (m + 1)) := by
            simp only [mul_assoc]

/-- Braid shift past a descending sweep: `g_i * D_{k+1} = D_{k+1} * g_{i+1}` for `i < k < n`. -/
theorem gen_mul_descSweep {g : Fin n → M} (hg : IsArtinBraidFamily g) :
    ∀ {k : ℕ}, k < n → ∀ {i : ℕ}, i < k →
      genAt g i * descSweep g (k + 1) = descSweep g (k + 1) * genAt g (i + 1)
  | 0, _, _, hi => absurd hi (Nat.not_lt_zero _)
  | m + 1, hm1, i, hik => by
    rcases Nat.eq_or_lt_of_le (Nat.lt_succ_iff.mp hik) with rfl | him
    · have hi : i < n := Nat.lt_of_succ_lt hm1
      have hbr : genAt g i * genAt g (i + 1) * genAt g i =
          genAt g (i + 1) * genAt g i * genAt g (i + 1) := by
        rw [genAt_of_lt g hi, genAt_of_lt g hm1]
        exact hg.braid ⟨i, hi⟩ hm1
      have hfar := descSweep_comm_far hg hm1 i (by omega)
      dsimp only [descSweep]
      calc genAt g i * (genAt g (i + 1) * (genAt g i * descSweep g i))
          = (genAt g i * genAt g (i + 1) * genAt g i) * descSweep g i := by simp only [mul_assoc]
        _ = (genAt g (i + 1) * genAt g i * genAt g (i + 1)) * descSweep g i := by rw [hbr]
        _ = genAt g (i + 1) * genAt g i * (genAt g (i + 1) * descSweep g i) := by
              simp only [mul_assoc]
        _ = genAt g (i + 1) * genAt g i * (descSweep g i * genAt g (i + 1)) := by rw [hfar]
        _ = (genAt g (i + 1) * (genAt g i * descSweep g i)) * genAt g (i + 1) := by
              simp only [mul_assoc]
    · have hm : m < n := Nat.lt_of_succ_lt hm1
      have hi : i < n := Nat.lt_trans him hm
      have hfar : genAt g i * genAt g (m + 1) = genAt g (m + 1) * genAt g i := by
        rw [genAt_of_lt g hi, genAt_of_lt g hm1]
        exact (hg.far_comm ⟨m + 1, hm1⟩ ⟨i, hi⟩ (by dsimp; omega)).symm
      have ih := gen_mul_descSweep hg hm him
      dsimp only [descSweep]
      calc genAt g i * (genAt g (m + 1) * descSweep g (m + 1))
          = (genAt g i * genAt g (m + 1)) * descSweep g (m + 1) := by simp only [mul_assoc]
        _ = (genAt g (m + 1) * genAt g i) * descSweep g (m + 1) := by rw [hfar]
        _ = genAt g (m + 1) * (genAt g i * descSweep g (m + 1)) := by simp only [mul_assoc]
        _ = genAt g (m + 1) * (descSweep g (m + 1) * genAt g (i + 1)) := by rw [ih]
        _ = (genAt g (m + 1) * descSweep g (m + 1)) * genAt g (i + 1) := by simp only [mul_assoc]

/-- Braid shift past an ascending sweep: `g_{i+1} * A_{k+1} = A_{k+1} * g_i` for `i < k < n`. -/
theorem gen_mul_ascSweep {g : Fin n → M} (hg : IsArtinBraidFamily g) :
    ∀ {k : ℕ}, k < n → ∀ {i : ℕ}, i < k →
      genAt g (i + 1) * ascSweep g (k + 1) = ascSweep g (k + 1) * genAt g i
  | 0, _, _, hi => absurd hi (Nat.not_lt_zero _)
  | m + 1, hm1, i, hik => by
    rcases Nat.eq_or_lt_of_le (Nat.lt_succ_iff.mp hik) with rfl | him
    · have hi : i < n := Nat.lt_of_succ_lt hm1
      have hbr : genAt g (i + 1) * genAt g i * genAt g (i + 1) =
          genAt g i * genAt g (i + 1) * genAt g i := by
        rw [genAt_of_lt g hi, genAt_of_lt g hm1]
        exact (hg.braid ⟨i, hi⟩ hm1).symm
      have hfar := ascSweep_comm_far hg hm1 i (by omega)
      dsimp only [ascSweep]
      calc genAt g (i + 1) * (ascSweep g i * genAt g i * genAt g (i + 1))
          = (genAt g (i + 1) * ascSweep g i) * genAt g i * genAt g (i + 1) := by
              simp only [mul_assoc]
        _ = (ascSweep g i * genAt g (i + 1)) * genAt g i * genAt g (i + 1) := by rw [hfar]
        _ = ascSweep g i * (genAt g (i + 1) * genAt g i * genAt g (i + 1)) := by
              simp only [mul_assoc]
        _ = ascSweep g i * (genAt g i * genAt g (i + 1) * genAt g i) := by rw [hbr]
        _ = (ascSweep g i * genAt g i * genAt g (i + 1)) * genAt g i := by simp only [mul_assoc]
    · have hm : m < n := Nat.lt_of_succ_lt hm1
      have hi : i < n := Nat.lt_trans him hm
      have hfar : genAt g i * genAt g (m + 1) = genAt g (m + 1) * genAt g i := by
        rw [genAt_of_lt g hi, genAt_of_lt g hm1]
        exact (hg.far_comm ⟨m + 1, hm1⟩ ⟨i, hi⟩ (by dsimp; omega)).symm
      have ih := gen_mul_ascSweep hg hm him
      dsimp only [ascSweep]
      calc genAt g (i + 1) * (ascSweep g (m + 1) * genAt g (m + 1))
          = (genAt g (i + 1) * ascSweep g (m + 1)) * genAt g (m + 1) := by simp only [mul_assoc]
        _ = (ascSweep g (m + 1) * genAt g i) * genAt g (m + 1) := by rw [ih]
        _ = ascSweep g (m + 1) * (genAt g i * genAt g (m + 1)) := by simp only [mul_assoc]
        _ = ascSweep g (m + 1) * (genAt g (m + 1) * genAt g i) := by rw [hfar]
        _ = (ascSweep g (m + 1) * genAt g (m + 1)) * genAt g i := by simp only [mul_assoc]

/-- **Garside Reversal Theorem (`monoidGarside_intertwine`):**
For every `k ≤ n` and `i < k`, `g_i * Δ_k = Δ_k * g_{k - 1 - i}`. -/
theorem monoidGarside_intertwine {g : Fin n → M} (hg : IsArtinBraidFamily g) :
    ∀ {k : ℕ}, k ≤ n → ∀ {i : ℕ}, i < k →
      genAt g i * monoidGarside g k = monoidGarside g k * genAt g (k - 1 - i)
  | 0, _, _, hi => absurd hi (Nat.not_lt_zero _)
  | 1, _, i, hi => by
    obtain rfl : i = 0 := Nat.lt_one_iff.mp hi
    simp [monoidGarside, descSweep]
  | m + 2, hm2, i, hi => by
    have hm1 : m + 1 < n := hm2
    rcases Nat.eq_or_lt_of_le (Nat.lt_succ_iff.mp hi) with rfl | him1
    · have heq : monoidGarside g (m + 2) = ascSweep g (m + 2) * monoidGarside g (m + 1) :=
        monoidGarside_succ_eq_asc_mul hg (m + 1) hm1
      have hasc := gen_mul_ascSweep hg hm1 (Nat.lt_succ_self m)
      have ih := monoidGarside_intertwine hg (Nat.le_of_lt hm1) (Nat.lt_succ_self m)
      have hidx1 : m + 1 - 1 - m = 0 := by omega
      have hidx2 : m + 2 - 1 - (m + 1) = 0 := by omega
      rw [hidx1] at ih
      rw [hidx2, heq]
      calc genAt g (m + 1) * (ascSweep g (m + 2) * monoidGarside g (m + 1))
          = (genAt g (m + 1) * ascSweep g (m + 2)) * monoidGarside g (m + 1) := by
              simp only [mul_assoc]
        _ = (ascSweep g (m + 2) * genAt g m) * monoidGarside g (m + 1) := by rw [hasc]
        _ = ascSweep g (m + 2) * (genAt g m * monoidGarside g (m + 1)) := by
              simp only [mul_assoc]
        _ = ascSweep g (m + 2) * (monoidGarside g (m + 1) * genAt g 0) := by rw [ih]
        _ = (ascSweep g (m + 2) * monoidGarside g (m + 1)) * genAt g 0 := by
              simp only [mul_assoc]
    · have ih := monoidGarside_intertwine hg (Nat.le_of_lt hm1) him1
      have hsub_lt : m + 1 - 1 - i < m + 1 := by omega
      have hdesc := gen_mul_descSweep hg hm1 hsub_lt
      have hidx : m + 1 - 1 - i + 1 = m + 2 - 1 - i := by omega
      rw [hidx] at hdesc
      dsimp only [monoidGarside]
      calc genAt g i * (monoidGarside g (m + 1) * descSweep g (m + 2))
          = (genAt g i * monoidGarside g (m + 1)) * descSweep g (m + 2) := by
              simp only [mul_assoc]
        _ = (monoidGarside g (m + 1) * genAt g (m + 1 - 1 - i)) * descSweep g (m + 2) := by
              rw [ih]
        _ = monoidGarside g (m + 1) * (genAt g (m + 1 - 1 - i) * descSweep g (m + 2)) := by
              simp only [mul_assoc]
        _ = monoidGarside g (m + 1) * (descSweep g (m + 2) * genAt g (m + 2 - 1 - i)) := by
              rw [hdesc]
        _ = (monoidGarside g (m + 1) * descSweep g (m + 2)) * genAt g (m + 2 - 1 - i) := by
              simp only [mul_assoc]

/-- Ascending contiguous block `ascFrom g a len = g_a * g_{a+1} * ⋯ * g_{a + len - 1}`. -/
def ascFrom (g : Fin n → M) : ℕ → ℕ → M
  | _, 0 => 1
  | a, len + 1 => genAt g a * ascFrom g (a + 1) len

/-- Appending `genAt g (a + len)` on the right extends `ascFrom g a len` to length `len + 1`. -/
theorem ascFrom_mul_last (g : Fin n → M) :
    ∀ a len : ℕ, ascFrom g a len * genAt g (a + len) = ascFrom g a (len + 1)
  | a, 0 => by simp [ascFrom]
  | a, len + 1 => by
    dsimp only [ascFrom]
    rw [mul_assoc, show a + (len + 1) = (a + 1) + len by omega, ascFrom_mul_last g (a + 1) len]
    rfl

/-- `ascFrom g 0 m` agrees with `ascSweep g m` for all `m : ℕ`. -/
theorem ascFrom_zero_eq_ascSweep (g : Fin n → M) :
    ∀ m : ℕ, ascFrom g 0 m = ascSweep g m
  | 0 => rfl
  | m + 1 => by
    rw [← ascFrom_mul_last g 0 m, zero_add, ascFrom_zero_eq_ascSweep g m]
    rfl

/-- Sweeping `descSweep g m` past `monoidGarside g k` reverses it into `ascFrom g (k - m) m`. -/
theorem descSweep_mul_garside_prefix {g : Fin n → M} (hg : IsArtinBraidFamily g)
    {k : ℕ} (hk : k ≤ n) :
    ∀ m : ℕ, m ≤ k →
      descSweep g m * monoidGarside g k = monoidGarside g k * ascFrom g (k - m) m
  | 0, _ => by simp [descSweep, ascFrom]
  | m + 1, hm1 => by
    have hmk : m < k := hm1
    have ih := descSweep_mul_garside_prefix hg hk m (Nat.le_of_lt hmk)
    have hint := monoidGarside_intertwine hg hk hmk
    have hidx : k - 1 - m + 1 = k - m := by omega
    have hidx2 : k - (m + 1) = k - 1 - m := by omega
    dsimp only [descSweep]
    calc (genAt g m * descSweep g m) * monoidGarside g k
        = genAt g m * (descSweep g m * monoidGarside g k) := by simp only [mul_assoc]
      _ = genAt g m * (monoidGarside g k * ascFrom g (k - m) m) := by rw [ih]
      _ = (genAt g m * monoidGarside g k) * ascFrom g (k - m) m := by simp only [mul_assoc]
      _ = (monoidGarside g k * genAt g (k - 1 - m)) * ascFrom g (k - m) m := by rw [hint]
      _ = monoidGarside g k * (genAt g (k - 1 - m) * ascFrom g (k - 1 - m + 1) m) := by
            rw [hidx]
            simp only [mul_assoc]
      _ = monoidGarside g k * ascFrom g (k - (m + 1)) (m + 1) := by
            rw [hidx2]
            rfl

/-- **Full-Twist Recursion (`monoidGarside_sq_succ`):**
`Δ_{k+1}² = Δ_k² * J_{k+1}` for every `k < n`. -/
theorem monoidGarside_sq_succ {g : Fin n → M} (hg : IsArtinBraidFamily g) {k : ℕ} (hk : k < n) :
    monoidGarside g (k + 1) ^ 2 = monoidGarside g k ^ 2 * monoidJM g (k + 1) := by
  have hk1 : k + 1 ≤ n := hk
  have hrev := descSweep_mul_garside_prefix hg hk1 (k + 1) le_rfl
  rw [Nat.sub_self, ascFrom_zero_eq_ascSweep] at hrev
  have hJ := monoidJM_eq_desc_mul_asc g (k + 1) hk1
  rw [sq, sq]
  calc monoidGarside g (k + 1) * monoidGarside g (k + 1)
      = (monoidGarside g k * descSweep g (k + 1)) * monoidGarside g (k + 1) := rfl
    _ = monoidGarside g k * (descSweep g (k + 1) * monoidGarside g (k + 1)) := by
          simp only [mul_assoc]
    _ = monoidGarside g k * (monoidGarside g (k + 1) * ascSweep g (k + 1)) := by rw [hrev]
    _ = monoidGarside g k * ((monoidGarside g k * descSweep g (k + 1)) * ascSweep g (k + 1)) := rfl
    _ = (monoidGarside g k * monoidGarside g k) * (descSweep g (k + 1) * ascSweep g (k + 1)) := by
          simp only [mul_assoc]
    _ = (monoidGarside g k * monoidGarside g k) * monoidJM g (k + 1) := by rw [← hJ]

/-- **General-`n` Monoid Full-Twist Product (`monoidJM_listProd_eq_garside_sq`):**
For every `k ≤ n`, `∏_{j=0}^k J_j = Δ_{k+1}²`. -/
theorem monoidJM_listProd_eq_garside_sq {g : Fin n → M} (hg : IsArtinBraidFamily g) :
    ∀ k : ℕ, k ≤ n →
      ((List.range (k + 1)).map (monoidJM g)).prod = monoidGarside g k ^ 2
  | 0, _ => by simp [monoidGarside]
  | k + 1, hk1 => by
    have hk : k < n := hk1
    rw [List.range_succ, List.map_append, List.prod_append, List.map_singleton, List.prod_singleton,
      monoidJM_listProd_eq_garside_sq hg k (Nat.le_of_lt hk), monoidGarside_sq_succ hg hk]

/-- **Centrality of the Full Twist `Δ_{n+1}²` With All Generators (`monoidGarside_sq_comm_gen`):**
`g_i * Δ_{n+1}² = Δ_{n+1}² * g_i` for every `i : Fin n`. -/
theorem monoidGarside_sq_comm_gen {g : Fin n → M} (hg : IsArtinBraidFamily g) (i : Fin n) :
    g i * monoidGarside g n ^ 2 = monoidGarside g n ^ 2 * g i := by
  have hi : (i : ℕ) < n := i.isLt
  have hrev_lt : n - 1 - (i : ℕ) < n := by omega
  have hrev_idx : n - 1 - (n - 1 - (i : ℕ)) = (i : ℕ) := by omega
  have h1 := monoidGarside_intertwine hg le_rfl hi
  have h2 := monoidGarside_intertwine hg le_rfl hrev_lt
  rw [hrev_idx] at h2
  rw [genAt_of_lt g hi] at h1 h2
  rw [sq]
  calc g i * (monoidGarside g n * monoidGarside g n)
      = (g i * monoidGarside g n) * monoidGarside g n := by simp only [mul_assoc]
    _ = (monoidGarside g n * genAt g (n - 1 - (i : ℕ))) * monoidGarside g n := by rw [h1]
    _ = monoidGarside g n * (genAt g (n - 1 - (i : ℕ)) * monoidGarside g n) := by
          simp only [mul_assoc]
    _ = monoidGarside g n * (monoidGarside g n * g i) := by rw [h2]
    _ = (monoidGarside g n * monoidGarside g n) * g i := by simp only [mul_assoc]

end MonoidBraidEngine

/-! ## §1. General-`n` Artin Braid Group Jucys–Murphy Monodromy Elements (`B_{n+1}`) -/

section BraidGroupJucysMurphy

/-- The Artin generators `Braid.σ : Fin n → Braid.BraidGroup n` form an `IsArtinBraidFamily`. -/
theorem braid_isArtinBraidFamily (n : ℕ) :
    IsArtinBraidFamily (fun i : Fin n => Braid.σ i) where
  braid i hi := QOU.Mass.BraidHeckeFactor.σ_braid_rel i hi
  far_comm i j hij := (QOU.Mass.BraidHeckeFactor.σ_comm_rel j i hij).symm

/-- **Pure-braid Jucys–Murphy monodromies `braidJM k` in `B_{n+1}` (`Braid.BraidGroup n`):**
`braidJM 0 = 1` and `braidJM (k + 1) = σ_k * braidJM k * σ_k`, wrapping strand `k + 1` around
strands `1..k`. -/
def braidJM {n : ℕ} (k : Fin (n + 1)) : Braid.BraidGroup n :=
  monoidJM (fun i : Fin n => Braid.σ i) k.val

/-- `braidJM 0 = 1` in `B_{n+1}`. -/
@[simp]
theorem braidJM_zero (n : ℕ) : braidJM (0 : Fin (n + 1)) = 1 := rfl

/-- Recursion step `braidJM k.succ = σ_k * braidJM k.castSucc * σ_k` in `B_{n+1}`. -/
theorem braidJM_succ {n : ℕ} (k : Fin n) :
    braidJM k.succ = Braid.σ k * braidJM k.castSucc * Braid.σ k := by
  unfold braidJM
  simpa using monoidJM_succ (fun i : Fin n => Braid.σ i) k.isLt

/-- **Far Commutation in `B_{n+1}` (`braidJM_comm_sigma_low`):**
`σ_m * braidJM j = braidJM j * σ_m` whenever `j.val < m.val`. -/
theorem braidJM_comm_sigma_low {n : ℕ} (m : Fin n) (j : Fin (n + 1)) (hjm : j.val < m.val) :
    Braid.σ m * braidJM j = braidJM j * Braid.σ m :=
  monoidJM_comm_gen_low (braid_isArtinBraidFamily n) m j.val hjm

/-- **High-Index Commutation in `B_{n+1}` (`braidJM_comm_sigma_high`):**
`σ_i * braidJM k = braidJM k * σ_i` whenever `i.val + 2 ≤ k.val`. -/
theorem braidJM_comm_sigma_high {n : ℕ} (i : Fin n) (k : Fin (n + 1))
    (hik : i.val + 2 ≤ k.val) :
    Braid.σ i * braidJM k = braidJM k * Braid.σ i :=
  monoidJM_comm_gen_high (braid_isArtinBraidFamily n) i (by omega) k.val hik

/-- **Unconditional Pairwise Commutativity in `B_{n+1}` (`braidJM_comm`):**
`braidJM j * braidJM k = braidJM k * braidJM j` for **all** `n : ℕ` and **all** `j, k : Fin (n + 1)`. -/
theorem braidJM_comm {n : ℕ} (j k : Fin (n + 1)) :
    braidJM j * braidJM k = braidJM k * braidJM j :=
  monoidJM_comm (braid_isArtinBraidFamily n) j.val k.val

/-- Subgroup of `B_{n+1}` generated by the Jucys–Murphy pure-braid monodromies `{braidJM k}`. -/
def braidJMSubgroup (n : ℕ) : Subgroup (Braid.BraidGroup n) :=
  Subgroup.closure (Set.range (@braidJM n))

/-- Any subgroup generated by a pairwise-commuting set is commutative. -/
theorem subgroup_closure_mul_comm {G : Type*} [Group G] {s : Set G}
    (hs : ∀ a ∈ s, ∀ b ∈ s, a * b = b * a)
    {x y : G} (hx : x ∈ Subgroup.closure s) (hy : y ∈ Subgroup.closure s) :
    x * y = y * x := by
  refine Subgroup.closure_induction (p := fun u _ => u * y = y * u)
    (fun a ha => ?_)
    (by simp)
    (fun u₁ u₂ _ _ hu₁ hu₂ => by
      calc (u₁ * u₂) * y = u₁ * (u₂ * y) := by simp only [mul_assoc]
        _ = u₁ * (y * u₂) := by rw [hu₂]
        _ = (u₁ * y) * u₂ := by simp only [mul_assoc]
        _ = (y * u₁) * u₂ := by rw [hu₁]
        _ = y * (u₁ * u₂) := by simp only [mul_assoc])
    (fun u _ hu => by
      (try dsimp only at hu ⊢)
      calc u⁻¹ * y = u⁻¹ * (y * (u * u⁻¹)) := by rw [mul_inv_cancel, mul_one]
        _ = u⁻¹ * ((y * u) * u⁻¹) := by rw [mul_assoc]
        _ = u⁻¹ * ((u * y) * u⁻¹) := by rw [← hu]
        _ = (u⁻¹ * u) * y * u⁻¹ := by simp only [mul_assoc]
        _ = y * u⁻¹ := by rw [inv_mul_cancel, one_mul])
    hx
  refine Subgroup.closure_induction (p := fun v _ => a * v = v * a)
    (fun b hb => hs a ha b hb)
    (by simp)
    (fun v₁ v₂ _ _ hv₁ hv₂ => by
      (try dsimp only at hv₁ hv₂ ⊢)
      calc a * (v₁ * v₂) = (a * v₁) * v₂ := by simp only [mul_assoc]
        _ = (v₁ * a) * v₂ := by rw [hv₁]
        _ = v₁ * (a * v₂) := by simp only [mul_assoc]
        _ = v₁ * (v₂ * a) := by rw [hv₂]
        _ = (v₁ * v₂) * a := by simp only [mul_assoc])
    (fun v _ hv => by
      (try dsimp only at hv ⊢)
      calc a * v⁻¹ = (v⁻¹ * v) * a * v⁻¹ := by rw [inv_mul_cancel, one_mul]
        _ = v⁻¹ * (v * a) * v⁻¹ := by simp only [mul_assoc]
        _ = v⁻¹ * (a * v) * v⁻¹ := by rw [← hv]
        _ = v⁻¹ * a * (v * v⁻¹) := by simp only [mul_assoc]
        _ = v⁻¹ * a := by rw [mul_inv_cancel, mul_one])
    hy

/-- Explicit `CommGroup` structure on the pure-braid Jucys–Murphy subgroup `braidJMSubgroup n`. -/
instance instCommGroupBraidJMSubgroup (n : ℕ) : CommGroup ↥(braidJMSubgroup n) :=
  { (inferInstance : Group ↥(braidJMSubgroup n)) with
    mul_comm := fun ⟨x, hx⟩ ⟨y, hy⟩ => Subtype.ext <|
      subgroup_closure_mul_comm
        (by rintro _ ⟨j, rfl⟩ _ ⟨k, rfl⟩; exact braidJM_comm j k) hx hy }

/-- `k`-th Jucys–Murphy monodromy packaged inside the commutative subgroup `braidJMSubgroup n`. -/
def braidJMSub {n : ℕ} (k : Fin (n + 1)) : ↥(braidJMSubgroup n) :=
  ⟨braidJM k, Subgroup.subset_closure ⟨k, rfl⟩⟩

/-- Garside half-twist `Δ_{n+1}` in `B_{n+1}` (`Braid.BraidGroup n`). -/
def braidGarside (n : ℕ) : Braid.BraidGroup n :=
  monoidGarside (fun i : Fin n => Braid.σ i) n

/-- Central full twist `Δ_{n+1}²` in `B_{n+1}` (`Braid.BraidGroup n`). -/
def braidFullTwist (n : ℕ) : Braid.BraidGroup n :=
  braidGarside n ^ 2

/-- Helper converting `(List.finRange m).map f` into `(List.range m).map g`. -/
theorem list_map_finRange_eq_map_range {α : Type*} (m : ℕ) (g : ℕ → α) :
    (List.finRange m).map (fun k : Fin m => g k.val) = (List.range m).map g := by
  apply List.ext_getElem
  · simp
  · intro idx h1 h2
    simp

/-- **General-`n` Braid Full-Twist Product (`braidJM_listProd_eq_fullTwist`):**
The product of `braidJM 0, …, braidJM n` equals the full twist `Δ_{n+1}²` in `B_{n+1}`. -/
theorem braidJM_listProd_eq_fullTwist (n : ℕ) :
    ((List.finRange (n + 1)).map (@braidJM n)).prod = braidFullTwist n := by
  unfold braidJM braidFullTwist braidGarside
  rw [list_map_finRange_eq_map_range]
  exact monoidJM_listProd_eq_garside_sq (braid_isArtinBraidFamily n) n le_rfl

/-- `Finset.prod` form of `∏_{k=0}^n braidJM k = Δ_{n+1}²` inside `braidJMSubgroup n`. -/
theorem braidJM_finsetProd_eq_fullTwist (n : ℕ) :
    ((∏ k : Fin (n + 1), braidJMSub k : ↥(braidJMSubgroup n)) : Braid.BraidGroup n) =
      braidFullTwist n := by
  rw [Fin.prod_univ_def]
  change (braidJMSubgroup n).subtype (((List.finRange (n + 1)).map (@braidJMSub n)).prod) =
    braidFullTwist n
  rw [map_list_prod, List.map_map]
  exact braidJM_listProd_eq_fullTwist n

/-- **Centrality of the Full Twist `Δ_{n+1}²` in `B_{n+1}` (`braidFullTwist_central`):**
`braidFullTwist n * β = β * braidFullTwist n` for **every** braid `β : Braid.BraidGroup n`. -/
theorem braidFullTwist_central (n : ℕ) (β : Braid.BraidGroup n) :
    braidFullTwist n * β = β * braidFullTwist n := by
  have hconj : (MulAut.conj (braidFullTwist n)).toMonoidHom = MonoidHom.id (Braid.BraidGroup n) := by
    apply presentedGroup_hom_ext
    intro i
    change braidFullTwist n * Braid.σ i * (braidFullTwist n)⁻¹ = Braid.σ i
    rw [mul_inv_eq_iff_eq_mul]
    exact (monoidGarside_sq_comm_gen (braid_isArtinBraidFamily n) i).symm
  have hβ := DFunLike.congr_fun hconj β
  change braidFullTwist n * β * (braidFullTwist n)⁻¹ = β at hβ
  exact mul_inv_eq_iff_eq_mul.mp hβ

end BraidGroupJucysMurphy

/-! ## §2. General-`n` Iwahori–Hecke Gelfand–Tsetlin Subalgebra & Full Twist (`Hecke R q qi n`) -/

section HeckeGelfandTsetlin

variable (R : Type*) [CommRing R] (q qi : R) (n : ℕ)

/-- The Hecke generators `Hecke.σ R q qi n : Fin n → Hecke R q qi n` form an `IsArtinBraidFamily`
over **any** `[CommRing R]` (without requiring `q * qi = 1`). -/
theorem hecke_isArtinBraidFamily :
    IsArtinBraidFamily (fun i : Fin n => Hecke.σ R q qi n i) where
  braid i hi := Hecke.σ_braid R q qi n i hi
  far_comm i j hij := Hecke.σ_commute R q qi n i j hij

/-- Definitional bridge: `heckeJM R q qi n` from `MalcevQuillenAndJucysMurphyDeformation` coincides
with `monoidJM (Hecke.σ R q qi n)`. -/
theorem heckeJM_eq_monoidJM :
    ∀ k : ℕ, heckeJM R q qi n k = monoidJM (fun i : Fin n => Hecke.σ R q qi n i) k
  | 0 => rfl
  | k + 1 => by
    by_cases hk : k < n
    · simp only [heckeJM, monoidJM, dif_pos hk, heckeJM_eq_monoidJM k]
    · simp only [heckeJM, monoidJM, dif_neg hk, heckeJM_eq_monoidJM k]

/-- `Fin (n + 1)`-indexed multiplicative Jucys–Murphy family in `Hecke R q qi n` (`H_{n+1}(q)`). -/
noncomputable def heckeJMFin (k : Fin (n + 1)) : Hecke R q qi n :=
  heckeJM R q qi n k.val

/-- **General-`n` Hecke Jucys–Murphy Commutativity (`heckeJM_comm`):**
`heckeJMFin R q qi n j * heckeJMFin R q qi n k = heckeJMFin R q qi n k * heckeJMFin R q qi n j`
for **all** `n : ℕ` and **all** `j, k : Fin (n + 1)` over any `[CommRing R]`. -/
theorem heckeJM_comm (j k : Fin (n + 1)) :
    heckeJMFin R q qi n j * heckeJMFin R q qi n k =
      heckeJMFin R q qi n k * heckeJMFin R q qi n j := by
  unfold heckeJMFin
  rw [heckeJM_eq_monoidJM, heckeJM_eq_monoidJM]
  exact monoidJM_comm (hecke_isArtinBraidFamily R q qi n) j.val k.val

/-- Any `R`-subalgebra `Algebra.adjoin R s` generated by pairwise-commuting elements is commutative. -/
theorem adjoin_mul_comm_of_pairwise {A : Type*} [Ring A] [Algebra R A] {s : Set A}
    (hs : ∀ a ∈ s, ∀ b ∈ s, a * b = b * a)
    {x y : A} (hx : x ∈ Algebra.adjoin R s) (hy : y ∈ Algebra.adjoin R s) :
    x * y = y * x := by
  refine Algebra.adjoin_induction
    (p := fun u _ => u * y = y * u)
    (fun a ha => ?_)
    (fun r => (Algebra.commutes r y))
    (fun u₁ u₂ _ _ hu₁ hu₂ => by
      (try dsimp only at hu₁ hu₂ ⊢)
      rw [add_mul, mul_add, hu₁, hu₂])
    (fun u₁ u₂ _ _ hu₁ hu₂ => by
      (try dsimp only at hu₁ hu₂ ⊢)
      calc (u₁ * u₂) * y = u₁ * (u₂ * y) := by simp only [mul_assoc]
        _ = u₁ * (y * u₂) := by rw [hu₂]
        _ = (u₁ * y) * u₂ := by simp only [mul_assoc]
        _ = (y * u₁) * u₂ := by rw [hu₁]
        _ = y * (u₁ * u₂) := by simp only [mul_assoc])
    hx
  refine Algebra.adjoin_induction
    (p := fun v _ => a * v = v * a)
    (fun b hb => hs a ha b hb)
    (fun r => (Algebra.commutes r a).symm)
    (fun v₁ v₂ _ _ hv₁ hv₂ => by
      (try dsimp only at hv₁ hv₂ ⊢)
      rw [mul_add, add_mul, hv₁, hv₂])
    (fun v₁ v₂ _ _ hv₁ hv₂ => by
      (try dsimp only at hv₁ hv₂ ⊢)
      calc a * (v₁ * v₂) = (a * v₁) * v₂ := by simp only [mul_assoc]
        _ = (v₁ * a) * v₂ := by rw [hv₁]
        _ = v₁ * (a * v₂) := by simp only [mul_assoc]
        _ = v₁ * (v₂ * a) := by rw [hv₂]
        _ = (v₁ * v₂) * a := by simp only [mul_assoc])
    hy

/-- **Gelfand–Tsetlin Subalgebra (`gelfandTsetlinSubalgebra`):**
The commutative `R`-subalgebra of `Hecke R q qi n` generated by `J_0, …, J_n`. -/
noncomputable def gelfandTsetlinSubalgebra : Subalgebra R (Hecke R q qi n) :=
  Algebra.adjoin R (Set.range (heckeJMFin R q qi n))

/-- Explicit `CommRing` instance on `gelfandTsetlinSubalgebra R q qi n`. -/
noncomputable instance instCommRingGelfandTsetlinSubalgebra :
    CommRing ↥(gelfandTsetlinSubalgebra R q qi n) :=
  { (inferInstance : Ring ↥(gelfandTsetlinSubalgebra R q qi n)) with
    mul_comm := fun ⟨x, hx⟩ ⟨y, hy⟩ => Subtype.ext <|
      adjoin_mul_comm_of_pairwise R
        (by rintro _ ⟨j, rfl⟩ _ ⟨k, rfl⟩; exact heckeJM_comm R q qi n j k) hx hy }

/-- `k`-th Jucys–Murphy operator packaged inside `gelfandTsetlinSubalgebra R q qi n`. -/
noncomputable def gtJM (k : Fin (n + 1)) : ↥(gelfandTsetlinSubalgebra R q qi n) :=
  ⟨heckeJMFin R q qi n k, Algebra.subset_adjoin ⟨k, rfl⟩⟩

/-- Garside half-twist `Δ_{n+1}` in `Hecke R q qi n`. -/
noncomputable def heckeGarside : Hecke R q qi n :=
  monoidGarside (fun i : Fin n => Hecke.σ R q qi n i) n

/-- Full twist `Δ_{n+1}²` in `Hecke R q qi n`. -/
noncomputable def heckeFullTwist : Hecke R q qi n :=
  heckeGarside R q qi n ^ 2

/-- **General-`n` Hecke Full-Twist Product (`heckeJM_listProd_eq_fullTwist`):**
`((List.finRange (n + 1)).map (heckeJMFin R q qi n)).prod = heckeFullTwist R q qi n`. -/
theorem heckeJM_listProd_eq_fullTwist :
    ((List.finRange (n + 1)).map (heckeJMFin R q qi n)).prod = heckeFullTwist R q qi n := by
  unfold heckeJMFin heckeFullTwist heckeGarside
  have hmap : (List.finRange (n + 1)).map (fun k : Fin (n + 1) => heckeJM R q qi n k.val) =
      (List.range (n + 1)).map (monoidJM (fun i : Fin n => Hecke.σ R q qi n i)) := by
    rw [list_map_finRange_eq_map_range]
    exact List.map_congr_left (fun k _ => heckeJM_eq_monoidJM R q qi n k)
  rw [hmap]
  exact monoidJM_listProd_eq_garside_sq (hecke_isArtinBraidFamily R q qi n) n le_rfl

/-- **`Finset.prod` Form of the Full-Twist Factorization (`heckeJM_finsetProd_eq_fullTwist`):**
In the commutative Gelfand–Tsetlin subalgebra, `∏ k : Fin (n + 1), gtJM k` coerces to `Δ_{n+1}²`. -/
theorem heckeJM_finsetProd_eq_fullTwist :
    ((∏ k : Fin (n + 1), gtJM R q qi n k : ↥(gelfandTsetlinSubalgebra R q qi n)) :
      Hecke R q qi n) = heckeFullTwist R q qi n := by
  rw [Fin.prod_univ_def]
  change (gelfandTsetlinSubalgebra R q qi n).val
      (((List.finRange (n + 1)).map (gtJM R q qi n)).prod) =
    heckeFullTwist R q qi n
  rw [map_list_prod, List.map_map]
  exact heckeJM_listProd_eq_fullTwist R q qi n

/-- **Unconditional Centrality of the Full Jucys–Murphy Product (`heckeJM_prod_central`):**
For **every** `n : ℕ` and **every** `x : Hecke R q qi n` (even without `q * qi = 1`),
`∏_{k=0}^n J_k = heckeFullTwist R q qi n` commutes with `x`. -/
theorem heckeJM_prod_central (x : Hecke R q qi n) :
    ((∏ k : Fin (n + 1), gtJM R q qi n k : ↥(gelfandTsetlinSubalgebra R q qi n)) :
        Hecke R q qi n) * x =
      x * ((∏ k : Fin (n + 1), gtJM R q qi n k : ↥(gelfandTsetlinSubalgebra R q qi n)) :
        Hecke R q qi n) := by
  rw [heckeJM_finsetProd_eq_fullTwist]
  refine hecke_central_of_commute_generators R q qi n (heckeFullTwist R q qi n) (fun i => ?_) x
  exact (monoidGarside_sq_comm_gen (hecke_isArtinBraidFamily R q qi n) i).symm

end HeckeGelfandTsetlin

/-! ## §3. Bernstein–Zelevinsky Cross-Relations & Centrality of Symmetric Polynomials in `J_0, …, J_n` -/

section BernsteinSymmetricCenter

variable (R : Type*) [CommRing R]

/-- **Left Bernstein–Zelevinsky Cross-Relation (`bernstein_cross_left`):**
When `q * qi = 1`, `T_k * J_{k+1} - J_k * T_k = (q - qi) • J_{k+1}` for every `k : Fin n`. -/
theorem bernstein_cross_left {q qi : R} (hqi : q * qi = 1) {n : ℕ} (k : Fin n) :
    Hecke.σ R q qi n k * heckeJM R q qi n (k.val + 1) -
        heckeJM R q qi n k.val * Hecke.σ R q qi n k =
      (q - qi) • heckeJM R q qi n (k.val + 1) := by
  have hstep : heckeJM R q qi n (k.val + 1) =
      Hecke.σ R q qi n k * heckeJM R q qi n k.val * Hecke.σ R q qi n k := by
    rw [heckeJM_eq_monoidJM, heckeJM_eq_monoidJM]
    simpa using monoidJM_succ (fun i : Fin n => Hecke.σ R q qi n i) k.isLt
  have hquad := Hecke.σ_quadratic_qou R q qi n hqi k
  calc Hecke.σ R q qi n k * heckeJM R q qi n (k.val + 1) -
          heckeJM R q qi n k.val * Hecke.σ R q qi n k
      = (Hecke.σ R q qi n k * Hecke.σ R q qi n k) *
          (heckeJM R q qi n k.val * Hecke.σ R q qi n k) -
          heckeJM R q qi n k.val * Hecke.σ R q qi n k := by
          rw [hstep]
          simp only [mul_assoc]
    _ = ((q - qi) • Hecke.σ R q qi n k + 1) *
          (heckeJM R q qi n k.val * Hecke.σ R q qi n k) -
          heckeJM R q qi n k.val * Hecke.σ R q qi n k := by rw [hquad]
    _ = (q - qi) • (Hecke.σ R q qi n k * heckeJM R q qi n k.val * Hecke.σ R q qi n k) := by
          simp only [add_mul, smul_mul_assoc, one_mul, mul_assoc]
          abel
    _ = (q - qi) • heckeJM R q qi n (k.val + 1) := by rw [← hstep]

/-- **Right Bernstein–Zelevinsky Cross-Relation (`bernstein_cross_right`):**
When `q * qi = 1`, `J_{k+1} * T_k - T_k * J_k = (q - qi) • J_{k+1}` for every `k : Fin n`. -/
theorem bernstein_cross_right {q qi : R} (hqi : q * qi = 1) {n : ℕ} (k : Fin n) :
    heckeJM R q qi n (k.val + 1) * Hecke.σ R q qi n k -
        Hecke.σ R q qi n k * heckeJM R q qi n k.val =
      (q - qi) • heckeJM R q qi n (k.val + 1) := by
  have hstep : heckeJM R q qi n (k.val + 1) =
      Hecke.σ R q qi n k * heckeJM R q qi n k.val * Hecke.σ R q qi n k := by
    rw [heckeJM_eq_monoidJM, heckeJM_eq_monoidJM]
    simpa using monoidJM_succ (fun i : Fin n => Hecke.σ R q qi n i) k.isLt
  have hquad := Hecke.σ_quadratic_qou R q qi n hqi k
  calc heckeJM R q qi n (k.val + 1) * Hecke.σ R q qi n k -
          Hecke.σ R q qi n k * heckeJM R q qi n k.val
      = (Hecke.σ R q qi n k * heckeJM R q qi n k.val) *
          (Hecke.σ R q qi n k * Hecke.σ R q qi n k) -
          Hecke.σ R q qi n k * heckeJM R q qi n k.val := by
          rw [hstep]
          simp only [mul_assoc]
    _ = (Hecke.σ R q qi n k * heckeJM R q qi n k.val) *
          ((q - qi) • Hecke.σ R q qi n k + 1) -
          Hecke.σ R q qi n k * heckeJM R q qi n k.val := by rw [hquad]
    _ = (q - qi) • (Hecke.σ R q qi n k * heckeJM R q qi n k.val * Hecke.σ R q qi n k) := by
          simp only [mul_add, mul_smul_comm, mul_one, mul_assoc]
          abel
    _ = (q - qi) • heckeJM R q qi n (k.val + 1) := by rw [← hstep]

/-- **Adjacent Pair-Sum Commutation (`sigma_comm_jm_pair_sum`):**
`T_k * (J_k + J_{k+1}) = (J_k + J_{k+1}) * T_k` when `q * qi = 1`. -/
theorem sigma_comm_jm_pair_sum {q qi : R} (hqi : q * qi = 1) {n : ℕ} (k : Fin n) :
    Hecke.σ R q qi n k * (heckeJM R q qi n k.val + heckeJM R q qi n (k.val + 1)) =
      (heckeJM R q qi n k.val + heckeJM R q qi n (k.val + 1)) * Hecke.σ R q qi n k := by
  have hL := bernstein_cross_left R hqi k
  have hR := bernstein_cross_right R hqi k
  have hdiff :
      (Hecke.σ R q qi n k * heckeJM R q qi n (k.val + 1) -
          heckeJM R q qi n k.val * Hecke.σ R q qi n k) -
        (heckeJM R q qi n (k.val + 1) * Hecke.σ R q qi n k -
          Hecke.σ R q qi n k * heckeJM R q qi n k.val) = 0 := by
    rw [hL, hR, sub_self]
  rw [mul_add, add_mul]
  exact sub_eq_zero.mp (by
    calc Hecke.σ R q qi n k * heckeJM R q qi n k.val +
            Hecke.σ R q qi n k * heckeJM R q qi n (k.val + 1) -
          (heckeJM R q qi n k.val * Hecke.σ R q qi n k +
            heckeJM R q qi n (k.val + 1) * Hecke.σ R q qi n k)
        = (Hecke.σ R q qi n k * heckeJM R q qi n (k.val + 1) -
            heckeJM R q qi n k.val * Hecke.σ R q qi n k) -
          (heckeJM R q qi n (k.val + 1) * Hecke.σ R q qi n k -
            Hecke.σ R q qi n k * heckeJM R q qi n k.val) := by abel
      _ = 0 := hdiff)

/-- **Adjacent Pair-Product Commutation (`sigma_comm_jm_pair_prod`):**
`T_k * (J_k * J_{k+1}) = (J_k * J_{k+1}) * T_k` when `q * qi = 1`. -/
theorem sigma_comm_jm_pair_prod {q qi : R} (hqi : q * qi = 1) {n : ℕ} (k : Fin n) :
    Hecke.σ R q qi n k * (heckeJM R q qi n k.val * heckeJM R q qi n (k.val + 1)) =
      (heckeJM R q qi n k.val * heckeJM R q qi n (k.val + 1)) * Hecke.σ R q qi n k := by
  set T := Hecke.σ R q qi n k
  set J₀ := heckeJM R q qi n k.val
  set J₁ := heckeJM R q qi n (k.val + 1)
  have hTJ₀ : T * J₀ = J₁ * T - (q - qi) • J₁ := by
    have hR := bernstein_cross_right R hqi k
    change J₁ * T - T * J₀ = (q - qi) • J₁ at hR
    calc T * J₀ = J₁ * T - (J₁ * T - T * J₀) := by abel
      _ = J₁ * T - (q - qi) • J₁ := by rw [hR]
  have hTJ₁ : T * J₁ = J₀ * T + (q - qi) • J₁ := by
    have hL := bernstein_cross_left R hqi k
    change T * J₁ - J₀ * T = (q - qi) • J₁ at hL
    calc T * J₁ = J₀ * T + (T * J₁ - J₀ * T) := by abel
      _ = J₀ * T + (q - qi) • J₁ := by rw [hL]
  have hcommJ : J₁ * J₀ = J₀ * J₁ := by
    change heckeJMFin R q qi n k.succ * heckeJMFin R q qi n k.castSucc =
      heckeJMFin R q qi n k.castSucc * heckeJMFin R q qi n k.succ
    exact heckeJM_comm R q qi n k.succ k.castSucc
  calc T * (J₀ * J₁)
      = (T * J₀) * J₁ := by simp only [mul_assoc]
    _ = (J₁ * T - (q - qi) • J₁) * J₁ := by rw [hTJ₀]
    _ = J₁ * (T * J₁) - (q - qi) • (J₁ * J₁) := by
          simp only [sub_mul, smul_mul_assoc, mul_assoc]
    _ = J₁ * (J₀ * T + (q - qi) • J₁) - (q - qi) • (J₁ * J₁) := by rw [hTJ₁]
    _ = (J₁ * J₀) * T := by
          simp only [mul_add, mul_smul_comm, mul_assoc]
          abel
    _ = (J₀ * J₁) * T := by rw [hcommJ]

/-- Pure ring lemma: if `x * y = y * x` and `s` commutes with `x + y` and `x * y`, then `s`
commutes with `x ^ r + y ^ r` for every `r : ℕ` (division-free 2-step recurrence). -/
theorem commute_pow_sum_of_sum_and_prod {A : Type*} [Ring A] (s x y : A)
    (hxy : x * y = y * x) (hsum : Commute s (x + y)) (hprod : Commute s (x * y)) :
    ∀ r : ℕ, Commute s (x ^ r + y ^ r)
  | 0 => by
    rw [pow_zero, pow_zero]
    exact (Commute.one_right s).add_right (Commute.one_right s)
  | 1 => by
    rw [pow_one, pow_one]
    exact hsum
  | r + 2 => by
    have ih1 := commute_pow_sum_of_sum_and_prod s x y hxy hsum hprod (r + 1)
    have ih0 := commute_pow_sum_of_sum_and_prod s x y hxy hsum hprod r
    have hrec : x ^ (r + 2) + y ^ (r + 2) =
        (x + y) * (x ^ (r + 1) + y ^ (r + 1)) - (x * y) * (x ^ r + y ^ r) := by
      have hyr : x * y ^ (r + 1) = (x * y) * y ^ r := by
        rw [pow_succ' y r, ← mul_assoc]
      have hxr : y * x ^ (r + 1) = (x * y) * x ^ r := by
        rw [pow_succ' x r, ← mul_assoc, hxy.symm]
      have hx2 : x * x ^ (r + 1) = x ^ (r + 2) := (pow_succ' x (r + 1)).symm
      have hy2 : y * y ^ (r + 1) = y ^ (r + 2) := (pow_succ' y (r + 1)).symm
      rw [add_mul, mul_add, mul_add, mul_add, hx2, hy2, hyr, hxr]
      abel
    rw [hrec]
    exact (hsum.mul_right ih1).sub_right (hprod.mul_right ih0)

/-- `r`-th power sum `∑_{k=0}^n J_k ^ r` in `Hecke R q qi n`. -/
noncomputable def heckeJMPowerSum (q qi : R) (n r : ℕ) : Hecke R q qi n :=
  ∑ k : Fin (n + 1), heckeJMFin R q qi n k ^ r

/-- Every generator `σ_i` commutes with `heckeJMPowerSum R q qi n r` when `q * qi = 1`. -/
theorem sigma_comm_heckeJMPowerSum {q qi : R} (hqi : q * qi = 1) (n r : ℕ) (i : Fin n) :
    Hecke.σ R q qi n i * heckeJMPowerSum R q qi n r =
      heckeJMPowerSum R q qi n r * Hecke.σ R q qi n i := by
  set P : Finset (Fin (n + 1)) := {i.castSucc, i.succ} with hP
  have hsub : P ⊆ Finset.univ := Finset.subset_univ P
  have hsplit := Finset.sum_sdiff (f := fun k : Fin (n + 1) => heckeJMFin R q qi n k ^ r) hsub
  have hne : i.castSucc ≠ i.succ := (Fin.castSucc_lt_succ (i := i)).ne
  have hpair :
      Hecke.σ R q qi n i * (∑ k ∈ P, heckeJMFin R q qi n k ^ r) =
        (∑ k ∈ P, heckeJMFin R q qi n k ^ r) * Hecke.σ R q qi n i := by
    rw [hP, Finset.sum_pair hne]
    exact commute_pow_sum_of_sum_and_prod (Hecke.σ R q qi n i)
      (heckeJM R q qi n i.val) (heckeJM R q qi n (i.val + 1))
      (heckeJM_comm R q qi n i.castSucc i.succ)
      (sigma_comm_jm_pair_sum R hqi i)
      (sigma_comm_jm_pair_prod R hqi i) r
  have hrest :
      Hecke.σ R q qi n i * (∑ k ∈ Finset.univ \ P, heckeJMFin R q qi n k ^ r) =
        (∑ k ∈ Finset.univ \ P, heckeJMFin R q qi n k ^ r) * Hecke.σ R q qi n i := by
    rw [Finset.mul_sum, Finset.sum_mul]
    refine Finset.sum_congr rfl fun k hk => ?_
    simp only [Finset.mem_sdiff, Finset.mem_univ, true_and, hP, Finset.mem_insert,
      Finset.mem_singleton, not_or] at hk
    obtain ⟨hki0, hki1⟩ := hk
    have hki0' : k.val ≠ i.val := fun h => hki0 (Fin.ext h)
    have hki1' : k.val ≠ i.val + 1 := fun h => hki1 (Fin.ext h)
    have hbase : Commute (Hecke.σ R q qi n i) (heckeJMFin R q qi n k) := by
      unfold heckeJMFin
      rw [heckeJM_eq_monoidJM]
      rcases Nat.lt_or_ge k.val i.val with hlt | hge
      · exact monoidJM_comm_gen_low (hecke_isArtinBraidFamily R q qi n) i k.val hlt
      · have hhi : i.val + 2 ≤ k.val := by omega
        exact monoidJM_comm_gen_high (hecke_isArtinBraidFamily R q qi n) i
          (by have := k.isLt; omega) k.val hhi
    exact hbase.pow_right r
  unfold heckeJMPowerSum
  rw [← hsplit, mul_add, add_mul, hpair, hrest]

/-- **General-`n` Centrality of All Jucys–Murphy Power Sums (`heckeJM_powerSum_central`):**
Over **any** commutative ring `R` with `q * qi = 1`, for **every** `n, r : ℕ` and **every**
`x : Hecke R q qi n`, `(∑_{k=0}^n J_k ^ r) * x = x * (∑_{k=0}^n J_k ^ r)`. -/
theorem heckeJM_powerSum_central {q qi : R} (hqi : q * qi = 1) (n r : ℕ)
    (x : Hecke R q qi n) :
    heckeJMPowerSum R q qi n r * x = x * heckeJMPowerSum R q qi n r :=
  hecke_central_of_commute_generators R q qi n (heckeJMPowerSum R q qi n r)
    (fun i => (sigma_comm_heckeJMPowerSum R hqi n r i).symm) x

/-! ### §3B. Centrality of All Elementary Symmetric Polynomials `e_d(J_0, …, J_n)` Over `[CommRing R]` -/

/-- Recursive prefix elementary symmetric polynomial `elemSymmPrefix f m d` in `f 0, …, f (m - 1)`
of degree `d` inside any ring `A` (`0` division, valid in characteristic `p`). -/
def elemSymmPrefix {A : Type*} [Ring A] (f : ℕ → A) : ℕ → ℕ → A
  | _, 0 => 1
  | 0, _ + 1 => 0
  | m + 1, d + 1 => elemSymmPrefix f m (d + 1) + elemSymmPrefix f m d * f m

/-- Degree-`d` elementary symmetric polynomial `e_d(J_0, …, J_n)` in `Hecke R q qi n`. -/
noncomputable def heckeJMElemSymm (q qi : R) (n d : ℕ) : Hecke R q qi n :=
  elemSymmPrefix (heckeJM R q qi n) (n + 1) d

/-- If `s` commutes with `f 0, …, f (m - 1)`, then `s` commutes with `elemSymmPrefix f m d` for all `d`. -/
theorem commute_elemSymmPrefix_low {A : Type*} [Ring A] (s : A) (f : ℕ → A) :
    ∀ m : ℕ, (∀ j < m, Commute s (f j)) → ∀ d : ℕ, Commute s (elemSymmPrefix f m d)
  | 0, _, 0 => Commute.one_right s
  | 0, _, _ + 1 => Commute.zero_right s
  | m + 1, hm, 0 => Commute.one_right s
  | m + 1, hm, d + 1 => by
    have ih1 := commute_elemSymmPrefix_low s f m (fun j hj => hm j (Nat.lt_succ_of_lt hj)) (d + 1)
    have ih0 := commute_elemSymmPrefix_low s f m (fun j hj => hm j (Nat.lt_succ_of_lt hj)) d
    exact ih1.add_right (ih0.mul_right (hm m (Nat.lt_succ_self m)))

/-- Two-step Pascal jump across `{i, i + 1}`: if `s` commutes with `elemSymmPrefix f i d` (all `d`),
`f i + f (i + 1)`, and `f i * f (i + 1)`, then `s` commutes with `elemSymmPrefix f (i + 2) d` (all `d`). -/
theorem commute_elemSymmPrefix_jump {A : Type*} [Ring A] (s : A) (f : ℕ → A) (i : ℕ)
    (hlow : ∀ d : ℕ, Commute s (elemSymmPrefix f i d))
    (hsum : Commute s (f i + f (i + 1)))
    (hprod : Commute s (f i * f (i + 1))) :
    ∀ d : ℕ, Commute s (elemSymmPrefix f (i + 2) d)
  | 0 => Commute.one_right s
  | 1 => by
    have h0 : elemSymmPrefix f i 0 = 1 := by cases i <;> rfl
    have h1 : elemSymmPrefix f (i + 2) 1 = elemSymmPrefix f i 1 + (f i + f (i + 1)) := by
      dsimp only [elemSymmPrefix]
      rw [h0, one_mul, one_mul, add_assoc]
    rw [h1]
    exact (hlow 1).add_right hsum
  | d + 2 => by
    have h2 : elemSymmPrefix f (i + 2) (d + 2) =
        elemSymmPrefix f i (d + 2) +
          elemSymmPrefix f i (d + 1) * (f i + f (i + 1)) +
          elemSymmPrefix f i d * (f i * f (i + 1)) := by
      dsimp only [elemSymmPrefix]
      simp only [add_mul, mul_add, mul_assoc]
      abel
    rw [h2]
    exact ((hlow (d + 2)).add_right ((hlow (d + 1)).mul_right hsum)).add_right
      ((hlow d).mul_right hprod)

/-- High-index continuation of `elemSymmPrefix` commutativity above `i + 2`. -/
theorem commute_elemSymmPrefix_high {A : Type*} [Ring A] (s : A) (f : ℕ → A) (i : ℕ)
    (hjump : ∀ d : ℕ, Commute s (elemSymmPrefix f (i + 2) d))
    (hhigh : ∀ k : ℕ, i + 2 ≤ k → Commute s (f k)) :
    ∀ m : ℕ, i + 2 ≤ m → ∀ d : ℕ, Commute s (elemSymmPrefix f m d) := by
  intro m hm
  induction m, hm using Nat.le_induction with
  | base => exact hjump
  | succ m hm ih =>
    intro d
    cases d with
    | zero => exact Commute.one_right s
    | succ d' =>
      dsimp only [elemSymmPrefix]
      exact (ih (d' + 1)).add_right ((ih d').mul_right (hhigh m hm))

/-- **General-`n` Centrality of All Elementary Symmetric Polynomials (`heckeJM_elemSymm_central`):**
Over **every** commutative ring `R` (including characteristic `p`) with `q * qi = 1`, for **every**
`n, d : ℕ` and **every** `x : Hecke R q qi n`,
`heckeJMElemSymm R q qi n d * x = x * heckeJMElemSymm R q qi n d`. -/
theorem heckeJM_elemSymm_central {q qi : R} (hqi : q * qi = 1) (n d : ℕ)
    (x : Hecke R q qi n) :
    heckeJMElemSymm R q qi n d * x = x * heckeJMElemSymm R q qi n d := by
  refine hecke_central_of_commute_generators R q qi n (heckeJMElemSymm R q qi n d) (fun i => ?_) x
  unfold heckeJMElemSymm
  have hlow := commute_elemSymmPrefix_low (Hecke.σ R q qi n i) (heckeJM R q qi n) i.val
    (fun j hj => by
      rw [heckeJM_eq_monoidJM]
      exact monoidJM_comm_gen_low (hecke_isArtinBraidFamily R q qi n) i j hj)
  have hjump := commute_elemSymmPrefix_jump (Hecke.σ R q qi n i) (heckeJM R q qi n) i.val hlow
    (sigma_comm_jm_pair_sum R hqi i) (sigma_comm_jm_pair_prod R hqi i)
  by_cases hi1 : i.val + 1 < n
  · exact (commute_elemSymmPrefix_high (Hecke.σ R q qi n i) (heckeJM R q qi n) i.val hjump
      (fun k hk => by
        rw [heckeJM_eq_monoidJM]
        exact monoidJM_comm_gen_high (hecke_isArtinBraidFamily R q qi n) i hi1 k hk)
      (n + 1) (by omega) d).symm
  · have htop : i.val + 2 = n + 1 := by
      have := i.isLt
      omega
    rw [← htop]
    exact (hjump d).symm

end BernsteinSymmetricCenter

end HeckeTemperleyLieb.GeneralNJucysMurphyAndBernsteinCenter
