import QOU.Observations.shell_filling_rule

/-!
# QOU.Molecular.shell_filling_rule_fill_to_level

Complementary slackness for the electron-assignment LP of
[`prop:shell-filling-rule`](../../../quantum-observable-universe/molecular-construction/shell-filling-rule.md),
and the proposition with that clause added.

`shell_filling_lp_strong_duality` gives a dual optimum `l` with no duality gap. From the
zero gap, `shell_filling_complementary_slackness` derives, for every site `s`,
`x_s · (Φ₁^{(s)} − Σᵢ lᵢ A_{i s}) = 0`: an occupied site has penalised cost exactly at
the dual level, and a site whose cost lies strictly above that level is empty. This is
the "fills sites up to the level of the dual optimum" sentence of the statement.

Proof: `Σ_s (c_s − Σᵢ lᵢ A_{is}) x_s = primalObj − dualObj = 0` after substituting the
primal equalities and exchanging the two finite sums; every summand is a product of two
nonnegative reals (dual feasibility, `x ≥ 0`), so every summand is zero.

The aufbau and Hund clauses of `shell_filling_rule` are carried over unchanged: they
remain hypotheses of `ShellFillingRuleContext`, as the statement says.

-- Ref: [bertsimas1997] https://www.isbns.net/isbn/9781886529199 (complementary slackness)
-/

namespace QOU.Molecular

open QOU.Optimization

/-- **Complementary slackness at the recorded optimum.** There is a dual optimum `l`
with `Σ_s Φ₁^{(s)} x_s = Z · l_{count}` and, at every site,
`x_s · (Φ₁^{(s)} − Σᵢ lᵢ A_{is}) = 0`. -/
theorem shell_filling_complementary_slackness {Z : ℕ} (P : ElectronAssignmentLP Z) :
    ∃ l, DualOptimal P.A P.a P.c l ∧
      primalObj P.c P.x = (Z : ℝ) * l P.countRow ∧
      ∀ s, P.x s * (P.c s - ∑ i, l i * P.A i s) = 0 := by
  obtain ⟨l, hl, hdual⟩ := QOU.Optimization.lp_strong_duality_uncond P.optimal
  have hobj : primalObj P.c P.x = (Z : ℝ) * l P.countRow := by
    rw [← hdual, QOU.Optimization.dualObj,
      Finset.sum_eq_single P.countRow (fun i _ hi => by rw [P.other_rhs i hi, zero_mul])
        (fun h => absurd (Finset.mem_univ _) h),
      P.countRow_rhs]
  refine ⟨l, hl, hobj, ?_⟩
  obtain ⟨hpf, _⟩ := P.optimal
  obtain ⟨hdf, _⟩ := hl
  -- `Σᵢ aᵢ lᵢ = Σ_s (Σᵢ lᵢ A_is) x_s`, from the primal equalities
  have hkey : ∑ i, P.a i * l i = ∑ s, (∑ i, l i * P.A i s) * P.x s := by
    calc ∑ i, P.a i * l i
        = ∑ i, (∑ s, P.A i s * P.x s) * l i := by
          refine Finset.sum_congr rfl (fun i _ => ?_); rw [hpf.eq i]
      _ = ∑ i, ∑ s, P.A i s * P.x s * l i := by
          refine Finset.sum_congr rfl (fun i _ => ?_); rw [Finset.sum_mul]
      _ = ∑ s, ∑ i, P.A i s * P.x s * l i := Finset.sum_comm
      _ = ∑ s, (∑ i, l i * P.A i s) * P.x s := by
          refine Finset.sum_congr rfl (fun s _ => ?_)
          rw [Finset.sum_mul]
          refine Finset.sum_congr rfl (fun i _ => ?_); ring
  have hsum : ∑ s, P.x s * (P.c s - ∑ i, l i * P.A i s) = 0 := by
    have : ∑ s, P.x s * (P.c s - ∑ i, l i * P.A i s)
        = primalObj P.c P.x - dualObj P.a l := by
      rw [dualObj, hkey, primalObj, ← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl (fun s _ => ?_); ring
    rw [this, hdual, sub_self]
  have hnn : ∀ s ∈ (Finset.univ : Finset (Fin P.sites)),
      0 ≤ P.x s * (P.c s - ∑ i, l i * P.A i s) :=
    fun s _ => mul_nonneg (hpf.nonneg s) (sub_nonneg.mpr (hdf.le s))
  intro s
  exact (Finset.sum_eq_zero_iff_of_nonneg hnn).mp hsum s (Finset.mem_univ s)

/-- **Proposition `prop:shell-filling-rule`, with the fill-to-level clause.** Under the
hypotheses of `ShellFillingRuleContext`: (i) inner shells are full, (ii) the ground
state maximises singly occupied valence sites (both hypotheses of the context, as the
statement says); and at the optimum of the electron-assignment LP there is a dual
optimum `l` with (iii) zero duality gap `Σ_s Φ₁^{(s)} x_s = Z · y₀`, `y₀ = l_{count}`,
and (iv) complementary slackness: every occupied site has penalised cost equal to the
dual level, and every site with penalised cost above it is empty. -/
theorem shell_filling_rule_fill_to_level [ctx : ShellFillingRuleContext]
    (P : ElectronAssignmentLP ctx.Z) :
    (∀ n : ℕ, n < ctx.n_val → ctx.occupancy n = ctx.capacity n) ∧
    (∀ c : ctx.ValenceConfig, ctx.singly c ≤ ctx.singly ctx.ground) ∧
    ∃ l, DualOptimal P.A P.a P.c l ∧
      primalObj P.c P.x = (ctx.Z : ℝ) * l P.countRow ∧
      (∀ s, P.x s * (P.c s - ∑ i, l i * P.A i s) = 0) ∧
      (∀ s, 0 < P.x s → P.c s = ∑ i, l i * P.A i s) ∧
      (∀ s, ∑ i, l i * P.A i s < P.c s → P.x s = 0) := by
  obtain ⟨l, hl, hobj, hcs⟩ := shell_filling_complementary_slackness P
  refine ⟨shell_filling_inner_shells, shell_filling_hund_rule, l, hl, hobj, hcs, ?_, ?_⟩
  · intro s hs
    have := hcs s
    rcases mul_eq_zero.mp this with h | h
    · exact absurd h (ne_of_gt hs)
    · linarith
  · intro s hs
    rcases mul_eq_zero.mp (hcs s) with h | h
    · exact h
    · exact absurd h (ne_of_gt (sub_pos.mpr hs))

end QOU.Molecular

namespace QOU.Molecular

open QOU.Optimization

/-- **Proposition `prop:shell-filling-rule`.** At the recorded optimum `x` of the
electron-assignment LP there is a dual optimum `l` (the dual of the statement, with
`y₀ = l_{count}`) such that (i) there is no duality gap, `Σ_s Φ₁^{(s)} x_s = Z · y₀`;
(ii) complementary slackness holds at every site; (iii) an occupied site has penalised
cost equal to its dual level; (iv) a site whose cost lies strictly above its dual level
is empty. No hypothesis on the ground state is used: the aufbau and Hund readings are
`rem:shell-filling-rule-aufbau-hund`. -/
theorem shell_filling_lp_fill_to_level {Z : ℕ} (P : ElectronAssignmentLP Z) :
    ∃ l, DualOptimal P.A P.a P.c l ∧
      primalObj P.c P.x = (Z : ℝ) * l P.countRow ∧
      (∀ s, P.x s * (P.c s - ∑ i, l i * P.A i s) = 0) ∧
      (∀ s, 0 < P.x s → P.c s = ∑ i, l i * P.A i s) ∧
      (∀ s, ∑ i, l i * P.A i s < P.c s → P.x s = 0) := by
  obtain ⟨l, hl, hobj, hcs⟩ := shell_filling_complementary_slackness P
  refine ⟨l, hl, hobj, hcs, ?_, ?_⟩
  · intro s hs
    rcases mul_eq_zero.mp (hcs s) with h | h
    · exact absurd h (ne_of_gt hs)
    · linarith
  · intro s hs
    rcases mul_eq_zero.mp (hcs s) with h | h
    · exact h
    · exact absurd h (ne_of_gt (sub_pos.mpr hs))

end QOU.Molecular
