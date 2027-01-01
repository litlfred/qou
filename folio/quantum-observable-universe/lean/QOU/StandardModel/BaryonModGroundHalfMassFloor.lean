import QOU.StandardModel.BaryonNumberSuperselection

/-!
# The proton is lowest in its baryon residue class, from a floor per baryon

`BaryonNumberModSuperselection n` asks that the proton be the lowest state with `B ≡ 1 (mod n)`.
Earlier proofs take a floor `|B| m - b ≤ E` with one ceiling `b ≤ (n - 2) m` for the total binding
of every state. Total binding grows with `|B|`, so a fixed ceiling fails for large `|B|`.

Here the floor is per baryon: `|B| m ≤ (n - 1) E`. For `n = 3` it says that a state with at least
two baryons or antibaryons weighs at least half a proton mass for each of them.

* `floor_of_total_binding`: the earlier floor implies this one, so the hypothesis is weaker.
* `baryonMod_of_floor`: the floor, the proton lowest at `B = 1`, and steps of `n` in `B` on the
  allowed channels give `BaryonNumberModSuperselection n`.

-- Ref: [leitner2026] conj:baryon-number-superselection
-/

set_option autoImplicit false

namespace QOU.StandardModel.BaryonSector

/-- An integer `b ≡ 1 (mod n)` other than `1` has `n - 1 ≤ |b|`. -/
theorem sub_one_le_abs_of_modEq {n b : ℤ} (hb : b ≡ 1 [ZMOD n]) (h1 : b ≠ 1) :
    n - 1 ≤ |b| := by
  have hd : n ∣ b - 1 := (Int.modEq_iff_dvd.1 hb.symm)
  have hle : n ≤ |b - 1| := Int.le_of_dvd (abs_pos.2 (sub_ne_zero.2 h1)) ((dvd_abs _ _).2 hd)
  have htri : |b - 1| ≤ |b| + 1 := by simpa using abs_sub b 1
  omega

variable {ι R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **The per-baryon floor is weaker than a ceiling on total binding.** -/
theorem floor_of_total_binding {n B : ℤ} {m b E : R} (hn : 2 ≤ n) (hm : 0 ≤ m)
    (hb : b ≤ ((n - 2 : ℤ) : R) * m) (hB : n - 1 ≤ |B|)
    (hE : ((|B| : ℤ) : R) * m - b ≤ E) :
    ((|B| : ℤ) : R) * m ≤ ((n - 1 : ℤ) : R) * E := by
  have h0 : (0 : ℤ) ≤ (n - 2) * (|B| - (n - 1)) :=
    mul_nonneg (by omega) (by omega)
  have h0' : (0 : R) ≤ (((n - 2) * (|B| - (n - 1)) : ℤ) : R) * m :=
    mul_nonneg (by exact_mod_cast h0) hm
  have hn1 : (0 : R) ≤ ((n - 1 : ℤ) : R) := by exact_mod_cast (by omega : (0 : ℤ) ≤ n - 1)
  have hE' : ((|B| : ℤ) : R) * m - ((n - 2 : ℤ) : R) * m ≤ E := by linarith
  have h2 := mul_le_mul_of_nonneg_left hE' hn1
  push_cast at h0' h2 ⊢
  linarith

/-- **The proton is lowest in its residue class.** -/
theorem baryonMod_of_floor {n : ℤ} (hn : 2 ≤ n) (B : ι → ℤ) (E : ι → R) (p : ι)
    (allowed : ι → Prop) (hp : B p = 1) (hE : 0 ≤ E p)
    (hstep : ∀ i, allowed i → ∃ k : ℤ, B i = B p + n * k)
    (hone : ∀ i, B i = 1 → E p ≤ E i)
    (hfloor : ∀ i, n - 1 ≤ |B i| → ((|B i| : ℤ) : R) * E p ≤ ((n - 1 : ℤ) : R) * E i) :
    BaryonNumberModSuperselection n B E p allowed where
  proton_baryon := hp
  superselection i hi := by
    obtain ⟨k, hk⟩ := hstep i hi
    rw [hk]
    exact Int.modEq_iff_dvd.2 ⟨-k, by ring⟩
  ground i hi := by
    by_cases h1 : B i = 1
    · exact hone i h1
    · have hgap := sub_one_le_abs_of_modEq hi h1
      have hpos : (0 : R) < ((n - 1 : ℤ) : R) := by exact_mod_cast (by omega : (0 : ℤ) < n - 1)
      have hcast : ((n - 1 : ℤ) : R) ≤ ((|B i| : ℤ) : R) := by exact_mod_cast hgap
      exact le_of_mul_le_mul_left
        ((mul_le_mul_of_nonneg_right hcast hE).trans (hfloor i hgap)) hpos

end QOU.StandardModel.BaryonSector
