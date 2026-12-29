import QOU.MassTheory.MTower.CableH4Cert22

/-!
# The cut through a four-strand `(2,2)` cable

See `CableH4Cert22` for the kernel-checked unit identities used here.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.CableH4Cert22

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.DisjointBlockTrace
  QOU.MathlibExt.HeckeSandwichReduces QOU.MathlibExt.OcneanuExpectationLadder
  QOU.MassTheory.MTower.CableOctetCut QOU.MassTheory.MTower.CableH4Cut
  QOU.MassTheory.MTower.CableH4Certs Finset

attribute [local irreducible] elt E22L R22L1 L22L1 Z22L kap22L mu22L

/-! ## The cut on the tower -/

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A] {T : MarkovTrace R A}

/-- **The cut through a `(2,2)` cable.** With `G m = q g m`, `E`, `r k`, `l k` the explicit
quasi units (`elt`) and `κ` the block scalar, for `x` left of and on the four-strand cable at `n`
and `y` on and right of it: `κ¹² tr(x E y) tr(E) = κ¹² Σ_k tr(x r_k) tr(l_k y)`. -/
theorem cut22 [BraidedTower T] (OE : OcneanuExpectation T) (n j : ℕ) (q qi : R) (hq : q * qi = 1)
    (h0 : T.g n * T.g n = (q - qi) • T.g n + 1)
    (h1 : T.g (n + 1) * T.g (n + 1) = (q - qi) • T.g (n + 1) + 1)
    (h2 : T.g (n + 2) * T.g (n + 2) = (q - qi) • T.g (n + 2) + 1)
    (x : A) (hx : x ∈ shiftedUpTo T 0 (n + 2)) (y : A) (hy : y ∈ shiftedUpTo T n (n + 2 + j)) :
    pe q kap22L ^ 12 * (T.tr (x * elt (q • T.g n) (q • T.g (n + 1)) (q • T.g (n + 2)) q E22L * y)
      * T.tr (elt (q • T.g n) (q • T.g (n + 1)) (q • T.g (n + 2)) q E22L))
      = pe q kap22L ^ 12 * ∑ k, T.tr (x * elt (q • T.g n) (q • T.g (n + 1)) (q • T.g (n + 2)) q
          (rows22 k)) * T.tr (elt (q • T.g n) (q • T.g (n + 1)) (q • T.g (n + 2)) q (cols22 k)
              * y) := by
  have hbab : (q • T.g (n + 1)) * ((q • T.g n) * (q • T.g (n + 1)))
      = (q • T.g n) * ((q • T.g (n + 1)) * (q • T.g n)) := by
    simp only [smul_mul_smul_comm, ← mul_assoc]
    rw [BraidedTower.braid (T := T) n]
  have hcbc : (q • T.g (n + 2)) * ((q • T.g (n + 1)) * (q • T.g (n + 2)))
      = (q • T.g (n + 1)) * ((q • T.g (n + 2)) * (q • T.g (n + 1))) := by
    simp only [smul_mul_smul_comm, ← mul_assoc]
    rw [BraidedTower.braid (T := T) (n + 1)]
  have hca : (q • T.g (n + 2)) * (q • T.g n) = (q • T.g n) * (q • T.g (n + 2)) := by
    rw [smul_mul_smul_comm, smul_mul_smul_comm, BraidedTower.far (T := T) (n + 2) n (by omega)]
  have M := elt_mul (q • T.g n) (q • T.g (n + 1)) (q • T.g (n + 2)) q
    (rescaled_quad n q qi hq h0) (rescaled_quad (n + 1) q qi hq h1)
    (rescaled_quad (n + 2) q qi hq h2) hbab hcbc hca
  have hwin := window_eq_ev24 (T := T) n q qi hq h0 h1 h2
  set a := q • T.g n
  set b := q • T.g (n + 1)
  set c := q • T.g (n + 2)
  have hgen : ∀ (u : A), u = qi • (q • u) := fun u => by rw [smul_smul, mul_comm, hq, one_smul]
  have hmem : ∀ X : V24 (List ℤ), elt a b c q X ∈ shiftedUpTo T n (n + 2) :=
    fun X => by unfold elt; exact ev24_mem_window (T := T) n q _
  have hZsum : ∑ k, elt a b c q (cols22 k) * elt a b c q (rows22 k) = elt a b c q Z22L := by
    rw [Fin.sum_univ_two]
    simp only [M]
    rw [elt_add]
    exact elt_congr a b c q _ _ Zsum22
  have hcomm : ∀ (G : V24 (List ℤ)), eq24L (mul24L G Z22L) (mul24L Z22L G) = true →
      elt a b c q G * elt a b c q Z22L = elt a b c q Z22L * elt a b c q G := by
    intro G hG
    rw [M, M]; exact elt_congr a b c q _ _ hG
  have hA := hcomm gAL Zcomm22_A
  have hB := hcomm gBL Zcomm22_B
  have hC := hcomm gCL Zcomm22_C
  rw [elt_gAL] at hA
  rw [elt_gBL] at hB
  rw [elt_gCL] at hC
  have hminE : ∀ i w, elt a b c q E22L * elt a b c q (unitL i w) * elt a b c q E22L
      = pe q (mu22L i w) • elt a b c q E22L := by
    intro i w
    rw [M, M, elt_smul]
    fin_cases i <;> fin_cases w
    · exact elt_congr a b c q _ _ min22_00
    · exact elt_congr a b c q _ _ min22_01
    · exact elt_congr a b c q _ _ min22_02
    · exact elt_congr a b c q _ _ min22_03
    · exact elt_congr a b c q _ _ min22_04
    · exact elt_congr a b c q _ _ min22_05
    · exact elt_congr a b c q _ _ min22_10
    · exact elt_congr a b c q _ _ min22_11
    · exact elt_congr a b c q _ _ min22_12
    · exact elt_congr a b c q _ _ min22_13
    · exact elt_congr a b c q _ _ min22_14
    · exact elt_congr a b c q _ _ min22_15
    · exact elt_congr a b c q _ _ min22_20
    · exact elt_congr a b c q _ _ min22_21
    · exact elt_congr a b c q _ _ min22_22
    · exact elt_congr a b c q _ _ min22_23
    · exact elt_congr a b c q _ _ min22_24
    · exact elt_congr a b c q _ _ min22_25
    · exact elt_congr a b c q _ _ min22_30
    · exact elt_congr a b c q _ _ min22_31
    · exact elt_congr a b c q _ _ min22_32
    · exact elt_congr a b c q _ _ min22_33
    · exact elt_congr a b c q _ _ min22_34
    · exact elt_congr a b c q _ _ min22_35
  refine rowcol_cut OE n (n + 2) j (by omega) 2 (pe q kap22L) (elt a b c q E22L)
    (fun k => elt a b c q (rows22 k)) (fun k => elt a b c q (cols22 k)) rfl rfl
    (fun k => hmem _) (fun k => hmem _) ?_ ?_ ?_ ?_ x hx y hy ?_
  · intro j k
    fin_cases j <;> fin_cases k
    · beta_reduce; rw [M, if_pos rfl, elt_smul]; exact elt_congr a b c q _ _ rl22_00
    · beta_reduce; rw [M, if_neg (by decide), ← elt_zero a b c q]
      exact elt_congr a b c q _ _ rl22_01
    · beta_reduce; rw [M, if_neg (by decide), ← elt_zero a b c q]
      exact elt_congr a b c q _ _ rl22_10
    · beta_reduce; rw [M, if_pos rfl, elt_smul]; exact elt_congr a b c q _ _ rl22_11
  · intro i
    fin_cases i
    · beta_reduce; rw [M, elt_smul]; exact elt_congr a b c q _ _ lE22_0
    · beta_reduce; rw [M, elt_smul]; exact elt_congr a b c q _ _ lE22_1
  · intro z hz
    try simp only
    rw [hZsum]
    refine comm_window n (n + 2) _ ?_ z hz
    intro m hm1 hm2
    obtain hm | hm | hm : m = n ∨ m = n + 1 ∨ m = n + 2 := by omega
    · rw [hm, hgen (T.g n), smul_mul_assoc, mul_smul_comm]; exact congrArg _ hA
    · rw [hm, hgen (T.g (n + 1)), smul_mul_assoc, mul_smul_comm]; exact congrArg _ hB
    · rw [hm, hgen (T.g (n + 2)), smul_mul_assoc, mul_smul_comm]; exact congrArg _ hC
  · intro z hz
    obtain ⟨X, rfl⟩ := hwin z hz
    refine ⟨∑ i, ∑ w, coord X i w * pe q (mu22L i w), ?_⟩
    rw [ev24_decomp a b c q X]
    simp only [mul_sum, sum_mul, smul_mul_assoc, mul_smul_comm, hminE, sum_smul, smul_smul]
  · intro k
    fin_cases k
    · beta_reduce; rw [M, elt_smul]; exact elt_congr a b c q _ _ Er22_0
    · beta_reduce; rw [M, elt_smul]; exact elt_congr a b c q _ _ Er22_1

end QOU.MassTheory.MTower.CableH4Cert22
