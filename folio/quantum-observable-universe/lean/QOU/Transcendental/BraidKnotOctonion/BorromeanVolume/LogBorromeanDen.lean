import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.BorromeanTermLeBorromeanKashaev

/-!
# `BorromeanVolume`, step 4 of 17: `log_borromeanDen`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanVolume` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot.FigureEightVolume

open Real

/-- **Borromean brick B3a — the window identity (sorry-free, exact).** On the
    surviving range, the log-denominator is an exact combination of the E4/E5
    Riemann sums `S(k) = Σ_{j≤k} log(2 sin(jπ/N))`:
    `log D(N,l) = 2·(S(N−1) − S(l) + S(2l+1−N))` — the window `(l, 2l+1]∖{N}`
    splits at `N` and the upper half mirrors down by `sin(x+π) = −sin x` with
    `Real.log` absorbing the sign. No new deviation machinery needed.
    (bean qou-jor3) -/
theorem log_borromeanDen {N l : ℕ} (hN : 1 ≤ N) (hsurv : N ≤ 2 * l + 1)
    (hl : l ≤ N - 1) :
    Real.log (borromeanDen N l)
      = 2 * ((∑ j ∈ Finset.Icc 1 (N - 1),
            Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
          - (∑ j ∈ Finset.Icc 1 l,
              Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
          + ∑ j ∈ Finset.Icc 1 (2 * l + 1 - N),
              Real.log (2 * Real.sin ((j : ℝ) * (π / N)))) := by
  have hpi := Real.pi_pos
  have hNpos : (0:ℝ) < N := by exact_mod_cast hN
  have hN0 : (N:ℝ) ≠ 0 := ne_of_gt hNpos
  -- each squared factor is nonzero (the B2 positivity argument, factor-level)
  have hfac : ∀ j ∈ (Finset.Icc (l + 1) (2 * l + 1)).erase N,
      (2 * Real.sin (π * j / N)) ^ 2 ≠ 0 := by
    intro j hj
    obtain ⟨hjne, hjmem⟩ := Finset.mem_erase.mp hj
    obtain ⟨hj1, hj2⟩ := Finset.mem_Icc.mp hjmem
    have hj0 : 1 ≤ j := by omega
    have hjN : j ≤ 2 * N - 1 := by omega
    have hsin : Real.sin (π * j / N) ≠ 0 := by
      rcases lt_or_gt_of_ne (show j ≠ N from hjne) with hlt | hgt
      · have hj' : (1:ℝ) ≤ (j:ℝ) := by exact_mod_cast hj0
        have hjN' : (j:ℝ) < (N:ℝ) := by exact_mod_cast hlt
        exact (Real.sin_pos_of_pos_of_lt_pi (by positivity)
          (by rw [div_lt_iff₀ hNpos]; nlinarith)).ne'
      · have hjN' : (N:ℝ) < (j:ℝ) := by exact_mod_cast hgt
        have hj2N : (j:ℝ) ≤ 2 * (N:ℝ) - 1 := by
          have h : ((j:ℕ):ℝ) ≤ ((2 * N - 1 : ℕ):ℝ) := by exact_mod_cast hjN
          push_cast [Nat.cast_sub (by omega : 1 ≤ 2 * N)] at h
          linarith
        have hkey : Real.sin (π * j / N)
            = -Real.sin (π * ((j:ℝ) - N) / N) := by
          rw [show π * (j:ℝ) / N = π * ((j:ℝ) - N) / N + π by
            field_simp
            ring]
          rw [Real.sin_add_pi]
        have hneg : 0 < Real.sin (π * ((j:ℝ) - N) / N) := by
          apply Real.sin_pos_of_pos_of_lt_pi
          · have : (0:ℝ) < (j:ℝ) - N := by linarith
            positivity
          · rw [div_lt_iff₀ hNpos]
            nlinarith
        rw [hkey]
        exact (neg_neg_of_pos hneg).ne
    exact pow_ne_zero 2 (by
      intro h
      exact hsin (by linarith [h] : Real.sin (π * j / N) = 0))
  unfold borromeanDen
  rw [Real.log_prod hfac]
  -- split the erased window at N and mirror the upper half
  have hset : (Finset.Icc (l + 1) (2 * l + 1)).erase N
      = Finset.Icc (l + 1) (N - 1) ∪ Finset.Icc (N + 1) (2 * l + 1) := by
    ext x
    simp only [Finset.mem_erase, Finset.mem_Icc, Finset.mem_union]
    omega
  have hdisj : Disjoint (Finset.Icc (l + 1) (N - 1))
      (Finset.Icc (N + 1) (2 * l + 1)) := by
    rw [Finset.disjoint_left]
    intro x hx1 hx2
    simp only [Finset.mem_Icc] at hx1 hx2
    omega
  rw [hset, Finset.sum_union hdisj]
  -- each squared factor: log((2 sin(πj/N))²) = 2 log(2 sin(j·(π/N)))
  have hconv : ∀ s : Finset ℕ,
      (∑ j ∈ s, Real.log ((2 * Real.sin (π * j / N)) ^ 2))
        = ∑ j ∈ s, 2 * Real.log (2 * Real.sin ((j : ℝ) * (π / N))) := by
    intro s
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Real.log_pow, show π * (j:ℝ) / N = (j:ℝ) * (π / N) by ring]
    push_cast
    ring
  rw [hconv, hconv]
  -- lower half: Σ_{Icc(l+1,N−1)} = S(N−1) − S(l)
  have hpart1 : (∑ j ∈ Finset.Icc (l + 1) (N - 1),
        2 * Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
      = (∑ j ∈ Finset.Icc 1 (N - 1),
          2 * Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
        - ∑ j ∈ Finset.Icc 1 l,
            2 * Real.log (2 * Real.sin ((j : ℝ) * (π / N))) := by
    have hsplit : Finset.Icc 1 (N - 1)
        = Finset.Icc 1 l ∪ Finset.Icc (l + 1) (N - 1) := by
      ext x
      simp only [Finset.mem_Icc, Finset.mem_union]
      omega
    have hdisj2 : Disjoint (Finset.Icc 1 l) (Finset.Icc (l + 1) (N - 1)) := by
      rw [Finset.disjoint_left]
      intro x h1 h2
      simp only [Finset.mem_Icc] at h1 h2
      omega
    rw [hsplit, Finset.sum_union hdisj2]
    ring
  -- upper half mirrors: Σ_{Icc(N+1,2l+1)} = S(2l+1−N)
  have hpart2 : (∑ j ∈ Finset.Icc (N + 1) (2 * l + 1),
        2 * Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
      = ∑ j ∈ Finset.Icc 1 (2 * l + 1 - N),
          2 * Real.log (2 * Real.sin ((j : ℝ) * (π / N))) := by
    have hmap : Finset.Icc (N + 1) (2 * l + 1)
        = Finset.map ⟨fun i => i + N, fun a b h => by simpa using h⟩
            (Finset.Icc 1 (2 * l + 1 - N)) := by
      ext x
      simp only [Finset.mem_Icc, Finset.mem_map, Function.Embedding.coeFn_mk]
      constructor
      · intro hx
        exact ⟨x - N, by omega, show x - N + N = x by omega⟩
      · rintro ⟨y, hy, rfl⟩
        change N + 1 ≤ y + N ∧ y + N ≤ 2 * l + 1
        omega
    rw [hmap, Finset.sum_map]
    refine Finset.sum_congr rfl fun i _ => ?_
    change 2 * Real.log (2 * Real.sin (((i + N : ℕ) : ℝ) * (π / N))) = _
    have hcast : ((i + N : ℕ) : ℝ) * (π / N) = (i : ℝ) * (π / N) + π := by
      push_cast
      field_simp
    rw [hcast, Real.sin_add_pi,
      show (2:ℝ) * -Real.sin ((i:ℝ) * (π / N))
        = -(2 * Real.sin ((i:ℝ) * (π / N))) by ring,
      Real.log_neg_eq_log]
  rw [hpart1, hpart2]
  simp only [← Finset.mul_sum]
  ring

end QOU.Knot.FigureEightVolume
