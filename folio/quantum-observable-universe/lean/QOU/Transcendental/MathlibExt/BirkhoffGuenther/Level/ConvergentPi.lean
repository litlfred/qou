import QOU.Transcendental.MathlibExt.BirkhoffGuenther.Level.NormBlockMulLe

/-!
# One difference of slopes can be reduced over the convergent Laurent series: `convergent_pi`

A step of `Level`.

Archimedean step: T2 convergent_pi
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open HahnSeries

variable {ι R : Type*} [Fintype ι] [NormedCommRing R]

/-- An array of sequences converges if each entry does. -/
theorem convergent_pi {X : ℤ → ι → ι → R} (h : ∀ i j, Convergent fun n => X n i j) : Convergent
    X := by
  choose N hN using fun i j => (h i j).1
  choose r₀ h0 hb using fun i j => (h i j).bound
  set r := 1 + ∑ i, ∑ j, r₀ i j with hr
  have hle : ∀ i j, r₀ i j ≤ r := fun i j => by
    have h1 := Finset.single_le_sum (f := fun j => r₀ i j) (fun j _ => (h0 i j).le)
        (Finset.mem_univ j)
    have h2 := Finset.single_le_sum (f := fun i => ∑ j, r₀ i j)
      (fun i _ => Finset.sum_nonneg fun j _ => (h0 i j).le) (Finset.mem_univ i)
    try simp only at h1 h2
    linarith
  have hr0 : 0 < r := by
    have : 0 ≤ ∑ i, ∑ j, r₀ i j := Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ =>
        (h0 i j).le
    linarith
  choose C hC0 hC using fun i j => hb i j r (hle i j)
  refine ⟨⟨-∑ i, ∑ j, |N i j|, fun n hn => ?_⟩, ∑ i, ∑ j, C i j, r, hr0, fun n => ?_⟩
  · funext i j
    refine hN i j n (hn.trans_le ?_)
    have h1 := Finset.single_le_sum (f := fun j => |N i j|) (fun j _ => abs_nonneg _)
        (Finset.mem_univ j)
    have h2 := Finset.single_le_sum (f := fun i => ∑ j, |N i j|)
      (fun i _ => Finset.sum_nonneg fun j _ => abs_nonneg _) (Finset.mem_univ i)
    have h3 := neg_abs_le (N i j)
    try simp only at h1 h2
    linarith
  · have hS : 0 ≤ ∑ i, ∑ j, C i j := Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ =>
      hC0 i j
    refine (pi_norm_le_iff_of_nonneg (by positivity)).2 fun i =>
      (pi_norm_le_iff_of_nonneg (by positivity)).2 fun j => (hC i j n).trans ?_
    have h1 := Finset.single_le_sum (f := fun j => C i j) (fun j _ => hC0 i j) (Finset.mem_univ j)
    have h2 := Finset.single_le_sum (f := fun i => ∑ j, C i j)
      (fun i _ => Finset.sum_nonneg fun j _ => hC0 i j) (Finset.mem_univ i)
    try simp only at h1 h2
    gcongr; linarith

end MathlibExt.BirkhoffGuenther
