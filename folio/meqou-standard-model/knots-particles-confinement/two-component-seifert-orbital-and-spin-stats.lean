import QOU.BraidsAndKnots.TwoComponentSeifertOrbitalAndSpinStats

/-!
Sibling Lean file for
[`thm:two-component-seifert-orbital-and-spin-stats`](two-component-seifert-orbital-and-spin-stats.md).

Extends [`QOU.BraidsAndKnots.TwoComponentSeifertOrbitalAndSpinStats`](../../quantum-observable-universe/lean/QOU/BraidsAndKnots/TwoComponentSeifertOrbitalAndSpinStats.lean)
with:
1. Explicit connected disk-band Seifert cellular surface structure (`SeifertDiskBandComplex`)
   whose 1-skeleton homotopy Euler characteristic `χ = |disks| - |bands|` satisfies the bordered
   surface classification `χ = 2 - 2g - r` and `b₀ - b₁ + b₂ = χ` (`b₀ = 1, b₂ = 0` for `r ≥ 1`),
   deriving `g = ℓ` and `b₁ = 2ℓ + 1` from `|disks| = n + 2`, `|bands| = n + 2 + 2ℓ`, `r = 2`
   without baking `(c - s) / 2` into a standalone definition;
2. Inductive iterated `U_q(sl₂)` Clebsch–Gordan coupling (`IteratedClebschGordanSpin`) built step
   by step from `IsAdmissibleClebschGordan`, proving by induction that coupling `mMatter` spin-`1/2`
   strands (`twoJ = 1`) and any list of integer-spin gauge/curl bosons (`2 s_r`) forces
   `(-1 : R) ^ twoJ = (-1 : R) ^ mMatter` on every reachable summand;
3. Master four-item theorem `two_component_seifert_orbital_and_spin_stats_complete` conjoining all
   four items of `thm:two-component-seifert-orbital-and-spin-stats`.

-- Ref: [leitner2026] thm:two-component-seifert-orbital-and-spin-stats
-/

set_option autoImplicit false

open scoped BigOperators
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

/-- **Complete Four-Item Package (`thm:two-component-seifert-orbital-and-spin-stats`):**
Conjoins:
1. Two-cycle strand partition `{1} ⊔ {0, 2, …, n + 1}` (`r = 2`), unique fixed strand `1`,
   permutation sign `(-1)^n`, and full-twist permutation invariance `π(w_{n,ℓ}) = π(e_n)`;
2. Cellular Seifert disk-band derivation of `g = ℓ` and `b₁ = 2ℓ + 1`, shell sum `∑ (2ℓ + 1) = n²`
   (`2 ∑ = 2n²`), and electric-dipole selection rule `|c' - c| = 2 ↔ |g' - g| = 1` with parity flip;
3. `[CommRing R]` algebraic laws of `T_{γe}(q)` (`det = -1`, `tr = q - q⁻¹`, square discriminant,
   Hecke annihilator, and shell-amplitude recurrence);
4. Inductive `IsAdmissibleClebschGordan` derivation of `ε_{2π}(2j) = (-1)^{mMatter}` across
   matter–boson composites together with the integer fermion/boson species catalog. -/
theorem two_component_seifert_orbital_and_spin_stats_complete
    {R : Type*} [CommRing R] (q : Rˣ) (v₀ : Fin 2 → R) (k : ℕ)
    (n : ℕ) (hn : 1 ≤ n) (twists : List (Fin (n + 1))) (ℓ : ℕ) :
    ((∀ x : Fin (n + 2), braidPerm (n + 1) (levelWord n) x = x ↔ (x : ℕ) = 1) ∧
      (Disjoint (anchorOrbit n hn) (shellCycleOrbit n hn) ∧
        anchorOrbit n hn ∪ shellCycleOrbit n hn = Finset.univ ∧
        (anchorOrbit n hn).card = 1 ∧
        (shellCycleOrbit n hn).card = n + 1) ∧
      Equiv.Perm.sign (braidPerm (n + 1) (levelWord n)) = (-1 : ℤˣ) ^ n ∧
      braidPerm (n + 1) (decoratedOrbitalWord n twists) = braidPerm (n + 1) (levelWord n)) ∧
    ((∀ {D B : Type*} (surf : SeifertDiskBandComplex D B),
        surf.disks.card = n + 2 → surf.bands.card = n + 2 + 2 * ℓ → surf.boundaryComponents = 2 →
          surf.genus = ℓ ∧ surf.firstBetti = 2 * ℓ + 1) ∧
      (canonicalOrbitalSeifertComplex n ℓ).genus = ℓ ∧
      (canonicalOrbitalSeifertComplex n ℓ).firstBetti = 2 * ℓ + 1 ∧
      ((∑ j ∈ Finset.range n, (2 * j + 1)) = n ^ 2 ∧
        2 * (∑ j ∈ Finset.range n, (2 * j + 1)) = 2 * n ^ 2) ∧
      (∀ {s c c' : ℕ}, s ≤ c → s ≤ c' → (c - s) % 2 = 0 → (c' - s) % 2 = 0 →
        ((c' = c + 2 ∨ c = c' + 2) ↔
          (seifertGenus2Comp s c' = seifertGenus2Comp s c + 1 ∨
            seifertGenus2Comp s c = seifertGenus2Comp s c' + 1)) ∧
        ((c' = c + 2 ∨ c = c' + 2) →
          (-1 : ℤ) ^ seifertGenus2Comp s c' = -((-1 : ℤ) ^ seifertGenus2Comp s c)))) ∧
    (Matrix.det (photonElectronTransferMatrix q) = -1 ∧
      Matrix.trace (photonElectronTransferMatrix q) = (q : R) - ((q⁻¹ : Rˣ) : R) ∧
      ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 2 + 4 = ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 2 ∧
      (photonElectronTransferMatrix q - (q : R) • (1 : Matrix (Fin 2) (Fin 2) R)) *
          (photonElectronTransferMatrix q + ((q⁻¹ : Rˣ) : R) • (1 : Matrix (Fin 2) (Fin 2) R)) = 0 ∧
      shellAmplitude q v₀ (k + 2) =
        ((q : R) - ((q⁻¹ : Rˣ) : R)) * shellAmplitude q v₀ (k + 1) + shellAmplitude q v₀ k) ∧
    ((∀ (mMatter : ℕ) (bosonSpins : List ℕ) {twoJ : ℕ},
        IteratedClebschGordanSpin
          (List.replicate mMatter 1 ++ bosonSpins.map (2 * ·)) twoJ →
          ribbon2PiSign R twoJ = (-1 : R) ^ mMatter) ∧
      ((-1 : ℤ) ^ (3 : ℕ) = -1 ∧ (-1 : ℤ) ^ (9 : ℕ) = -1 ∧ (-1 : ℤ) ^ (27 : ℕ) = -1) ∧
      ((-1 : ℤ) ^ (0 : ℕ) = 1 ∧ (-1 : ℤ) ^ (6 : ℕ) = 1 ∧ (-1 : ℤ) ^ (12 : ℕ) = 1 ∧
        (-1 : ℤ) ^ (18 : ℕ) = 1 ∧ (-1 : ℤ) ^ (36 : ℕ) = 1)) := by
  have hpart := levelWord_two_orbit_partition hn
  have hmat := photonElectronTransferMatrix_algebraic_laws q v₀ k
  have hcat := spin_statistics_particle_catalog
  refine ⟨⟨levelWord_fixedPoint_iff hn, ⟨hpart.1, hpart.2.1, hpart.2.2.1, hpart.2.2.2.1⟩,
      sign_braidPerm_levelWord hn, braidPerm_decoratedOrbitalWord n twists⟩,
    ⟨fun surf hd hb hr => seifertDiskBandComplex_genus_and_betti_of_counts surf n ℓ hd hb hr,
      rfl, rfl, two_component_orbital_sum_eq_sq n,
      fun hc hc' he he' => dipole_skein_selection_rule hc hc' he he'⟩,
    ⟨hmat.1, hmat.2.1, hmat.2.2.1, hmat.2.2.2.2.1, hmat.2.2.2.2.2⟩,
    ⟨fun mM bs _ hit => iteratedClebschGordan_matter_boson_ribbon2PiSign mM bs hit,
      hcat.1, hcat.2⟩⟩

end QOU.BraidsAndKnots.TwoComponentSeifertOrbitalAndSpinStats
