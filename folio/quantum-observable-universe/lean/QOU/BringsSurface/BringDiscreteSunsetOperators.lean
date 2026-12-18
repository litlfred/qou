import QOU.BringsSurface.BringFosterSunsetOperator

/-!
# The discrete sunset on the Bring graph: the full statement

`prop:bring-discrete-sunset` has six items. `BringDiscreteSunset.lean` proves the typed
decomposition, the spectrum, the Green function, the selection rule, the allowed-but-zero
triple and the sunset value; `BringFosterSunsetOperator.lean` proves the sunset and bubble
operators and the resistances. This file adds the one missing piece, by `decide +kernel`:

* **The other allowed triples are non-zero** (`allowed_nonzero_except`): among triples of
  non-trivial types allowed by the selection rule, the typed partial sunset vanishes only on
  the orderings of `std⁺ ⊗ std⁺ ⊗ [3,2]⁺`; there are `26` unordered allowed triples
  (`allowed_unordered_count`), so `25` are non-zero.

and the rational forms of the two eigenvalue pairs on the Laplace eigenvalue `2`
(`sunset_eigenvalues_on_two`, `bubble_eigenvalues_on_two`). `discrete_sunset_statement`
bundles every item of the block. All integers; no empirical input.
-/

namespace QOU.Brings.DiscreteSunset

open Equiv QOU.BringRegularMap QOU.Brings.S5Char QOU.Brings.HarmonicTypes
  QOU.Brings.ReflectionParity QOU.Brings.TripleSelection QOU.Brings.FosterSunset

set_option maxRecDepth 100000

theorem sunset_eigenvalues_on_two :
    (muS 3 : ℚ) / 50400 ^ 3 = 3816763 / 141120000 ∧
      (muS 6 : ℚ) / 50400 ^ 3 = 160197851 / 5927040000 := by
  rw [show muS 3 = 3462567393600 from rfl, show muS 6 = 3460273581600 from rfl]; norm_num

theorem bubble_eigenvalues_on_two :
    (muB 3 : ℚ) / 50400 ^ 2 = 65501 / 705600 ∧ (muB 6 : ℚ) / 50400 ^ 2 = 2347 / 25200 := by
  rw [show muB 3 = 235803600 from rfl, show muB 6 = 236577600 from rfl]; norm_num

/-- **The selection rule is necessary, not sufficient, and only just.** Among triples of
non-trivial types allowed by the rule, the partial sunset vanishes exactly on the orderings
of `(std⁺, std⁺, [3,2]⁺)`. -/
theorem allowed_nonzero_except :
    ∀ a b c : Fin 7, (a ≠ 0 ∧ b ≠ 0 ∧ c ≠ 0 ∧
      allowedParity (ty a) (ty b) (ty c) (par a) (par b) (par c) = true ∧ cube a b c = 0) →
      (a = 1 ∧ b = 1 ∧ c = 3) ∨ (a = 1 ∧ b = 3 ∧ c = 1) ∨ (a = 3 ∧ b = 1 ∧ c = 1) := by
  decide +kernel

/-- There are `26` unordered allowed triples of non-trivial types. -/
theorem allowed_unordered_count :
    ((List.finRange 7).flatMap fun a => (List.finRange 7).flatMap fun b =>
      (List.finRange 7).filter fun c => a ≠ 0 ∧ a ≤ b ∧ b ≤ c ∧
        allowedParity (ty a) (ty b) (ty c) (par a) (par b) (par c) = true).length = 26 := by
  decide +kernel

/-- **`prop:bring-discrete-sunset`, every item.** (i) the seven projectors are a complete
family of equivariant projectors with the stated characters, `Δ` is `λ_k` on each, with the
stated multiplicities, and `G` is the Green function; (ii) the selection rule; (iii) the
allowed-but-zero triple, and no other; (iv) the sunset value; (v) the sunset and bubble
operators are scalar on types and separate the two types of eigenvalue `2`; (vi) the edge
resistance, Foster's sum and the total resistance. (Orthogonality `P_k P_l = δ_kl P_k` is the
49 lemmas `orth_k_l`.) -/
theorem discrete_sunset_statement :
    (addM (addM (addM (addM (addM (addM qTriv qStd) qS2111) qS32) qS221p) qS221m) qS311 =
      eyeM 120)
    ∧ (∀ k : Fin 7, ofFn (fun i j => entry (qOf k) (aS i) (aS j)) = qOf k ∧
      ofFn (fun i j => entry (qOf k) (aA i) (aA j)) = qOf k ∧
      ofFn (fun i j => entry (qOf k) (aC i) (aC j)) = qOf k)
    ∧ (∀ k r : Fin 7, (idx.map fun j => entry (qOf k) j (aR r j)).sum = 120 * irr (ty k) r ∧
      (idx.map fun j => entry (qOf k) j (aR r (aC j))).sum =
        120 * (if par k then -1 else 1) * irr (ty k) r)
    ∧ (∀ k : Fin 7, mulM lapM (qOf k) = smulM (lam k) (qOf k))
    ∧ (∀ k : Fin 7, traceM (qOf k) = 120 * irr (ty k) 0)
    ∧ mulM lapM gInt = addM (eyeM 50400) (ofFn fun _ _ => -1680)
    ∧ (∀ a b c : Fin 7, allowedParity (ty a) (ty b) (ty c) (par a) (par b) (par c) = false →
      cube a b c = 0)
    ∧ (allowedParity 2 2 4 false false false = true ∧ cube 1 1 3 = 0)
    ∧ (∀ a b c : Fin 7, (a ≠ 0 ∧ b ≠ 0 ∧ c ≠ 0 ∧
      allowedParity (ty a) (ty b) (ty c) (par a) (par b) (par c) = true ∧ cube a b c = 0) →
      (a = 1 ∧ b = 1 ∧ c = 3) ∨ (a = 1 ∧ b = 3 ∧ c = 1) ∨ (a = 3 ∧ b = 1 ∧ c = 1))
    ∧ (sunsetInt : ℚ) / 50400 ^ 3 = 18364201 / 22680000
    ∧ (∀ k : Fin 7, mulM sunsetOpInt (qOf k) = smulM (muS k) (qOf k))
    ∧ (∀ k : Fin 7, mulM bubbleOpInt (qOf k) = smulM (muB k) (qOf k))
    ∧ (lam 3 = lam 6 ∧ par 3 ≠ par 6 ∧ muS 3 ≠ muS 6)
    ∧ (lam 3 = lam 6 ∧ muB 3 ≠ muB 6)
    ∧ (∀ (i : Fin 30) (k : Fin 4), (resInt i (nbr i k) : ℚ) / 50400 = 29 / 60)
    ∧ (fosterDartSumInt : ℚ) / (2 * 50400) = 29
    ∧ (kirchhoffInt : ℚ) / (2 * 50400) = 3761 / 14 :=
  ⟨projectors_sum, projectors_equivariant, projectors_characters, laplacian_on_types,
    graph_spectrum, green_function, sunset_selection, allowed_but_zero, allowed_nonzero_except,
    discrete_sunset, sunset_on_types, bubble_on_types, sunset_splits_two, bubble_splits_two,
    foster_edge, foster_sum, kirchhoff_index⟩

end QOU.Brings.DiscreteSunset
