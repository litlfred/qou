import QOU.StandardModel.AntiparticleDualWeightTrace

/-!
# QOU.StandardModel.AntiparticleCPImageMass: the CP image acts on the mass as `q ↦ q⁻¹`

Owner card 2026-12-07 16:31Z: the antiparticle is the **CP image** of the particle, the mirror
word (`σᵢ^ε ↦ σᵢ^{-ε}`, letters kept in order) with the dual weights (`K ↦ K⁻¹`). Under Route A
(same word, dual weights) `AntiparticleDualWeightTrace` proved that every antiparticle has its
particle's weighted trace, which retired named choice N32. This file asks the same question for
the CP image, on three strands, over any commutative ring `R` with `q * qi = 1`.

Notation. For a function `F` of `(q, qi)`, the **bar image** is `F` with `q` and `qi` exchanged.
On `ℤ[q, q⁻¹]` this is the bar involution `q ↦ q⁻¹` (Kassel–Turaev, *Braid Groups*, §5;
Jones 1987, §4).

* `trace_mirror_bar` (no hypothesis on `q`): the weighted trace of the mirror word is the bar
  image of the weighted trace of the word, `tr(K ρ_q(β̄)) = tr(K ρ_{q⁻¹}(β))|_{K at q⁻¹}`.
  Proof: let `J` reverse every weight line (`index ↦ 7 − index`). Then `J ρ_q(σᵢ^{-1}) J`
  is `ρ_{q⁻¹}(σᵢ)` and `J K_q J = K_{q⁻¹}`, entry by entry.
* `trace_cp_bar` (`q * qi = 1`): the CP image (mirror word, dual weights) has the bar image of
  the particle's weighted trace. The dual weights do not compensate the mirror: by
  `trace_dual_weight` they change nothing, so the CP image reads exactly like the mirror.
* `trace_cp_sector_bar`: the same for the sector traces of `def:sector-labelled-mass`.
* `massCP_eq_bar`: for the framing-corrected mass `q^{-2w} tr(K ρ(β))` of `def:mass-identity`
  (with `w` the writhe, written with natural powers of `q` and `qi`), the mass of the CP image
  is the bar image of the particle's mass. So **the CP image has the particle's mass if and only
  if the particle's mass is bar invariant**.
* `electron_cp_ratio`, `electron_cp_ne`: the electron `σ₀σ₁σ₀` is not bar invariant. Its CP
  image has `q⁶` times its mass; the two are equal only if `q⁶ = 1` (named hypothesis
  `q ^ 6 ≠ 1` in `electron_cp_ne`).
* `muon_cp_values`: the muon `σ₀⁴σ₁⁻¹`, in closed form; the ratio of its CP image to it is not a
  power of `q`, so no change of framing normalisation removes the mismatch.

So, given the CP image, "every antiparticle has its particle's mass" is **not** a theorem at a
fixed `q`: it is the bar invariance of the mass, which fails on every word whose closure is a
chiral oriented link (electron, meson, muon, tau). What does hold is the bar law. Equality of the
compared masses needs the readout of the antiparticle at `q⁻¹` (N32,
`QOU.MassTheory.InvariantsBeyondMassTrace.AntiparticleReadout`, `antiparticle_mass_eq`), or the
same clause inside the definition (the qCPT of `MarkovTraceSymmetries.qcpt_law`).

Since the owner card of 2026-12-29 the antiparticle is the dual process and the CP image is its
mirror picture; the equality of masses is proved in `QOU.StandardModel.AntiparticleDual`.

No numerical value of `q` and no measured value enters. No `sorry`, no new axiom.

Ref: [leitner2026] `def:antiparticle`, `def:antiparticle-mass-readout`, `def:mass-identity`,
`def:sector-labelled-mass`; [jones1987] Jones, *Hecke algebra representations of braid groups
and link polynomials*, Ann. Math. 126 (1987), §4–5 (mirror image and `t ↦ t⁻¹`);
[kassel2008] Kassel–Turaev, *Braid Groups*, GTM 247 (2008), §5.
-/

set_option autoImplicit false
set_option maxHeartbeats 4000000

namespace QOU.StandardModel.AntiparticleCPImageMass

open Finset QOU.StandardModel.AntiparticleDualWeightTrace

variable {R : Type*} [CommRing R] (q qi : R)

/-! ### Reversing every weight line -/

/-- Conjugation by `J`, the permutation matrix that reverses every weight line: on the index
`4a + 2b + c` it is `7 − (4a + 2b + c)`, i.e. `(a, b, c) ↦ (1 − a, 1 − b, 1 − c)`. -/
def cj (A : M8 (R := R)) : M8 (R := R) := kop fun i j => ent A (Fin.rev i) (Fin.rev j)

theorem cj_apply (A : M8 (R := R)) (i j : Fin 8) : ent (cj A) i j = ent A (Fin.rev i) (Fin.rev j) :=
  ent_kop _ i j

theorem cj_mul (A B : M8 (R := R)) : cj (A * B) = cj A * cj B := by
  refine ext_ent fun i j => ?_
  rw [ent_mul, cj_apply, ent_mul]
  simp only [cj_apply]
  exact (Equiv.sum_comp Fin.revPerm (fun k => ent A (Fin.rev i) k * ent B k (Fin.rev j))).symm.trans
    (by simp)

theorem cj_one : cj (1 : M8 (R := R)) = 1 := by
  refine ext_ent fun i j => ?_
  simp [cj_apply, ent_one, Fin.rev_inj]

theorem trace_cj (A : M8 (R := R)) : trace (cj A) = trace A := by
  rw [trace_eq_sum_ent, trace_eq_sum_ent]
  simp only [cj_apply]
  exact Equiv.sum_comp Fin.revPerm (fun i => ent A i i)

theorem cj_g0 : cj (g0 q qi) = g0inv qi q := by
  refine ext_ent fun i j => ?_; rw [cj_apply]; fin_cases i <;> fin_cases j <;> simp [g0, g0inv, ent_kop]
theorem cj_g1 : cj (g1 q qi) = g1inv qi q := by
  refine ext_ent fun i j => ?_; rw [cj_apply]; fin_cases i <;> fin_cases j <;> simp [g1, g1inv, ent_kop]
theorem cj_g0inv : cj (g0inv q qi) = g0 qi q := by
  refine ext_ent fun i j => ?_; rw [cj_apply]; fin_cases i <;> fin_cases j <;> simp [g0, g0inv, ent_kop]
theorem cj_g1inv : cj (g1inv q qi) = g1 qi q := by
  refine ext_ent fun i j => ?_; rw [cj_apply]; fin_cases i <;> fin_cases j <;> simp [g1, g1inv, ent_kop]
/-- `J K_q J = K_{q⁻¹}`; note `Kp qi q` is literally `Km q qi`. -/
theorem cj_Kp : cj (Kp q qi) = Kp qi q := by
  refine ext_ent fun i j => ?_; rw [cj_apply]; fin_cases i <;> fin_cases j <;> simp [Kp, ent_kop]
theorem Kp_swap : Kp qi q = Km q qi := rfl
theorem cj_sec (k : Fin 4) : cj (sec (R := R) k) = sec (Fin.rev k) := by
  refine ext_ent fun i j => ?_; rw [cj_apply]
  fin_cases k <;> fin_cases i <;> fin_cases j <;> simp [sec, sec0, sec1, sec2, sec3, ent_kop]

/-! ### The mirror word -/

/-- The mirror: every crossing reversed, letters kept in order. -/
def mirrorW (w : Word) : Word := w.map fun s => (s.1, !s.2)

theorem cj_gen_mirror (s : Fin 2 × Bool) : cj (gen q qi (s.1, !s.2)) = gen qi q s := by
  obtain ⟨i, b⟩ := s
  fin_cases i <;> cases b <;> simp [gen, cj_g0, cj_g1, cj_g0inv, cj_g1inv]

theorem cj_rho_mirror (w : Word) : cj (rho q qi (mirrorW w)) = rho qi q w := by
  induction w with
  | nil => simp [mirrorW, rho, cj_one]
  | cons s w ih =>
    simp only [mirrorW, List.map_cons, rho] at ih ⊢
    rw [cj_mul, cj_gen_mirror, ih]

/-- **The mirror is the bar involution on the weighted trace** (no hypothesis on `q`). -/
theorem trace_mirror_bar (w : Word) :
    trace (Kp q qi * rho q qi (mirrorW w)) = trace (Kp qi q * rho qi q w) := by
  rw [← trace_cj, cj_mul, cj_Kp, cj_rho_mirror]

/-- Sector version: the mirror carries sector `k` to the bar image of sector `3 − k`. -/
theorem trace_mirror_sector_bar (k : Fin 4) (w : Word) :
    trace (sec k * Kp q qi * rho q qi (mirrorW w)) =
      trace (sec (Fin.rev k) * Kp qi q * rho qi q w) := by
  rw [← trace_cj, cj_mul, cj_mul, cj_sec, cj_Kp, cj_rho_mirror]

/-! ### The CP image: mirror word and dual weights -/

/-- **CP image, weighted trace.** The mirror word read with the dual weights has the bar image
of the particle's weighted trace. The dual weights change nothing (`trace_dual_weight`). -/
theorem trace_cp_bar (h : q * qi = 1) (w : Word) :
    trace (Km q qi * rho q qi (mirrorW w)) = trace (Kp qi q * rho qi q w) := by
  rw [trace_dual_weight q qi h, trace_mirror_bar]

/-- **CP image, sector traces.** The antiparticle of the particle in sector `k` sits in sector
`3 − k` with the dual weights; its trace is the bar image of the particle's sector `3 − k`. -/
theorem trace_cp_sector_bar (h : q * qi = 1) (k : Fin 4) (w : Word) :
    trace (sec (Fin.rev k) * Km q qi * rho q qi (mirrorW w)) =
      trace (sec (Fin.rev k) * Kp qi q * rho qi q w) := by
  rw [trace_dual_sector q qi h, trace_mirror_sector_bar]

/-! ### The framing-corrected mass -/

/-- Number of positive letters. -/
def npos (w : Word) : ℕ := (w.filter fun s => s.2).length
/-- Number of negative letters. -/
def nneg (w : Word) : ℕ := (w.filter fun s => !s.2).length

theorem npos_mirror (w : Word) : npos (mirrorW w) = nneg w := by
  induction w with
  | nil => rfl
  | cons s w ih =>
    obtain ⟨i, b⟩ := s
    cases b <;> simp_all [npos, nneg, mirrorW, List.filter_cons]

theorem nneg_mirror (w : Word) : nneg (mirrorW w) = npos w := by
  induction w with
  | nil => rfl
  | cons s w ih =>
    obtain ⟨i, b⟩ := s
    cases b <;> simp_all [npos, nneg, mirrorW, List.filter_cons]

/-- The framing-corrected mass `q^{-2w} tr(K⊗K⊗K ρ(β))` of `def:mass-identity`, with
`q^{-2w} = qi^{2 n₊} q^{2 n₋}`. On the `(2,1)` block this is
`QOU.MassTheory.InvariantsBeyondMassTrace.mass3` (`mass3_spin_split`). -/
noncomputable def mass (w : Word) : R := qi ^ (2 * npos w) * q ^ (2 * nneg w) * trace (Kp q qi * rho q qi w)

/-- The mass of the CP image: the mirror word, its own framing correction, the dual weights. -/
noncomputable def massCP (w : Word) : R :=
  qi ^ (2 * npos (mirrorW w)) * q ^ (2 * nneg (mirrorW w)) * trace (Km q qi * rho q qi (mirrorW w))

/-- The mirror alone: its mass is the bar image (no hypothesis on `q`). -/
theorem mass_mirror_eq_bar (w : Word) : mass q qi (mirrorW w) = mass qi q w := by
  rw [mass, mass, trace_mirror_bar, npos_mirror, nneg_mirror]; ring

/-- The dual weights alone (Route A) leave the mass unchanged. -/
theorem mass_dual_eq (h : q * qi = 1) (w : Word) :
    qi ^ (2 * npos w) * q ^ (2 * nneg w) * trace (Km q qi * rho q qi w) = mass q qi w := by
  rw [mass, trace_dual_weight q qi h]

/-- **The CP image acts on the mass as the bar involution.** -/
theorem massCP_eq_bar (h : q * qi = 1) (w : Word) : massCP q qi w = mass qi q w := by
  rw [massCP, mass, trace_cp_bar q qi h, npos_mirror, nneg_mirror]; ring

/-- **Criterion.** The CP image has the particle's mass iff the particle's mass is bar invariant. -/
theorem massCP_eq_iff (h : q * qi = 1) (w : Word) :
    massCP q qi w = mass q qi w ↔ mass qi q w = mass q qi w := by
  rw [massCP_eq_bar q qi h]

/-! ### The obstruction on the ledger words -/

/-- The electron `σ₀σ₁σ₀`. -/
def electron : Word := [(0, true), (1, true), (0, true)]
/-- The muon `σ₀⁴σ₁⁻¹`. -/
def muon : Word := [(0, true), (0, true), (0, true), (0, true), (1, false)]

theorem rho_electron (h : q * qi = 1) : rho q qi electron = g0g1L q qi * g0 q qi := by
  simp only [electron, rho, gen, mul_one]
  rw [← mul_assoc, g0g1_eq q qi h]

theorem trace_electron (h : q * qi = 1) :
    trace (Kp q qi * rho q qi electron) = q ^ 6 + q ^ 4 + q ^ 2 + 1 := by
  rw [rho_electron q qi h]
  simp [trace_eq_sum_ent, ent_mul, ent_kop, Fin.sum_univ_succ, Kp, g0g1L, g0]
  linear_combination (q ^ 4 - q ^ 3 * qi + q ^ 2 * qi ^ 2 + q ^ 2 + q * qi + 1) * h

/-- **Electron.** The CP image of the electron has `q⁶` times the electron's mass. -/
theorem electron_cp_ratio (h : q * qi = 1) : massCP q qi electron = q ^ 6 * mass q qi electron := by
  have h' : qi * q = 1 := by rw [mul_comm]; exact h
  rw [massCP_eq_bar q qi h, mass, mass, trace_electron q qi h, trace_electron qi q h']
  simp only [electron, npos, nneg, List.filter_cons, List.filter_nil, List.length_cons,
    List.length_nil, if_true, if_false, Bool.not_true, Bool.false_eq_true]
  linear_combination
    (-q ^ 11 * qi ^ 5 - q ^ 10 * qi ^ 4 - q ^ 9 * qi ^ 5 - q ^ 9 * qi ^ 3 - q ^ 8 * qi ^ 4
      - q ^ 8 * qi ^ 2 - q ^ 7 * qi ^ 5 - q ^ 7 * qi ^ 3 - q ^ 7 * qi - q ^ 6 * qi ^ 4
      - q ^ 6 * qi ^ 2 - q ^ 6) * h

/-- **Electron, the obstruction.** In a domain, if `q⁶ ≠ 1` and the electron's mass is nonzero,
the CP image of the electron does not have the electron's mass. -/
theorem electron_cp_ne [IsDomain R] (h : q * qi = 1) (h6 : q ^ 6 ≠ 1)
    (hm : mass q qi electron ≠ 0) : massCP q qi electron ≠ mass q qi electron := by
  intro he
  rw [electron_cp_ratio q qi h] at he
  have : (q ^ 6 - 1) * mass q qi electron = 0 := by linear_combination he
  rcases mul_eq_zero.mp this with h0 | h0
  · exact h6 (sub_eq_zero.mp h0)
  · exact hm h0

/-! ### The muon: the ratio is not a power of `q` -/

/-- The Hecke quadratic `σ₀² = (q − q⁻¹)σ₀ + 1`, entry by entry. -/
theorem g0_sq (h : q * qi = 1) : g0 q qi * g0 q qi = (q - qi) • g0 q qi + 1 := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j
  all_goals simp [g0, ent_mul, ent_kop, ent_add, ent_smul, ent_one, Fin.sum_univ_succ]
  all_goals (first | ring1 | linear_combination h | linear_combination -h)

theorem g0_g0_mul (h : q * qi = 1) (Y : M8 (R := R)) :
    g0 q qi * (g0 q qi * Y) = (q - qi) • (g0 q qi * Y) + Y := by
  rw [← mul_assoc, g0_sq q qi h, add_mul, smul_mul_assoc, one_mul]

theorem trace_muon (h : q * qi = 1) :
    q ^ 6 * trace (Kp q qi * rho q qi muon) = (q ^ 2 + 1) * (q ^ 8 + q ^ 4 - q ^ 2 + 1) := by
  simp only [muon, rho, gen, mul_one]
  simp only [g0_g0_mul q qi h, mul_add, mul_smul_comm, trace_add,
    trace_smul, smul_eq_mul, smul_add]
  simp [trace_eq_sum_ent, ent_mul, ent_kop, Fin.sum_univ_succ, Kp, g0, g1inv]
  linear_combination
    (q ^ 11 * qi - 2 * q ^ 10 * qi ^ 2 + q ^ 10 + q ^ 9 * qi + 2 * q ^ 8 * qi ^ 4 + q ^ 8
      - q ^ 7 * qi ^ 5 - 2 * q ^ 7 * qi ^ 3 + q ^ 7 * qi - q ^ 6 * qi ^ 4 + q ^ 6
      + q ^ 5 * qi ^ 5 + q ^ 4 * qi ^ 4 + q ^ 3 * qi ^ 3 + q ^ 2 * qi ^ 2 + q * qi + 1) * h

/-- **Muon.** `q¹² m(μ) = (q²+1)(q⁸+q⁴−q²+1)` and `m(CP μ) = q²(q²+1)(q⁸−q⁶+q⁴+1)`. The
ratio `q¹⁴ (q⁸−q⁶+q⁴+1)/(q⁸+q⁴−q²+1)` is not a power of `q`, so no framing convention
`c^{writhe}` makes the CP image of the muon weigh what the muon weighs. -/
theorem muon_cp_values (h : q * qi = 1) :
    q ^ 12 * mass q qi muon = (q ^ 2 + 1) * (q ^ 8 + q ^ 4 - q ^ 2 + 1) ∧
      massCP q qi muon = q ^ 2 * (q ^ 2 + 1) * (q ^ 8 - q ^ 6 + q ^ 4 + 1) := by
  have h' : qi * q = 1 := by rw [mul_comm]; exact h
  have hW := trace_muon q qi h
  have hW' := trace_muon qi q h'
  have hp : npos muon = 4 := rfl
  have hn : nneg muon = 1 := rfl
  constructor
  · rw [mass, hp, hn]
    set W := trace (Kp q qi * rho q qi muon)
    linear_combination (W * q ^ 6 * (q * qi + 1) * (q ^ 2 * qi ^ 2 + 1) * (q ^ 4 * qi ^ 4 + 1)) * h
      + hW
  · rw [massCP_eq_bar q qi h, mass, hp, hn]
    set W := trace (Kp qi q * rho qi q muon)
    linear_combination q ^ 12 * hW' +
      (-W * q ^ 11 * qi ^ 5 - W * q ^ 10 * qi ^ 4 - W * q ^ 9 * qi ^ 3 - W * q ^ 8 * qi ^ 2
        + q ^ 11 * qi ^ 9 + q ^ 11 * qi ^ 7 + q ^ 11 * qi ^ 5 + q ^ 10 * qi ^ 8 + q ^ 10 * qi ^ 6
        + q ^ 10 * qi ^ 4 + q ^ 9 * qi ^ 7 + q ^ 9 * qi ^ 5 + q ^ 9 * qi ^ 3 + q ^ 8 * qi ^ 6
        + q ^ 8 * qi ^ 4 + q ^ 8 * qi ^ 2 + q ^ 7 * qi ^ 5 + q ^ 7 * qi ^ 3 + q ^ 7 * qi
        + q ^ 6 * qi ^ 4 + q ^ 6 * qi ^ 2 + q ^ 6 + q ^ 5 * qi ^ 3 + q ^ 5 * qi + q ^ 4 * qi ^ 2
        + q ^ 4 + q ^ 3 * qi + q ^ 2) * h

end QOU.StandardModel.AntiparticleCPImageMass
