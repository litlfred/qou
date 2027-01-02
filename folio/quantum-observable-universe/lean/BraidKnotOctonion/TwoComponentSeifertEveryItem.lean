import BraidKnotOctonion.ElectronShellSurface
import BraidKnotOctonion.SpinTensorParity
import QOU.BraidsAndKnots.TwoComponentSeifertOrbitalAndSpinStatsComplete

/-!
# Links with two components from decorated braids, every item

`two_component_seifert_every_item`: the closed braids, their Seifert surfaces, the transfer matrix and the signs of the twists.
-/

set_option autoImplicit false

open QOU.MathlibExt.Braid QOU.BraidKnot.ElectronLevelWord

namespace QOU.BraidsAndKnots.TwoComponentSeifertOrbitalAndSpinStats

open QOU.BraidKnot QOU.LinkCarrier QOU.Knot.BraidClosure QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid
open QOU.BraidKnotOctonion.ElectronShellSurface

/-- **`thm:two-component-seifert-orbital-and-spin-stats`, every item, for the closed braids and their Seifert surfaces.**
Let `n ≥ 1`, let `t` be a list of `ℓ` generators and let `w = decorated n t` be the word `e_n` followed by the pairs `σ_i σ_i`, `i ∈ t`.
1. `w` has `n + 2 + 2 ℓ` letters and the permutation of `e_n`, which fixes the strand `1` and moves the others in one cycle of length
   `n + 1`, of sign `(-1)^n`. The closed braid has two components.
2. Its Seifert surface is connected with `χ = -2 ℓ`, genus `ℓ` and first homology of rank `2 ℓ + 1` over every domain; `Σ (2 ℓ + 1) = n²`
   over `ℓ < n`. For two positive words on the same strands with two components, the numbers of letters differ by two exactly when
   the genera differ by one, and then `(-1)^g` changes its sign.
3. The identities of the transfer matrix over a commutative ring.
4. The sign of the `2π` twist of every spin allowed by the coupling rule for spinors and integer spins, and, over a domain in which `q` is
   not a root of unity, of every spin module that occurs in the tensor product of the modules. -/
theorem two_component_seifert_every_item {R : Type*} [CommRing R] (q : Rˣ) (v₀ : Fin 2 → R) (k : ℕ)
    (n : ℕ) (hn : 1 ≤ n) (t : List (Fin (n + 1))) :
    ((decorated n t).length = n + 2 + 2 * t.length ∧
      ((decorated n t).map QOU.MathlibExt.Braid.σ).prod = decoratedOrbitalWord n t ∧
      closurePerm (word (decorated n t)) = braidPerm (n + 1) (levelWord n) ∧
      (braidPerm (n + 1) (levelWord n)).IsCycle ∧
      (braidPerm (n + 1) (levelWord n)).support = Finset.univ.erase 1 ∧
      (∀ x : Fin (n + 2), (braidPerm (n + 1) (levelWord n) x).val =
        if x.val = 1 then 1 else if x.val = 0 then 2 else if x.val = n + 1 then 0 else x.val + 1) ∧
      Equiv.Perm.sign (braidPerm (n + 1) (levelWord n)) = (-1 : ℤˣ) ^ n ∧
      (closureLink (word (decorated n t))).k = 2) ∧
    ((braidSurface (word (decorated n t))).Connected ∧
      (braidSurface (word (decorated n t))).euler = -2 * t.length ∧
      (braidSurface (word (decorated n t))).HasGenus t.length ∧
      seifertGenus (closureLink (word (decorated n t))) = t.length ∧
      (∃ o, (braidSurface (word (decorated n t))).IsOrientation o) ∧
      (∀ (K : Type) [CommRing K] [IsDomain K] (o : (braidSurface (word (decorated n t))).edges → _)
        (ho : (braidSurface (word (decorated n t))).IsOrientation o),
        Module.finrank K (SeifertSurface.H₁ K ho) = 2 * t.length + 1) ∧
      (Finset.Icc (-(t.length : ℤ)) t.length).card = 2 * t.length + 1 ∧
      ((∑ j ∈ Finset.range n, (2 * j + 1)) = n ^ 2 ∧ 2 * (∑ j ∈ Finset.range n, (2 * j + 1)) = 2 * n ^ 2) ∧
      ∀ (m : ℕ) (u v : List (Fin m)), (∀ i, i ∈ u) → (∀ i, i ∈ v) →
        (closureLink (word u)).k = 2 → (closureLink (word v)).k = 2 →
        ((v.length = u.length + 2 ∨ u.length = v.length + 2) ↔
          (seifertGenus (closureLink (word v)) = seifertGenus (closureLink (word u)) + 1 ∨
            seifertGenus (closureLink (word u)) = seifertGenus (closureLink (word v)) + 1)) ∧
        ((v.length = u.length + 2 ∨ u.length = v.length + 2) →
          (-1 : ℤ) ^ seifertGenus (closureLink (word v)) = -(-1) ^ seifertGenus (closureLink (word u)))) ∧
    ((photonElectronTransferMatrix q).det = -1 ∧
      (photonElectronTransferMatrix q).trace = (q : R) - ((q⁻¹ : Rˣ) : R) ∧
      ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 2 + 4 = ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ 2 ∧
      (photonElectronTransferMatrix q - (q : R) • 1) *
          (photonElectronTransferMatrix q + ((q⁻¹ : Rˣ) : R) • 1) = 0 ∧
      shellAmplitude q v₀ (k + 2) =
        ((q : R) - ((q⁻¹ : Rˣ) : R)) * shellAmplitude q v₀ (k + 1) + shellAmplitude q v₀ k) ∧
    ((∀ (mMatter : ℕ) (bosonSpins : List ℕ) {twoJ : ℕ},
        IteratedClebschGordanSpin
          (List.replicate mMatter 1 ++ bosonSpins.map (2 * ·)) twoJ →
          ribbon2PiSign R twoJ = (-1 : R) ^ mMatter) ∧
      (IsDomain R → (∀ m : ℤ, q ^ m = 1 → m = 0) → ∀ (mMatter : ℕ) (bosonSpins : List ℕ) (twoJ : ℕ),
        BraidKnotOctonion.SpinTensorParity.Occurs q (List.replicate mMatter 1 ++ bosonSpins.map (2 * ·)) twoJ →
          ribbon2PiSign R twoJ = (-1 : R) ^ mMatter) ∧
      ((-1 : ℤ) ^ (3 : ℕ) = -1 ∧ (-1 : ℤ) ^ (9 : ℕ) = -1 ∧ (-1 : ℤ) ^ (27 : ℕ) = -1) ∧
      ((-1 : ℤ) ^ (0 : ℕ) = 1 ∧ (-1 : ℤ) ^ (6 : ℕ) = 1 ∧ (-1 : ℤ) ^ (12 : ℕ) = 1 ∧
        (-1 : ℤ) ^ (18 : ℕ) = 1 ∧ (-1 : ℤ) ^ (36 : ℕ) = 1)) := by
  obtain ⟨h, hs⟩ := shell_surface_every_item
  obtain ⟨⟨a1, a2, a3, a4, a5, a6, a7⟩, b1, b2, b3, b4, b5, b6⟩ := h n hn t
  obtain ⟨⟨-, -, -, c, -⟩, ⟨-, -, -, -, -, -, d, -⟩,
    ⟨p1, p2, p3, -, p5, p6⟩, -, h4, -, -, -, h5⟩ := two_component_seifert_orbital_and_spin_stats_complete.{_, 0, 0} q v₀ k n hn t t.length
  refine ⟨⟨a1, a2, a3, a4, a5, a6, c, a7⟩, ⟨b1, b2, b3, b4, b5, b6, ?_, d, hs⟩, ⟨p1, p2, p3, p5, p6⟩, h4,
    fun _ hq m bosons _ hj => BraidKnotOctonion.SpinTensorParity.twist_sign hq m bosons hj, h5⟩
  rw [Int.card_Icc]
  omega

end QOU.BraidsAndKnots.TwoComponentSeifertOrbitalAndSpinStats
