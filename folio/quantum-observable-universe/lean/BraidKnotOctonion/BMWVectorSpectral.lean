import BraidKnotOctonion.BMWBaxterization
import BraidKnotOctonion.BMWVectorFamily

/-!
# The trigonometric R-matrix of a vector family

`rSpectral ε d s x` is the R-matrix with spectral parameter `x` of the vector representation of
`so(N)` (`ε = 1`) or `sp(N)` (`ε = -1`), with `q = s²`:

`Ř(x) = (x - 1)(x Ř - q^{2ε - N} Ř⁻¹) + (q - q⁻¹)(1 - q^{2ε - N}) x`.

It is quadratic in `x` with leading coefficient `Ř = rMat q q⁻¹ (d s)` (`rSpectral_eq`), and on any
number of strands it satisfies the braid relation with spectral parameter
(`IsVectorFamily.spectral_braid`). So `Ř` is `lim x⁻² Ř(x)` for `x → ∞`, the `T(q)` of Kohno's
Theorem 1.2.8.

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987), eq. (1.2.7)

## Base ring (§7c)

Any commutative ring.
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.BMWTensor

open TensorProduct HeckeTemperleyLieb.YangBaxterBraidAction PairExtension RMatrixBraid Equiv

universe u

variable {K : Type u} [CommRing K] {N : ℕ}

/-- `Ř(x) = (x - 1)(x Ř - q^{2ε - N} Ř⁻¹) + (q - q⁻¹)(1 - q^{2ε - N}) x`, `q = s²`. -/
noncomputable def rSpectral (ε : ℤˣ) (d : Kˣ → Fin N → Kˣ) (s : Kˣ) (x : K) :
    Module.End K ((Fin N → K) ⊗[K] (Fin N → K)) :=
  spectral ((s ^ 2 : Kˣ).1 - ((s ^ 2)⁻¹ : Kˣ).1) (((s ^ 2) ^ (2 * (ε : ℤ) - N) : Kˣ) : K)
    (rMat (s ^ 2 : Kˣ).1 ((s ^ 2)⁻¹ : Kˣ).1 (d s)) (capCup (cupT (d s)) (capT (d s))) x

/-- **`Ř(x)` is quadratic in `x` with leading coefficient `Ř`.** -/
theorem rSpectral_eq (ε : ℤˣ) (d : Kˣ → Fin N → Kˣ) (s : Kˣ) :
    ∃ R₁ R₀ : Module.End K ((Fin N → K) ⊗[K] (Fin N → K)), ∀ x, rSpectral ε d s x =
      x ^ 2 • rMat (s ^ 2 : Kˣ).1 ((s ^ 2)⁻¹ : Kˣ).1 (d s) + x • R₁ + R₀ :=
  ⟨_, _, fun x => spectral_eq _ _ _ _ x⟩

/-- **The braid relation with spectral parameter**, on the strands `j`, `j + 1`, `j + 2`. -/
theorem IsVectorFamily.spectral_braid {ε : ℤˣ} {d : Kˣ → Fin N → Kˣ} (h : IsVectorFamily ε d)
    (u : Kˣ) (x y : K) {n : ℕ} {i j : Fin (n + 1)} (hij : (i : ℕ) + 1 = j) :
    strand (rSpectral ε d u x) n i * strand (rSpectral ε d u (x * y)) n j *
        strand (rSpectral ε d u y) n i =
      strand (rSpectral ε d u y) n j * strand (rSpectral ε d u (x * y)) n i *
        strand (rSpectral ε d u x) n j := by
  have hB := isBMWRep (h.bmw u) n
  have hs (i : ℕ) (x : K) : strand (rSpectral ε d u x) n i =
      spectral ((u ^ 2 : Kˣ).1 - ((u ^ 2)⁻¹ : Kˣ).1) (((u ^ 2) ^ (2 * (ε : ℤ) - N) : Kˣ) : K)
        (strand (rMat (u ^ 2 : Kˣ).1 ((u ^ 2)⁻¹ : Kˣ).1 (d u)) n i)
        (strand (capCup (cupT (d u)) (capT (d u))) n i) x := by
    obtain ⟨φ, hφ⟩ := exists_strandHom (K := K) (V := Fin N → K) n i
    rw [← hφ, ← hφ, ← hφ, rSpectral, spectral, spectral]
    simp only [map_add, map_sub, map_smul, map_one]
  have hr : ((rUnit ε N u : Kˣ) : K) * ((rUnit ε N u)⁻¹ : Kˣ) = 1 := Units.mul_inv _
  have loop : ((u ^ 2 : Kˣ).1 - ((u ^ 2)⁻¹ : Kˣ).1) * capT (d u) (cupT (d u)) =
      (u ^ 2 : Kˣ).1 - ((u ^ 2)⁻¹ : Kˣ).1 + ((rUnit ε N u)⁻¹ : Kˣ).1 - (rUnit ε N u).1 :=
    (h.bmw u).loop
  -- `q^{2ε - N} = r ρ` with `ρ = ε q^ε`
  have hρ : ∃ ρ : Kˣ, (u ^ 2 : Kˣ).1 - ((u ^ 2)⁻¹ : Kˣ).1 = (ρ : K) - (ρ⁻¹ : Kˣ) ∧
      (u ^ 2) ^ (2 * (ε : ℤ) - N) = rUnit ε N u * ρ := by
    refine ⟨sgn K ε * (u ^ 2) ^ (ε : ℤ), ?_, ?_⟩
    · rcases Int.units_eq_one_or ε with rfl | rfl
      · rw [sgn_one, one_mul, Units.val_one, zpow_one]
      · have e1 : sgn K (-1) = -1 := Units.ext (by simp)
        rw [e1, Units.val_neg, Units.val_one, zpow_neg, zpow_one, neg_one_mul, inv_neg, inv_inv,
          Units.val_neg, Units.val_neg]
        ring
    · rw [rUnit, mul_mul_mul_comm, sgn_mul_self, one_mul, ← zpow_add]
      congr 1; ring
  obtain ⟨ρ, hz, hq⟩ := hρ
  simp only [hs, hq, Units.val_mul]
  exact hB.spectral_braid hz (Units.mul_inv _) hr loop hij x y

end QOU.KohnoBCD.BMWTensor
