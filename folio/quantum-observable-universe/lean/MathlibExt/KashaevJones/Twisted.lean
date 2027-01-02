import MathlibExt.KashaevJones.OpenInvariant

/-!
# Twisting an enhanced Yang–Baxter operator

Let `S = (R, μ, α, β)` be an enhanced Yang–Baxter operator, `P`, `D` invertible operators on `V` with `D μ = μ D` and
`(D ⊗ D) R = R (D ⊗ D)`, and `c` a unit. Then

`S.twisted = (c (P ⊗ P D) R (P ⊗ P D)⁻¹, (P D) μ (P D)⁻¹, c α, β)`

is an enhanced Yang–Baxter operator. For the Yang–Baxter equation, `Z = P ⊗ P D ⊗ P D²` conjugates both `R ⊗ 1` and
`1 ⊗ R` to the twisted ones (up to `c`), because `Z = (P ⊗ P D ⊗ 1)(1 ⊗ 1 ⊗ P D²)` and
`Z = (P ⊗ 1 ⊗ 1)(1 ⊗ P ⊗ P D)(1 ⊗ D ⊗ D)`. For the traces, `P ⊗ 1` comes out of the trace over the second factor, and
`1 ⊗ P D` cancels by the cyclic property.

-- Ref: [murakami-murakami2001] Lemma 4.8
-/

namespace MathlibExt.KashaevJones

open Finsupp

variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι]

/-- A unit `Z` that conjugates two operators, up to the same scalar, carries the braid relation over. -/
theorem braid_of_conj {A : Type*} [Ring A] [Algebra R A] {Z : Aˣ} {a b a' b' : A} (c : R)
    (ha : a' * Z.1 = c • (Z.1 * a)) (hb : b' * Z.1 = c • (Z.1 * b)) (h : a * b * a = b * a * b) :
    a' * b' * a' = b' * a' * b' := by
  have key : ∀ {x y z x' y' z' : A}, x' * Z.1 = c • (Z.1 * x) → y' * Z.1 = c • (Z.1 * y) → z' * Z.1 = c • (Z.1 * z) →
      x' * y' * z' * Z.1 = (c * c * c) • (Z.1 * (x * y * z)) := by
    intro x y z x' y' z' hx hy hz
    rw [mul_assoc, hz, mul_smul_comm, mul_assoc x', ← mul_assoc y', hy, smul_mul_assoc, mul_smul_comm, ← mul_assoc x',
      ← mul_assoc x', hx, smul_mul_assoc, smul_mul_assoc, smul_smul, smul_smul]
    simp only [mul_assoc]
  refine Z.isUnit.mul_right_cancel ?_
  rw [key ha hb ha, key hb ha hb, h]

variable (S : Enhanced R ι) (P D : (Op R ι)ˣ) (c : Rˣ)

/-- `P ⊗ P D` as a unit. -/
noncomputable def twU : (Op R (ι × ι))ˣ :=
  Units.map (ampL (R := R) (J := ι) (K := ι)).toMonoidHom P * Units.map (ampR (R := R) (J := ι) (K := ι)).toMonoidHom (P * D)

omit [Fintype ι] in
theorem twU_val : (twU P D).1 = ampL P.1 * ampR (P * D : (Op R ι)ˣ).1 := rfl

omit [Fintype ι] in
theorem twU_inv : ((twU P D)⁻¹).1 = ampR ((P * D : (Op R ι)ˣ)⁻¹).1 * ampL (P⁻¹).1 := by rw [twU, mul_inv_rev]; rfl

/-- `c (P ⊗ P D) R (P ⊗ P D)⁻¹`. -/
noncomputable def twBr : (Op R (ι × ι))ˣ :=
  Units.map (algebraMap R (Op R (ι × ι))).toMonoidHom c * (twU P D * S.br * (twU P D)⁻¹)

theorem twBr_val : (twBr S P D c).1 = (c : R) • ((twU P D).1 * S.br.1 * ((twU P D)⁻¹).1) := by
  rw [Algebra.smul_def]; rfl

theorem twBr_inv : ((twBr S P D c)⁻¹).1 = ((c⁻¹ : Rˣ) : R) • ((twU P D).1 * (S.br⁻¹).1 * ((twU P D)⁻¹).1) := by
  rw [Algebra.smul_def, twBr, mul_inv_rev, ← map_inv, mul_inv_rev, mul_inv_rev, inv_inv]
  exact ((Algebra.commutes _ _).symm.trans (by rw [← mul_assoc]; rfl))

theorem twBr_mul : (twBr S P D c).1 * (twU P D).1 = (c : R) • ((twU P D).1 * S.br.1) := by
  rw [twBr_val, smul_mul_assoc, mul_assoc, Units.inv_mul, mul_one]

variable {S P D}

theorem tw_yb (hDS : Commute (ampL D.1 * ampR D.1) S.br.1) :
    (ampL (twBr S P D c).1 * last2 (twBr S P D c).1 * ampL (twBr S P D c).1 : Op R ((ι × ι) × ι)) =
      last2 (twBr S P D c).1 * ampL (twBr S P D c).1 * last2 (twBr S P D c).1 := by
  let Z : (Op R ((ι × ι) × ι))ˣ := Units.map (ampL (R := R) (J := ι × ι) (K := ι)).toMonoidHom (twU P D) *
    Units.map (ampR (R := R) (J := ι × ι) (K := ι)).toMonoidHom (P * D * D)
  have hZ : Z.1 = ampL (twU P D).1 * ampR (P * D * D : (Op R ι)ˣ).1 := rfl
  have hZ' : Z.1 = ampL (ampL P.1) * last2 ((twU P D).1 * (ampL D.1 * ampR D.1)) := by
    rw [hZ, twU_val, map_mul ampL, map_mul last2, map_mul last2, map_mul last2, last2_ampL, last2_ampL, last2_ampR,
      last2_ampR, Units.val_mul P, map_mul ampR, map_mul ampL, Units.val_mul, Units.val_mul P, map_mul ampR (_ * _) D.1]
    have h : Commute (ampR (P.1 * D.1) : Op R ((ι × ι) × ι)) (ampL (ampR D.1)) := (ampL_comm_ampR _ _).symm
    simp only [mul_assoc]
    rw [← mul_assoc (ampR (P.1 * D.1)) (ampL (ampR D.1)), h.eq, mul_assoc]
  refine braid_of_conj (A := Module.End R (((ι × ι) × ι) →₀ R)) (Z := Z) (c : R) ?_ ?_ S.yb
  · rw [hZ, ← mul_assoc, ← map_mul, twBr_mul, map_smul, map_mul, smul_mul_assoc, mul_assoc (ampL _),
      ampL_comm_ampR, mul_assoc (ampL _)]
  · have h1 : (twBr S P D c).1 * ((twU P D).1 * (ampL D.1 * ampR D.1)) =
        (c : R) • ((twU P D).1 * (ampL D.1 * ampR D.1) * S.br.1) := by
      rw [← mul_assoc, twBr_mul, smul_mul_assoc, mul_assoc, mul_assoc, hDS.eq]
    rw [hZ', ← mul_assoc, ← ampL_ampL_comm_last2, mul_assoc, ← map_mul, h1, map_smul, map_mul last2 _ S.br.1,
      mul_smul_comm, ← mul_assoc]

theorem tw_mu_comm (hD : Commute D.1 S.mu) {μ' : Op R ι} (hμ : μ' * (P * D : (Op R ι)ˣ).1 = (P * D : (Op R ι)ˣ).1 * S.mu) :
    μ' * P.1 = P.1 * S.mu := by
  have h1 := congrArg (· * (D⁻¹).1) hμ
  simp only [Units.val_mul, mul_assoc, Units.mul_inv, mul_one] at h1
  rw [h1, ← mul_assoc D.1, hD.eq, mul_assoc S.mu, Units.mul_inv, mul_one]

theorem tw_comm (hD : Commute D.1 S.mu) {μ' : Op R ι}
    (hμ : μ' * (P * D : (Op R ι)ˣ).1 = (P * D : (Op R ι)ˣ).1 * S.mu) :
    ampL μ' * ampR μ' * (twBr S P D c).1 = (twBr S P D c).1 * (ampL μ' * ampR μ') := by
  have h1 : ampL μ' * ampR μ' * (twU P D).1 = (twU P D).1 * (ampL S.mu * ampR S.mu) := by
    have e : ∀ a b a' b' : Op R ι, (ampL a * ampR b * (ampL a' * ampR b') : Op R (ι × ι)) = ampL (a * a') * ampR (b * b') :=
      fun a b a' b' => by
        rw [map_mul, map_mul, mul_assoc, ← mul_assoc (ampR b), ← ampL_comm_ampR]; simp only [mul_assoc]
    rw [twU_val, e, e, hμ, tw_mu_comm hD hμ]
  refine (twU P D).isUnit.mul_right_cancel ?_
  rw [mul_assoc, twBr_mul, mul_smul_comm, ← mul_assoc, h1, mul_assoc, S.comm, mul_assoc (twBr S P D c).1, h1,
    ← mul_assoc (twBr S P D c).1, twBr_mul, smul_mul_assoc, mul_assoc]

theorem tw_pTr {μ' : Op R ι} (hμ : μ' * (P * D : (Op R ι)ˣ).1 = (P * D : (Op R ι)ˣ).1 * S.mu) (B : Op R (ι × ι)) :
    pTr ((twU P D).1 * B * ((twU P D)⁻¹).1 * ampR μ') = P.1 * pTr (B * ampR S.mu) * (P⁻¹).1 := by
  have h2 : ((P * D : (Op R ι)ˣ)⁻¹).1 * μ' = S.mu * ((P * D : (Op R ι)ˣ)⁻¹).1 := by
    rw [Units.inv_mul_eq_iff_eq_mul, ← mul_assoc, ← hμ, mul_assoc, Units.mul_inv, mul_one]
  have e : (twU P D).1 * B * ((twU P D)⁻¹).1 * ampR μ' =
      ampL P.1 * (ampR (P * D : (Op R ι)ˣ).1 * (B * ampR S.mu * ampR ((P * D : (Op R ι)ˣ)⁻¹).1)) * ampL (P⁻¹).1 := by
    rw [twU_val, twU_inv]
    simp only [mul_assoc]
    rw [ampL_comm_ampR (P⁻¹).1 μ', ← mul_assoc (ampR ((P * D : (Op R ι)ˣ)⁻¹).1), ← map_mul, h2, map_mul]
    simp only [mul_assoc]
  rw [e, pTr_ampL_right, pTr_ampL_left, pTr_ampR_comm, mul_assoc (B * ampR S.mu), ← map_mul, Units.inv_mul, map_one,
    mul_one]

/-- **The twisted enhanced Yang–Baxter operator.** -/
noncomputable def Enhanced.twisted (S : Enhanced R ι) (P D : (Op R ι)ˣ) (c : Rˣ) (μ' : Op R ι) (hD : Commute D.1 S.mu)
    (hμ : μ' * (P * D : (Op R ι)ˣ).1 = (P * D : (Op R ι)ˣ).1 * S.mu)
    (hDS : Commute (ampL D.1 * ampR D.1) S.br.1) : Enhanced R ι where
  br := twBr S P D c
  mu := μ'
  al := c * S.al
  be := S.be
  yb := tw_yb c hDS
  comm := tw_comm c hD hμ
  pos := by
    rw [twBr_val, smul_mul_assoc, map_smul, tw_pTr hμ, S.pos, mul_smul_comm, smul_mul_assoc, mul_one, Units.mul_inv,
      smul_smul, ← Units.val_mul, mul_assoc]
  neg := by
    rw [twBr_inv, smul_mul_assoc, map_smul, tw_pTr hμ, S.neg, mul_smul_comm, smul_mul_assoc, mul_one, Units.mul_inv,
      smul_smul, ← Units.val_mul, mul_inv, mul_assoc]

end MathlibExt.KashaevJones
