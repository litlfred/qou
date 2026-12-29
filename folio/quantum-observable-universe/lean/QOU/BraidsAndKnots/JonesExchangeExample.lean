import HeckeTemperleyLieb.TLFourStrandTrace
import QOU.BraidsAndKnots.JonesExampleGrowth
import QOU.BraidsAndKnots.JonesExchangeForm
import QOU.BraidsAndKnots.JonesTraceKernel
import QOU.BraidsAndKnots.JonesPositiveRoot
import Mathlib.Analysis.Complex.Norm

/-!
# Jones 1985, Theorem 7: the powers of `s₁⁻¹s₂s₃`

All but finitely many powers of `s₁⁻¹s₂s₃` have a closure which is not the closure of a braid
`U s₃⁻¹ V s₃` with `U`, `V` braids on the first three strands (`jones_theorem_7_example`).

Proof. Take `√t = (3 + 4i)/5`, so that `√t + 1/√t = 6/5`. The representation of the braid group on
three strands is unitary for a positive Hermitian form there (`energy_act`), because `6/5 > 1`. So
the images of all braids `U`, `V` have bounded coordinates in the words `1, e₀, e₁, e₀e₁, e₁e₀`
(`exists_bounded_words`), and the Markov trace of `U s₃⁻¹ V s₃`, which is the trace of `U e₂ V e₂`
(`tau_exchange`), is bounded by one number. On four strands the representation on `K × K × K` keeps
only an indefinite form, and there `s₁⁻¹s₂s₃` has an eigenvalue of absolute value `1.609…`; the
trace of its powers outgrows every bound (`exists_large`).

Closures are taken up to the Markov moves (`BraidClosure`).
-/

namespace QOU.LinkCarrier

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov Finset

/-- The Markov trace of `U s⁻¹ V s` is the trace of `U e V e`, over every commutative ring. -/
theorem tau_exchange {K : Type*} [CommRing K] {s : Kˣ} {ε : K} (T : MarkovTower (loop s) ε) (hε : loop s * ε = 1) {k : ℕ}
    (U V : Braid k) : T.τ (k + 1) (jonesRep s (k + 1) (exchange U V)) =
      T.τ (k + 1) (incl (loop s) k (jonesRep s k U) * e K (loop s) adjFin (Fin.last k)
        * incl (loop s) k (jonesRep s k V) * e K (loop s) adjFin (Fin.last k)) := by
  have h : (s : K) * ↑s⁻¹ = 1 := s.mul_inv
  rw [exchange, map_mul, map_mul, map_mul, Units.val_mul, Units.val_mul, Units.val_mul, jonesRep_stab, jonesRep_stab, σlast,
    jonesRep_σ, jonesRep_σ_inv]
  set u := (jonesRep s k U : TLFin K (loop s) k)
  set v := (jonesRep s k V : TLFin K (loop s) k)
  set x := e K (loop s) (adjFin (n := k + 1)) (Fin.last k)
  have e1 : T.τ (k + 1) (incl (loop s) k u * x * incl (loop s) k v) = ε * T.τ k (v * u) := tau_incl_last_incl T k u v
  have e2 : T.τ (k + 1) (incl (loop s) k u * incl (loop s) k v * x) = ε * T.τ k (v * u) := by
    rw [← map_mul, T.tr_markov, T.tr_comm]
  have e3 : T.τ (k + 1) (incl (loop s) k u * incl (loop s) k v) = T.τ k (v * u) := by
    rw [← map_mul, T.tr_incl, T.tr_comm]
  simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, map_sub, map_smul, e1, e2, e3, smul_eq_mul]
  linear_combination (T.τ (k + 1) (incl (loop s) k u * x * incl (loop s) k v * x) * (s * ↑s⁻¹ + 1)
    - ε * T.τ k (v * u) * (s + ↑s⁻¹) + T.τ k (v * u)) * h - T.τ k (v * u) * hε

namespace ExchangeExample

open Complex

/-- `√t = (3 + 4i)/5`. -/
noncomputable def root : ℂˣ :=
  ⟨⟨3 / 5, 4 / 5⟩, ⟨3 / 5, -4 / 5⟩, by apply Complex.ext <;> simp <;> norm_num,
    by apply Complex.ext <;> simp <;> norm_num⟩

theorem root_val : (root : ℂ) = ⟨3 / 5, 4 / 5⟩ := rfl
theorem root_inv : (↑root⁻¹ : ℂ) = ⟨3 / 5, -4 / 5⟩ := rfl

theorem loop_root : loop root = 6 / 5 := by
  rw [loop, root_val, root_inv]
  apply Complex.ext <;> simp <;> norm_num

/-! ## The invariant form on three strands -/

/-- The Hermitian form `(6/5)|x|² + (6/5)|y|² + 2 Re(x ȳ)`. -/
noncomputable def energy (v : ℂ × ℂ) : ℝ := 1 / 5 * (normSq v.1 + normSq v.2) + normSq (v.1 + v.2)

theorem normSq_le_energy (v : ℂ × ℂ) : normSq v.1 ≤ 5 * energy v ∧ normSq v.2 ≤ 5 * energy v := by
  have h1 := normSq_nonneg v.1; have h2 := normSq_nonneg v.2; have h3 := normSq_nonneg (v.1 + v.2)
  unfold energy; constructor <;> linarith

theorem energy_gen₀ (v : ℂ × ℂ) : energy ((root : ℂ) ^ 2 • planeE₀ (loop root) v - (root : ℂ) • v) = energy v := by
  rw [planeE₀_apply, loop_root, root_val]
  simp only [energy, normSq_apply, Prod.fst_sub, Prod.snd_sub, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, sub_re, sub_im,
    add_re, add_im, mul_re, mul_im, pow_two, mul_zero, zero_sub, neg_re, neg_im, div_ofNat_re, div_ofNat_im, re_ofNat,
    im_ofNat]
  ring

theorem energy_gen₁ (v : ℂ × ℂ) : energy ((root : ℂ) ^ 2 • planeE₁ (loop root) v - (root : ℂ) • v) = energy v := by
  rw [planeE₁_apply, loop_root, root_val]
  simp only [energy, normSq_apply, Prod.fst_sub, Prod.snd_sub, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, sub_re, sub_im,
    add_re, add_im, mul_re, mul_im, pow_two, mul_zero, zero_sub, neg_re, neg_im, div_ofNat_re, div_ofNat_im, re_ofNat,
    im_ofNat]
  ring

/-- **The plane representations are unitary** for the form `energy`. -/
theorem energy_act {n : ℕ} (ψ : TLFin ℂ (loop root) n →ₐ[ℂ] PlaneOp ℂ)
    (hψ : ∀ i, ψ (e ℂ (loop root) adjFin i) = planeE₀ (loop root) ∨ ψ (e ℂ (loop root) adjFin i) = planeE₁ (loop root))
    (b : Braid n) : ∀ v : ℂ × ℂ, energy (ψ (jonesRep root n b) v) = energy v := by
  induction mem_closure_σ b using Subgroup.closure_induction with
  | mem x hx =>
    obtain ⟨i, rfl⟩ := hx; intro v
    rw [jonesRep_σ, map_sub, map_smul, map_smul, map_one]
    rcases hψ i with h | h <;> rw [h]
    · exact energy_gen₀ v
    · exact energy_gen₁ v
  | one => intro v; rw [map_one, Units.val_one, map_one]; rfl
  | mul a b _ _ ha hb => intro v; rw [map_mul, Units.val_mul, map_mul]; exact (ha _).trans (hb v)
  | inv a _ ha =>
    intro v
    rw [← ha (ψ (jonesRep root n a⁻¹) v)]
    have h : ψ (jonesRep root n a) (ψ (jonesRep root n a⁻¹) v) = v := by
      have h' : (jonesRep root n a : TLFin ℂ (loop root) n) * (jonesRep root n a⁻¹ : TLFin ℂ (loop root) n) = 1 := by
        rw [← Units.val_mul, ← map_mul, mul_inv_cancel, map_one, Units.val_one]
      have h2 := congrArg (fun f => ψ f v) h'
      try dsimp only at h2
      rw [map_mul, map_one] at h2; exact h2
    rw [h]

theorem norm_le_three {z : ℂ} (h : normSq z ≤ 6) : ‖z‖ ≤ 3 := by
  rw [normSq_eq_norm_sq] at h
  nlinarith [norm_nonneg z]

theorem norm_entries {n : ℕ} (ψ : TLFin ℂ (loop root) n →ₐ[ℂ] PlaneOp ℂ)
    (hψ : ∀ i, ψ (e ℂ (loop root) adjFin i) = planeE₀ (loop root) ∨ ψ (e ℂ (loop root) adjFin i) = planeE₁ (loop root))
    (b : Braid n) (v : ℂ × ℂ) (hv : energy v = 6 / 5) :
    ‖(ψ (jonesRep root n b) v).1‖ ≤ 3 ∧ ‖(ψ (jonesRep root n b) v).2‖ ≤ 3 := by
  have h := normSq_le_energy (ψ (jonesRep root n b) v)
  rw [energy_act ψ hψ, hv] at h
  exact ⟨norm_le_three (by linarith [h.1]), norm_le_three (by linarith [h.2])⟩

theorem energy_left : energy (1, 0) = 6 / 5 := by simp [energy]; norm_num
theorem energy_right : energy (0, 1) = 6 / 5 := by simp [energy]; norm_num

theorem norm_root : ‖(root : ℂ)‖ = 1 := by
  have h : ‖(root : ℂ)‖ ^ 2 = 1 := by rw [← normSq_eq_norm_sq, root_val, normSq_mk]; norm_num
  nlinarith [norm_nonneg (root : ℂ)]

theorem norm_augmentation {n : ℕ} (b : Braid n) : ‖augmentation ℂ (loop root) adjFin (jonesRep root n b : TLFin ℂ (loop root) n)‖ = 1 := by
  induction mem_closure_σ b using Subgroup.closure_induction with
  | mem x hx =>
    obtain ⟨i, rfl⟩ := hx
    rw [jonesRep_σ, map_sub, map_smul, map_smul, map_one, augmentation_e, smul_zero, zero_sub, norm_neg, smul_eq_mul,
      mul_one, norm_root]
  | one => rw [map_one, Units.val_one, map_one, norm_one]
  | mul a b _ _ ha hb => rw [map_mul, Units.val_mul, map_mul, norm_mul, ha, hb, mul_one]
  | inv a _ ha =>
    have h : ‖augmentation ℂ (loop root) adjFin ((jonesRep root n a : TLFin ℂ (loop root) n)
        * (jonesRep root n a⁻¹ : TLFin ℂ (loop root) n))‖ = 1 := by
      rw [← Units.val_mul, ← map_mul, mul_inv_cancel, map_one, Units.val_one, map_one, norm_one]
    rwa [map_mul, norm_mul, ha, one_mul] at h

/-! ## Bounded coordinates on three strands -/

/-- The images of all braids on three strands have bounded coordinates in the five words. -/
theorem exists_bounded_words (b : Braid 2) :
    ∃ c : Fin 5 → ℂ, (jonesRep root 2 b : TLFin ℂ (loop root) 2) = ∑ i, c i • word (loop root) i ∧ ∀ i, ‖c i‖ ≤ 30 := by
  obtain ⟨c, hc⟩ := exists_words_two (jonesRep root 2 b : TLFin ℂ (loop root) 2)
  have hψ : ∀ i, rep₃ (loop root) (e ℂ (loop root) adjFin i) = planeE₀ (loop root)
      ∨ rep₃ (loop root) (e ℂ (loop root) adjFin i) = planeE₁ (loop root) := fun i => by fin_cases i <;> simp
  have hL := norm_entries (rep₃ (loop root)) hψ b (1, 0) energy_left
  have hR := norm_entries (rep₃ (loop root)) hψ b (0, 1) energy_right
  have h0 := norm_augmentation b
  have hε : augmentation ℂ (loop root) adjFin (jonesRep root 2 b : TLFin ℂ (loop root) 2) = c 0 := by
    rw [hc]; simp [Fin.sum_univ_five, word]
  have a1 : rep₃ (loop root) (jonesRep root 2 b) (1, 0) = (c 0 + 6 / 5 * c 1 + c 3, c 2 + 6 / 5 * c 4) := by
    rw [hc]; simp [Fin.sum_univ_five, word, planeE₀_apply, planeE₁_apply, loop_root]; constructor <;> ring
  have a2 : rep₃ (loop root) (jonesRep root 2 b) (0, 1) = (c 1 + 6 / 5 * c 3, c 0 + 6 / 5 * c 2 + c 4) := by
    rw [hc]; simp [Fin.sum_univ_five, word, planeE₀_apply, planeE₁_apply, loop_root]; constructor <;> ring
  rw [a1] at hL; rw [a2] at hR; rw [hε] at h0
  obtain ⟨p, q⟩ := hL; obtain ⟨p', q'⟩ := hR
  dsimp only at p q p' q'
  -- solve for the coordinates
  have key (x y z : ℂ) (α β γ : ℝ) (hx : ‖x‖ ≤ 3) (hy : ‖y‖ ≤ 3) (hz : ‖z‖ = 1) :
      ‖(α : ℂ) * x + (β : ℂ) * y + (γ : ℂ) * z‖ ≤ 3 * |α| + 3 * |β| + |γ| := by
    refine (norm_add₃_le).trans ?_
    rw [norm_mul, norm_mul, norm_mul, Complex.norm_real, Complex.norm_real, Complex.norm_real, hz, Real.norm_eq_abs,
      Real.norm_eq_abs, Real.norm_eq_abs]
    nlinarith [abs_nonneg α, abs_nonneg β]
  refine ⟨c, hc, fun i => ?_⟩
  fin_cases i
  · change ‖c 0‖ ≤ 30; rw [h0]; norm_num
  · have h := key _ _ _ (30 / 11) (-25 / 11) (-30 / 11) p p' h0
    refine le_trans (le_of_eq (congrArg _ ?_)) (h.trans (by norm_num [abs_of_pos, abs_of_neg]))
    change c 1 = _; push_cast; ring
  · have h := key _ _ _ (30 / 11) (-25 / 11) (-30 / 11) q' q h0
    refine le_trans (le_of_eq (congrArg _ ?_)) (h.trans (by norm_num [abs_of_pos, abs_of_neg]))
    change c 2 = _; push_cast; ring
  · have h := key _ _ _ (30 / 11) (-25 / 11) (25 / 11) p' p h0
    refine le_trans (le_of_eq (congrArg _ ?_)) (h.trans (by norm_num [abs_of_pos, abs_of_neg]))
    change c 3 = _; push_cast; ring
  · have h := key _ _ _ (30 / 11) (-25 / 11) (25 / 11) q q' h0
    refine le_trans (le_of_eq (congrArg _ ?_)) (h.trans (by norm_num [abs_of_pos, abs_of_neg]))
    change c 4 = _; push_cast; ring

/-- The Markov trace is bounded on the braids `U s₃⁻¹ V s₃`. -/
theorem exists_trace_bound {ε : ℂ} (T : MarkovTower (loop root) ε) (hε : loop root * ε = 1) :
    ∃ B : ℝ, ∀ U V : Braid 2, ‖T.τ 3 (jonesRep root 3 (exchange U V))‖ ≤ B := by
  let t : Fin 5 → Fin 5 → ℂ := fun i j => T.τ 3 (incl (loop root) 2 (word (loop root) i) * e ℂ (loop root) adjFin (Fin.last 2)
    * incl (loop root) 2 (word (loop root) j) * e ℂ (loop root) adjFin (Fin.last 2))
  refine ⟨∑ i, ∑ j, 30 * 30 * ‖t i j‖, fun U V => ?_⟩
  obtain ⟨c, hc, hcb⟩ := exists_bounded_words U
  obtain ⟨d, hd, hdb⟩ := exists_bounded_words V
  have h : T.τ 3 (jonesRep root 3 (exchange U V)) = ∑ i, ∑ j, c i * d j * t i j := by
    rw [tau_exchange T hε, hc, hd]
    simp only [map_sum, map_smul, sum_mul, mul_sum, smul_mul_assoc, mul_smul_comm, smul_eq_mul, t]
    rw [sum_comm]
    exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring
  rw [h]
  refine (norm_sum_le _ _).trans (sum_le_sum fun i _ => (norm_sum_le _ _).trans (sum_le_sum fun j _ => ?_))
  rw [norm_mul, norm_mul]
  exact mul_le_mul_of_nonneg_right (mul_le_mul (hcb i) (hdb j) (norm_nonneg _) (by norm_num)) (norm_nonneg _)

/-! ## The powers of `s₁⁻¹s₂s₃` -/

/-- The braid `s₁⁻¹s₂s₃` on four strands. -/
def example₄ : Braid 3 := (σ 0)⁻¹ * σ 1 * σ 2

/-- Its image in the representation on `ℂ × ℂ × ℂ`. -/
noncomputable def exampleOp := spaceRep (loop root) (jonesRep root 3 example₄)

theorem exampleOp_eq : exampleOp = ((↑root⁻¹ : ℂ) ^ 2 • spaceE (loop root) 0 - (↑root⁻¹ : ℂ) • 1)
    * ((root : ℂ) ^ 2 • spaceE (loop root) 1 - (root : ℂ) • 1) * ((root : ℂ) ^ 2 • spaceE (loop root) 2 - (root : ℂ) • 1) := by
  rw [exampleOp, example₄, map_mul, map_mul, Units.val_mul, Units.val_mul, jonesRep_σ_inv, jonesRep_σ, jonesRep_σ]
  simp only [map_mul, map_sub, map_smul, map_one, spaceRep_e]

/-- The operator in coordinates. -/
theorem exampleOp_apply (x y z : ℂ) : exampleOp (x, y, z) =
    (⟨0, -8 / 5⟩ * x + ⟨-117 / 125, 44 / 125⟩ * z, ⟨-7 / 25, 24 / 25⟩ * x + ⟨527 / 625, 336 / 625⟩ * z,
      ⟨-7 / 25, 24 / 25⟩ * y + ⟨-117 / 125, 44 / 125⟩ * z) := by
  rw [exampleOp_eq, loop_root, root_inv, root_val]
  simp only [mul_apply_op, sub_apply_op, smul_apply_op, one_apply_op, spaceE_zero, spaceE_one, spaceE_two]
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;>
  · simp only [Prod.fst_sub, Prod.snd_sub, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    apply Complex.ext <;>
    · simp only [sub_re, sub_im, add_re, add_im, mul_re, mul_im, pow_two, zero_re, zero_im, div_ofNat_re, div_ofNat_im,
        re_ofNat, im_ofNat]
      ring

/-- The characteristic equation of the operator. -/
theorem exampleOp_cube : exampleOp ^ 3 = -(c₃ • 1 + c₂ • exampleOp + c₁ • exampleOp ^ 2) := by
  refine op_ext fun ⟨x, y, z⟩ => ?_
  simp only [pow_succ, pow_zero, one_mul, mul_apply_op, add_apply_op, neg_apply_op, smul_apply_op, one_apply_op,
    exampleOp_apply]
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;>
  · simp only [Prod.fst_add, Prod.snd_add, Prod.fst_neg, Prod.snd_neg, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    apply Complex.ext <;>
    · simp only [c₁, c₂, c₃, neg_re, neg_im, add_re, add_im, mul_re, mul_im]
      ring

/-- The trace of the powers of the operator outgrows every bound. -/
theorem exists_large_trace (B : ℝ) : ∃ M, ∀ m, M ≤ m → B < normSq (spaceTr (exampleOp ^ m)) := by
  refine exists_large (a := fun m => spaceTr (exampleOp ^ m)) ?_ ?_ ?_ (fun m => ?_) B
  · simp only [pow_zero, spaceTr, one_apply_op]; norm_num
  · simp only [pow_one, spaceTr, exampleOp_apply]
    apply Complex.ext <;> simp [c₁] <;> norm_num
  · simp only [pow_two, spaceTr, mul_apply_op, exampleOp_apply]
    apply Complex.ext <;> simp [c₁, c₂] <;> norm_num
  · have h : ∀ v, (exampleOp ^ (m + 3)) v
        = -(c₃ • (exampleOp ^ m) v + c₂ • (exampleOp ^ (m + 1)) v + c₁ • (exampleOp ^ (m + 2)) v) := fun v => by
      rw [pow_add, pow_add _ m 1, pow_add _ m 2, exampleOp_cube, pow_one]
      simp only [mul_apply_op, neg_apply_op, add_apply_op, smul_apply_op, one_apply_op, map_neg, map_add, map_smul]
    simp only [spaceTr, h, Prod.fst_add, Prod.snd_add, Prod.fst_neg, Prod.snd_neg, Prod.smul_fst, Prod.smul_snd,
      smul_eq_mul]
    ring

/-- **Jones 1985, Theorem 7, the example**: all but finitely many powers of `s₁⁻¹s₂s₃` have a
closure which is not the closure of a braid `U s₃⁻¹ V s₃` with `U`, `V` braids on the first three
strands.

Cited result: s0273-0979-1985-15304-2#theorem:7 (closed-braid form) -/
theorem jones_theorem_7_example : ∃ M : ℕ, ∀ m, M ≤ m → ∀ U V : Braid 2,
    close ⟨3, ((σ 0)⁻¹ * σ 1 * σ 2) ^ m⟩ ≠ close ⟨3, stab 2 U * (σlast 2)⁻¹ * stab 2 V * σlast 2⟩ := by
  have hε : loop root * (5 / 6) = 1 := by rw [loop_root]; norm_num
  obtain ⟨T⟩ := exists_markovTower root hε
  obtain ⟨B, hB⟩ := exists_trace_bound T hε
  obtain ⟨M, hM⟩ := exists_large_trace ((3 * (3 * |B| + 8)) ^ 2)
  refine ⟨M, fun m hm U V h => ?_⟩
  have h1 := congrArg (traceInvariant T hε) h
  rw [traceInvariant_close, traceInvariant_close] at h1
  have hl : (-loop root) ^ 3 ≠ 0 := by rw [loop_root]; norm_num
  have h2 : T.τ 3 (jonesRep root 3 (example₄ ^ m)) = T.τ 3 (jonesRep root 3 (exchange U V)) := mul_left_cancel₀ hl h1
  have h3 := four_strand_trace T hε (jonesRep root 3 (example₄ ^ m))
  rw [h2, charSum, show spaceRep (loop root) (jonesRep root 3 (example₄ ^ m)) = exampleOp ^ m by
    rw [map_pow, Units.val_pow_eq_pow_val, map_pow]; rfl] at h3
  set x := T.τ 3 (jonesRep root 3 (exchange U V))
  have hx : ‖x‖ ≤ |B| := (hB U V).trans (le_abs_self B)
  have ha := norm_augmentation (example₄ ^ m)
  set y := augmentation ℂ (loop root) adjFin (jonesRep root 3 (example₄ ^ m) : TLFin ℂ (loop root) 3)
  have hψ : ∀ i, rep₄ (loop root) (e ℂ (loop root) adjFin i) = planeE₀ (loop root)
      ∨ rep₄ (loop root) (e ℂ (loop root) adjFin i) = planeE₁ (loop root) := fun i => by fin_cases i <;> simp
  have hL := (norm_entries (rep₄ (loop root)) hψ (example₄ ^ m) (1, 0) energy_left).1
  have hR := (norm_entries (rep₄ (loop root)) hψ (example₄ ^ m) (0, 1) energy_right).2
  rw [planeTr] at h3
  set p := (rep₄ (loop root) (jonesRep root 3 (example₄ ^ m)) (1, 0)).1
  set q := (rep₄ (loop root) (jonesRep root 3 (example₄ ^ m)) (0, 1)).2
  rw [loop_root] at h3
  have h4 : spaceTr (exampleOp ^ m) = (25 / 11 : ℂ) * ((1296 / 625 : ℂ) * x + (779 / 625 : ℂ) * y - p - q) := by
    linear_combination (-25 / 11 : ℂ) * h3
  have h5 : ‖spaceTr (exampleOp ^ m)‖ ≤ 3 * (3 * |B| + 8) := by
    rw [h4, norm_mul]
    have n1 := norm_sub_le ((1296 / 625 : ℂ) * x + (779 / 625 : ℂ) * y - p) q
    have n2 := norm_sub_le ((1296 / 625 : ℂ) * x + (779 / 625 : ℂ) * y) p
    have n3 := norm_add_le ((1296 / 625 : ℂ) * x) ((779 / 625 : ℂ) * y)
    rw [norm_mul, norm_mul] at n3
    norm_num at n3 ⊢
    nlinarith [abs_nonneg B, norm_nonneg x]
  have h6 := hM m hm
  rw [normSq_eq_norm_sq] at h6
  exact absurd (pow_le_pow_left₀ (norm_nonneg _) h5 2) (not_le.2 h6)

end ExchangeExample

end QOU.LinkCarrier
