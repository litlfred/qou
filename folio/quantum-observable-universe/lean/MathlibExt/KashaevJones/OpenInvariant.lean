import MathlibExt.KashaevJones.Enhanced

/-!
# The open invariant `T_{S,1}` of an enhanced Yang–Baxter operator

`openInv S n b` is `T_{S,1}(b)`, an operator on the first strand, for a braid `b` on `n + 1` strands
(Murakami–Murakami, §1).

* `openInv_stab`, `openInv_stabInv`: stabilisation does not change it.
* `tr_openInv_conj`: conjugation does not change `Sp₁(T_{S,1}(b) μ)`.
* `openTr_comm`: it commutes with every operator that acts by skew-primitive elements commuting with `R`.
* `openInv_twist`: enhanced operators that differ by a twist have conjugate open invariants
  (Lemma 4.8 of Murakami–Murakami and the conclusion drawn from it).
* `openInv_map`: it is compatible with change of the ground ring.

-- Ref: [murakami-murakami2001] §1, Lemma 4.8
-/

namespace MathlibExt.KashaevJones

open Finsupp QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance

variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι]

/-- Cyclicity of the operator trace in the factor that is traced. -/
theorem pTr_ampR_comm {J : Type*} [Fintype J] (f : Op R (J × ι)) (u : Op R ι) :
    pTr (ampR u * f) = pTr (f * ampR u) := by
  refine op_ext fun a => ?_
  ext b
  rw [pTr_single, pTr_single]
  have h1 : ∀ x, (ampR u * f : Op R (J × ι)) (single (a, x) 1) (b, x) =
      ∑ y, f (single (a, x) 1) (b, y) * u (single y 1) x := by
    intro x
    rw [mul_single_apply, Fintype.sum_prod_type, Finset.sum_eq_single b]
    · refine Finset.sum_congr rfl fun y _ => ?_
      rw [ampR_single, mapDomain_apply_of_injective (f := fun x : ι => (b, x)) (fun _ _ h => (Prod.mk.inj h).2)]
    · intro c _ hc
      refine Finset.sum_eq_zero fun y _ => ?_
      rw [ampR_single, mapDomain_notin_range, mul_zero]
      rintro ⟨z, hz⟩; exact hc (Prod.mk.inj hz).1
    · simp
  have h2 : ∀ x, (f * ampR u : Op R (J × ι)) (single (a, x) 1) (b, x) =
      ∑ y, u (single x 1) y * f (single (a, y) 1) (b, x) := by
    intro x
    rw [mul_single_apply, Fintype.sum_prod_type, Finset.sum_eq_single a]
    · refine Finset.sum_congr rfl fun y _ => ?_
      rw [ampR_single, mapDomain_apply_of_injective (f := fun x : ι => (a, x)) (fun _ _ h => (Prod.mk.inj h).2)]
    · intro c _ hc
      refine Finset.sum_eq_zero fun y _ => ?_
      rw [ampR_single, mapDomain_notin_range, zero_mul]
      rintro ⟨z, hz⟩; exact hc (Prod.mk.inj hz).1.symm
    · simp
  simp only [h1, h2]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => mul_comm _ _

theorem sp_lst_comm {n : ℕ} (f : Op R (Strand ι (n + 1))) (u : Op R ι) : sp (lst u * f) = sp (f * lst u) :=
  pTr_ampR_comm (J := Strand ι n) f u

/-! ### The invariant and stabilisation -/

namespace Enhanced

variable (S : Enhanced R ι)

/-- The braid representation of an enhanced Yang–Baxter operator. -/
noncomputable def rep (n : ℕ) : BraidGroup n →* (Op R (Strand ι (n + 1)))ˣ := braidRep S.br S.yb n

/-- **`T_{S,1}(b) = α^{-w(b)} β^{-(n+1)} Sp₂ ⋯ Sp_{n+1} (b_R(b) (1 ⊗ μ ⊗ ⋯ ⊗ μ))`** for a braid `b` on
`n + 1` strands, with writhe `w(b)`. It is an operator on the first strand. -/
noncomputable def openInv (n : ℕ) (b : BraidGroup n) : Op R (Strand ι 1) :=
  ((S.al ^ (-writhe n b) * S.be ^ (-((n : ℤ) + 1)) : Rˣ) : R) • openTr S.mu n (S.rep n b).1

theorem rep_incl (n : ℕ) (b : BraidGroup n) : (S.rep (n + 1) (incl n b)).1 = up (S.rep n b).1 :=
  braidRep_incl S.br S.yb n b

theorem openInv_stab (n : ℕ) (b : BraidGroup n) :
    S.openInv (n + 1) (incl n b * σ (Fin.last n)) = S.openInv n b := by
  have h : openTr S.mu (n + 1) (S.rep (n + 1) (incl n b * σ (Fin.last n))).1 =
      ((S.al * S.be : Rˣ) : R) • openTr S.mu n (S.rep n b).1 := by
    rw [openTr_succ, map_mul (S.rep (n + 1)), Units.val_mul, rep_incl]
    change openTr S.mu n (sp (up _ * (braidRep S.br S.yb (n + 1) (σ (Fin.last n))).1 * lst S.mu)) = _
    rw [braidRep_σ, Fin.val_last, gen_last, mul_assoc, ← lst2_ampR, ← map_mul lst2, sp_up_mul, sp_lst2, S.pos,
      map_smul, map_one, mul_smul_comm, mul_one, map_smul]
  rw [openInv, openInv, h, smul_smul, ← Units.val_mul]
  congr 2
  rw [writhe_mul, writhe_incl, writhe_σ, mul_mul_mul_comm, ← zpow_add_one, ← zpow_add_one]
  push_cast
  congr 2
  all_goals ring

theorem openInv_stabInv (n : ℕ) (b : BraidGroup n) :
    S.openInv (n + 1) (incl n b * (σ (Fin.last n))⁻¹) = S.openInv n b := by
  have h : openTr S.mu (n + 1) (S.rep (n + 1) (incl n b * (σ (Fin.last n))⁻¹)).1 =
      ((S.al⁻¹ * S.be : Rˣ) : R) • openTr S.mu n (S.rep n b).1 := by
    rw [openTr_succ, map_mul (S.rep (n + 1)), Units.val_mul, rep_incl, map_inv]
    change openTr S.mu n (sp (up _ * ((braidRep S.br S.yb (n + 1) (σ (Fin.last n)))⁻¹).1 * lst S.mu)) = _
    rw [braidRep_σ, Fin.val_last, show ((gen S.br (n + 2) n)⁻¹).1 = lst2 (n := n) (S.br⁻¹).1 by
        rw [gen, if_pos rfl]; rfl,
      mul_assoc, ← lst2_ampR, ← map_mul lst2, sp_up_mul, sp_lst2, S.neg,
      map_smul, map_one, mul_smul_comm, mul_one, map_smul]
  rw [openInv, openInv, h, smul_smul, ← Units.val_mul]
  congr 2
  rw [writhe_mul, writhe_incl, writhe_inv, writhe_σ, mul_mul_mul_comm, ← zpow_sub_one, ← zpow_add_one]
  push_cast
  congr 2
  all_goals ring

/-- `Sp₁(T_{S,1}(b) μ)` is invariant under conjugation. -/
theorem tr_openInv_conj (n : ℕ) (b c : BraidGroup n) :
    tr (S.openInv n (c * b * c⁻¹) * tens S.mu 1) = tr (S.openInv n b * tens S.mu 1) := by
  have h1 : Commute (tens S.mu (n + 1)) (S.rep n c).1 :=
    braidRep_comm S.br S.yb n _ (tens_comm_gen S.br S.mu S.comm n) c
  have h2 : writhe n (c * b * c⁻¹) = writhe n b := by rw [writhe_mul, writhe_mul, writhe_inv]; ring
  rw [openInv, openInv, h2, smul_mul_assoc, smul_mul_assoc, map_smul, map_smul, ← tr_openTr, ← tr_openTr,
    map_mul (S.rep n), map_mul (S.rep n), map_inv (S.rep n), Units.val_mul, Units.val_mul, mul_assoc,
    ← (h1.units_inv_right).eq, tr_mul_comm, mul_assoc (tens _ _), Units.val_mul, ← mul_assoc ((S.rep n c)⁻¹).1, Units.inv_mul,
    one_mul, tr_mul_comm]

end Enhanced

/-! ### Skew-primitive actions -/

section Skew

variable {μ x : Op R ι} {g h : (Op R ι)ˣ}

theorem sp_comm_tens (hμ : Commute h.1 μ) {n : ℕ} {f : Op R (Strand ι (n + 1))}
    (hf : Commute f (tens h.1 (n + 1))) : Commute (sp (f * lst μ)) (tens h.1 n) := by
  have hi : (lst (n := n) h.1 : Op R (Strand ι (n + 1))) * lst (h⁻¹).1 = 1 := by
    rw [← map_mul, Units.mul_inv, map_one]
  have h1 : f * up (tens h.1 n) = up (tens h.1 n) * lst h.1 * f * lst (h⁻¹).1 := by
    have := hf.eq
    rw [tens] at this
    rw [← this, mul_assoc, mul_assoc, hi, mul_one]
  rw [Commute, SemiconjBy, ← sp_mul_up, mul_assoc, ← (up_comm_lst _ _).eq, ← mul_assoc, h1]
  simp only [mul_assoc]
  rw [sp_up_mul, sp_lst_comm]
  simp only [mul_assoc]
  rw [← map_mul, ← map_mul, ← hμ.eq, ← mul_assoc, Units.inv_mul, one_mul]

theorem sp_comm_skew (hg : Commute g.1 μ)
    (hx : x * (g⁻¹).1 * μ * h.1 = h.1 * (g⁻¹).1 * μ * x) {n : ℕ} {f : Op R (Strand ι (n + 1))}
    (hf : Commute f (tens h.1 (n + 1))) (hf' : Commute f (skew x g.1 h.1 (n + 1))) :
    Commute (sp (f * lst μ)) (skew x g.1 h.1 n) := by
  set A := skew x g.1 h.1 n with hA
  set H := tens h.1 n with hH
  have hgi : (lst (n := n) g.1 : Op R (Strand ι (n + 1))) * lst (g⁻¹).1 = 1 := by
    rw [← map_mul, Units.mul_inv, map_one]
  have hi : (lst (n := n) h.1 : Op R (Strand ι (n + 1))) * lst (h⁻¹).1 = 1 := by
    rw [← map_mul, Units.mul_inv, map_one]
  have h1 : f * up H = up H * lst h.1 * f * lst (h⁻¹).1 := by
    have := hf.eq
    rw [tens] at this
    rw [← this, mul_assoc, mul_assoc, hi, mul_one]
  have smul' : ∀ a b c : Op R (Strand ι (n + 1)), (a - b) * c = a * c - b * c := fun a b c => sub_mul a b c
  have msub' : ∀ a b : Op R (Strand ι (n + 1)), sp (a - b) = sp a - sp b := fun a b => map_sub sp a b
  have h2 : f * up A = up A * lst g.1 * f * lst (g⁻¹).1 + up H * lst x * f * lst (g⁻¹).1 -
      f * up H * lst x * lst (g⁻¹).1 := by
    have := hf'.eq
    rw [skew, ← hA, ← hH, mul_add, add_mul] at this
    have h3 : f * up A = f * (up A * lst g.1) * lst (g⁻¹).1 := by
      rw [mul_assoc, mul_assoc, hgi, mul_one]
    have h4 : f * (up A * lst g.1) =
        up A * lst g.1 * f + up H * lst x * f - f * (up H * lst x) := by
      rw [← this]; exact (add_sub_cancel_right (f * (up A * lst g.1)) (f * (up H * lst x))).symm
    rw [h3, h4]
    simp only [smul', add_mul, mul_assoc]
  rw [Commute, SemiconjBy, ← sp_mul_up, mul_assoc, ← (up_comm_lst _ _).eq, ← mul_assoc, h2, h1]
  simp only [smul', add_mul, msub', map_add, mul_assoc]
  rw [sp_up_mul, sp_up_mul, sp_up_mul, sp_lst_comm, sp_lst_comm _ x, sp_lst_comm _ h.1]
  simp only [mul_assoc, ← map_mul]
  have e1 : (g⁻¹).1 * (μ * g.1) = μ := by rw [← hg.eq, ← mul_assoc, Units.inv_mul, one_mul]
  have e2 : (h⁻¹).1 * (x * ((g⁻¹).1 * (μ * h.1))) = (g⁻¹).1 * (μ * x) := by
    have := congrArg ((h⁻¹).1 * ·) hx
    simp only [mul_assoc] at this
    rw [this, ← mul_assoc, Units.inv_mul, one_mul]
  rw [e1, e2]
  exact add_sub_cancel_right (A * sp (f * lst μ)) (H * sp (f * lst ((g⁻¹).1 * (μ * x))))

theorem openTr_comm (hg : Commute g.1 μ) (hμ : Commute h.1 μ)
    (hx : x * (g⁻¹).1 * μ * h.1 = h.1 * (g⁻¹).1 * μ * x) (n : ℕ) : ∀ f : Op R (Strand ι (n + 1)),
    Commute f (tens h.1 (n + 1)) → Commute f (skew x g.1 h.1 (n + 1)) →
      Commute (openTr μ n f) (tens h.1 1) ∧ Commute (openTr μ n f) (skew x g.1 h.1 1) := by
  induction n with
  | zero => exact fun f h1 h2 => ⟨h1, h2⟩
  | succ n ih =>
    intro f h1 h2
    rw [openTr_succ]
    exact ih _ (sp_comm_tens hμ h1) (sp_comm_skew hg hx h1 h2)

end Skew

/-! ### Twists -/

section Twist

variable (P D : (Op R ι)ˣ)

/-- `P ⊗ P D ⊗ P D² ⊗ ⋯`. -/
noncomputable def twist : (n : ℕ) → (Op R (Strand ι n))ˣ
  | 0 => 1
  | n + 1 => Units.map (up (R := R) (ι := ι) (n := n)).toMonoidHom (twist n) *
      Units.map (lst (R := R) (ι := ι) (n := n)).toMonoidHom (P * D ^ n)

omit [Fintype ι] in
theorem twist_succ (n : ℕ) : (twist P D (n + 1)).1 = up (twist P D n).1 * lst (P * D ^ n : (Op R ι)ˣ).1 := rfl

omit [Fintype ι] in
theorem twist_succ_inv (n : ℕ) :
    ((twist P D (n + 1))⁻¹).1 = lst ((P * D ^ n : (Op R ι)ˣ)⁻¹).1 * up ((twist P D n)⁻¹).1 := by
  rw [twist, mul_inv_rev]; rfl

variable {P D} {μ μ' : Op R ι} (hD : Commute D.1 μ) (hμ : μ' * (P * D : (Op R ι)ˣ).1 = (P * D : (Op R ι)ˣ).1 * μ)

include hD hμ in
theorem openTr_twist (n : ℕ) : ∀ f : Op R (Strand ι (n + 1)),
    openTr μ' n ((twist P D (n + 1)).1 * f * ((twist P D (n + 1))⁻¹).1) =
      (twist P D 1).1 * openTr μ n f * ((twist P D 1)⁻¹).1 := by
  have hμ1 : μ' * P.1 = P.1 * μ := by
    have h1 := congrArg (· * (D⁻¹).1) hμ
    simp only [Units.val_mul, mul_assoc, Units.mul_inv, mul_one] at h1
    rw [h1, ← mul_assoc D.1, hD.eq, mul_assoc μ, Units.mul_inv, mul_one]
  induction n with
  | zero => intro f; rfl
  | succ n ih =>
    intro f
    have hu : ((P * D ^ (n + 1) : (Op R ι)ˣ)⁻¹).1 * μ' = μ * ((P * D ^ (n + 1) : (Op R ι)ˣ)⁻¹).1 := by
      have h2 : μ' * (P * D ^ (n + 1) : (Op R ι)ˣ).1 = (P * D ^ (n + 1) : (Op R ι)ˣ).1 * μ := by
        rw [Units.val_mul, ← mul_assoc, hμ1, mul_assoc, mul_assoc, Units.val_pow_eq_pow_val, (hD.pow_left _).eq]
      rw [Units.inv_mul_eq_iff_eq_mul, ← mul_assoc, ← h2, mul_assoc, Units.mul_inv, mul_one]
    rw [openTr_succ, openTr_succ, ← ih]
    congr 1
    change sp (_ * lst μ') = _ * sp (f * lst μ) * _
    rw [twist_succ P D (n + 1), twist_succ_inv P D (n + 1), ← sp_up_mul, ← sp_mul_up]
    set u : (Op R ι)ˣ := P * D ^ (n + 1)
    have e : up (twist P D (n + 1)).1 * lst u.1 * f * (lst (u⁻¹).1 * up ((twist P D (n + 1))⁻¹).1) * lst μ' =
        up (twist P D (n + 1)).1 * (lst u.1 * (f * lst μ * lst (u⁻¹).1)) * up ((twist P D (n + 1))⁻¹).1 := by
      have h3 := (up_comm_lst ((twist P D (n + 1))⁻¹).1 μ').eq
      have h4 : (lst (n := n + 1) (u⁻¹).1 : Op R (Strand ι (n + 1 + 1))) * lst μ' = lst μ * lst (u⁻¹).1 := by
        rw [← map_mul, ← map_mul, hu]
      simp only [mul_assoc]
      rw [h3, ← mul_assoc (lst (u⁻¹).1), h4]
      simp only [mul_assoc]
    rw [e, sp_mul_up, sp_up_mul, sp_lst_comm, mul_assoc (f * lst μ), ← map_mul, Units.inv_mul, map_one, mul_one,
      sp_mul_up, sp_up_mul]

variable {S S' : Enhanced R ι} {c : Rˣ} (hDS : Commute (ampL D.1 * ampR D.1) S.br.1)
  (hS : S'.br.1 * (ampL P.1 * ampR (P * D : (Op R ι)ˣ).1) =
    (c : R) • (ampL P.1 * ampR (P * D : (Op R ι)ˣ).1 * S.br.1))

include hDS hS in
theorem gen_twist (n : ℕ) : ∀ i < n,
    (gen S'.br (n + 1) i).1 * (twist P D (n + 1)).1 = (c : R) • ((twist P D (n + 1)).1 * (gen S.br (n + 1) i).1) := by
  induction n with
  | zero => omega
  | succ n ih =>
    intro i hi
    by_cases h : i = n
    · subst h
      have e0 : ampL (P * D ^ i : (Op R ι)ˣ).1 * ampR (P * D ^ (i + 1) : (Op R ι)ˣ).1 =
          ampL P.1 * ampR (P * D : (Op R ι)ˣ).1 * ((ampL D.1 * ampR D.1) ^ i : Op R (ι × ι)) := by
        rw [(show Commute (ampL D.1 : Op R (ι × ι)) (ampR D.1) from ampL_comm_ampR _ _).mul_pow]
        have h1 : Commute (ampL (D.1 ^ i) : Op R (ι × ι)) (ampR (P * D : (Op R ι)ˣ).1) := ampL_comm_ampR _ _
        rw [pow_succ' D i, ← mul_assoc P, Units.val_mul P, Units.val_mul (P * D), Units.val_pow_eq_pow_val,
          map_mul, map_mul, map_pow, map_pow, mul_assoc, ← mul_assoc (ampL D.1 ^ i), ← map_pow ampL, h1.eq]
        simp only [mul_assoc]
      have e : (twist P D (i + 1 + 1)).1 = up (up (twist P D i).1) *
          lst2 (ampL P.1 * ampR (P * D : (Op R ι)ˣ).1 * ((ampL D.1 * ampR D.1) ^ i : Op R (ι × ι))) := by
        rw [twist_succ, twist_succ, ← e0, map_mul, map_mul, lst2_ampL, lst2_ampR, mul_assoc]
      have key : ∀ X Y : Op R (ι × ι), S'.br.1 * X = (c : R) • (X * S.br.1) → Commute Y S.br.1 →
          S'.br.1 * (X * Y) = (c : R) • (X * Y * S.br.1) := fun X Y hX hY => by
        rw [← mul_assoc, hX, smul_mul_assoc, mul_assoc, mul_assoc, hY.eq]
      rw [gen_last, gen_last, e, ← mul_assoc, ← (up_up_comm_lst2 _ _).eq, mul_assoc, ← map_mul lst2,
        key _ _ hS (hDS.pow_left i), map_smul, map_mul lst2 _ S.br.1, mul_smul_comm, ← mul_assoc]
    · rw [gen_lt _ n i h, gen_lt _ n i h, twist_succ, ← mul_assoc, ← map_mul, ih i (by omega), map_smul, map_mul,
        smul_mul_assoc, mul_assoc, mul_assoc, (up_comm_lst _ _).eq]

include hDS hS in
theorem rep_twist (n : ℕ) (b : BraidGroup n) :
    (S'.rep n b).1 = ((c ^ writhe n b : Rˣ) : R) • ((twist P D (n + 1)).1 * (S.rep n b).1 * ((twist P D (n + 1))⁻¹).1) := by
  set Q := twist P D (n + 1)
  set z : Rˣ →* (Op R (Strand ι (n + 1)))ˣ := Units.map (algebraMap R (Op R (Strand ι (n + 1)))).toMonoidHom
  have hz : ∀ a v, z a * v = v * z a := fun a v => Units.ext (Algebra.commutes (a : R) v.1)
  suffices h : S'.rep n b = z (c ^ writhe n b) * (Q * S.rep n b * Q⁻¹) by
    rw [h, Algebra.smul_def]; rfl
  let T : Subgroup (BraidGroup n) :=
    { carrier := {b | S'.rep n b = z (c ^ writhe n b) * (Q * S.rep n b * Q⁻¹)}
      one_mem' := by simp [writhe]
      mul_mem' := fun {a b} ha hb => by
        change S'.rep n (a * b) = z (c ^ writhe n (a * b)) * (Q * S.rep n (a * b) * Q⁻¹)
        rw [map_mul, map_mul, writhe_mul, zpow_add, map_mul,
          show S'.rep n a = _ from ha, show S'.rep n b = _ from hb, mul_assoc (z _), ← mul_assoc _ (z _),
          ← hz, mul_assoc, mul_assoc]
        group
      inv_mem' := fun {a} ha => by
        change S'.rep n a⁻¹ = z (c ^ writhe n a⁻¹) * (Q * S.rep n a⁻¹ * Q⁻¹)
        rw [map_inv, map_inv, writhe_inv, show S'.rep n a = _ from ha, mul_inv_rev, zpow_neg, map_inv, ← map_inv z,
          ← hz]
        group }
  have htop : T = ⊤ := by
    refine eq_top_iff.2 ((PresentedGroup.closure_range_of _).symm.le.trans ((Subgroup.closure_le _).2 ?_))
    rintro _ ⟨i, rfl⟩
    change S'.rep n (σ i) = z (c ^ writhe n (σ i)) * (Q * S.rep n (σ i) * Q⁻¹)
    rw [writhe_σ, zpow_one, ← mul_assoc, ← mul_assoc, eq_mul_inv_iff_mul_eq, Enhanced.rep, Enhanced.rep,
      braidRep_σ, braidRep_σ]
    refine Units.ext ((gen_twist hDS hS n i i.2).trans ?_)
    rw [Algebra.smul_def, mul_assoc (z c)]; rfl
  change b ∈ T
  rw [htop]; trivial

include hD hμ hDS hS in
/-- **Twisted enhanced operators have conjugate open invariants** (Murakami–Murakami, Lemma 4.8 and the
paragraph before Theorem 4.9). -/
theorem openInv_twist (hm : S.mu = μ) (hm' : S'.mu = μ') (ha : S'.al = c * S.al) (hb : S'.be = S.be) (n : ℕ)
    (b : BraidGroup n) :
    S'.openInv n b = (twist P D 1).1 * S.openInv n b * ((twist P D 1)⁻¹).1 := by
  rw [Enhanced.openInv, Enhanced.openInv, rep_twist hDS hS, map_smul, hm, hm', openTr_twist hD hμ, smul_smul,
    mul_smul_comm, smul_mul_assoc, ← Units.val_mul, ha, hb]
  congr 2
  rw [mul_zpow, mul_right_comm, mul_right_comm (c ^ _), ← zpow_add, neg_add_cancel, zpow_zero, one_mul]

end Twist

end MathlibExt.KashaevJones
