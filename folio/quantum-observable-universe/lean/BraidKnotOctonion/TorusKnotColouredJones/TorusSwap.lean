import BraidKnotOctonion.TorusKnotColouredJones.BraidFullTwist
import HeckeTemperleyLieb.GeneralNJucysMurphyAndBernsteinCenter

/-!
# The torus link `T(p, q)` is the torus link `T(q, p)`

`torusBraid_markov`: the braids `(σ_0 ⋯ σ_{q-2})^p` on `q` strands and `(σ_0 ⋯ σ_{p-2})^q` on `p` strands are Markov
equivalent, for all `p, q ≥ 1`. So their closures are the same link.

*Proof.* Let `p ≤ q` and let `c` be the Coxeter braid and `w = σ_{p-2} ⋯ σ_0`. On `m + 2` strands with `m + 1 ≥ p`,
`c^p = c'^p σ_m σ_{m-1} ⋯ σ_{m-p+2}`, where `c'` is the Coxeter braid on `m + 1` strands. The letter `σ_m` occurs once, so one
destabilisation removes it. The remaining letters `σ_{m-1} ⋯ σ_{m-p+2}` are `c'^s w c'^{-s}`, `s = m + 1 - p`, because `c'` shifts
the generators, and `c'^{p+s} = c'^{m+1}` is the central full twist. So the braid on `m + 1` strands is `w c'^p`. After `q - p` steps
the braid is `w^{q-p} c^p` on `p` strands. The half twist conjugates `c` to `w`, and `c^p` is central, so `c^p = w^p`. Hence the
braid is `w^q`, a conjugate of `c^q`. ∎
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.Alg

open QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance HeckeTemperleyLieb.GeneralNJucysMurphyAndBernsteinCenter

variable {n : ℕ}

theorem genAt_σ (i : ℕ) : genAt (fun i : Fin n => σ i) i = sg n i := rfl

theorem descSweep_σ (k : ℕ) : descSweep (fun i : Fin n => σ i) k = rcox n k := by
  induction k with
  | zero => rfl
  | succ k ih => rw [descSweep, rcox, ih]; rfl

theorem monoidJM_σ (k : ℕ) (hk : k ≤ n) : monoidJM (fun i : Fin n => σ i) k = jm n k := by
  induction k with
  | zero => rfl
  | succ k ih => rw [monoidJM_succ _ hk, ih (by omega), jm, show sg n k = σ ⟨k, hk⟩ from dif_pos hk]

/-- The half twist. -/
def hf (n : ℕ) : BraidGroup n := monoidGarside (fun i : Fin n => σ i) n

theorem hf_sq : hf n ^ 2 = jp n n := by
  suffices h : ∀ k, k ≤ n → monoidGarside (fun i : Fin n => σ i) k ^ 2 = jp n k from h n le_rfl
  intro k hk
  induction k with
  | zero => exact one_pow 2
  | succ k ih => rw [monoidGarside_sq_succ (braid_isArtinBraidFamily n) hk, ih (by omega), monoidJM_σ _ hk]; rfl

/-- `n + 1` turns are central. -/
theorem cox_pow_central (x : BraidGroup n) : cox n n ^ (n + 1) * x = x * cox n n ^ (n + 1) := by
  rw [cox_pow n le_rfl, ← hf_sq]
  exact braidFullTwist_central n x

/-- The half twist conjugates the two sweeps. -/
theorem cox_hf : cox n n * hf n = hf n * rcox n n := by
  suffices h : ∀ k, k ≤ n → cox n k * hf n = hf n * desc n (n - 1) k by
    rcases n with _ | n
    · rfl
    · rw [h _ le_rfl, Nat.add_sub_cancel, desc_full]
  intro k hk
  induction k with
  | zero => rw [cox, desc, one_mul, mul_one]
  | succ k ih =>
    have := monoidGarside_intertwine (braid_isArtinBraidFamily n) le_rfl (i := k) hk
    rw [genAt_σ, genAt_σ] at this
    rw [cox, mul_assoc, hf, this, ← mul_assoc, ← hf, ih (by omega), mul_assoc]; rfl

theorem rcox_eq : rcox n n = (hf n)⁻¹ * cox n n * hf n := by rw [mul_assoc, cox_hf, inv_mul_cancel_left]

theorem rcox_pow (k : ℕ) : rcox n n ^ k = (hf n)⁻¹ * cox n n ^ k * hf n := by
  induction k with
  | zero => simp
  | succ k ih => rw [pow_succ, ih, rcox_eq, pow_succ]; group

theorem rcox_pow_full : rcox n n ^ (n + 1) = cox n n ^ (n + 1) := by
  rw [rcox_pow, mul_assoc, cox_pow_central, inv_mul_cancel_left]

/-! ### Inclusions and shifts -/

theorem incl_cox (k : ℕ) (hk : k ≤ n) : incl n (cox n k) = cox (n + 1) k := by
  induction k with
  | zero => exact map_one _
  | succ k ih => rw [cox, map_mul, ih (by omega), incl_sg hk]; rfl

theorem incl_rcox (k : ℕ) (hk : k ≤ n) : incl n (rcox n k) = rcox (n + 1) k := by
  induction k with
  | zero => exact map_one _
  | succ k ih => rw [rcox, map_mul, ih (by omega), incl_sg hk]; rfl

theorem incl_desc (m k : ℕ) (hm : m < n) : incl n (desc n m k) = desc (n + 1) m k := by
  induction k with
  | zero => exact map_one _
  | succ k ih => rw [desc, map_mul, ih, incl_sg (by omega)]; rfl

/-- `s` turns shift the generators by `s`. -/
theorem sg_cox_pow (s j : ℕ) (h : j + s < n) : sg n (j + s) * cox n n ^ s = cox n n ^ s * sg n j := by
  induction s with
  | zero => rw [pow_zero, one_mul, mul_one]; rfl
  | succ s ih =>
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    rw [pow_succ', ← mul_assoc, ← add_assoc, sg_cox k (j + s) (by omega) (by omega), mul_assoc, ih (by omega), mul_assoc]

theorem desc_cox_pow (s r : ℕ) (hs : s + r = n) (t : ℕ) (ht : t ≤ r) :
    desc n (n - 1) t * cox n n ^ s = cox n n ^ s * desc n (r - 1) t := by
  induction t with
  | zero => rw [desc, desc, one_mul, mul_one]
  | succ t ih =>
    have := sg_cox_pow (n := n) s (r - 1 - t) (by omega)
    rw [show r - 1 - t + s = n - 1 - t by omega] at this
    rw [desc, mul_assoc, this, ← mul_assoc, ih (by omega), mul_assoc]; rfl

/-- The letters that are left after a destabilisation form `w`, up to `r + 1` turns. -/
theorem cox_pow_mul_desc (r : ℕ) (hr : r ≤ n) :
    cox n n ^ (r + 1) * desc n (n - 1) r = rcox n r * cox n n ^ (r + 1) := by
  obtain ⟨s, hs⟩ : ∃ s, s + r = n := ⟨n - r, by omega⟩
  have h1 := desc_cox_pow s r hs r le_rfl
  have h2 : desc n (r - 1) r = rcox n r := by
    rcases r with _ | r
    · rfl
    · exact desc_full r
  rw [h2] at h1
  refine mul_right_cancel (b := cox n n ^ s) ?_
  rw [mul_assoc, h1, ← mul_assoc, ← pow_add, mul_assoc, ← pow_add, show r + 1 + s = n + 1 by omega, cox_pow_central]

/-! ### The Markov moves -/

theorem markov_comm (a b : BraidGroup n) : MarkovEquiv ⟨n, a * b⟩ ⟨n, b * a⟩ := by
  have := MarkovStep.conj n (a * b) a⁻¹
  rw [inv_inv, mul_assoc, mul_assoc, inv_mul_cancel_left] at this
  exact .rel _ _ this

/-- **One destabilisation**, from `m + 2` to `m + 1` strands. -/
theorem step (m r j : ℕ) (hr : r ≤ m) :
    MarkovEquiv ⟨m + 1, rcox (m + 1) r ^ j * cox (m + 1) (m + 1) ^ (r + 1)⟩ ⟨m, rcox m r ^ (j + 1) * cox m m ^ (r + 1)⟩ := by
  have hd : desc (m + 1) m (r + 1) = sg (m + 1) m * desc (m + 1) (m - 1) r := by
    rcases m with _ | m
    · obtain rfl : r = 0 := by omega
      simp [desc]
    · exact desc_shift m r
  have e : rcox (m + 1) r ^ j * cox (m + 1) (m + 1) ^ (r + 1) =
      (incl m (rcox m r ^ j * cox m m ^ (r + 1)) * σ (Fin.last m)) * incl m (desc m (m - 1) r) := by
    have h3 : incl m (desc m (m - 1) r) = desc (m + 1) (m - 1) r := by
      rcases m with _ | m
      · obtain rfl : r = 0 := by omega
        exact map_one _
      · exact incl_desc _ _ (by omega)
    have h4 : (σ (Fin.last m) : BraidGroup (m + 1)) = sg (m + 1) m := by rw [sg, dif_pos (by omega)]; rfl
    rw [cox_pow_split m (by omega) (r + 1) (by omega), hd, map_mul, map_pow, map_pow, incl_rcox r hr, incl_cox m le_rfl, h3, h4]
    simp only [mul_assoc]
  rw [e]
  refine .trans _ _ _ (markov_comm _ _) ?_
  rw [← mul_assoc, ← map_mul]
  refine .trans _ _ _ (.symm _ _ (.rel _ _ (.stab m _))) (.trans _ _ _ (markov_comm _ _) ?_)
  rw [mul_assoc, cox_pow_mul_desc r hr, ← mul_assoc, ← pow_succ]
  exact .refl _

theorem steps (r d : ℕ) : ∀ j, MarkovEquiv ⟨r + d, rcox (r + d) r ^ j * cox (r + d) (r + d) ^ (r + 1)⟩
    ⟨r, rcox r r ^ (j + d) * cox r r ^ (r + 1)⟩ := by
  induction d with
  | zero => exact fun j => .refl _
  | succ d ih =>
    intro j
    have := ih (j + 1)
    rw [show j + 1 + d = j + (d + 1) by omega] at this
    exact .trans _ _ _ (step (r + d) r j (by omega)) this

/-- **`T(p, q) = T(q, p)`**: with `p = r + 1` and `q = n + 1`, the torus braids on `q` and on `p` strands are Markov equivalent. -/
theorem torusBraid_markov (n r : ℕ) : MarkovEquiv ⟨n, torusBraid n (r + 1)⟩ ⟨r, torusBraid r (n + 1)⟩ := by
  wlog h : r ≤ n generalizing n r
  · exact .symm _ _ (this r n (by omega))
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
  have h1 := steps r d 0
  rw [pow_zero, one_mul, zero_add, ← rcox_pow_full, ← pow_add, show d + (r + 1) = r + d + 1 by omega, rcox_pow] at h1
  refine .trans _ _ _ h1 (.trans _ _ _ (markov_comm _ _) ?_)
  rw [mul_inv_cancel_left]
  exact .refl _

end QOU.Mass.QuantumSl2.Alg
