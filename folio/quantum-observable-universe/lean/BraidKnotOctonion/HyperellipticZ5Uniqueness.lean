import Mathlib.Algebra.MvPolynomial.Division
import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.RingTheory.Polynomial.Basic
import Mathlib.FieldTheory.IsAlgClosed.Basic

/-!
# Genus-two hyperelliptic curves with a faithful `ℤ₅`-symmetry (Bolza 1887)

A hyperelliptic curve of genus `g` over an algebraically closed field of
characteristic not two is `y² = F(x, z)` in the weighted plane `ℙ(1, g+1, 1)`,
with `F` a squarefree binary form of degree `2g + 2`.  Its isomorphisms, and
its automorphisms (all of which commute with `y ↦ -y`), are the pairs of an
invertible linear substitution `M` and a scalar `e ≠ 0` with `F ∘ M = e² G`;
the pair `(λ·1, λ^(g+1))` acts trivially.  The curves, their isomorphisms and
the two normal forms are set up over any commutative ring, with units in place
of nonzero scalars; only the classification is over a field.

In this model we prove that `x⁵z - z⁶` has genus two and a faithful
`ℤ₅`-symmetry, and that every curve of genus two with a faithful
`ℤ₅`-symmetry is isomorphic to it.

The argument: a pair of order five has a non-scalar substitution whose fifth
power is scalar, so it is diagonal in suitable coordinates, with eigenvalue
ratio `ζ ≠ 1`, `ζ⁵ = 1`.  A diagonal substitution multiplies `x^k z^(6-k)` by
a scalar depending only on `k` modulo five, so the sextic only involves
exponents in one class.  Squarefreeness leaves `{0, 5}` and `{1, 6}`, which
rescaling and the swap of `x` and `z` bring to `x⁵z - z⁶`.
-/

namespace BraidKnotOctonion.HyperellipticZ5

open MvPolynomial

section Substitution

variable {K : Type*} [CommRing K]

/-- The linear substitution `x ↦ a x + b z`, `z ↦ c x + d z` on binary forms. -/
noncomputable def subst (a b c d : K) :
    MvPolynomial (Fin 2) K →ₐ[K] MvPolynomial (Fin 2) K :=
  aeval ![C a * X 0 + C b * X 1, C c * X 0 + C d * X 1]

@[simp] theorem subst_X0 (a b c d : K) :
    subst a b c d (X 0) = C a * X 0 + C b * X 1 := by simp [subst]

@[simp] theorem subst_X1 (a b c d : K) :
    subst a b c d (X 1) = C c * X 0 + C d * X 1 := by simp [subst]

@[simp] theorem subst_C (a b c d r : K) : subst a b c d (C r) = C r := by
  simp [subst]

theorem subst_subst (a b c d a' b' c' d' : K) (F : MvPolynomial (Fin 2) K) :
    subst a b c d (subst a' b' c' d' F) =
      subst (a' * a + b' * c) (a' * b + b' * d) (c' * a + d' * c) (c' * b + d' * d) F := by
  rw [← AlgHom.comp_apply]
  congr 1
  ext i : 1
  fin_cases i <;>
    simp only [Fin.zero_eta, Fin.mk_one, AlgHom.comp_apply, subst_X0, subst_X1, map_add,
      map_mul, subst_C] <;> ring

theorem subst_one (F : MvPolynomial (Fin 2) K) : subst 1 0 0 1 F = F := by
  have : subst (1 : K) 0 0 1 = AlgHom.id K _ := by
    ext i : 1
    fin_cases i <;> simp
  rw [this]; rfl

theorem subst_isHomogeneous (a b c d : K) {n : ℕ} {F : MvPolynomial (Fin 2) K}
    (h : F.IsHomogeneous n) : (subst a b c d F).IsHomogeneous n := by
  have := h.aeval (![C a * X 0 + C b * X 1, C c * X 0 + C d * X 1] :
    Fin 2 → MvPolynomial (Fin 2) K) (n := 1) (by
      intro i
      revert i
      simp only [Fin.forall_fin_two]
      exact ⟨(isHomogeneous_C_mul_X _ _).add (isHomogeneous_C_mul_X _ _),
        (isHomogeneous_C_mul_X _ _).add (isHomogeneous_C_mul_X _ _)⟩)
  simpa [subst] using this

/-- The coefficients of a binary form of degree `n`. -/
theorem exists_coeff {n : ℕ} {F : MvPolynomial (Fin 2) K} (h : F.IsHomogeneous n) :
    ∃ c : ℕ → K, F = ∑ k ∈ Finset.range (n + 1), C (c k) * X 0 ^ k * X 1 ^ (n - k) := by
  refine ⟨fun k => F.coeff (Finsupp.single 0 k + Finsupp.single 1 (n - k)), ?_⟩
  have hmon : ∀ (r : K) (k : ℕ), C r * X 0 ^ k * X 1 ^ (n - k) =
      monomial (Finsupp.single (0 : Fin 2) k + Finsupp.single 1 (n - k)) r := by
    intro r k
    rw [mul_assoc, X_pow_eq_monomial, X_pow_eq_monomial, monomial_mul, C_mul_monomial]
    simp
  ext m
  simp only [hmon, coeff_sum, coeff_monomial]
  have hkey : ∀ k, k ∈ Finset.range (n + 1) →
      (Finsupp.single (0 : Fin 2) k + Finsupp.single 1 (n - k) = m ↔
        k = m 0 ∧ m 0 + m 1 = n) := by
    intro k hk
    have hk' := Finset.mem_range.1 hk
    constructor
    · rintro rfl
      simp; omega
    · rintro ⟨rfl, h2⟩
      ext i
      revert i
      simp only [Fin.forall_fin_two]
      constructor <;> simp
      omega
  by_cases hm : m 0 + m 1 = n
  · have h0 : m 0 ∈ Finset.range (n + 1) := Finset.mem_range.2 (by omega)
    rw [Finset.sum_eq_single (m 0)]
    · rw [if_pos ((hkey _ h0).2 ⟨rfl, hm⟩), (hkey _ h0).2 ⟨rfl, hm⟩]
    · intro k hk hne
      exact if_neg fun hc => hne ((hkey k hk).1 hc).1
    · intro hc; exact absurd h0 hc
  · rw [Finset.sum_eq_zero fun k hk => if_neg fun hc => hm ((hkey k hk).1 hc).2]
    refine h.coeff_eq_zero fun hd => hm ?_
    rw [← hd, Finsupp.degree_eq_sum, Fin.sum_univ_two]

/-- A scalar substitution multiplies a form of degree `n` by the `n`-th power. -/
theorem subst_scalar (a : K) {n : ℕ} {F : MvPolynomial (Fin 2) K} (h : F.IsHomogeneous n) :
    subst a 0 0 a F = C (a ^ n) * F := by
  obtain ⟨c, rfl⟩ := exists_coeff h
  rw [map_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun k hk => ?_
  obtain ⟨m, hm⟩ : ∃ m, n = k + m := ⟨n - k, by have := Finset.mem_range.1 hk; omega⟩
  subst hm
  simp only [Nat.add_sub_cancel_left, map_mul, map_pow, subst_C, subst_X0, subst_X1, map_zero,
    zero_mul, add_zero, zero_add, mul_pow, pow_add]
  ring

/-- The coefficients in a binary form are determined by the form. -/
theorem coeff_unique {n : ℕ} {c c' : ℕ → K}
    (h : ∑ k ∈ Finset.range (n + 1), C (c k) * X (0 : Fin 2) ^ k * X 1 ^ (n - k) =
      ∑ k ∈ Finset.range (n + 1), C (c' k) * X 0 ^ k * X 1 ^ (n - k)) :
    ∀ k ≤ n, c k = c' k := by
  intro k hk
  have h1 := congrArg (Polynomial.coeff · k)
    (congrArg (aeval (fun i : Fin 2 => if i = 0 then (Polynomial.X : Polynomial K) else 1)) h)
  simpa [map_sum, algebraMap_eq, Polynomial.coeff_X_pow, Nat.lt_succ_iff, hk,
    MvPolynomial.aeval_C, Polynomial.finset_sum_coeff] using h1

end Substitution

section Curves

variable {K : Type*} [CommRing K]

/-- `y² = F(x, z)` is a hyperelliptic curve of genus `g`: the binary form `F`
has degree `2g + 2` and no repeated factor. -/
structure IsCurve (g : ℕ) (F : MvPolynomial (Fin 2) K) : Prop where
  homogeneous : F.IsHomogeneous (2 * g + 2)
  squarefree : Squarefree F

/-- An isomorphism from the curve `y² = G` to the curve `y² = F`, compatible
with the double covers of the line:
`(x, z, y) ↦ (a x + b z, c x + d z, e y)` with `F(a x + b z, c x + d z) = e² G`. -/
structure CurveIso (F G : MvPolynomial (Fin 2) K) where
  /-- matrix entry -/
  a : K
  /-- matrix entry -/
  b : K
  /-- matrix entry -/
  c : K
  /-- matrix entry -/
  d : K
  /-- the scaling of `y` -/
  e : K
  det_unit : IsUnit (a * d - b * c)
  e_unit : IsUnit e
  map_eq : subst a b c d F = C (e ^ 2) * G

/-- The action on points `(x, z, y)` of the weighted plane. -/
def CurveIso.act {F G : MvPolynomial (Fin 2) K} (φ : CurveIso F G) (v : K × K × K) : K × K × K :=
  (φ.a * v.1 + φ.b * v.2.1, φ.c * v.1 + φ.d * v.2.1, φ.e * v.2.2)

/-- A self-map of the weighted plane `ℙ(1, 1, g + 1)`, given on coordinates,
is the identity: it is `(x, z, y) ↦ (l x, l z, l^(g+1) y)` for some unit `l`. -/
def IsTrivial (g : ℕ) (f : K × K × K → K × K × K) : Prop :=
  ∃ l : K, IsUnit l ∧ ∀ x z y, f (x, z, y) = (l * x, l * z, l ^ (g + 1) * y)

/-- The curve `y² = F` of genus `g` has a faithful `ℤ₅`-symmetry over the line:
an automorphism whose fifth iterate is the identity and which is not. -/
def HasZ5Symmetry (g : ℕ) (F : MvPolynomial (Fin 2) K) : Prop :=
  ∃ φ : CurveIso F F, IsTrivial g φ.act^[5] ∧ ¬ IsTrivial g φ.act

/-- The sextic of `y² = x⁵ - 1`, that is `x⁵ z - z⁶`. -/
noncomputable def bolza (K : Type*) [CommRing K] : MvPolynomial (Fin 2) K :=
  X 0 ^ 5 * X 1 - X 1 ^ 6

/-- The points of the curve go to points of the curve. -/
theorem CurveIso.act_mem {F G : MvPolynomial (Fin 2) K} (φ : CurveIso F G) (x z y : K)
    (h : y ^ 2 = eval ![x, z] G) :
    (φ.act (x, z, y)).2.2 ^ 2 = eval ![(φ.act (x, z, y)).1, (φ.act (x, z, y)).2.1] F := by
  have h1 := congrArg (eval ![x, z]) φ.map_eq
  have h2 : ∀ H : MvPolynomial (Fin 2) K, eval ![x, z] (subst φ.a φ.b φ.c φ.d H) =
      eval ![φ.a * x + φ.b * z, φ.c * x + φ.d * z] H := by
    intro H
    induction H using MvPolynomial.induction_on with
    | C r => simp
    | add p q hp hq => simp [hp, hq]
    | mul_X p i hp =>
      rw [map_mul, map_mul, hp, map_mul]
      congr 1
      revert i
      simp [Fin.forall_fin_two]
  rw [h2] at h1
  simp only [CurveIso.act, h1, map_mul, eval_C, ← h]
  ring

theorem subst_inv {a b c d : K} (h : IsUnit (a * d - b * c)) :
    ∃ a' b' c' d' : K, IsUnit (a' * d' - b' * c') ∧
      (∀ F, subst a' b' c' d' (subst a b c d F) = F) ∧
      (∀ F, subst a b c d (subst a' b' c' d' F) = F) := by
  obtain ⟨D, hD⟩ := h.exists_left_inv
  refine ⟨D * d, -(D * b), -(D * c), D * a, ?_, fun F => ?_, fun F => ?_⟩
  · refine isUnit_iff_exists_inv.2 ⟨a * d - b * c, ?_⟩
    linear_combination (D * (a * d - b * c) + 1) * hD
  · rw [subst_subst]
    conv_rhs => rw [← subst_one F]
    rw [show a * (D * d) + b * -(D * c) = 1 by linear_combination hD,
      show a * -(D * b) + b * (D * a) = 0 by ring, show c * (D * d) + d * -(D * c) = 0 by ring,
      show c * -(D * b) + d * (D * a) = 1 by linear_combination hD]
  · rw [subst_subst]
    conv_rhs => rw [← subst_one F]
    rw [show D * d * a + -(D * b) * c = 1 by linear_combination hD,
      show D * d * b + -(D * b) * d = 0 by ring, show -(D * c) * a + D * a * c = 0 by ring,
      show -(D * c) * b + D * a * d = 1 by linear_combination hD]

theorem subst_squarefree {a b c d : K} (h : IsUnit (a * d - b * c))
    {F : MvPolynomial (Fin 2) K} (hF : Squarefree F) : Squarefree (subst a b c d F) := by
  obtain ⟨a', b', c', d', -, h1, h2⟩ := subst_inv h
  intro x hx
  have h3 := map_dvd (subst a' b' c' d') hx
  rw [h1, map_mul] at h3
  have h4 := (hF _ h3).map (subst a b c d)
  rwa [h2] at h4

/-- The form `c₅ x⁵z + c₀ z⁶` is the normal form up to a rescaling, once the
fifth root and the square root it needs are given. -/
theorem iso_of_exponents_zero_five {c₀ c₅ u e : K} (hu : IsUnit u) (he : IsUnit e)
    (h₅ : u ^ 5 = e ^ 2 * c₅) (h₀ : e ^ 2 * c₀ = -1) :
    Nonempty (CurveIso (bolza K) (C c₅ * X 0 ^ 5 * X 1 + C c₀ * X 1 ^ 6)) := by
  refine ⟨⟨u, 0, 0, 1, e, by simpa using hu, he, ?_⟩⟩
  have E1 : (C u : MvPolynomial (Fin 2) K) ^ 5 = C (e ^ 2) * C c₅ := by
    rw [← C_pow, ← C_mul, h₅]
  have E2 : C (e ^ 2) * C c₀ = (-1 : MvPolynomial (Fin 2) K) := by
    rw [← C_mul, h₀, map_neg, C_1]
  simp only [bolza, map_sub, map_mul, map_pow, subst_X0, subst_X1, map_zero, map_one]
  rw [map_pow] at E1 E2
  linear_combination (X 0 ^ 5 * X 1) * E1 - X 1 ^ 6 * E2

/-- The form `c₁ x z⁵ + c₆ x⁶` is the normal form up to a rescaling and the
swap of `x` and `z`. -/
theorem iso_of_exponents_one_six {c₁ c₆ u e : K} (hu : IsUnit u) (he : IsUnit e)
    (h₁ : u ^ 5 = e ^ 2 * c₁) (h₆ : e ^ 2 * c₆ = -1) :
    Nonempty (CurveIso (bolza K) (C c₁ * X 0 * X 1 ^ 5 + C c₆ * X 0 ^ 6)) := by
  refine ⟨⟨0, u, 1, 0, e, by simpa using hu, he, ?_⟩⟩
  have E1 : (C u : MvPolynomial (Fin 2) K) ^ 5 = C (e ^ 2) * C c₁ := by
    rw [← C_pow, ← C_mul, h₁]
  have E2 : C (e ^ 2) * C c₆ = (-1 : MvPolynomial (Fin 2) K) := by
    rw [← C_mul, h₆, map_neg, C_1]
  simp only [bolza, map_sub, map_mul, map_pow, subst_X0, subst_X1, map_zero, map_one]
  rw [map_pow] at E1 E2
  linear_combination (X 0 * X 1 ^ 5) * E1 - X 0 ^ 6 * E2

/-- An isomorphism after an invertible substitution gives one before it. -/
theorem iso_of_subst {H F : MvPolynomial (Fin 2) K} {p q r w : K}
    (hdet : IsUnit (p * w - q * r)) (h : Nonempty (CurveIso H (subst p q r w F))) :
    Nonempty (CurveIso H F) := by
  obtain ⟨ψ⟩ := h
  obtain ⟨p', q', r', w', hdet', hi1, -⟩ := subst_inv hdet
  refine ⟨⟨ψ.a * p' + ψ.b * r', ψ.a * q' + ψ.b * w', ψ.c * p' + ψ.d * r',
    ψ.c * q' + ψ.d * w', ψ.e, ?_, ψ.e_unit, ?_⟩⟩
  · have h0 := ψ.det_unit.mul hdet'
    convert h0 using 1
    ring
  · rw [← subst_subst, ψ.map_eq, map_mul, subst_C, hi1]

end Curves

section Classification

variable {K : Type*} [Field K]

/-- A two-by-two matrix over an algebraically closed field, not scalar, whose
fifth power is the scalar `l ≠ 0`, is diagonal in a suitable basis, with
distinct eigenvalues of equal fifth power.  The fifth power is the fifth
iterate of the linear map. -/
theorem exists_diagonal [IsAlgClosed K] (h5 : (5 : K) ≠ 0) {a b c d l : K} (hl : l ≠ 0)
    (hns : ¬ (b = 0 ∧ c = 0 ∧ a = d))
    (hpow : ∀ x y : K, (fun v : K × K => (a * v.1 + b * v.2, c * v.1 + d * v.2))^[5] (x, y) =
      (l * x, l * y)) :
    ∃ s t p q r w : K, s ≠ t ∧ s ^ 5 = l ∧ t ^ 5 = l ∧ p * w - q * r ≠ 0 ∧
      a * p + b * r = p * s ∧ c * p + d * r = r * s ∧
      a * q + b * w = q * t ∧ c * q + d * w = w * t := by
  -- an eigenvalue
  obtain ⟨s, hs⟩ : ∃ s : K, s * s - (a + d) * s + (a * d - b * c) = 0 := by
    obtain ⟨s, hs⟩ := IsAlgClosed.exists_root
      (Polynomial.X ^ 2 - Polynomial.C (a + d) * Polynomial.X + Polynomial.C (a * d - b * c))
      (by
        have : (Polynomial.X ^ 2 - Polynomial.C (a + d) * Polynomial.X +
          Polynomial.C (a * d - b * c) : Polynomial K).degree = 2 := by compute_degree!
        rw [this]; decide)
    refine ⟨s, ?_⟩
    simp only [Polynomial.IsRoot.def, Polynomial.eval_add, Polynomial.eval_sub,
      Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_mul, Polynomial.eval_C] at hs
    linear_combination hs
  obtain ⟨t, ht⟩ : ∃ t, t = a + d - s := ⟨_, rfl⟩
  -- an eigenvector for `u` scales by `u ^ 5 = l`
  have hiter : ∀ u x y : K, (x ≠ 0 ∨ y ≠ 0) → a * x + b * y = x * u → c * x + d * y = y * u →
      u ^ 5 = l := by
    intro u x y hxy h1 h2
    have hstep : ∀ n : ℕ, (fun v : K × K => (a * v.1 + b * v.2, c * v.1 + d * v.2))^[n]
        (x, y) = (u ^ n * x, u ^ n * y) := by
      intro n
      induction n with
      | zero => simp
      | succ n ih =>
        rw [Function.iterate_succ_apply', ih]
        simp only [Prod.mk.injEq]
        exact ⟨by linear_combination u ^ n * h1, by linear_combination u ^ n * h2⟩
    have h := hpow x y
    rw [hstep 5, Prod.mk.injEq] at h
    rcases hxy with hx | hy
    · exact mul_right_cancel₀ hx h.1
    · exact mul_right_cancel₀ hy h.2
  -- nonzero columns of `M - t` and `M - s`
  have hcol : ∀ u v : K, u + v = a + d → u * v = a * d - b * c →
      ∃ x y : K, (x ≠ 0 ∨ y ≠ 0) ∧ a * x + b * y = x * u ∧ c * x + d * y = y * u := by
    intro u v h1 h2
    by_cases hc : a - v = 0 ∧ c = 0
    · refine ⟨b, d - v, ?_, ?_, ?_⟩
      · by_contra hcon
        push_neg at hcon
        exact hns ⟨hcon.1, hc.2, by linear_combination hc.1 - hcon.2⟩
      · linear_combination -b * h1
      · linear_combination -d * h1 + h2
    · refine ⟨a - v, c, ?_, ?_, ?_⟩
      · by_contra hcon
        push_neg at hcon
        exact hc hcon
      · linear_combination -a * h1 + h2
      · linear_combination -c * h1
  have hst1 : s + t = a + d := by rw [ht]; ring
  have hst2 : s * t = a * d - b * c := by rw [ht]; linear_combination -hs
  obtain ⟨p, r, hpr, e1, e2⟩ := hcol s t hst1 hst2
  obtain ⟨q, w, hqw, e3, e4⟩ := hcol t s (by rw [add_comm, hst1]) (by rw [mul_comm, hst2])
  have hs5 := hiter s p r hpr e1 e2
  have ht5 := hiter t q w hqw e3 e4
  have hs0 : s ≠ 0 := by rintro rfl; exact hl (by rw [← hs5]; ring)
  have hne : s ≠ t := by
    intro hst
    subst hst
    -- `M = s + N`, `N² = 0`, `M⁵ = s⁵ + 5 s⁴ N`
    have h10 := hpow 1 0
    have h01 := hpow 0 1
    simp only [Function.iterate_succ, Function.iterate_zero, Function.comp_apply, id,
      Prod.mk.injEq] at h10 h01
    have ha : a = 2 * s - d := by linear_combination -hst1
    subst ha
    have hN : b * c + (d - s) ^ 2 = 0 := by linear_combination hst2
    have h54 : (5 : K) * s ^ 4 ≠ 0 := mul_ne_zero h5 (pow_ne_zero _ hs0)
    refine hns ⟨?_, ?_, ?_⟩
    · refine (mul_eq_zero.1 ?_).resolve_left h54
      linear_combination h01.1 - (b*(b*c + 10*s^2 + (d - s)^2)) * hN
    · refine (mul_eq_zero.1 ?_).resolve_left h54
      linear_combination h10.2 - (c*(b*c + 10*s^2 + (d - s)^2)) * hN
    · refine sub_eq_zero.1 ((mul_eq_zero.1 ?_).resolve_left h54)
      linear_combination h10.1 - h01.2 - (-2*(d - s)*(b*c + 10*s^2 + (d - s)^2)) * hN
  refine ⟨s, t, p, q, r, w, hne, hs5, ht5, ?_, e1, e2, e3, e4⟩
  intro hdet
  have hst : s - t ≠ 0 := sub_ne_zero.2 hne
  rcases hpr with hp | hr
  · have hq : q = 0 := by
      refine (mul_eq_zero.1 ?_).resolve_left (mul_ne_zero hst hp)
      linear_combination -q * e1 + p * e3 - b * hdet
    have hw : w = 0 := by
      refine (mul_eq_zero.1 ?_).resolve_left hp
      linear_combination hdet + r * hq
    exact hqw.elim (· hq) (· hw)
  · have hw : w = 0 := by
      refine (mul_eq_zero.1 ?_).resolve_left (mul_ne_zero hst hr)
      linear_combination -w * e2 + r * e4 + c * hdet
    have hq : q = 0 := by
      refine (mul_eq_zero.1 ?_).resolve_left hr
      linear_combination -hdet + p * hw
    exact hqw.elim (· hq) (· hw)

theorem prime_X (i : Fin 2) : Prime (X i : MvPolynomial (Fin 2) K) := by
  have h0 : Prime (X 0 : MvPolynomial (Fin 2) K) := by
    rw [← MulEquiv.prime_iff (finSuccEquiv K 1).toMulEquiv]
    simpa [finSuccEquiv_X_zero] using
      (Polynomial.prime_X : Prime (Polynomial.X : Polynomial (MvPolynomial (Fin 1) K)))
  revert i
  refine Fin.forall_fin_two.2 ⟨h0, ?_⟩
  rw [← MulEquiv.prime_iff (renameEquiv K (Equiv.swap (0 : Fin 2) 1)).toMulEquiv]
  simpa using h0

theorem not_isUnit_X (i : Fin 2) : ¬ IsUnit (X i : MvPolynomial (Fin 2) K) :=
  (prime_X i).not_unit

/-- `x⁵z - z⁶` is a curve of genus two when `5 ≠ 0`. -/
theorem bolza_isCurve (h5 : (5 : K) ≠ 0) : IsCurve 2 (bolza K) := by
  refine ⟨?_, ?_⟩
  · exact (((isHomogeneous_X K 0).pow 5).mul (isHomogeneous_X K 1)).sub
      ((isHomogeneous_X K 1).pow 6)
  · intro p hp
    have hH : p ∣ bolza K := (Dvd.intro _ rfl).trans hp
    have hder : ∀ i, p ∣ pderiv i (bolza K) := by
      intro i
      obtain ⟨q, hq⟩ := hp
      rw [hq]
      simp only [Derivation.leibniz, smul_eq_mul]
      exact ⟨p * pderiv i q + q * pderiv i p + q * pderiv i p, by ring⟩
    have h0 : pderiv 0 (bolza K) = C 5 * X 0 ^ 4 * X 1 := by
      simp [bolza, Derivation.leibniz, Derivation.leibniz_pow, pderiv_X]
      rw [show (C 5 : MvPolynomial (Fin 2) K) = 5 from map_ofNat C 5]
      ring
    have h1 : pderiv 1 (bolza K) = X 0 ^ 5 - C 6 * X 1 ^ 5 := by
      simp [bolza, Derivation.leibniz, Derivation.leibniz_pow, pderiv_X]
      exact (map_ofNat C 6).symm
    have hd0 := hder 0
    have hd1 := hder 1
    rw [h0] at hd0
    rw [h1] at hd1
    have hz : p ∣ X 1 ^ 6 := by
      have h2 : p ∣ X 0 ^ 5 * X 1 := by
        have h3 := hd0.mul_left (C (5⁻¹ : K) * X 0)
        have h4 : C (5⁻¹ : K) * X (0 : Fin 2) * (C 5 * X 0 ^ 4 * X 1) = X 0 ^ 5 * X 1 := by
          have : C (5⁻¹ : K) * C (5 : K) = (1 : MvPolynomial (Fin 2) K) := by
            rw [← C_mul, inv_mul_cancel₀ h5, C_1]
          linear_combination (X 0 ^ 5 * X 1) * this
        rwa [h4] at h3
      have h3 := dvd_sub h2 hH
      simpa [bolza] using h3
    obtain ⟨i, hi, hpi⟩ := (dvd_prime_pow (prime_X (K := K) (1 : Fin 2)) 6).1 hz
    rcases Nat.eq_zero_or_pos i with rfl | hi0
    · exact (associated_one_iff_isUnit.1 (by simpa using hpi))
    · exfalso
      have h2 : X 1 ∣ p := (dvd_pow_self _ hi0.ne').trans hpi.symm.dvd
      have h3 : X 1 ∣ (X 0 ^ 5 : MvPolynomial (Fin 2) K) := by
        have h4 := dvd_add (h2.trans hd1) ((dvd_pow_self (X (1 : Fin 2)) (by decide : 5 ≠ 0)).mul_left
          (C (6 : K)))
        simpa using h4
      have h4 := (prime_X (K := K) (1 : Fin 2)).dvd_of_dvd_pow h3
      rw [X_dvd_X] at h4
      simp at h4

/-- The curve `y² = x⁵ - 1` has the symmetry `x ↦ ζ x`, of order five. -/
theorem bolza_hasZ5Symmetry [IsAlgClosed K] (h5 : (5 : K) ≠ 0) : HasZ5Symmetry 2 (bolza K) := by
  -- a primitive fifth root of unity
  obtain ⟨ζ, hζ⟩ : ∃ ζ : K, ζ ^ 4 + ζ ^ 3 + ζ ^ 2 + ζ + 1 = 0 := by
    obtain ⟨ζ, hζ⟩ := IsAlgClosed.exists_root
      (Polynomial.X ^ 4 + Polynomial.X ^ 3 + Polynomial.X ^ 2 + Polynomial.X + 1 : Polynomial K)
      (by
        have : (Polynomial.X ^ 4 + Polynomial.X ^ 3 + Polynomial.X ^ 2 + Polynomial.X + 1 :
          Polynomial K).degree = 4 := by compute_degree!
        rw [this]; decide)
    exact ⟨ζ, by simpa [Polynomial.IsRoot.def] using hζ⟩
  have hζ5 : ζ ^ 5 = 1 := by linear_combination (ζ - 1) * hζ
  have hζ1 : ζ ≠ 1 := by
    rintro rfl
    exact h5 (by linear_combination hζ)
  have hζ0 : ζ ≠ 0 := by
    rintro rfl
    exact zero_ne_one (by linear_combination hζ5 : (0 : K) = 1)
  refine ⟨⟨ζ, 0, 0, 1, 1, by simpa using hζ0, isUnit_one, ?_⟩, ?_, ?_⟩
  · have hC : (C ζ : MvPolynomial (Fin 2) K) ^ 5 = 1 := by rw [← C_pow, hζ5, C_1]
    simp only [bolza, map_sub, map_mul, map_pow, subst_X0, subst_X1, map_zero, map_one]
    linear_combination (X 0 ^ 5 * X 1) * hC
  · refine ⟨1, isUnit_one, fun x z y => ?_⟩
    simp only [Function.iterate_succ, Function.iterate_zero, Function.comp_apply, id,
      CurveIso.act, Prod.mk.injEq]
    exact ⟨by linear_combination x * hζ5, by ring, by ring⟩
  · rintro ⟨l, -, h⟩
    have h1 := h 1 0 0
    have h2 := h 0 1 0
    simp only [CurveIso.act, Prod.mk.injEq] at h1 h2
    exact hζ1 (by linear_combination h1.1 - h2.2.1)

/-- Two monomials `x^j z^(6-j)`, `x^k z^(6-k)` scaled alike by `diag(s, t)`,
`s⁵ = t⁵`, `s ≠ t`, have `j ≡ k` modulo five. -/
theorem eq_of_scale {s t : K} (hs : s ≠ 0) (ht : t ≠ 0) (hst : s ≠ t) (h5 : s ^ 5 = t ^ 5)
    {j m : ℕ} (hm0 : m ≠ 0) (hm5 : m ≠ 5) (hm : j + m ≤ 6)
    (h : s ^ j * t ^ (6 - j) = s ^ (j + m) * t ^ (6 - (j + m))) : False := by
  have h1 : t ^ m = s ^ m := by
    have h2 : 6 - j = m + (6 - (j + m)) := by omega
    rw [h2, pow_add, pow_add] at h
    have h3 : s ^ j * t ^ (6 - (j + m)) ≠ 0 := mul_ne_zero (pow_ne_zero _ hs) (pow_ne_zero _ ht)
    exact mul_left_cancel₀ h3 (by linear_combination h)
  have hm6 : m ≤ 6 := by omega
  interval_cases m
  · exact hm0 rfl
  · exact hst (by linear_combination -h1)
  · have : t ^ 4 * (s - t) = 0 := by linear_combination h5 + (t ^ 2 + s ^ 2) * s * h1
    exact (mul_ne_zero (pow_ne_zero _ ht) (sub_ne_zero.2 hst)) this
  · have : s ^ 5 * (s - t) = 0 := by linear_combination -(t ^ 3 + s ^ 3) * h1 - t * h5
    exact (mul_ne_zero (pow_ne_zero _ hs) (sub_ne_zero.2 hst)) this
  · have : t ^ 4 * (s - t) = 0 := by linear_combination h5 + s * h1
    exact (mul_ne_zero (pow_ne_zero _ ht) (sub_ne_zero.2 hst)) this
  · exact hm5 rfl
  · have : s ^ 5 * (s - t) = 0 := by linear_combination -h1 - t * h5
    exact (mul_ne_zero (pow_ne_zero _ hs) (sub_ne_zero.2 hst)) this

/-- A symmetry of order five has a non-scalar substitution, whose fifth
iterate is a nonzero scalar.  A scalar substitution gives the identity or
`y ↦ -y`, whose order is one or two. -/
theorem nonscalar_of_order_five (h2 : (2 : K) ≠ 0) {g : ℕ} {F : MvPolynomial (Fin 2) K}
    (hF : IsCurve g F) (φ : CurveIso F F) (h5 : IsTrivial g φ.act^[5])
    (h1 : ¬ IsTrivial g φ.act) :
    ¬ (φ.b = 0 ∧ φ.c = 0 ∧ φ.a = φ.d) ∧ ∃ l : K, l ≠ 0 ∧ ∀ x y : K,
      (fun v : K × K => (φ.a * v.1 + φ.b * v.2, φ.c * v.1 + φ.d * v.2))^[5] (x, y) =
        (l * x, l * y) := by
  obtain ⟨l, hl, h⟩ := h5
  have hiter : ∀ (n : ℕ) (x z y : K), φ.act^[n] (x, z, y) =
      (((fun v : K × K => (φ.a * v.1 + φ.b * v.2, φ.c * v.1 + φ.d * v.2))^[n] (x, z)).1,
       ((fun v : K × K => (φ.a * v.1 + φ.b * v.2, φ.c * v.1 + φ.d * v.2))^[n] (x, z)).2,
       φ.e ^ n * y) := by
    intro n x z y
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih]
      simp only [CurveIso.act, Prod.mk.injEq, true_and]
      ring
  refine ⟨?_, l, hl.ne_zero, fun x y => ?_⟩
  · rintro ⟨hb, hc, had⟩
    have hd0 : φ.a ≠ 0 := by
      intro h0
      apply φ.det_unit.ne_zero
      rw [h0, hb]; ring
    have hsc : subst φ.a φ.b φ.c φ.d F = C (φ.a ^ (2 * g + 2)) * F := by
      rw [hb, hc, ← had]
      exact subst_scalar _ hF.homogeneous
    rw [φ.map_eq] at hsc
    have he : φ.e ^ 2 = (φ.a ^ (g + 1)) ^ 2 := by
      have h3 := C_injective (Fin 2) K (mul_right_cancel₀ hF.squarefree.ne_zero hsc)
      rw [h3]; ring
    rcases sq_eq_sq_iff_eq_or_eq_neg.1 he with he | he
    · refine h1 ⟨φ.a, hd0.isUnit, fun x z y => ?_⟩
      simp only [CurveIso.act, hb, hc, ← had, he, Prod.mk.injEq]
      exact ⟨by ring, by ring, trivial⟩
    · have h3 := h 1 0 1
      rw [hiter] at h3
      simp only [Function.iterate_succ, Function.iterate_zero, Function.comp_apply, id, hb, hc,
        Prod.mk.injEq] at h3
      have hl' : l = φ.a ^ 5 := by linear_combination -h3.1
      have h4 := h3.2.2
      rw [hl', he] at h4
      have h5 : (2 : K) * (φ.a ^ 5) ^ (g + 1) = 0 := by
        have h6 : (-φ.a ^ (g + 1)) ^ 5 = -(φ.a ^ 5) ^ (g + 1) := by ring
        rw [h6] at h4
        linear_combination -h4
      exact (mul_ne_zero h2 (pow_ne_zero _ (pow_ne_zero _ hd0))) h5
  · have h3 := h x y 0
    rw [hiter] at h3
    simp only [Prod.mk.injEq] at h3
    exact Prod.ext h3.1 h3.2.1

/-- **Uniqueness.**  Every curve of genus two with a faithful `ℤ₅`-symmetry
over the line is isomorphic to `y² = x⁵ - 1`. -/
theorem iso_bolza [IsAlgClosed K] (h2 : (2 : K) ≠ 0) (h5 : (5 : K) ≠ 0)
    {F : MvPolynomial (Fin 2) K} (hF : IsCurve 2 F) (hZ : HasZ5Symmetry 2 F) :
    Nonempty (CurveIso (bolza K) F) := by
  obtain ⟨φ, hφ5, hφ1⟩ := hZ
  obtain ⟨hns, l, hl, hpow⟩ := nonscalar_of_order_five h2 hF φ hφ5 hφ1
  obtain ⟨s, t, p, q, r, w, hst, hs5, ht5, hdet, e1, e2, e3, e4⟩ :=
    exists_diagonal h5 hl hns hpow
  have hs0 : s ≠ 0 := by rintro rfl; exact hl (by rw [← hs5]; ring)
  have ht0 : t ≠ 0 := by rintro rfl; exact hl (by rw [← ht5]; ring)
  -- the sextic in the eigenbasis
  obtain ⟨G, hG⟩ : ∃ G, G = subst p q r w F := ⟨_, rfl⟩
  have hGh : G.IsHomogeneous 6 := hG ▸ subst_isHomogeneous p q r w hF.homogeneous
  have hGs : Squarefree G := hG ▸ subst_squarefree hdet.isUnit hF.squarefree
  have hGe : subst s 0 0 t G = C (φ.e ^ 2) * G := by
    have h3 : subst p q r w (subst φ.a φ.b φ.c φ.d F) = subst s 0 0 t (subst p q r w F) := by
      rw [subst_subst, subst_subst, e1, e2, e3, e4]
      simp only [mul_zero, add_zero, zero_add]
    rw [hG, ← h3, φ.map_eq, map_mul, subst_C]
  obtain ⟨c, hc⟩ := exists_coeff hGh
  have hcoef : ∀ k ≤ 6, c k * (s ^ k * t ^ (6 - k)) = φ.e ^ 2 * c k := by
    refine coeff_unique ?_
    have h3 := hGe
    rw [hc, map_sum, Finset.mul_sum] at h3
    convert h3 using 1
    · refine Finset.sum_congr rfl fun k _ => ?_
      simp only [map_mul, map_pow, subst_C, subst_X0, subst_X1, map_zero, zero_mul, add_zero,
        zero_add, mul_pow]
      ring
    · refine Finset.sum_congr rfl fun k _ => ?_
      rw [C_mul]; ring
  have hpair : ∀ j m, m ≠ 0 → m ≠ 5 → j + m ≤ 6 → c j ≠ 0 → c (j + m) = 0 := by
    intro j m hm0 hm5 hm hj
    by_contra hk
    have h3 := mul_right_cancel₀ hj
      ((mul_comm _ _).trans (hcoef j (by omega)) : s ^ j * t ^ (6 - j) * c j = φ.e ^ 2 * c j)
    have h4 := mul_right_cancel₀ hk ((mul_comm _ _).trans (hcoef (j + m) hm) :
      s ^ (j + m) * t ^ (6 - (j + m)) * c (j + m) = φ.e ^ 2 * c (j + m))
    exact eq_of_scale hs0 ht0 hst (hs5.trans ht5.symm) hm0 hm5 hm (h3.trans h4.symm)
  have hG7 : G = C (c 0) * X 1 ^ 6 + C (c 1) * X 0 * X 1 ^ 5 + C (c 2) * X 0 ^ 2 * X 1 ^ 4 +
      C (c 3) * X 0 ^ 3 * X 1 ^ 3 + C (c 4) * X 0 ^ 4 * X 1 ^ 2 + C (c 5) * X 0 ^ 5 * X 1 +
      C (c 6) * X 0 ^ 6 := by
    rw [hc]; simp [Finset.sum_range_succ]
  refine iso_of_subst hdet.isUnit (hG ▸ ?_)
  by_cases h0 : c 0 = 0
  · -- exponents `1` and `6`
    have h1 : c 1 ≠ 0 := by
      intro h1
      refine not_isUnit_X (K := K) 0 (hGs (X 0) ⟨C (c 2) * X 1 ^ 4 + C (c 3) * X 0 * X 1 ^ 3 +
        C (c 4) * X 0 ^ 2 * X 1 ^ 2 + C (c 5) * X 0 ^ 3 * X 1 + C (c 6) * X 0 ^ 4, ?_⟩)
      rw [hG7, h0, h1, C_0]; ring
    have z2 := hpair 1 1 (by decide) (by decide) (by decide) h1
    have z3 := hpair 1 2 (by decide) (by decide) (by decide) h1
    have z4 := hpair 1 3 (by decide) (by decide) (by decide) h1
    have z5 := hpair 1 4 (by decide) (by decide) (by decide) h1
    norm_num at z2 z3 z4 z5
    have h6 : c 6 ≠ 0 := by
      intro h6
      refine not_isUnit_X (K := K) 1 (hGs (X 1) ⟨C (c 1) * X 0 * X 1 ^ 3, ?_⟩)
      rw [hG7, h0, z2, z3, z4, z5, h6, C_0]; ring
    obtain ⟨u, hu⟩ := IsAlgClosed.exists_pow_nat_eq (-(c 1) / c 6) (by decide : 0 < 5)
    obtain ⟨e, he⟩ := IsAlgClosed.exists_pow_nat_eq (-1 / c 6) (by decide : 0 < 2)
    have hu0 : u ≠ 0 := by
      rintro rfl
      exact (div_ne_zero (neg_ne_zero.2 h1) h6) (by rw [← hu]; ring)
    have he0 : e ≠ 0 := by
      rintro rfl
      exact (div_ne_zero (neg_ne_zero.2 one_ne_zero) h6) (by rw [← he]; ring)
    have hG' : G = C (c 1) * X 0 * X 1 ^ 5 + C (c 6) * X 0 ^ 6 := by
      rw [hG7, h0, z2, z3, z4, z5, C_0]; ring
    rw [hG']
    exact iso_of_exponents_one_six hu0.isUnit he0.isUnit (by rw [hu, he]; ring)
      (by rw [he, div_mul_cancel₀ _ h6])
  · -- exponents `0` and `5`
    have z1 := hpair 0 1 (by decide) (by decide) (by decide) h0
    have z2 := hpair 0 2 (by decide) (by decide) (by decide) h0
    have z3 := hpair 0 3 (by decide) (by decide) (by decide) h0
    have z4 := hpair 0 4 (by decide) (by decide) (by decide) h0
    have z6 := hpair 0 6 (by decide) (by decide) (by decide) h0
    norm_num at z1 z2 z3 z4 z6
    have h5' : c 5 ≠ 0 := by
      intro h5'
      refine not_isUnit_X (K := K) 1 (hGs (X 1) ⟨C (c 0) * X 1 ^ 4, ?_⟩)
      rw [hG7, z1, z2, z3, z4, z6, h5', C_0]; ring
    obtain ⟨u, hu⟩ := IsAlgClosed.exists_pow_nat_eq (-(c 5) / c 0) (by decide : 0 < 5)
    obtain ⟨e, he⟩ := IsAlgClosed.exists_pow_nat_eq (-1 / c 0) (by decide : 0 < 2)
    have hu0 : u ≠ 0 := by
      rintro rfl
      exact (div_ne_zero (neg_ne_zero.2 h5') h0) (by rw [← hu]; ring)
    have he0 : e ≠ 0 := by
      rintro rfl
      exact (div_ne_zero (neg_ne_zero.2 one_ne_zero) h0) (by rw [← he]; ring)
    have hG' : G = C (c 5) * X 0 ^ 5 * X 1 + C (c 0) * X 1 ^ 6 := by
      rw [hG7, z1, z2, z3, z4, z6, C_0]; ring
    rw [hG']
    exact iso_of_exponents_zero_five hu0.isUnit he0.isUnit (by rw [hu, he]; ring)
      (by rw [he, div_mul_cancel₀ _ h0])

/-- **Bolza's classification.**  Over an algebraically closed field of
characteristic not two or five: the least genus `g ≥ 2` of a hyperelliptic
curve with a faithful `ℤ₅`-symmetry commuting with the hyperelliptic
involution is two, and the curves of that genus with such a symmetry are
exactly those isomorphic to `y² = x⁵ - 1`. -/
theorem hyperelliptic_z5_classification [IsAlgClosed K] (h2 : (2 : K) ≠ 0) (h5 : (5 : K) ≠ 0) :
    IsLeast {g : ℕ | 2 ≤ g ∧ ∃ F : MvPolynomial (Fin 2) K, IsCurve g F ∧ HasZ5Symmetry g F} 2 ∧
    (IsCurve 2 (bolza K) ∧ HasZ5Symmetry 2 (bolza K)) ∧
    ∀ F : MvPolynomial (Fin 2) K, IsCurve 2 F → HasZ5Symmetry 2 F →
      Nonempty (CurveIso (bolza K) F) :=
  ⟨⟨⟨le_rfl, bolza K, bolza_isCurve h5, bolza_hasZ5Symmetry h5⟩, fun _ hg => hg.1⟩,
    ⟨bolza_isCurve h5, bolza_hasZ5Symmetry h5⟩, fun _ hF hZ => iso_bolza h2 h5 hF hZ⟩

end Classification

end BraidKnotOctonion.HyperellipticZ5
