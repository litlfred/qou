import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.ExistsConjBlock

/-!
# Cabling the KZ representation

`(m+1)(k+1)` strands in `m+1` blocks of `k+1`. Residues `Ω` on the strands that satisfy the 4T
relations and are permuted by `ρ` give a KZ representation of the braid group on all strands, and
the block residues `B(P,Q) = Σ_{i,j} Ω_{(P,i),(Q,j)}` give one of the braid group on `m+1` strands.

**`exists_conj_cable`**: if `κ Σ_{in-block x ≠ y} Ω_xy` is non-resonant, one unit `C` conjugates

* the block representation, `σ_j ↦ θ_B(σ_j)`, to the KZ representation of all strands evaluated at the
  braid `blockCrossing j` that carries block `j` past block `j+1`;
* for every block `a`, the KZ representation of the strands of block `a` to the KZ representation of
  all strands restricted to the crossings inside block `a`.

This is the fusion statement of the KZ equation: the monodromy for the residues of a tensor product of
modules `V^{⊗(k+1)}` placed at each point is the cabled monodromy for `V`. The second part carries
every element of the braid group algebra of one block, in particular the symmetriser that cuts out a
summand of `V^{⊗(k+1)}`, across the same `C`. Moreover `C` commutes with every operator that commutes with all
residues, such as the projectors onto the submodules of the factors `V`.

-- Ref: [kohno1987] Kohno, Ann. Inst. Fourier 37 (1987), §2.2.
-- Ref: [kassel1995] Kassel, *Quantum groups*, XIX.

Archimedean step: T3 `exists_conj_cable`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General QOU.KZ.FuchsianFormal QOU.MathlibExt.Braid QOU.HeckeTemperleyLieb.CableBraid

variable {m k : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
  {ρ : Equiv.Perm (Fin (m + 1) × Fin (k + 1)) →* A}
  {Ω : Fin (m + 1) × Fin (k + 1) → Fin (m + 1) × Fin (k + 1) → A}

/-- **Cabling the KZ representation.** -/
theorem exists_conj_cable [CompleteSpace A] (hΩ : PairFourT Ω) (hρ : Equivariant ρ Ω) (κ : ℂ)
    (hD : NonResonant (κ • clusterSum Prod.fst Ω)) :
    ∃ C : Aˣ,
      (∀ j : Fin m,
        kzBraidRepOf (m := len m k) (strands_fourT hΩ) κ (strands_equivariant hρ)
            (blockCrossing k j) =
          C * kzBraidRepOf (blockSum_fourT hΩ) κ (blockSum_equivariant hρ) (σ j) * C⁻¹) ∧
      (∀ (a : Fin (m + 1)) (i : Fin k),
        kzBraidRepOf (m := len m k) (strands_fourT hΩ) κ (strands_equivariant hρ) (inBlock a i) =
          C * kzBraidRepOf (innerRes_fourT hΩ a) κ (innerRes_equivariant hρ a) (σ i) * C⁻¹) ∧
      ∀ Y : A, (∀ x y, Commute Y (Ω x y)) → Commute Y (C : A) := by
  obtain ⟨C, h1, h2, h3⟩ := exists_conj_block hΩ hρ κ hD
  have hlift : IsPositiveLift (L := len m k)
      ((Units.coeHom A).comp
        (kzBraidRepOf (m := len m k) (strands_fourT hΩ) κ (strands_equivariant hρ)))
      (psiOf (m := len m k) (strandRep ρ) (strands Ω) κ) := fun j π hπ => by
    show ((kzBraidRepOf (m := len m k) (strands_fourT hΩ) κ (strands_equivariant hρ) (σ j) : Aˣ) :
      A) * _ = _
    rw [kzBraidRepOf_σ]
    exact gen_mul_psiOf (m := len m k) (strands_fourT hΩ) κ (strands_equivariant hρ) j π hπ
  have hu := isUnit_psiOf_one (m := len m k) (strandRep ρ) (strands_fourT hΩ) κ
  refine ⟨C, fun j => Units.ext (hu.mul_right_cancel ?_), fun a i =>
    Units.ext (hu.mul_right_cancel ?_), h3⟩
  · refine (map_cableC_mul hlift ((k + 1) * j) k k (blockCrossing_lt j) 1 ?_).trans ?_
    · intro x y _ h _ h'
      simp only [inv_one, Equiv.Perm.coe_one, id, Fin.lt_def]
      omega
    · rw [mul_one]
      refine (congrArg _ (braidPerm_blockCrossing j)).trans ((h1 j).trans ?_)
      simp only [Units.val_mul]
  · refine (map_gen_mul hlift (inBlock_lt a i) (π := 1) ?_).trans ?_
    · intro x y h h'
      simp only [inv_one, Equiv.Perm.coe_one, id, Fin.lt_def]
      omega
    · rw [mul_one]
      refine (congrArg _ (braidPerm_inBlock a i)).trans ((h2 a i).trans ?_)
      simp only [Units.val_mul]

end KZHolonomy.Cabling
