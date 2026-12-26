import QOU.Transcendental.MathlibExt.LinkVolume
import QOU.Transcendental.HyperbolicVolume.Ideal.IVolSymmetry
import QOU.Transcendental.HyperbolicVolume.Ideal.ParabolicFixedPoint

/-!
# The ideal volume of a parabolic representation bounds the simplicial volume from below

Archimedean step: T3 repVol_le_linkVol

Let `ρ` be a representation of the group of a closed braid in `SL₂(ℂ)` that sends the meridian of each
strand to a parabolic element. Each meridian then has one fixed point at infinity, so each crossing
gives four ideal tetrahedra. `repVol` is the sum of their signed volumes. It is at most `v₃` times the
simplicial volume `linkVol`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.LinkVolume

open MathlibExt.LinkVolumeClass MathlibExt.BraidBlocks QOU.HyperbolicVolume
open GromovNorm (l1 l1_nonneg)
open BlochWignerLobachevsky IdealTetrahedronConcavity QOU.Archimedean.FiveTermProof

/-- The sum of the signed volumes of the ideal tetrahedra at the crossings; `f` places the meridians
at infinity. -/
def repVol (B : Block) (f : (mer B.N B.w).Pts → Option ℂ) : ℝ :=
  Finsupp.linearCombination ℝ (fun s : Fin 4 → (mer B.N B.w).Pts => iVol (f ∘ s))
    (volChain ℝ B.N B.w)

/-- **The lower bound.** If `ρ` sends the meridians of the strands to parabolic elements, there is
exactly one way to place each meridian `y` at a fixed point of `ρ y`; it is equivariant, and the sum
of the signed ideal volumes over the crossings is at most `v₃` times the simplicial volume. -/
theorem repVol_le_linkVol (B : Block) (ρ : LinkGroup B.N B.w →* SL2)
    (hρ : ∀ k, (e00 (ent (ρ (x B.N B.w k))) + e11 (ent (ρ (x B.N B.w k)))) ^ 2 = 4 ∧
      ¬ (e01 (ent (ρ (x B.N B.w k))) = 0 ∧ e10 (ent (ρ (x B.N B.w k))) = 0)) :
    ∃! f : (mer B.N B.w).Pts → Option ℂ, (∀ y, smulB (ρ y.1) (f y) = f y) ∧
      (∀ g y, f (g • y) = smulB (ρ g) (f y)) ∧ |repVol B f| ≤ blochD ωReg * linkVol B := by
  -- each meridian has exactly one fixed point
  have hfix : ∀ y : (mer B.N B.w).Pts, ∃! b : Option ℂ, smulB (ρ y.1) b = b := by
    rintro ⟨_, k, g, rfl⟩
    obtain ⟨b, hb, hu⟩ := existsUnique_smulB_eq_self _ (hρ k).1 (hρ k).2
    refine ⟨smulB (ρ g) b, ?_, fun b' hb' => ?_⟩
    · show smulB (ρ (g * _ * g⁻¹)) _ = _
      rw [← smulB_mul, ← map_mul, inv_mul_cancel_right, map_mul, smulB_mul]
      exact congrArg _ hb
    · have h1 : smulB (ρ g⁻¹) b' = b := by
        refine hu _ ?_
        show smulB (ρ (x B.N B.w k)) (smulB (ρ g⁻¹) b') = smulB (ρ g⁻¹) b'
        conv_rhs => rw [← (show smulB (ρ (g * x B.N B.w k * g⁻¹)) b' = b' from hb')]
        rw [← smulB_mul, ← smulB_mul, ← map_mul, ← map_mul]
        congr 2; group
      rw [← h1, ← smulB_mul, ← map_mul, mul_inv_cancel, map_one, smulB_one]
  choose f hf hu using hfix
  have heq : ∀ g y, f (g • y) = smulB (ρ g) (f y) := by
    intro g y
    refine (hu _ _ ?_).symm
    show smulB (ρ (g * y.1 * g⁻¹)) (smulB (ρ g) (f y)) = _
    rw [← smulB_mul, ← map_mul, inv_mul_cancel_right, map_mul, smulB_mul]
    exact congrArg _ (hf y)
  refine ⟨f, ⟨hf, heq, ?_⟩, fun f' h' => funext fun y => hu y _ (h'.1 y)⟩
  haveI : Nonempty {c : OrbitChains.C ℝ (mer B.N B.w).Pts 4 // IsRep B.N B.w c} :=
    ⟨⟨volChain ℝ B.N B.w, by rw [IsRep, sub_self]; exact Submodule.zero_mem _⟩⟩
  rw [linkVol, Real.mul_iInf_of_nonneg ((abs_nonneg _).trans (iVol_symmetry fun _ => none).2.2.2)]
  refine le_ciInf fun c => ?_
  refine OrbitChains.abs_pairing_le (G := LinkGroup B.N B.w)
    (fun s : Fin 4 → (mer B.N B.w).Pts => iVol (f ∘ s)) (fun s hs => ?_) (fun g s => ?_)
    (fun s π => (iVol_symmetry (f ∘ s)).2.2.1 π) (fun s => sum_iVol_faces (f ∘ s))
    (fun s => (iVol_symmetry (f ∘ s)).2.2.2) c.2
  · exact (iVol_symmetry (f ∘ s)).1 fun h => hs h.of_comp
  · have : f ∘ (g • s) = smulB (ρ g) ∘ (f ∘ s) := funext fun i => heq g (s i)
    show iVol (f ∘ (g • s)) = iVol (f ∘ s)
    rw [this]; exact (iVol_symmetry (f ∘ s)).2.1 (ρ g)

end MathlibExt.LinkVolume
