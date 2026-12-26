import CompactQuantumMetrics.OqSU2PeterWeylStar
import Mathlib.LinearAlgebra.Dual.Defs

/-!
# The Haar pairing on the Peter–Weyl pieces of `O_q(SU(2))` is perfect

Let `W_N` be the span of the matrix coefficients `D^n_ij` with `n < N` (`spinTrunc`).

* `wordFiltration_eq_pbwFiltration`: products of at most `n` generators span the same module as the
  ordered monomials of degree at most `n`, over any commutative ring and any unit `q`.
* `compactStar_mem_spinTrunc`: `W_N` is closed under the star, because the star reverses products and
  sends each generator to a multiple of a generator.
* `truncPairing_bijective`: `a ↦ h(a ·)` is an isomorphism of `W_N` with its dual module, over any
  commutative ring in which every `q^k − 1`, `k > 0`, is a unit. No order and no positivity is used: the
  matrix coefficients are orthogonal for `h(x* y)` and their squared lengths are units.
* `haarState_mul_star_self_pos`: over an ordered ring, `h(a a*) > 0` for `a ≠ 0`.
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqSU2

variable {R : Type*} [CommRing R] (q : Rˣ)

/-! ## The word filtration -/

/-- Multiplication by a generator raises the degree by at most one. -/
theorem gen_mul_mem_pbwFiltration {g : OqSU2 R q} (hg : g ∈ oqGenerators q) {n : ℕ} {x : OqSU2 R q}
    (hx : x ∈ pbwFiltration (R := R) q n) : g * x ∈ pbwFiltration (R := R) q (n + 1) := by
  have mA : ∀ {m b c : ℕ}, m + b + c ≤ n + 1 → monoA (R := R) q m b c ∈ pbwFiltration q (n + 1) :=
    fun {m b c} h => Submodule.subset_span ⟨_, by simpa [pbwDeg] using h, pbwMono_nat q m b c⟩
  have mD : ∀ {m b c : ℕ}, m + b + c ≤ n + 1 → monoD (R := R) q m b c ∈ pbwFiltration q (n + 1) :=
    fun {m b c} h => Submodule.subset_span ⟨_, by simpa [pbwDeg] using h, pbwMono_neg_nat q m b c⟩
  suffices h : pbwFiltration (R := R) q n ≤ (pbwFiltration q (n + 1)).comap (LinearMap.mulLeft R g) from
    h hx
  rw [pbwFiltration, Submodule.span_le]
  rintro _ ⟨⟨a, b, c⟩, hi, rfl⟩
  simp only [Set.mem_setOf_eq, pbwDeg] at hi
  change g * pbwMono q (a, b, c) ∈ pbwFiltration q (n + 1)
  rcases le_total 0 a with ha | ha
  · obtain ⟨m, rfl⟩ := Int.eq_ofNat_of_zero_le ha
    have hi' : m + b + c ≤ n := by simpa using hi
    rw [pbwMono_nat]
    rcases hg with rfl | rfl | rfl | rfl
    · rw [alpha_mul_monoA]; exact mA (by omega)
    · rw [beta_mul_monoA]; exact Submodule.smul_mem _ _ (mA (by omega))
    · rw [gamma_mul_monoA]; exact Submodule.smul_mem _ _ (mA (by omega))
    · rcases m with _ | m
      · rw [monoA_zero, ← monoD_zero, delta_mul_monoD]; exact mD (by omega)
      · obtain ⟨r, hr⟩ := delta_mul_alpha_pow_succ (R := R) q m
        rw [monoA, ← mul_assoc, hr, add_mul, smul_mul_assoc, mul_assoc, betaGamma_mul_monoY]
        exact Submodule.add_mem _ (mA (by omega)) (Submodule.smul_mem _ _ (mA (by omega)))
  · obtain ⟨m, hm⟩ := Int.eq_ofNat_of_zero_le (neg_nonneg.2 ha)
    obtain rfl : a = -(m : ℤ) := by omega
    have hi' : m + b + c ≤ n := by simpa using hi
    rw [pbwMono_neg_nat]
    rcases hg with rfl | rfl | rfl | rfl
    · rcases m with _ | m
      · rw [monoD_zero, ← monoA_zero, alpha_mul_monoA]; exact mA (by omega)
      · obtain ⟨r, hr⟩ := alpha_mul_delta_pow_succ (R := R) q m
        rw [monoD, ← mul_assoc, hr, add_mul, smul_mul_assoc, mul_assoc, betaGamma_mul_monoY]
        exact Submodule.add_mem _ (mD (by omega)) (Submodule.smul_mem _ _ (mD (by omega)))
    · rw [beta_mul_monoD]; exact Submodule.smul_mem _ _ (mD (by omega))
    · rw [gamma_mul_monoD]; exact Submodule.smul_mem _ _ (mD (by omega))
    · rw [delta_mul_monoD]; exact mD (by omega)

/-- **The word filtration is the PBW filtration**, for every `n`. -/
theorem wordFiltration_eq_pbwFiltration (n : ℕ) :
    wordFiltration q n = pbwFiltration (R := R) q n := by
  refine le_antisymm (Submodule.span_le.2 ?_) (Submodule.span_le.2 ?_)
  · rintro _ ⟨l, hl, hg, rfl⟩
    have key : ∀ l : List (OqSU2 R q), (∀ g ∈ l, g ∈ oqGenerators q) →
        l.prod ∈ pbwFiltration (R := R) q l.length := by
      intro l
      induction l with
      | nil => exact fun _ => Submodule.subset_span ⟨(0, 0, 0), by simp [pbwDeg], pbwMono_zero q⟩
      | cons g l ih =>
        intro h
        rw [List.prod_cons, List.length_cons]
        exact gen_mul_mem_pbwFiltration q (h g (by simp)) (ih fun x hx => h x (by simp [hx]))
    exact Submodule.span_mono (Set.image_mono fun _ hi => le_trans hi hl) (key l hg)
  · rintro _ ⟨⟨a, b, c⟩, hi, rfl⟩
    simp only [Set.mem_setOf_eq, pbwDeg] at hi
    have hx : pbwMono (R := R) q (a, b, c) =
        (List.replicate a.natAbs (if 0 ≤ a then α q else δ q) ++
          (List.replicate b (β q) ++ List.replicate c (γ q))).prod := by
      rw [List.prod_append, List.prod_append, List.prod_replicate, List.prod_replicate,
        List.prod_replicate, pbwMono]
      split_ifs with h
      · rw [monoA, monoY, show a.toNat = a.natAbs by omega]
      · rw [monoD, monoY, show (-a).toNat = a.natAbs by omega]
    refine Submodule.subset_span ⟨_, ?_, ?_, hx.symm⟩
    · simp only [List.length_append, List.length_replicate]; omega
    · intro g hg
      simp only [List.mem_append, List.mem_replicate] at hg
      rcases hg with ⟨-, rfl⟩ | ⟨-, rfl⟩ | ⟨-, rfl⟩
      · split_ifs <;> simp [oqGenerators]
      · simp [oqGenerators]
      · simp [oqGenerators]

/-- The typed quantum Peter–Weyl statement (dimension form) holds. -/
theorem quantumPeterWeylStatement : QuantumPeterWeylStatement R q := wordFiltration_eq_pbwFiltration q

/-- The star preserves the degree filtration. -/
theorem compactStar_mem_pbwFiltration {n : ℕ} {x : OqSU2 R q} (hx : x ∈ pbwFiltration (R := R) q n) :
    compactStar q x ∈ pbwFiltration (R := R) q n := by
  rw [← wordFiltration_eq_pbwFiltration] at hx ⊢
  suffices h : wordFiltration (R := R) q n ≤ (wordFiltration q n).comap (compactStar q) from h hx
  refine Submodule.span_le.2 ?_
  rintro _ ⟨l, hl, hg, rfl⟩
  have key : ∀ l : List (OqSU2 R q), (∀ g ∈ l, g ∈ oqGenerators q) →
      ∃ (r : R) (l' : List (OqSU2 R q)), l'.length = l.length ∧ (∀ g ∈ l', g ∈ oqGenerators q) ∧
        compactStar q l.prod = r • l'.prod := by
    intro l
    induction l with
    | nil => exact fun _ => ⟨1, [], rfl, by simp, by simp [compactStar_one]⟩
    | cons g l ih =>
      intro h
      obtain ⟨r, l', h1, h2, h3⟩ := ih fun x hx => h x (by simp [hx])
      obtain ⟨s, g', hg', hs⟩ : ∃ (s : R) (g' : OqSU2 R q), g' ∈ oqGenerators q ∧
          compactStar q g = s • g' := by
        rcases h g (by simp) with rfl | rfl | rfl | rfl
        · exact ⟨1, δ q, by simp [oqGenerators], by simp⟩
        · exact ⟨-q, γ q, by simp [oqGenerators], by simp⟩
        · exact ⟨-((q⁻¹ : Rˣ) : R), β q, by simp [oqGenerators], by simp⟩
        · exact ⟨1, α q, by simp [oqGenerators], by simp⟩
      refine ⟨r * s, l' ++ [g'], by simp [h1], fun x hx => ?_, ?_⟩
      · rcases List.mem_append.1 hx with hx | hx
        · exact h2 x hx
        · rw [List.mem_singleton.1 hx]; exact hg'
      · rw [List.prod_cons, compactStar_mul, h3, hs, smul_mul_smul_comm, List.prod_append,
          List.prod_singleton]
  obtain ⟨r, l', h1, h2, h3⟩ := key l hg
  change compactStar q l.prod ∈ wordFiltration q n
  rw [h3]
  exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨l', by omega, h2, rfl⟩)

namespace SpinCorep

open QOU.AlgebraicSubstrate QOU.FluidDynamics.HaarFieldInvarianceFull
open QOU.FluidDynamics.HaarCoproductInvariance

section Perfect

variable (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : R) ^ n - 1))

include hq

/-- **The Peter–Weyl pieces are closed under the star.** -/
theorem compactStar_mem_spinTrunc {N : ℕ} {x : OqSU2 R q} (hx : x ∈ spinTrunc (K := R) q N) :
    compactStar q x ∈ spinTrunc (K := R) q N := by
  rw [spinTrunc_eq_low q hq] at hx ⊢
  rcases N with _ | N
  · have h0 : low (K := R) q 0 = ⊥ := by simp [low]
    rw [h0, Submodule.mem_bot] at hx ⊢
    rw [hx, map_zero]
  · have h1 : low (K := R) q (N + 1) = pbwFiltration q N := by
      simp only [low, pbwFiltration, Nat.lt_succ_iff]
    rw [h1] at hx ⊢
    exact compactStar_mem_pbwFiltration q hx

theorem isUnit_sqLength (x : SpinIdx) : IsUnit (sqLength (K := R) q x) :=
  ((isUnit_norm q hq (Nat.lt_succ_iff.1 x.2.2.2)).mul
    (isUnit_norm q hq (Nat.lt_succ_iff.1 x.2.1.2)).ringInverse).mul
    ((q.isUnit.pow _).mul (qSqNum_isUnit_of_not_root q hq x.1).ringInverse)

omit hq in
/-- The Haar pairing `(a, b) ↦ h(ab)` on a Peter–Weyl piece, as a map to the dual module. -/
noncomputable def truncPairing (N : ℕ) :
    spinTrunc (K := R) q N →ₗ[R] Module.Dual R (spinTrunc (K := R) q N) :=
  ((LinearMap.mul R (OqSU2 R q)).compl₁₂ (Submodule.subtype _) (Submodule.subtype _)).compr₂ (haarState q)

omit hq in
theorem truncPairing_apply (N : ℕ) (a b : spinTrunc (K := R) q N) :
    truncPairing q N a b = haarState q ((a : OqSU2 R q) * b) := rfl

/-- **The Haar pairing on each Peter–Weyl piece is perfect.** -/
theorem truncPairing_bijective (N : ℕ) : Function.Bijective (truncPairing (R := R) q N) := by
  have hmem : ∀ x : SpinIdx, x.1 < N → spinBasis q hq x ∈ spinTrunc (K := R) q N := fun x hx => by
    rw [spinBasis_apply]
    exact spinCoeff_mem_spinTrunc q hx (Nat.lt_succ_iff.1 x.2.1.2) (Nat.lt_succ_iff.1 x.2.2.2)
  have hrepr : ∀ a ∈ spinTrunc (K := R) q N, ∀ x ∈ ((spinBasis q hq).repr a).support, x.1 < N := by
    intro a ha x hx
    have h1 : spinTrunc (K := R) q N = Submodule.span R (spinBasis q hq '' {x | x.1 < N}) := by
      rw [spinTrunc]
      congr 1
      exact Set.image_congr fun y _ => (spinBasis_apply q hq y).symm
    rw [h1, Module.Basis.mem_span_image] at ha
    exact ha hx
  constructor
  · refine (injective_iff_map_eq_zero _).2 fun a ha => Subtype.ext ?_
    have hs := compactStar_mem_spinTrunc q hq a.2
    have h0 : compactStar q (a : OqSU2 R q) = 0 := by
      refine (spinBasis q hq).ext_elem fun x => ?_
      rw [map_zero, Finsupp.zero_apply]
      by_contra hx
      have hxN := hrepr _ hs x (Finsupp.mem_support_iff.2 hx)
      have h1 := haarState_star_mul q hq (compactStar q (a : OqSU2 R q)) (spinBasis q hq x)
      rw [compactStar_involutive, Module.Basis.repr_self, Finsupp.sum_single_index (by simp),
        mul_one] at h1
      have h2 : haarState q ((a : OqSU2 R q) * spinBasis q hq x) = 0 :=
        LinearMap.congr_fun ha ⟨_, hmem x hxN⟩
      rw [h2] at h1
      exact hx ((isUnit_sqLength q hq x).mul_left_eq_zero.1 h1.symm)
    rw [← compactStar_involutive q (a : OqSU2 R q), h0, map_zero]; rfl
  · intro φ
    let c : SpinIdx → R := fun x =>
      if hx : x.1 < N then Ring.inverse (sqLength q x) * φ ⟨_, hmem x hx⟩ else 0
    let S : Finset SpinIdx := (Finset.range N).sigma fun _ => Finset.univ
    have hS : ∀ x : SpinIdx, x ∈ S ↔ x.1 < N := fun x => by simp [S]
    refine ⟨∑ x ∈ S.attach, c x.1 •
      ⟨_, compactStar_mem_spinTrunc q hq (hmem x.1 ((hS _).1 x.2))⟩, ?_⟩
    have hspan : ∀ b ∈ spinTrunc (K := R) q N, ∀ hb : b ∈ spinTrunc (K := R) q N,
        haarState q (∑ x ∈ S, c x • (compactStar q (spinBasis q hq x) * b)) = φ ⟨b, hb⟩ := by
      intro b hb0
      induction hb0 using Submodule.span_induction with
      | mem b h =>
        obtain ⟨y, hy, rfl⟩ := h
        intro hb
        have hy : y.1 < N := hy
        have e : spinFamily q y = spinBasis q hq y := (spinBasis_apply q hq y).symm
        simp only [e, map_sum, map_smul, haarState_star_spinBasis, smul_eq_mul, mul_ite, mul_zero]
        rw [Finset.sum_ite_eq', if_pos ((hS y).2 hy)]
        simp only [c, dif_pos hy]
        rw [mul_right_comm, Ring.inverse_mul_cancel _ (isUnit_sqLength q hq y), one_mul]
      | zero => intro hb; simp only [mul_zero, smul_zero, Finset.sum_const_zero, map_zero]
                exact (map_zero φ).symm
      | add x y hx hy ihx ihy =>
        intro hb
        simp only [mul_add, smul_add, Finset.sum_add_distrib, map_add]
        rw [ihx hx, ihy hy, ← map_add]; rfl
      | smul r x hx ih =>
        intro hb
        simp only [mul_smul_comm, smul_comm _ r, ← Finset.smul_sum, map_smul]
        rw [ih hx, ← map_smul]; rfl
    refine LinearMap.ext fun b => ?_
    rw [truncPairing_apply, ← hspan b b.2 b.2, ← Finset.sum_attach S]
    simp only [Submodule.coe_sum, Submodule.coe_smul, Finset.sum_mul, smul_mul_assoc]

end Perfect

/-- **Faithfulness**, with the star on the right: `h(a a*) > 0` for `a ≠ 0`. -/
theorem haarState_mul_star_self_pos [LinearOrder R] [IsStrictOrderedRing R]
    (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : R) ^ n - 1)) {a : OqSU2 R q} (ha : a ≠ 0) :
    0 < haarState q (a * compactStar q a) := by
  have h := haarState_star_mul_self_pos q hq (x := compactStar q a) fun h => ha <| by
    rw [← compactStar_involutive q a, h, map_zero]
  rwa [compactStar_involutive] at h

end SpinCorep

end QOU.AlgebraicSubstrate.OqSU2
