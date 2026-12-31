import QOU.Transcendental.MathlibExt.KhesinClosed.LineIntegral.LintJn

/-!
# The linking integral of joined and reversed curves

`kint K a b q` is the kernel `K` on the velocities of the curves `a` and `b` at the times `q`. Its
integral over the unit square splits when the first curve is joined from two curves (`kint_jn`), and
changes sign when the first curve is reversed (`kint_rev`). The same holds for the second curve, by
the flipped kernel (`kint_flip`). Each part is integrable when the whole is. Two loops, each a path,
a path and a path backwards, give nine parts (`kI_loop_loop`).

Archimedean step: T1 the integral of a kernel along two curves
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

/-- The unit square. -/
abbrev usq : Set (ℝ × ℝ) := Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1

/-- An affine change of the first time. -/
def aff (k d : ℝ) (q : ℝ × ℝ) : ℝ × ℝ := (k * q.1 + d, q.2)

lemma map_aff {k : ℝ} (hk : k ≠ 0) (d : ℝ) :
    Measure.map (aff k d) volume = ENNReal.ofReal |k⁻¹| • volume := by
  have h1 : Measure.map (fun s : ℝ => k * s + d) volume = ENNReal.ofReal |k⁻¹| • volume := by
    have e : (fun s : ℝ => k * s + d) = (· + d) ∘ (k * ·) := rfl
    rw [e, ← Measure.map_map (measurable_add_const d) (measurable_const_mul _),
      Real.map_volume_mul_left hk, Measure.map_smul, map_add_right_eq_self]
    exact (measurable_add_const d).aemeasurable
  have e2 : aff k d = Prod.map (fun s : ℝ => k * s + d) id := rfl
  rw [e2, Measure.volume_eq_prod, ← Measure.map_prod_map _ _ (by fun_prop) measurable_id, h1,
    Measure.map_id, Measure.prod_smul_left]

lemma memb_aff {k : ℝ} (hk : k ≠ 0) (d : ℝ) : MeasurableEmbedding (aff k d) := by
  refine MeasurableEmbedding.of_measurable_inverse (g := fun p => (k⁻¹ * (p.1 - d), p.2))
    (by unfold aff; fun_prop) ?_ (by fun_prop) fun q => ?_
  · have : range (aff k d) = univ := eq_univ_of_forall fun p =>
      ⟨(k⁻¹ * (p.1 - d), p.2), Prod.ext (by simp only [aff]; field_simp; ring) rfl⟩
    rw [this]; exact MeasurableSet.univ
  · exact Prod.ext (by simp only [aff]; field_simp; ring) rfl

lemma ae_fst_ne (c : ℝ) : ∀ᵐ q : ℝ × ℝ, q.1 ≠ c := by
  have h : ∀ᵐ t : ℝ, t ≠ c := by
    rw [ae_iff]; simp
  rw [Measure.volume_eq_prod]
  exact Measure.quasiMeasurePreserving_fst.ae h

/-- **An affine piece of the square.** If `f ∘ aff k d = k⁻¹ g` inside the square, and the
square is the preimage of `A` up to a null set, then `g` is integrable on the square when `f` is
integrable on `A`, and the integrals agree up to the sign of `k`. -/
lemma affine_piece {f g : ℝ × ℝ → ℝ} {k : ℝ} (hk : k ≠ 0) (d : ℝ) {A : Set (ℝ × ℝ)}
    (hpre : aff k d ⁻¹' A =ᵐ[volume] usq) (hf : IntegrableOn f A)
    (hg : ∀ q : ℝ × ℝ, 0 < q.1 → q.1 < 1 → f (aff k d q) = k⁻¹ * g q) :
    IntegrableOn g usq ∧ ∫ q in A, f q = |k| * k⁻¹ * ∫ q in usq, g q := by
  have hm : MeasurableSet usq := measurableSet_Icc.prod measurableSet_Icc
  have hg' : ∀ᵐ q ∂(volume.restrict usq), g q = k * f (aff k d q) := by
    rw [ae_restrict_iff' hm]
    filter_upwards [ae_fst_ne 0, ae_fst_ne 1] with q h0 h1 hq
    rw [hg q (lt_of_le_of_ne hq.1.1 (Ne.symm h0)) (lt_of_le_of_ne hq.1.2 h1), ← mul_assoc,
      mul_inv_cancel₀ hk, one_mul]
  have hfi : IntegrableOn (fun q => f (aff k d q)) usq := by
    have h1 : IntegrableOn f A (Measure.map (aff k d) volume) := by
      rw [map_aff hk, IntegrableOn, Measure.restrict_smul]; exact hf.smul_measure ENNReal.ofReal_ne_top
    exact ((memb_aff hk d).integrableOn_map_iff.1 h1).congr_set_ae hpre.symm
  refine ⟨(hfi.const_mul k).congr (hg'.mono fun q h => h.symm), ?_⟩
  have h2 : ∫ q in A, f q ∂(Measure.map (aff k d) volume) = |k⁻¹| * ∫ q in A, f q := by
    rw [map_aff hk, Measure.restrict_smul, integral_smul_measure, smul_eq_mul,
      ENNReal.toReal_ofReal (abs_nonneg _)]
  have h3 : ∫ q in A, f q ∂(Measure.map (aff k d) volume) = k⁻¹ * ∫ q in usq, g q := by
    rw [(memb_aff hk d).setIntegral_map, setIntegral_congr_set hpre, ← integral_const_mul]
    refine integral_congr_ae (hg'.mono fun q h => ?_)
    simp only [h, ← mul_assoc, inv_mul_cancel₀ hk, one_mul]
  have hk' : |k⁻¹| ≠ 0 := abs_ne_zero.2 (inv_ne_zero hk)
  rw [h2] at h3
  rw [abs_inv] at h3 hk'
  field_simp at h3 ⊢
  linear_combination h3

lemma integral_usq_swap (F : ℝ × ℝ → ℝ) : ∫ q in usq, F q.swap = ∫ q in usq, F q := by
  have hp := Measure.measurePreserving_swap (μ := (volume : Measure ℝ)) (ν := (volume : Measure ℝ))
  have := hp.setIntegral_preimage_emb (MeasurableEquiv.prodComm (α := ℝ) (β := ℝ)).measurableEmbedding F usq
  rw [preimage_swap_prod] at this
  rw [Measure.volume_eq_prod]; exact this

lemma integrableOn_usq_swap (F : ℝ × ℝ → ℝ) :
    IntegrableOn (fun q => F q.swap) usq ↔ IntegrableOn F usq := by
  have hp := Measure.measurePreserving_swap (μ := (volume : Measure ℝ)) (ν := (volume : Measure ℝ))
  have := hp.integrableOn_comp_preimage (MeasurableEquiv.prodComm (α := ℝ) (β := ℝ)).measurableEmbedding
    (f := F) (s := usq)
  rw [preimage_swap_prod] at this
  rw [Measure.volume_eq_prod]; exact this

section kint

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The kernel on the velocities of two curves. -/
def kint (K : Kernel I M) (a b : ℝ → M) (q : ℝ × ℝ) : ℝ :=
  K (a q.1) (b q.2) (vel a q.1) (vel b q.2)

/-- The kernel with its two points exchanged. -/
def kflip (K : Kernel I M) : Kernel I M :=
  fun y x => (show E3 →L[ℝ] E3 →L[ℝ] ℝ from K x y).flip

lemma kint_kflip (K : Kernel I M) (a b : ℝ → M) (q : ℝ × ℝ) :
    kint (kflip K) b a q.swap = kint K a b q := rfl

lemma kint_congr_left {K : Kernel I M} {a a' b : ℝ → M} {q : ℝ × ℝ} (h : a' =ᶠ[𝓝 q.1] a) :
    kint K a' b q = kint K a b q := by
  have h1 : (vel (I := I) a' q.1 : E3) = vel (I := I) a q.1 := by
    unfold vel; rw [h.mfderiv_eq]; rfl
  have h2 : ∀ x y (_ : x = y) (v : TangentSpace I x) (w : TangentSpace I y), (v : E3) = w →
      K x (b q.2) v (vel b q.2) = K y (b q.2) w (vel b q.2) := by
    rintro x y rfl v w rfl; rfl
  exact h2 _ _ h.self_of_nhds _ _ h1

lemma kint_affine (K : Kernel I M) (a b : ℝ → M) {k : ℝ} (d : ℝ) (hk : k ≠ 0) (q : ℝ × ℝ) :
    kint K (fun s => a (k * s + d)) b q = k * kint K a b (aff k d q) := by
  simp only [kint, aff, vel_affine hk, map_smul, ContinuousLinearMap.smul_apply, smul_eq_mul]
  rfl

/-- **Exchanging the curves**, with the flipped kernel. -/
lemma kint_flip (K : Kernel I M) (a b : ℝ → M) :
    (IntegrableOn (kint (kflip K) b a) usq ↔ IntegrableOn (kint K a b) usq) ∧
      ∫ q in usq, kint (kflip K) b a q = ∫ q in usq, kint K a b q := by
  have e : kint (kflip K) b a = fun q => kint K a b q.swap := funext fun q => by
    rw [← kint_kflip K a b q.swap, Prod.swap_swap]
  rw [e]
  exact ⟨integrableOn_usq_swap _, integral_usq_swap _⟩

/-- **A joined first curve**: the integral splits into the integrals of the two parts. -/
lemma kint_jn {K : Kernel I M} {e e' b : ℝ → M} (h : IntegrableOn (kint K (jn e e') b) usq) :
    IntegrableOn (kint K e b) usq ∧ IntegrableOn (kint K e' b) usq ∧
      ∫ q in usq, kint K (jn e e') b q =
        (∫ q in usq, kint K e b q) + ∫ q in usq, kint K e' b q := by
  set A1 : Set (ℝ × ℝ) := Icc 0 (1 / 2) ×ˢ Icc 0 1
  set A2 : Set (ℝ × ℝ) := Ioc (1 / 2) 1 ×ˢ Icc 0 1
  have hU : usq = A1 ∪ A2 := by
    ext q; simp only [A1, A2, mem_union, mem_prod, mem_Icc, mem_Ioc]
    constructor
    · rintro ⟨⟨a, b⟩, c⟩
      by_cases hq : q.1 ≤ 1 / 2
      · exact Or.inl ⟨⟨a, hq⟩, c⟩
      · exact Or.inr ⟨⟨not_le.1 hq, b⟩, c⟩
    · rintro (⟨⟨a, b⟩, c⟩ | ⟨⟨a, b⟩, c⟩)
      · exact ⟨⟨a, by linarith⟩, c⟩
      · exact ⟨⟨by linarith, b⟩, c⟩
  have hk : (1 / 2 : ℝ) ≠ 0 := by norm_num
  have p1 := affine_piece (f := kint K (jn e e') b) (g := kint K e b) hk 0 (A := A1)
    (by
      have : aff (1 / 2) 0 ⁻¹' A1 = usq := by
        ext q; simp only [A1, aff, mem_preimage, mem_prod, mem_Icc]
        constructor
        · rintro ⟨⟨a, b⟩, c⟩; exact ⟨⟨by linarith, by linarith⟩, c⟩
        · rintro ⟨⟨a, b⟩, c⟩; exact ⟨⟨by linarith, by linarith⟩, c⟩
      rw [this])
    (h.mono_set (hU ▸ subset_union_left)) fun q h0 h1 => by
      have hn : jn e e' =ᶠ[𝓝 (aff (1 / 2) 0 q).1] fun s => e (2 * s + 0) := by
        filter_upwards [Iio_mem_nhds (show (aff (1 / 2) 0 q).1 < 1 / 2 by
          simp only [aff]; linarith)] with s hs
        rw [add_zero]; exact jn_left _ _ (le_of_lt hs)
      rw [kint_congr_left hn, kint_affine K e b 0 two_ne_zero]
      have : aff 2 0 (aff (1 / 2) 0 q) = q := Prod.ext (by simp only [aff]; ring) rfl
      rw [this]; norm_num
  have p2 := affine_piece (f := kint K (jn e e') b) (g := kint K e' b) hk (1 / 2) (A := A2)
    (by
      rw [Filter.eventuallyEq_set]
      filter_upwards [ae_fst_ne 0] with q hq
      simp only [A2, aff, mem_preimage, mem_prod, mem_Icc, mem_Ioc]
      constructor
      · rintro ⟨⟨a, b⟩, c⟩; exact ⟨⟨by linarith, by linarith⟩, c⟩
      · rintro ⟨⟨a, b⟩, c⟩
        have := lt_of_le_of_ne a (Ne.symm hq)
        exact ⟨⟨by linarith, by linarith⟩, c⟩)
    (h.mono_set (hU ▸ subset_union_right)) fun q h0 h1 => by
      have hn : jn e e' =ᶠ[𝓝 (aff (1 / 2) (1 / 2) q).1] fun s => e' (2 * s + -1) := by
        filter_upwards [Ioi_mem_nhds (show 1 / 2 < (aff (1 / 2) (1 / 2) q).1 by
          simp only [aff]; linarith)] with s hs
        rw [jn, if_neg (not_le.2 hs), sub_eq_add_neg]
      rw [kint_congr_left hn, kint_affine K e' b (-1) two_ne_zero]
      have : aff 2 (-1) (aff (1 / 2) (1 / 2) q) = q := Prod.ext (by simp only [aff]; ring) rfl
      rw [this]; norm_num
  refine ⟨p1.1, p2.1, ?_⟩
  have hd : Disjoint A1 A2 := Set.disjoint_left.2 fun q h1 h2 => by
    have := h1.1.2; have := h2.1.1; linarith
  conv_lhs => rw [hU]
  rw [setIntegral_union hd (measurableSet_Ioc.prod measurableSet_Icc)
    (h.mono_set (hU ▸ subset_union_left)) (h.mono_set (hU ▸ subset_union_right)), p1.2, p2.2]
  have c : |(1 / 2 : ℝ)| * (1 / 2)⁻¹ = 1 := by norm_num
  rw [c, one_mul, one_mul]

/-- **A reversed first curve**: the integral changes sign. -/
lemma kint_rev {K : Kernel I M} {e b : ℝ → M} (h : IntegrableOn (kint K e b) usq) :
    IntegrableOn (kint K (rev 1 e) b) usq ∧
      ∫ q in usq, kint K (rev 1 e) b q = -∫ q in usq, kint K e b q := by
  have hk : (-1 : ℝ) ≠ 0 := by norm_num
  have er : rev 1 e = fun s => e (-1 * s + 1) := funext fun s => by
    simp only [rev]; congr 1; ring
  have p := affine_piece (f := kint K e b) (g := kint K (rev 1 e) b) hk 1 (A := usq)
    (by
      have : aff (-1) 1 ⁻¹' usq = usq := by
        ext q; simp only [aff, mem_preimage, mem_prod, mem_Icc]
        constructor
        · rintro ⟨⟨a, b⟩, c⟩; exact ⟨⟨by linarith, by linarith⟩, c⟩
        · rintro ⟨⟨a, b⟩, c⟩; exact ⟨⟨by linarith, by linarith⟩, c⟩
      rw [this]) h fun q _ _ => by
      rw [er, kint_affine K e b 1 hk]; ring
  refine ⟨p.1, ?_⟩
  have := p.2
  norm_num at this
  linarith

/-- The integral of the kernel over the unit square. -/
def kI (K : Kernel I M) (a b : ℝ → M) : ℝ := ∫ q in usq, kint K a b q

lemma rev_rev {Y : Type*} (e : ℝ → Y) : rev 1 (rev 1 e) = e := funext fun s => by simp [rev]

/-- **A loop as the first curve**: a path, then a path, then a path backwards. -/
lemma kI_loop_left {K : Kernel I M} {p u v b : ℝ → M}
    (h : IntegrableOn (kint K (jn p (jn u (rev 1 v))) b) usq) :
    IntegrableOn (kint K p b) usq ∧ IntegrableOn (kint K u b) usq ∧
      IntegrableOn (kint K v b) usq ∧
      kI K (jn p (jn u (rev 1 v))) b = kI K p b + kI K u b - kI K v b := by
  obtain ⟨h1, h2, e1⟩ := kint_jn h
  obtain ⟨h3, h4, e2⟩ := kint_jn h2
  obtain ⟨h5, e3⟩ := kint_rev h4
  rw [rev_rev] at h5 e3
  refine ⟨h1, h3, h5, ?_⟩
  simp only [kI] at e1 e2 e3 ⊢
  rw [e1, e2, e3]; ring

/-- **A loop as the second curve.** -/
lemma kI_loop_right {K : Kernel I M} {a p u v : ℝ → M}
    (h : IntegrableOn (kint K a (jn p (jn u (rev 1 v)))) usq) :
    IntegrableOn (kint K a p) usq ∧ IntegrableOn (kint K a u) usq ∧
      IntegrableOn (kint K a v) usq ∧
      kI K a (jn p (jn u (rev 1 v))) = kI K a p + kI K a u - kI K a v := by
  obtain ⟨h1, h2, h3, e⟩ := kI_loop_left ((kint_flip K a _).1.2 h)
  refine ⟨(kint_flip K a p).1.1 h1, (kint_flip K a u).1.1 h2, (kint_flip K a v).1.1 h3, ?_⟩
  simp only [kI] at e ⊢
  rw [← (kint_flip K a _).2, e, (kint_flip K a p).2, (kint_flip K a u).2, (kint_flip K a v).2]

/-- **The integral over two loops in nine parts.** -/
lemma kI_loop_loop {K : Kernel I M} {p u v p' u' v' : ℝ → M}
    (h : IntegrableOn (kint K (jn p (jn u (rev 1 v))) (jn p' (jn u' (rev 1 v')))) usq) :
    kI K (jn p (jn u (rev 1 v))) (jn p' (jn u' (rev 1 v'))) =
      kI K p p' + (kI K p u' - kI K p v') + (kI K u p' - kI K v p') +
        (kI K u u' - kI K u v' - kI K v u' + kI K v v') := by
  obtain ⟨h1, h2, h3, e⟩ := kI_loop_left h
  rw [e, (kI_loop_right h1).2.2.2, (kI_loop_right h2).2.2.2, (kI_loop_right h3).2.2.2]
  ring

end kint

end

end MathlibExt.KhesinClosed
