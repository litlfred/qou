import MathlibExt.CrossingChainsRuns
import QOU.Transcendental.BraidsAndKnots.BraidVolume.Values

/-!
# A braid with one power of each generator has a closure of volume zero

Let `β` be a product of powers `σᵢ ^ k`, in any order, with at most one factor for each `i`. The
volume class of its closure is torsion (`smul_vol_runs_mem`), so over the reals the simplicial volume
is zero. In the geometric picture the closure is a connected sum of `(2, k)` torus links, together
with some split unknots; that picture is not used.

Archimedean step: T3 volume_runs

LaTeX label: `prop:short-smoothings-volume-zero`
-/

set_option autoImplicit false

noncomputable section

namespace QOU.LinkCarrier

open MathlibExt.CrossingChains MathlibExt.LinkVolumeClass MathlibExt.LinkVolume
open GromovNorm (l1 l1_nonneg)

/-- **One power of each generator: volume zero.** -/
theorem volume_runs (m : ℕ) (L : List (Fin m × ℤ)) (hL : (L.map Prod.fst).Nodup) :
    volume (close ⟨m, (L.map fun r => σ r.1 ^ r.2).prod⟩) = 0 := by
  let f : Fin m × ℤ → ℕ × Bool × ℕ := fun r => (r.1, decide (0 ≤ r.2), r.2.natAbs)
  have hlt : ∀ r ∈ L.map f, r.1 < m := by
    intro r hr
    obtain ⟨s, -, rfl⟩ := List.mem_map.1 hr
    exact s.1.2
  have hw : Valid m (runWord (L.map f)) := valid_runWord hlt
  have hnd : ((L.map f).map Prod.fst).Nodup := by
    have := hL.map Fin.val_injective
    rwa [List.map_map] at this ⊢
  have hspell : spell m (runWord (L.map f)) = (L.map fun r => σ r.1 ^ r.2).prod := by
    clear hL hlt hw hnd
    induction L with
    | nil => rfl
    | cons r L ih =>
      have h1 : runWord ((r :: L).map f) =
          List.replicate r.2.natAbs ((r.1 : ℕ), decide (0 ≤ r.2)) ++ runWord (L.map f) := by
        simp [runWord, f]
      have h2 : spell m (List.replicate r.2.natAbs ((r.1 : ℕ), decide (0 ≤ r.2))) = σ r.1 ^ r.2 := by
        rw [spell, List.map_replicate, List.prod_replicate, letter, dif_pos r.1.2]
        by_cases h : 0 ≤ r.2
        · rw [if_pos (decide_eq_true h), ← zpow_natCast, Int.natAbs_of_nonneg h]
        · rw [if_neg (by simpa using h), inv_pow, ← zpow_natCast, ← zpow_neg,
            Int.ofNat_natAbs_of_nonpos (by omega), neg_neg]
      rw [h1, spell_append, ih, h2, List.map_cons, List.prod_cons]
  have hc := actW_eq_self hw (col_closed m (runWord (L.map f)))
  have h := smul_vol_runs_mem (R := ℝ) (X := (mer m (runWord (L.map f))).Pts)
    (fun _ _ h => Subtype.ext h) m hlt hnd hc
    (col m (runWord (L.map f)) 0) (col m (runWord (L.map f)) 0)
  set n := ((L.map f).map fun r => max r.2.2 1).prod with hn
  have hn0 : n ≠ 0 := by
    rw [hn, Ne, List.prod_eq_zero_iff, List.mem_map]
    rintro ⟨r, -, hr⟩
    omega
  have h2 := Submodule.smul_mem _ (n : ℝ)⁻¹ h
  rw [← Nat.cast_smul_eq_nsmul ℝ, smul_smul, inv_mul_cancel₀ (Nat.cast_ne_zero.2 hn0), one_smul] at h2
  have hr : IsRep (R := ℝ) m (runWord (L.map f)) 0 := by
    rw [IsRep, zero_sub]
    exact Submodule.neg_mem _ h2
  rw [← hspell, volume_values.1 m _ hw]
  refine le_antisymm ?_ (Real.iInf_nonneg fun c => l1_nonneg _)
  exact (ciInf_le ⟨0, by rintro _ ⟨x, rfl⟩; exact l1_nonneg _⟩ ⟨0, hr⟩).trans (by simp [l1])

end QOU.LinkCarrier
