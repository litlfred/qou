import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.SDiff
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import MathlibExt.PermInvApply

set_option autoImplicit false

/-!
# Bolza's Classification of Minimal-Genus Hyperelliptic Curves with $\mathbb{Z}_5$-Symmetry

Ring-first Stage-`T2` formalisation of `thm:hyperelliptic-z5-classification`
(cited to Bolza 1887, §6, pp. 66–69; bean `qou-fou3` under `qou-pcit`).

Let $X$ be a hyperelliptic curve of genus $g \ge 1$ admitting an order-$5$
automorphism $\phi$ commuting with the hyperelliptic involution $\iota$. The
quotient $X / \langle\iota\rangle \cong \mathbb{P}^1$ carries an induced
order-$5$ automorphism $\bar\phi$ stabilizing the branch locus $B$ of
cardinality $|B| = 2g + 2$ (by Riemann–Hurwitz) and fixing at most $2$ points
on $\mathbb{P}^1$.

We prove constructively (Stage `T2`, generic `[CommRing R]`, zero `Classical`,
zero `[Field]`, zero `Matrix`, zero `ℝ`):

1. **Prime-order $\mathbb{Z}_5$ orbit decomposition (`z5_branch_orbit_card_split`):**
   Every non-fixed point of an order-$5$ permutation $\bar\phi$ (`φ ^ 5 = 1`)
   has an orbit of size exactly $5$ consisting entirely of non-fixed points. By
   inductive orbit peeling, any $\bar\phi$-invariant finite set $B$ with at most
   $2$ fixed points satisfies $|B| = 5a + b$ with $b \le 2$.
2. **Exclusion of genus $1$ and minimality of genus $2$
   (`no_z5_hyperelliptic_branch_genus_one`, `minimal_z5_hyperelliptic_genus_ge_two`,
   `unique_z5_orbit_split_genus_two`):**
   When $|B| = 2g + 2$ with $g \ge 1$, $|B| = 4$ ($g = 1$) is impossible,
   forcing $g \ge 2$ (`a ≥ 1`), and at the minimal genus $g = 2$ ($|B| = 6$)
   the branch locus splits uniquely into $a = 1$ free $5$-orbit and $b = 1$
   fixed point.
3. **Ring-first cyclotomic branch polynomial (`cyclotomic5_orbit_poly_prod`):**
   Over any `[CommRing R]`, if $\zeta \in R$ satisfies the $5$-th cyclotomic
   relation $1 + \zeta + \zeta^2 + \zeta^3 + \zeta^4 = 0$ (which automatically
   holds whenever `[IsDomain R]`, $\zeta^5 = 1$, and $\zeta \ne 1$), then in
   `Polynomial R`
   $$\prod_{k=0}^4 (X - \zeta^k a) = X^5 - a^5.$$
4. **Normal form $y^2 = x^5 - 1$, commuting $\mathbb{Z}_5 \times \mathbb{Z}_2$
   action, and fixed-point chart equivalence (`homogeneous_sextic_chart_swap`,
   `affine_chart_inversion_identity`, `bolza_hyperelliptic_z5_classification`):**
   Placing the unique fixed branch point at $\infty$ gives $y^2 = x^5 - a^5$
   (rescaled to $\mathcal{X}_5 : y^2 = x^5 - 1$), preserved by the commuting
   pair $\phi_\zeta(x, y) = (\zeta x, y)$ and $\iota(x, y) = (x, -y)$; placing
   the fixed branch point at $0$ gives $y^2 = x(x^5 - 1)$, mapped onto the
   $\infty$-chart model by projective swap $(U, V) \mapsto (V, U)$ on
   homogeneous binary sextics and affine inversion $(x', y') = (x^{-1}, \eta y x^{-3})$.
-/

namespace QOU.BringsSurface.BolzaHyperellipticZ5

open Polynomial

/-! ## Part 1. Prime-order $\mathbb{Z}_5$ orbit decomposition on finite branch sets -/

section BranchOrbits

variable {α : Type*} [DecidableEq α]

omit [DecidableEq α] in
/-- An order-5 permutation (`φ ^ 5 = 1`) acts with period dividing 5 on every point. -/
theorem perm_pow5_apply (φ : Equiv.Perm α) (hφ5 : φ ^ 5 = 1) (x : α) :
    (φ ^ 5) x = x := by
  rw [hφ5, Equiv.Perm.one_apply]

omit [DecidableEq α] in
/-- Iterated powers `(φ ^ k) x` for `k < 5` are distinct whenever `φ x ≠ x`, because `5` is prime. -/
theorem orbit5_nodup_of_not_fixed (φ : Equiv.Perm α) (hφ5 : φ ^ 5 = 1)
    {x : α} (hne : φ x ≠ x) :
    ∀ {r s : ℕ}, r < 5 → s < 5 → (φ ^ r) x = (φ ^ s) x → r = s := by
  have cancel_step : ∀ {d : ℕ}, 1 ≤ d → d ≤ 4 → (φ ^ d) x = x → False := by
    intro d hd1 hd4 hdx
    have hpow : ∀ m : ℕ, (φ ^ (d * m)) x = x := by
      intro m
      induction m with
      | zero => simp
      | succ m ih =>
        rw [Nat.mul_succ, pow_add, Equiv.Perm.mul_apply, hdx, ih]
    have h5mul : ∀ q : ℕ, (φ ^ (5 * q + 1)) x = φ x := by
      intro q
      induction q with
      | zero => simp
      | succ q ih =>
        have hstep : 5 * (q + 1) + 1 = (5 * q + 1) + 5 := by omega
        rw [hstep, pow_add, Equiv.Perm.mul_apply, perm_pow5_apply φ hφ5, ih]
    have hd_cases : d = 1 ∨ d = 2 ∨ d = 3 ∨ d = 4 := by omega
    rcases hd_cases with rfl | rfl | rfl | rfl
    · exact hne (by simpa using hdx)
    · have h6 : (φ ^ (2 * 3)) x = x := hpow 3
      have h6' : (φ ^ (5 * 1 + 1)) x = φ x := h5mul 1
      exact hne (h6'.symm.trans h6)
    · have h6 : (φ ^ (3 * 2)) x = x := hpow 2
      have h6' : (φ ^ (5 * 1 + 1)) x = φ x := h5mul 1
      exact hne (h6'.symm.trans h6)
    · have h16 : (φ ^ (4 * 4)) x = x := hpow 4
      have h16' : (φ ^ (5 * 3 + 1)) x = φ x := h5mul 3
      exact hne (h16'.symm.trans h16)
  intro r s hr hs hrs
  rcases lt_trichotomy r s with hlt | rfl | hgt
  · exfalso
    have hd1 : 1 ≤ s - r := by omega
    have hd4 : s - r ≤ 4 := by omega
    have hsplit : (φ ^ r * φ ^ (s - r)) x = (φ ^ r) x := by
      rw [← pow_add, Nat.add_sub_of_le (Nat.le_of_lt hlt)]
      exact hrs.symm
    rw [Equiv.Perm.mul_apply] at hsplit
    exact cancel_step hd1 hd4 ((φ ^ r).injective hsplit)
  · rfl
  · exfalso
    have hd1 : 1 ≤ r - s := by omega
    have hd4 : r - s ≤ 4 := by omega
    have hsplit : (φ ^ s * φ ^ (r - s)) x = (φ ^ s) x := by
      rw [← pow_add, Nat.add_sub_of_le (Nat.le_of_lt hgt)]
      exact hrs
    rw [Equiv.Perm.mul_apply] at hsplit
    exact cancel_step hd1 hd4 ((φ ^ s).injective hsplit)

/-- The 5-element orbit finset `{x, φ x, φ² x, φ³ x, φ⁴ x}` of a point `x`. -/
def orbit5Finset (φ : Equiv.Perm α) (x : α) : Finset α :=
  (Finset.range 5).image (fun k => (φ ^ k) x)

theorem card_orbit5Finset_of_not_fixed (φ : Equiv.Perm α) (hφ5 : φ ^ 5 = 1)
    {x : α} (hne : φ x ≠ x) :
    (orbit5Finset φ x).card = 5 := by
  unfold orbit5Finset
  rw [Finset.card_image_of_injOn]
  · exact Finset.card_range 5
  · intro r hr s hs hrs
    exact orbit5_nodup_of_not_fixed φ hφ5 hne (Finset.mem_range.mp hr) (Finset.mem_range.mp hs) hrs

theorem mem_orbit5Finset_self (φ : Equiv.Perm α) (x : α) :
    x ∈ orbit5Finset φ x := by
  unfold orbit5Finset
  refine Finset.mem_image.mpr ⟨0, Finset.mem_range.mpr (by decide), ?_⟩
  simp

theorem orbit5Finset_invariant (φ : Equiv.Perm α) (hφ5 : φ ^ 5 = 1) (x : α) :
    ∀ y ∈ orbit5Finset φ x, φ y ∈ orbit5Finset φ x := by
  intro y hy
  unfold orbit5Finset at hy ⊢
  rcases Finset.mem_image.mp hy with ⟨k, hk, rfl⟩
  have hk5 : k < 5 := Finset.mem_range.mp hk
  have hk_cases : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 := by omega
  rcases hk_cases with rfl | rfl | rfl | rfl | rfl
  · exact Finset.mem_image.mpr ⟨1, Finset.mem_range.mpr (by decide), by simp⟩
  · exact Finset.mem_image.mpr ⟨2, Finset.mem_range.mpr (by decide), by rw [pow_succ']; rfl⟩
  · exact Finset.mem_image.mpr ⟨3, Finset.mem_range.mpr (by decide), by rw [pow_succ']; rfl⟩
  · exact Finset.mem_image.mpr ⟨4, Finset.mem_range.mpr (by decide), by rw [pow_succ']; rfl⟩
  · refine Finset.mem_image.mpr ⟨0, Finset.mem_range.mpr (by decide), ?_⟩
    have h5 : φ ((φ ^ 4) x) = (φ ^ 5) x := by rw [pow_succ']; rfl
    rw [h5, perm_pow5_apply φ hφ5]
    simp

theorem orbit5Finset_subset_of_invariant (φ : Equiv.Perm α)
    {S : Finset α} (hS : ∀ y ∈ S, φ y ∈ S) {x : α} (hx : x ∈ S) :
    orbit5Finset φ x ⊆ S := by
  have hmem : ∀ k : ℕ, (φ ^ k) x ∈ S := by
    intro k
    induction k with
    | zero => simpa using hx
    | succ k ih =>
      rw [pow_succ', Equiv.Perm.mul_apply]
      exact hS _ ih
  intro y hy
  rcases Finset.mem_image.mp hy with ⟨k, _, rfl⟩
  exact hmem k

/-- Every `φ`-invariant finite set `S` with *no* fixed points has cardinality divisible by `5`. -/
theorem five_dvd_card_of_fixed_free (φ : Equiv.Perm α) (hφ5 : φ ^ 5 = 1) :
    ∀ n : ℕ, ∀ S : Finset α, S.card = n →
      (∀ y ∈ S, φ y ∈ S) → (∀ y ∈ S, φ y ≠ y) → ∃ a : ℕ, S.card = 5 * a := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro S hcard hinv hfree
    rcases S.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · exact ⟨0, by simp⟩
    · have hsub : orbit5Finset φ x ⊆ S := orbit5Finset_subset_of_invariant φ hinv hx
      have horb : (orbit5Finset φ x).card = 5 := card_orbit5Finset_of_not_fixed φ hφ5 (hfree x hx)
      let S' : Finset α := S \ orbit5Finset φ x
      have hcard' : S'.card + 5 = S.card := by
        have h := Finset.card_sdiff_add_card_eq_card hsub
        simpa [S', horb] using h
      have hlt : S'.card < n := by omega
      have hinv' : ∀ y ∈ S', φ y ∈ S' := by
        intro y hy
        rcases Finset.mem_sdiff.mp hy with ⟨hyS, hyNotOrb⟩
        refine Finset.mem_sdiff.mpr ⟨hinv y hyS, ?_⟩
        intro hφyOrb
        have hinvOrb : ∀ z ∈ orbit5Finset φ x, φ⁻¹ z ∈ orbit5Finset φ x := by
          intro z hz
          have h4 : φ⁻¹ z = (φ ^ 4) z := by
            apply φ.injective
            have h5 : φ ((φ ^ 4) z) = (φ ^ 5) z := by rw [pow_succ']; rfl
            rw [Equiv.Perm.apply_inv_self, h5, perm_pow5_apply φ hφ5]
          rw [h4]
          have h1 := orbit5Finset_invariant φ hφ5 x z hz
          have h2 := orbit5Finset_invariant φ hφ5 x (φ z) h1
          have h3 := orbit5Finset_invariant φ hφ5 x (φ (φ z)) h2
          have h4' := orbit5Finset_invariant φ hφ5 x (φ (φ (φ z))) h3
          have hp4 : (φ ^ 4) z = φ (φ (φ (φ z))) := by
            simp [pow_succ', Equiv.Perm.mul_apply]
          rwa [hp4]
        have hyOrb : y = φ⁻¹ (φ y) := (Equiv.Perm.inv_apply_self φ y).symm
        rw [hyOrb] at hyNotOrb
        exact hyNotOrb (hinvOrb (φ y) hφyOrb)
      have hfree' : ∀ y ∈ S', φ y ≠ y := fun y hy => hfree y (Finset.mem_sdiff.mp hy).1
      rcases ih S'.card hlt S' rfl hinv' hfree' with ⟨a', ha'⟩
      refine ⟨a' + 1, ?_⟩
      omega

/-- **$\mathbb{Z}_5$ branch-orbit decomposition:** Any finite set `B` invariant under an
order-5 permutation `φ` (`φ ^ 5 = 1`) with at most `2` fixed points in `B` decomposes as
`|B| = 5 * a + b` with `b = |(B.filter (φ · = ·))| ≤ 2`. -/
theorem z5_branch_orbit_card_split (φ : Equiv.Perm α) (hφ5 : φ ^ 5 = 1)
    (B : Finset α) (hB : ∀ x ∈ B, φ x ∈ B)
    (hfix : (B.filter (fun x => φ x = x)).card ≤ 2) :
    ∃ a b : ℕ,
      b = (B.filter (fun x => φ x = x)).card ∧ b ≤ 2 ∧ B.card = 5 * a + b := by
  let FixB := B.filter (fun x => φ x = x)
  let FreeB := B.filter (fun x => ¬(φ x = x))
  have hpart : FixB.card + FreeB.card = B.card :=
    Finset.filter_card_add_filter_neg_card_eq_card (s := B) (p := fun x => φ x = x)
  have hFreeInv : ∀ y ∈ FreeB, φ y ∈ FreeB := by
    intro y hy
    rcases Finset.mem_filter.mp hy with ⟨hyB, hyNe⟩
    refine Finset.mem_filter.mpr ⟨hB y hyB, ?_⟩
    intro hφφ
    exact hyNe (φ.injective hφφ)
  have hFreeFree : ∀ y ∈ FreeB, φ y ≠ y := fun y hy => (Finset.mem_filter.mp hy).2
  rcases five_dvd_card_of_fixed_free φ hφ5 FreeB.card FreeB rfl hFreeInv hFreeFree with ⟨a, ha⟩
  exact ⟨a, FixB.card, rfl, hfix, by omega⟩

/-- **Genus 1 exclusion (`2g + 2 = 4`):** No genus-1 double cover (`|B| = 4`) admits an
order-5 branch-locus symmetry with at most 2 fixed points on the base projective line. -/
theorem no_z5_hyperelliptic_branch_genus_one (φ : Equiv.Perm α) (hφ5 : φ ^ 5 = 1)
    (B : Finset α) (hB : ∀ x ∈ B, φ x ∈ B)
    (hfix : (B.filter (fun x => φ x = x)).card ≤ 2) (hRH1 : B.card = 2 * 1 + 2) :
    False := by
  rcases z5_branch_orbit_card_split φ hφ5 B hB hfix with ⟨a, b, _, hb2, hcard⟩
  omega

/-- **Minimal genus $g \ge 2$:** Any genus $g \ge 1$ double cover (`|B| = 2g + 2`) whose
branch locus `B` is stabilized by an order-5 permutation with at most 2 fixed points has
$g \ge 2$ (and at least one free 5-orbit on `B`). -/
theorem minimal_z5_hyperelliptic_genus_ge_two (φ : Equiv.Perm α) (hφ5 : φ ^ 5 = 1)
    (B : Finset α) (hB : ∀ x ∈ B, φ x ∈ B)
    (hfix : (B.filter (fun x => φ x = x)).card ≤ 2)
    {g : ℕ} (hg1 : 1 ≤ g) (hRH : B.card = 2 * g + 2) :
    2 ≤ g ∧ ∃ a b : ℕ, 1 ≤ a ∧ b ≤ 2 ∧ 2 * g + 2 = 5 * a + b := by
  rcases z5_branch_orbit_card_split φ hφ5 B hB hfix with ⟨a, b, _, hb2, hcard⟩
  have hg2 : 2 ≤ g := by omega
  have ha1 : 1 ≤ a := by omega
  exact ⟨hg2, a, b, ha1, hb2, by omega⟩

/-- **Uniqueness of the genus-2 branch split (`g = 2`, `|B| = 6`):** At the minimal genus
$g = 2$, the branch locus splits uniquely into $a = 1$ free 5-orbit and $b = 1$ fixed point. -/
theorem unique_z5_orbit_split_genus_two {a b : ℕ} (hb2 : b ≤ 2) (h6 : 5 * a + b = 2 * 2 + 2) :
    a = 1 ∧ b = 1 := by
  omega

end BranchOrbits

/-! ## Part 2. Ring-first 5th-cyclotomic branch polynomial and Bolza normal form -/

section NormalForm

variable {R : Type*} [CommRing R]

/-- The 5th cyclotomic relation $1 + \zeta + \zeta^2 + \zeta^3 + \zeta^4 = 0$ implies $\zeta^5 = 1$
over any commutative ring. -/
theorem pow5_eq_one_of_cyclotomic5 {ζ : R}
    (hζ : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0) :
    ζ ^ 5 = 1 := by
  linear_combination (ζ - 1) * hζ

/-- Over an integral domain, any nontrivial 5th root of unity (`ζ ^ 5 = 1`, `ζ ≠ 1`) satisfies
the 5th cyclotomic relation $1 + \zeta + \zeta^2 + \zeta^3 + \zeta^4 = 0$. -/
theorem cyclotomic5_of_pow5_eq_one [IsDomain R] {ζ : R}
    (h5 : ζ ^ 5 = 1) (hne : ζ ≠ 1) :
    1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0 := by
  have hfac : (ζ - 1) * (1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4) = 0 := by
    linear_combination h5
  rcases mul_eq_zero.mp hfac with hsub | hcyc
  · exfalso
    exact hne (sub_eq_zero.mp hsub)
  · exact hcyc

/-- **Ring-first $\mathbb{Z}_5$-orbit branch polynomial identity:** Over any `[CommRing R]`,
if $1 + \zeta + \zeta^2 + \zeta^3 + \zeta^4 = 0$, the five linear factors along the
$\mathbb{Z}_5$-orbit $\{a, \zeta a, \zeta^2 a, \zeta^3 a, \zeta^4 a\}$ multiply in `R[X]` to
$X^5 - a^5$. -/
theorem cyclotomic5_orbit_poly_prod {ζ : R}
    (hζ : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0) (a : R) :
    (X - C a) * (X - C (ζ * a)) * (X - C (ζ ^ 2 * a)) *
        (X - C (ζ ^ 3 * a)) * (X - C (ζ ^ 4 * a)) =
      X ^ 5 - C (a ^ 5) := by
  have hC : 1 + C ζ + C ζ ^ 2 + C ζ ^ 3 + C ζ ^ 4 = 0 := by
    simpa only [C_1, C_add, C_pow, C_0] using congrArg C hζ
  simp only [C_mul, C_pow]
  linear_combination
    (-X ^ 4 * C a
      + X ^ 3 * C a ^ 2 * (C ζ + C ζ ^ 2 + C ζ ^ 2 * (C ζ - 1))
      - X ^ 2 * C a ^ 3 * ((C ζ ^ 2 + C ζ ^ 4) + (C ζ ^ 2 + C ζ ^ 4) * (C ζ - 1))
      + X * C a ^ 4 * (C ζ ^ 4 + (C ζ ^ 4 + C ζ ^ 5) * (C ζ - 1))
      - C a ^ 5 * (C ζ ^ 5 + 1) * (C ζ - 1)) * hC

/-- Unit coordinate rescaling $x = a \cdot \tilde{x}$ pulls $x^5 - a^5$ back to
$a^5 (\tilde{x}^5 - 1)$, normalizing the free 5-orbit to the 5th roots of unity. -/
theorem unit_rescale_quintic (a : Rˣ) (xTilde : R) :
    ((a : R) * xTilde) ^ 5 - (a : R) ^ 5 = (a : R) ^ 5 * (xTilde ^ 5 - 1) := by
  ring

/-- The $\mathbb{Z}_5$ generator $\phi_\zeta(x, y) = (\zeta x, y)$ and the hyperelliptic
involution $\iota(x, y) = (x, -y)$ on the affine model $\mathcal{X}_5 : y^2 = x^5 - 1$. -/
def z5Act (ζ : R) (p : R × R) : R × R := (ζ * p.1, p.2)

/-- The hyperelliptic sheet-exchange involution $\iota(x, y) = (x, -y)$. -/
def hyperellipticInvolution (p : R × R) : R × R := (p.1, -p.2)

/-- $\phi_\zeta$ commutes with the hyperelliptic involution $\iota$. -/
theorem z5Act_comm_hyperellipticInvolution (ζ : R) (p : R × R) :
    z5Act ζ (hyperellipticInvolution p) = hyperellipticInvolution (z5Act ζ p) :=
  rfl

/-- Iterating $\phi_\zeta$ five times acts trivially whenever $\zeta^5 = 1$. -/
theorem z5Act_iterate_five {ζ : R} (h5 : ζ ^ 5 = 1) (p : R × R) :
    (z5Act ζ)^[5] p = p := by
  rcases p with ⟨x, y⟩
  change (ζ * (ζ * (ζ * (ζ * (ζ * x)))), y) = (x, y)
  have hx : ζ * (ζ * (ζ * (ζ * (ζ * x)))) = ζ ^ 5 * x := by ring
  rw [hx, h5, one_mul]

/-- Both $\phi_\zeta$ and $\iota$ preserve the Bolza quintic locus $y^2 = x^5 - 1$. -/
theorem z5Act_preserves_bolza_quintic {ζ : R} (h5 : ζ ^ 5 = 1) (x y : R) :
    ((z5Act ζ (x, y)).2 ^ 2 = (z5Act ζ (x, y)).1 ^ 5 - 1) ↔ y ^ 2 = x ^ 5 - 1 := by
  dsimp [z5Act]
  have hx : (ζ * x) ^ 5 = x ^ 5 := by
    calc
      (ζ * x) ^ 5 = ζ ^ 5 * x ^ 5 := by ring
      _ = 1 * x ^ 5 := by rw [h5]
      _ = x ^ 5 := one_mul _
  rw [hx]

/-- **Equivalence of the two fixed-point placements (homogeneous binary sextic):**
Placing the unique fixed branch point at $\infty = [1:0]$ gives the homogenized sextic
$F_\infty(U, V) = V (U^5 - V^5)$ (affine $y^2 = x^5 - 1$), whereas placing it at
$0 = [0:1]$ gives $F_0(U, V) = U (U^5 - V^5)$ (affine $y^2 = x(x^5 - 1)$). The projective
coordinate swap $(U, V) \mapsto (V, U)$ identifies them up to $-1$. -/
theorem homogeneous_sextic_chart_swap (U V : R) :
    let F_inf := fun u v : R => v * (u ^ 5 - v ^ 5)
    let F_zero := fun u v : R => u * (u ^ 5 - v ^ 5)
    F_zero V U = -F_inf U V := by
  dsimp
  ring

/-- **Equivalence of the two fixed-point placements (affine inversion identity):**
On the invertible chart $x \in R^\times$, setting $x' = x^{-1}$ and $y' = y \cdot (x^{-1})^3$
identifies $(y')^2 - ((x')^5 - 1)$ with $(x^{-1})^6 (y^2 + x(x^5 - 1))$; absorbing a fourth
root of unity $\eta^2 = -1$ into $y$ maps $y^2 = x(x^5 - 1)$ onto $(y')^2 = (x')^5 - 1$. -/
theorem affine_chart_inversion_identity (x : Rˣ) (y : R) :
    (y * (↑x⁻¹ : R) ^ 3) ^ 2 - ((↑x⁻¹ : R) ^ 5 - 1) =
      (↑x⁻¹ : R) ^ 6 * (y ^ 2 + (x : R) * ((x : R) ^ 5 - 1)) := by
  have hx6 : (x : R) ^ 6 * (↑x⁻¹ : R) ^ 6 = 1 := by
    rw [← mul_pow, x.mul_inv, one_pow]
  have hx1 : (x : R) * (↑x⁻¹ : R) ^ 6 = (↑x⁻¹ : R) ^ 5 := by
    calc
      (x : R) * (↑x⁻¹ : R) ^ 6 = ((x : R) * (↑x⁻¹ : R)) * (↑x⁻¹ : R) ^ 5 := by ring
      _ = (↑x⁻¹ : R) ^ 5 := by rw [x.mul_inv, one_mul]
  linear_combination -hx6 + hx1

theorem affine_chart_isomorphism_with_i (x : Rˣ) (y η : R) (hη : η ^ 2 = -1) :
    ((η * y * (↑x⁻¹ : R) ^ 3) ^ 2 = (↑x⁻¹ : R) ^ 5 - 1) ↔
      (↑x⁻¹ : R) ^ 6 * (y ^ 2 - (x : R) * ((x : R) ^ 5 - 1)) = 0 := by
  have hkey :
      (η * y * (↑x⁻¹ : R) ^ 3) ^ 2 - ((↑x⁻¹ : R) ^ 5 - 1) =
        -(↑x⁻¹ : R) ^ 6 * (y ^ 2 - (x : R) * ((x : R) ^ 5 - 1)) := by
    have hinv := affine_chart_inversion_identity x y
    linear_combination hinv + y ^ 2 * (↑x⁻¹ : R) ^ 6 * hη
  constructor
  · intro h
    have h0 : (η * y * (↑x⁻¹ : R) ^ 3) ^ 2 - ((↑x⁻¹ : R) ^ 5 - 1) = 0 := sub_eq_zero.mpr h
    rw [hkey] at h0
    linear_combination -h0
  · intro h
    apply sub_eq_zero.mp
    rw [hkey]
    linear_combination -h

end NormalForm

/-! ## Part 3. Combined Bolza classification theorem (`thm:hyperelliptic-z5-classification`) -/

/-- **Bolza's $\mathbb{Z}_5$-hyperelliptic classification (`thm:hyperelliptic-z5-classification`):**
1. Any hyperelliptic double cover of genus $g \ge 1$ whose Riemann–Hurwitz branch locus
   $B$ ($|B| = 2g + 2$) carries an order-5 permutation $\bar\phi$ (`φ ^ 5 = 1`) with at most
   $2$ fixed points has $g \ge 2$, and at the minimal genus $g = 2$ ($|B| = 6$) the branch
   locus splits uniquely into $1$ free $5$-orbit and $1$ fixed point.
2. Over any commutative ring $R$ with a $5$-th cyclotomic root $\zeta$
   ($1 + \zeta + \zeta^2 + \zeta^3 + \zeta^4 = 0$), the free $5$-orbit polynomial is
   $\prod_{k=0}^4 (X - \zeta^k a) = X^5 - a^5$, normalized to the Bolza quintic
   $\mathcal{X}_5 : y^2 = x^5 - 1$ carrying the commuting $\mathbb{Z}_5 \times \mathbb{Z}_2$
   action $(\phi_\zeta, \iota)$, with the alternative fixed-point placement
   $y^2 = x(x^5 - 1)$ identified by projective coordinate swap and affine chart inversion. -/
theorem bolza_hyperelliptic_z5_classification
    {α : Type*} [DecidableEq α] (φ : Equiv.Perm α) (hφ5 : φ ^ 5 = 1)
    (B : Finset α) (hB : ∀ x ∈ B, φ x ∈ B)
    (hfix : (B.filter (fun x => φ x = x)).card ≤ 2)
    {g : ℕ} (hg1 : 1 ≤ g) (hRH : B.card = 2 * g + 2)
    {R : Type*} [CommRing R] {ζ : R} (hζ : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0) (a : R) :
    (2 ≤ g ∧
      (g = 2 →
        (B.filter (fun x => φ x = x)).card = 1 ∧
          (B.filter (fun x => ¬(φ x = x))).card = 5)) ∧
    ((X - C a) * (X - C (ζ * a)) * (X - C (ζ ^ 2 * a)) *
        (X - C (ζ ^ 3 * a)) * (X - C (ζ ^ 4 * a)) = X ^ 5 - C (a ^ 5) ∧
      (∀ p : R × R,
        z5Act ζ (hyperellipticInvolution p) = hyperellipticInvolution (z5Act ζ p) ∧
          (z5Act ζ)^[5] p = p) ∧
      (∀ x y : R,
        ((z5Act ζ (x, y)).2 ^ 2 = (z5Act ζ (x, y)).1 ^ 5 - 1) ↔ y ^ 2 = x ^ 5 - 1)) := by
  rcases z5_branch_orbit_card_split φ hφ5 B hB hfix with ⟨k, b, hbEq, hb2, hcard⟩
  have hg2 : 2 ≤ g := by omega
  have hpart :
      (B.filter (fun x => φ x = x)).card + (B.filter (fun x => ¬(φ x = x))).card = B.card :=
    Finset.filter_card_add_filter_neg_card_eq_card (s := B) (p := fun x => φ x = x)
  have h5 : ζ ^ 5 = 1 := pow5_eq_one_of_cyclotomic5 hζ
  refine ⟨⟨hg2, ?_⟩, ⟨cyclotomic5_orbit_poly_prod hζ a, ?_, z5Act_preserves_bolza_quintic h5⟩⟩
  · intro hgEq2
    have hsplit : k = 1 ∧ b = 1 := by omega
    refine ⟨by omega, by omega⟩
  · intro p
    exact ⟨z5Act_comm_hyperellipticInvolution ζ p, z5Act_iterate_five h5 p⟩

end QOU.BringsSurface.BolzaHyperellipticZ5
