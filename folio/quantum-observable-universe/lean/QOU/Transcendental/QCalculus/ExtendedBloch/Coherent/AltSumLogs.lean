import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.AltSumLogsBase
import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.ExistsLogPath
import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.JoinedGood

/-!
# The five-term relation for coherent logarithms

Let `(x, y)` be a configuration of the five-term relation, and choose logarithms of `± x`, `± (1 - x)`, `± y`, `± (1 - y)`, `± (x - y)`. They
give logarithms for all five arguments and their complements. With these, the five-term relation for the Rogers dilogarithm holds modulo
`π²`, for all `(x, y)` and all choices.

**Why.** The alternating sum is constant along paths, by `propagate`. A path leads to a configuration in the upper half plane, where the
choices differ from the principal ones by an element of Neumann's subgroup `V`.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2

Archimedean step: T3 altSum_logs
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex

/-- **The five-term relation for coherent logarithms.** -/
theorem altSum_logs {x y α β γ δ ε : ℂ} (h : Good x y) (hα : exp (2 * α) = x ^ 2) (hβ : exp (2 * β) = (1 - x) ^ 2)
    (hγ : exp (2 * γ) = y ^ 2) (hδ : exp (2 * δ) = (1 - y) ^ 2) (hε : exp (2 * ε) = (x - y) ^ 2) : altSum (liftOfLogs x y α β γ δ ε) = 0 := by
  have hb : FTplus ((1 / 4 : ℝ) + (1 / 4 : ℝ) * Complex.I) Complex.I := ftplus_of_triangle (by norm_num) (by norm_num) (by norm_num) (by simp)
  obtain ⟨P, hP⟩ := joinedIn_good (e := (x, y)) (e' := ((1 / 4 : ℝ) + (1 / 4 : ℝ) * Complex.I, Complex.I)) h hb.1
  have hP' : ∀ t, Good (P t).1 (P t).2 := hP
  have c1 : Continuous fun t => (P t).1 := continuous_fst.comp P.continuous
  have c2 : Continuous fun t => (P t).2 := continuous_snd.comp P.continuous
  have hs : (P 0) = (x, y) := P.source
  obtain ⟨a, ha, ha0, ha'⟩ := exists_log_path c1 (fun t => (hP' t).ne.1) (u₀ := α) (by (try simp only [Pi.sub_apply]); rw [hs]; exact hα)
  obtain ⟨b, hb', hb0, hb''⟩ := exists_log_path (continuous_const.sub c1) (fun t => (hP' t).ne.2.1) (u₀ := β) (by (try simp only [Pi.sub_apply]); rw [hs]; exact hβ)
  obtain ⟨c, hc, hc0, hc'⟩ := exists_log_path c2 (fun t => (hP' t).ne.2.2.1) (u₀ := γ) (by (try simp only [Pi.sub_apply]); rw [hs]; exact hγ)
  obtain ⟨d, hd, hd0, hd'⟩ := exists_log_path (continuous_const.sub c2) (fun t => (hP' t).ne.2.2.2.1) (u₀ := δ) (by (try simp only [Pi.sub_apply]); rw [hs]; exact hδ)
  obtain ⟨e, he, he0, he'⟩ := exists_log_path (c1.sub c2) (fun t => (hP' t).ne.2.2.2.2) (u₀ := ε) (by (try simp only [Pi.sub_apply]); rw [hs]; exact hε)
  let W : unitInterval → Fin 5 → ℂ × ℂ × ℂ := fun t => liftOfLogs (P t).1 (P t).2 (a t) (b t) (c t) (d t) (e t)
  have hO : ∀ t, OverFT (W t) := fun t => overFT_liftOfLogs (hP' t) (ha' t) (hb'' t) (hc' t) (hd' t) (he' t)
  have hf : ∀ i, Continuous fun t => five (P t).1 (P t).2 i := fun i => continuous_iff_continuousAt.2 fun t =>
    (differentiableAt_five (hP' t) i).continuousAt.comp (f := fun t => P t) P.continuous.continuousAt
  have hWc : Continuous W := by
    refine continuous_pi fun i => ?_
    fin_cases i
    · exact (hf 0).prodMk (ha.prodMk hb'.neg)
    · exact (hf 1).prodMk (hc.prodMk hd.neg)
    · exact (hf 2).prodMk ((hc.sub ha).prodMk (he.sub ha).neg)
    · exact (hf 3).prodMk ((((hc.add hb').sub ha).sub hd).prodMk ((he.sub ha).sub hd).neg)
    · exact (hf 4).prodMk ((hb'.sub hd).prodMk (he.sub hd).neg)
  have h2 := (propagate (isPreconnected_range hWc) (by rintro _ ⟨t, rfl⟩; exact hO t) (Set.mem_range_self 1) (defect_liftOfLogs _ _ _ _ _ _ _)
    (Set.mem_range_self 0)).2
  have e0 : W 0 = liftOfLogs x y α β γ δ ε := by simp only [W, hs, ha0, hb0, hc0, hd0, he0]
  have ht : P 1 = _ := P.target
  rw [← e0, h2]
  refine altSum_logs_of_ftplus (x := (P 1).1) (y := (P 1).2) (by rw [ht]; exact hb) (hO 1).1 (fun i => by fin_cases i <;> rfl) (defect_liftOfLogs _ _ _ _ _ _ _)

end ExtendedBloch
