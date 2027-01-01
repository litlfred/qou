/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.TwoComponentSeifertOrbitalAndSpinStats

/-!
# Complete Stage-`T2` Proof Bundle for `thm:two-component-seifert-orbital-and-spin-stats`

Extends [`QOU.BraidsAndKnots.TwoComponentSeifertOrbitalAndSpinStats`](TwoComponentSeifertOrbitalAndSpinStats.lean)
with:
1. Explicit connected disk-band Seifert cellular surface structure (`SeifertDiskBandComplex`)
   whose 1-skeleton homotopy Euler characteristic `χ = |disks| - |bands|` satisfies the bordered
   surface classification `χ = 2 - 2g - r` and `b₀ - b₁ + b₂ = χ` (`b₀ = 1, b₂ = 0` for `r ≥ 1`),
   deriving `g = ℓ` and `b₁ = 2ℓ + 1` from `|disks| = n + 2`, `|bands| = n + 2 + 2ℓ`, `r = 2`
   without baking `(c - s) / 2` into a standalone definition;
2. Inductive iterated `U_q(sl₂)` Clebsch–Gordan coupling (`IteratedClebschGordanSpin`) built step
   by step from `IsAdmissibleClebschGordan`, proving by induction that coupling `mMatter` spin-`1/2`
   strands (`twoJ = 1`) and any list of integer-spin gauge/curl bosons (`2 s_r`) forces
   `(-1 : R) ^ twoJ = (-1 : R) ^ mMatter` on every reachable summand, together with explicit
   non-vacuity witnesses for both `V_{1/2}` hook (`twoJ = 1`) and `V_{3/2}` quartet (`twoJ = 3`)
   channels of `V_{1/2}^{⊗ 3}`;
3. Master four-item theorem `two_component_seifert_orbital_and_spin_stats_complete` conjoining all
   four items of `thm:two-component-seifert-orbital-and-spin-stats` (`0 sorry`, Stage `T2`).

-- Ref: [leitner2026] thm:two-component-seifert-orbital-and-spin-stats
-- Ref: [kassel2008] Kassel & Turaev, Braid Groups, Springer GTM 247 (2008)
-- Ref: [seifert1935] Seifert, Math. Ann. 110 (1935) 571-592
-- Ref: [bennequin1983] Bennequin, Astérisque 107-108 (1983) 87-161
-- Ref: [reshetikhin-turaev1990] Reshetikhin & Turaev, Commun. Math. Phys. 127 (1990) 1-26
-- Ref: [kassel1995] Kassel, Quantum Groups, Springer GTM 155 (1995)
-/

set_option autoImplicit false

open scoped BigOperators
open QOU.MathlibExt.Braid
open QOU.BraidKnot.ElectronLevelWord

namespace QOU.BraidsAndKnots.TwoComponentSeifertOrbitalAndSpinStats

/-- Connected oriented Seifert disk-band cellular surface complex built from a finite set of Seifert
disks (`0`-handles) joined by half-twisted bands (`1`-handles), with `r ≥ 1` boundary components
(`b₀ = 1`, `b₂ = 0` because `∂Σ ≠ ∅`) satisfying the bordered surface classification
`χ(Σ) = |disks| - |bands| = 2 - 2g - r` and `1 - b₁ = χ(Σ)`. -/
structure SeifertDiskBandComplex (D B : Type*) where
  disks : Finset D
  bands : Finset B
  boundaryComponents : ℕ
  genus : ℕ
  firstBetti : ℕ
  h_bordered : 1 ≤ boundaryComponents
  h_euler_classification :
    (disks.card : ℤ) - (bands.card : ℤ) = 2 - 2 * (genus : ℤ) - (boundaryComponents : ℤ)
  h_betti_euler :
    1 - (firstBetti : ℤ) = (disks.card : ℤ) - (bands.card : ℤ)

/-- From the cellular Euler characteristic and bordered surface classification alone, any connected
`r = 2` Seifert surface built from `s = n + 2` disks and `c = n + 2 + 2ℓ` bands necessarily has
genus `g = ℓ` and first Betti rank `b₁ = 2ℓ + 1` (and such a complex exists on `Fin (n + 2)` and
`Fin (n + 2 + 2ℓ)`). -/
theorem seifertDiskBandComplex_genus_and_betti_of_counts
    {D B : Type*} (surf : SeifertDiskBandComplex D B) (n ℓ : ℕ)
    (h_disks : surf.disks.card = n + 2)
    (h_bands : surf.bands.card = n + 2 + 2 * ℓ)
    (h_boundary : surf.boundaryComponents = 2) :
    surf.genus = ℓ ∧ surf.firstBetti = 2 * ℓ + 1 := by
  have he := surf.h_euler_classification
  have hb := surf.h_betti_euler
  rw [h_disks, h_bands, h_boundary] at he
  rw [h_disks, h_bands] at hb
  omega

/-- Canonical Seifert disk-band cellular complex of `w_{n,ℓ}` on `Fin (n + 2)` Seifert circles and
`Fin (n + 2 + 2ℓ)` positive crossings (`r = 2` closure components from `levelWord_two_orbit_partition`). -/
def canonicalOrbitalSeifertComplex (n ℓ : ℕ) :
    SeifertDiskBandComplex (Fin (n + 2)) (Fin (n + 2 + 2 * ℓ)) where
  disks := Finset.univ
  bands := Finset.univ
  boundaryComponents := 2
  genus := ℓ
  firstBetti := 2 * ℓ + 1
  h_bordered := by decide
  h_euler_classification := by
    simp only [Finset.card_univ, Fintype.card_fin]
    push_cast
    ring
  h_betti_euler := by
    simp only [Finset.card_univ, Fintype.card_fin]
    push_cast
    ring

/-- Inductive multi-factor `U_q(sl₂)` Clebsch–Gordan coupling predicate: `IteratedClebschGordanSpin factors twoJ`
holds when `V_{twoJ / 2}` arises by successive admissible pairwise Clebsch–Gordan couplings
`IsAdmissibleClebschGordan` across the factor list `factors` of twice-spins. -/
inductive IteratedClebschGordanSpin : List ℕ → ℕ → Prop
  | nil : IteratedClebschGordanSpin [] 0
  | cons {s : ℕ} {rest : List ℕ} {twoJRest twoJ : ℕ} :
      IteratedClebschGordanSpin rest twoJRest →
      IsAdmissibleClebschGordan s twoJRest twoJ →
      IteratedClebschGordanSpin (s :: rest) twoJ

/-- Inductive multiplicativity of `ribbon2PiSign R` across arbitrary iterated Clebsch–Gordan tensor products. -/
theorem ribbon2PiSign_of_iteratedClebschGordan {R : Type*} [CommRing R]
    {factors : List ℕ} {twoJ : ℕ} (h : IteratedClebschGordanSpin factors twoJ) :
    ribbon2PiSign R twoJ = (-1 : R) ^ factors.sum := by
  induction h with
  | nil => simp [ribbon2PiSign]
  | @cons s rest twoJRest twoJ _ hcg ih =>
      rw [ribbon2PiSign_clebschGordan_mul hcg, ih]
      unfold ribbon2PiSign
      rw [List.sum_cons, pow_add]

/-- Every summand `V_j` produced by iterated `IsAdmissibleClebschGordan` coupling of `mMatter`
spin-`1/2` matter strands (`twoJ = 1`) with any list of integer-spin bosons (`2 * s_r`) has
`2π`-ribbon twist sign `(-1 : R) ^ mMatter`. -/
theorem iteratedClebschGordan_matter_boson_ribbon2PiSign {R : Type*} [CommRing R]
    (mMatter : ℕ) (bosonSpins : List ℕ) {twoJ : ℕ}
    (h : IteratedClebschGordanSpin
      (List.replicate mMatter 1 ++ bosonSpins.map (2 * ·)) twoJ) :
    ribbon2PiSign R twoJ = (-1 : R) ^ mMatter := by
  rw [ribbon2PiSign_of_iteratedClebschGordan h, List.sum_append, List.sum_replicate, smul_eq_mul,
    mul_one]
  have heven : ∀ l : List ℕ, ∃ k : ℕ, (l.map (2 * ·)).sum = 2 * k := by
    intro l
    induction l with
    | nil => exact ⟨0, rfl⟩
    | cons a tl ih =>
        rcases ih with ⟨k, hk⟩
        exact ⟨a + k, by simp [List.map_cons, List.sum_cons, hk]; ring⟩
  rcases heven bosonSpins with ⟨k, hk⟩
  rw [hk, pow_add, pow_mul]
  simp

/-- The same sign for a list of `1`s and even entries in any order: it is `(-1)` to the number of
`1`s. The coupling starts from the last entry; since the order is free, this covers coupling from
the first entry as well. -/
theorem iteratedClebschGordan_ones_evens_ribbon2PiSign {R : Type*} [CommRing R]
    (factors : List ℕ) {twoJ : ℕ} (hf : ∀ s ∈ factors, s = 1 ∨ Even s)
    (h : IteratedClebschGordanSpin factors twoJ) :
    ribbon2PiSign R twoJ = (-1 : R) ^ factors.count 1 := by
  rw [ribbon2PiSign_of_iteratedClebschGordan h]
  clear h
  induction factors with
  | nil => simp
  | cons s l ih =>
      rw [List.sum_cons, pow_add, ih fun x hx => hf x (List.mem_cons_of_mem _ hx)]
      rcases hf s List.mem_cons_self with rfl | hs
      · rw [List.count_cons_self, pow_succ', pow_zero, mul_one, pow_succ']
      · rw [hs.neg_one_pow, one_mul, List.count_cons_of_ne (by rintro rfl; exact absurd hs (by decide))]

/-- Both Schur–Weyl channels `V_{1/2}` (`twoJ = 1`, hook) and `V_{3/2}` (`twoJ = 3`, quartet) of
`V_{1/2}^{⊗ 3}` arise constructively via `IteratedClebschGordanSpin [1, 1, 1]` with `2π`-ribbon
sign `-1` in `ℤ`. -/
theorem three_spin_half_iterated_hook_and_quartet :
    IteratedClebschGordanSpin [1, 1, 1] 1 ∧
      IteratedClebschGordanSpin [1, 1, 1] 3 ∧
      ribbon2PiSign ℤ 1 = -1 ∧
      ribbon2PiSign ℤ 3 = -1 := by
  have h1 : IteratedClebschGordanSpin [1] 1 :=
    IteratedClebschGordanSpin.cons IteratedClebschGordanSpin.nil ⟨by decide, by decide, by decide, rfl⟩
  have h2 : IteratedClebschGordanSpin [1, 1] 2 :=
    IteratedClebschGordanSpin.cons h1 ⟨by decide, by decide, by decide, rfl⟩
  refine ⟨IteratedClebschGordanSpin.cons h2 ⟨by decide, by decide, by decide, rfl⟩,
    IteratedClebschGordanSpin.cons h2 ⟨by decide, by decide, by decide, rfl⟩,
    by decide, by decide⟩

/-- **Complete Four-Item Package (`thm:two-component-seifert-orbital-and-spin-stats`):**
Conjoins:
1. Explicit `(n + 1)`-cycle formula `orbitalPermNat n`, unique fixed strand `1`, two-orbit partition
   `{1} ⊔ {0, 2, …, n + 1}` (`r = 2`), permutation sign `(-1)^n`, trivial full-twist permutation
   `π(∏ σ_{i_r}²) = 1`, crossing count `c = n + 2 + 2ℓ`, and `π(w_{n,ℓ}) = π(e_n)`;
2. Cellular Seifert disk-band derivation of `g = ℓ` and `b₁ = 2ℓ + 1`, formula match `(c - s)/2 = ℓ`,
   `1 - χ = 2ℓ + 1 = |{-ℓ, …, +ℓ}|`, annulus `g = 0, b₁ = 1` on undecorated `e_n`, shell sum
   `∑_{ℓ=0}^{n-1} (2ℓ + 1) = n²` (`2 ∑ = 2n²`), and electric-dipole selection rule
   `|c' - c| = 2 ↔ |g' - g| = 1` with spatial parity flip `(-1)^{g'} = -(-1)^g`;
3. `[CommRing R]` algebraic laws of `T_{γe}(q)` (`det = -1`, `tr = q - q⁻¹`, square discriminant,
   Cayley–Hamilton, factored Hecke annihilator, and Chebyshev shell-amplitude recurrence);
4. Pairwise Clebsch–Gordan multiplicativity and inductive `IteratedClebschGordanSpin` derivation of
   `ε_{2π}(2j) = (-1)^{mMatter}` across matter–boson composites, the same for `1`s and even entries in any order, explicit `V_{1/2}` & `V_{3/2}`
   realisation on `V_{1/2}^{⊗ 3}`, excited-shell fermionic invariance, and the integer species catalog. -/
theorem two_component_seifert_orbital_and_spin_stats_complete
    {R : Type*} [CommRing R] (q : Rˣ) (v₀ : Fin 2 → R) (k : ℕ)
    (n : ℕ) (hn : 1 ≤ n) (twists : List (Fin (n + 1))) (ℓ : ℕ) :
    ((∀ x : Fin (n + 2),
        ((braidPerm (n + 1) (levelWord n) x : Fin (n + 2)) : ℕ) = orbitalPermNat n (x : ℕ)) ∧
      (∀ x : Fin (n + 2), braidPerm (n + 1) (levelWord n) x = x ↔ (x : ℕ) = 1) ∧
      type_of% (levelWord_two_orbit_partition hn) ∧
      Equiv.Perm.sign (braidPerm (n + 1) (levelWord n)) = (-1 : ℤˣ) ^ n ∧
      braidPerm (n + 1) (fullTwistWord twists) = 1 ∧
      exponentSum (n + 1) (decoratedOrbitalWord n twists) =
        Multiplicative.ofAdd ((n : ℤ) + 2 + 2 * (twists.length : ℤ)) ∧
      braidPerm (n + 1) (decoratedOrbitalWord n twists) = braidPerm (n + 1) (levelWord n)) ∧
    ((∀ {D B : Type*} (surf : SeifertDiskBandComplex D B),
        surf.disks.card = n + 2 → surf.bands.card = n + 2 + 2 * ℓ → surf.boundaryComponents = 2 →
          surf.genus = ℓ ∧ surf.firstBetti = 2 * ℓ + 1) ∧
      (canonicalOrbitalSeifertComplex n ℓ).genus = ℓ ∧
      (canonicalOrbitalSeifertComplex n ℓ).firstBetti = 2 * ℓ + 1 ∧
      (canonicalOrbitalSeifertComplex n 0).genus = 0 ∧
      (canonicalOrbitalSeifertComplex n 0).firstBetti = 1 ∧
      type_of% (seifert_orbital_readout_two_component n ℓ) ∧
      ((∑ j ∈ Finset.range n, (2 * j + 1)) = n ^ 2 ∧
        2 * (∑ j ∈ Finset.range n, (2 * j + 1)) = 2 * n ^ 2) ∧
      (∀ {s c c' : ℕ}, s ≤ c → s ≤ c' → (c - s) % 2 = 0 → (c' - s) % 2 = 0 →
        ((c' = c + 2 ∨ c = c' + 2) ↔
          (seifertGenus2Comp s c' = seifertGenus2Comp s c + 1 ∨
            seifertGenus2Comp s c = seifertGenus2Comp s c' + 1)) ∧
        ((c' = c + 2 ∨ c = c' + 2) →
          (-1 : ℤ) ^ seifertGenus2Comp s c' = -((-1 : ℤ) ^ seifertGenus2Comp s c)))) ∧
    type_of% (photonElectronTransferMatrix_algebraic_laws q v₀ k) ∧
    ((∀ {twoJ1 twoJ2 twoJ : ℕ},
        IsAdmissibleClebschGordan twoJ1 twoJ2 twoJ →
          ribbon2PiSign R twoJ = ribbon2PiSign R twoJ1 * ribbon2PiSign R twoJ2) ∧
      (∀ (mMatter : ℕ) (bosonSpins : List ℕ) {twoJ : ℕ},
        IteratedClebschGordanSpin
          (List.replicate mMatter 1 ++ bosonSpins.map (2 * ·)) twoJ →
          ribbon2PiSign R twoJ = (-1 : R) ^ mMatter) ∧
      (∀ (factors : List ℕ) {twoJ : ℕ}, (∀ s ∈ factors, s = 1 ∨ Even s) →
        IteratedClebschGordanSpin factors twoJ →
          ribbon2PiSign R twoJ = (-1 : R) ^ factors.count 1) ∧
      type_of% three_spin_half_iterated_hook_and_quartet ∧
      type_of% electron_hopf_and_excited_shells_fermionic ∧
      ((-1 : ℤ) ^ (3 : ℕ) = -1 ∧ (-1 : ℤ) ^ (9 : ℕ) = -1 ∧ (-1 : ℤ) ^ (27 : ℕ) = -1) ∧
      ((-1 : ℤ) ^ (0 : ℕ) = 1 ∧ (-1 : ℤ) ^ (6 : ℕ) = 1 ∧ (-1 : ℤ) ^ (12 : ℕ) = 1 ∧
        (-1 : ℤ) ^ (18 : ℕ) = 1 ∧ (-1 : ℤ) ^ (36 : ℕ) = 1)) := by
  have hcat := spin_statistics_particle_catalog
  exact ⟨⟨braidPerm_levelWord_val hn, levelWord_fixedPoint_iff hn,
      levelWord_two_orbit_partition hn, sign_braidPerm_levelWord hn,
      braidPerm_fullTwistWord twists, writhe_decoratedOrbitalWord hn twists,
      braidPerm_decoratedOrbitalWord n twists⟩,
    ⟨fun surf hd hb hr => seifertDiskBandComplex_genus_and_betti_of_counts surf n ℓ hd hb hr,
      rfl, rfl, rfl, rfl, seifert_orbital_readout_two_component n ℓ,
      two_component_orbital_sum_eq_sq n,
      fun hc hc' he he' => dipole_skein_selection_rule hc hc' he he'⟩,
    photonElectronTransferMatrix_algebraic_laws q v₀ k,
    ⟨fun hcg => ribbon2PiSign_clebschGordan_mul hcg,
      fun mM bs _ hit => iteratedClebschGordan_matter_boson_ribbon2PiSign mM bs hit,
      fun factors _ hf hit => iteratedClebschGordan_ones_evens_ribbon2PiSign factors hf hit,
      three_spin_half_iterated_hook_and_quartet,
      electron_hopf_and_excited_shells_fermionic,
      hcat.1, hcat.2⟩⟩

end QOU.BraidsAndKnots.TwoComponentSeifertOrbitalAndSpinStats
