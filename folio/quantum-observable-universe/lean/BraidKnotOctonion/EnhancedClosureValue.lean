import BraidKnotOctonion.JonesPolynomialClosure
import MathlibExt.KashaevJones.OpenInvariant

/-!
# The state sum of a closed braid diagram is the operator trace of the braid

Let `S = (R, μ, α, 1)` be an enhanced Yang–Baxter operator on `V = R^ι` with `μ` diagonal, and let `M` be the vertex model
whose crossing tensors are the entries of `R` and `R⁻¹` and whose turn weights are the entries of `μ` (`Matches`). For every
braid word `ℓs`:

* `value_eq_tr`: the state sum of the diagram of the closure of `ℓs` is `tr(b_R(ℓs) μ^{⊗ n})`;
* `normValue_eq_tr`: with the framing factor `α`, it is the full trace of the invariant `T_{S,1}` of the braid.

This holds over every commutative ring. It connects the operator definition of quantum link invariants (Turaev) with the
state sums on link diagrams.

-- Ref: [turaev1988] Turaev, "The Yang–Baxter equation and invariants of links", Invent. Math. 92
-/

namespace MathlibExt.KashaevJones

open Finset PLDiagram QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance
open Finsupp (single mapDomain)

variable {R : Type*} [CommRing R] {ι : Type*}

/-! ### States -/

/-- An index of the product basis of `V^{⊗ n}` as a labelling of the `n` positions. -/
def stE : ∀ n, Strand ι n ≃ (Fin n → ι)
  | 0 => ⟨fun _ i => i.elim0, fun _ => PUnit.unit, fun _ => rfl, fun _ => funext fun i => i.elim0⟩
  | n + 1 => ((stE n).prodCongr (Equiv.refl ι)).trans ((Equiv.prodComm _ _).trans (Fin.snocEquiv fun _ => ι))

theorem stE_castSucc {n : ℕ} (w : Strand ι n) (x : ι) (p : Fin n) :
    stE (n + 1) ((w, x) : Strand ι n × ι) p.castSucc = stE n w p := by
  change (Fin.snoc (stE n w) x : Fin (n + 1) → ι) p.castSucc = _
  rw [Fin.snoc_castSucc]

theorem stE_last {n : ℕ} (w : Strand ι n) (x : ι) :
    stE (n + 1) ((w, x) : Strand ι n × ι) (Fin.last n) = x := by
  change (Fin.snoc (stE n w) x : Fin (n + 1) → ι) (Fin.last n) = _
  rw [Fin.snoc_last]

/-! ### Entries of amplified operators -/

theorem mapDomain_left {J K : Type*} [DecidableEq K] (x y : K) (u : J →₀ R) (b : J) :
    mapDomain (fun a => (a, x)) u (b, y) = if x = y then u b else 0 := by
  split_ifs with h
  · subst h; exact Finsupp.mapDomain_apply_of_injective (f := fun a : J => (a, x)) (fun _ _ h => (Prod.mk.inj h).1) _ b
  · refine Finsupp.mapDomain_notin_range _ _ ?_
    rintro ⟨c, hc⟩; exact h (Prod.mk.inj hc).2

theorem up_entry [DecidableEq ι] {n : ℕ} (f : Op R (Strand ι n)) (v u : Strand ι n) (x y : ι) :
    up f (single ((v, x) : Strand ι n × ι) 1) ((u, y) : Strand ι n × ι) = if x = y then f (single v 1) u else 0 :=
  (congrArg (fun z : Strand ι n × ι →₀ R => z (u, y)) (ampL_single f v x)).trans (mapDomain_left x y _ u)

theorem lst2_entry {n : ℕ} (g : Op R (ι × ι)) (v u : Strand ι n) (x x' y y' : ι) [Decidable (v = u)] :
    lst2 g (single (((v, x), x') : (Strand ι n × ι) × ι) 1) (((u, y), y') : (Strand ι n × ι) × ι) =
      if v = u then g (single (x, x') 1) (y, y') else 0 := by
  refine (congrArg (fun z : (Strand ι n × ι) × ι →₀ R => z ((u, y), y')) (last2_single g v x x')).trans ?_
  split_ifs with h
  · subst h
    exact Finsupp.mapDomain_apply_of_injective (f := fun p : ι × ι => ((v, p.1), p.2)) (fun p q h => by
      have h1 := Prod.mk.inj h; exact Prod.ext (Prod.mk.inj h1.1).2 h1.2) _ (y, y')
  · refine Finsupp.mapDomain_notin_range _ _ ?_
    rintro ⟨c, hc⟩; exact h (Prod.mk.inj (Prod.mk.inj hc).1).1

variable [DecidableEq ι]

/-- **The entries of `1 ⊗ ⋯ ⊗ R ⊗ ⋯ ⊗ 1`.** -/
theorem gen_entry (B : (Op R (ι × ι))ˣ) : ∀ (m : ℕ) (i : Fin m) (v u : Strand ι (m + 1)),
    (gen B (m + 1) i).1 (single v 1) u =
      if ∀ p, p ≠ i.castSucc → p ≠ i.succ → stE (m + 1) u p = stE (m + 1) v p then
        B.1 (single (stE (m + 1) v i.castSucc, stE (m + 1) v i.succ) 1) (stE (m + 1) u i.castSucc, stE (m + 1) u i.succ)
      else 0
  | 0, i, _, _ => i.elim0
  | m + 1, i, ((v, x), x'), ((u, y), y') => by
    induction i using Fin.lastCases with
    | last =>
      have hiff : (∀ p, p ≠ (Fin.last m).castSucc → p ≠ (Fin.last m).succ →
          stE (m + 1 + 1) (((u, y), y') : (Strand ι m × ι) × ι) p = stE (m + 1 + 1) (((v, x), x') : (Strand ι m × ι) × ι) p) ↔
          stE m v = stE m u := by
        constructor
        · intro h
          funext p
          have := h p.castSucc.castSucc (fun h => (Fin.castSucc_lt_last p).ne (Fin.castSucc_injective _ h))
            (fun h => (Fin.castSucc_lt_last _).ne (h.trans (Fin.succ_last m)))
          exact ((stE_castSucc (n := m + 1) (v, x) x' _).trans (stE_castSucc v x p)).symm.trans
            (this.symm.trans ((stE_castSucc (n := m + 1) (u, y) y' _).trans (stE_castSucc u y p)))
        · intro h p h1 h2
          induction p using Fin.lastCases with
          | last => exact absurd (Fin.succ_last m).symm h2
          | cast p =>
            induction p using Fin.lastCases with
            | last => exact absurd rfl h1
            | cast p =>
              exact ((stE_castSucc (n := m + 1) (u, y) y' _).trans (stE_castSucc u y p)).trans
                ((congrFun h p).symm.trans ((stE_castSucc (n := m + 1) (v, x) x' _).trans (stE_castSucc v x p)).symm)
      have e : ∀ (w : Strand ι m) (z z' : ι),
          stE (m + 1 + 1) (((w, z), z') : (Strand ι m × ι) × ι) (Fin.last m).castSucc = z ∧
          stE (m + 1 + 1) (((w, z), z') : (Strand ι m × ι) × ι) (Fin.last m).succ = z' := fun w z z' =>
        ⟨(stE_castSucc (n := m + 1) (w, z) z' _).trans (stE_last w z), by
          rw [Fin.succ_last]; exact stE_last (n := m + 1) (w, z) z'⟩
      have key : ∀ a b c d, a = x → b = x' → c = y → d = y' →
          B.1 (single (a, b) 1) (c, d) = B.1 (single (x, x') 1) (y, y') := by
        rintro _ _ _ _ rfl rfl rfl rfl; rfl
      rw [Fin.val_last, gen_last]
      letI : Decidable (v = u) := decidable_of_iff _ (stE m).apply_eq_iff_eq
      refine (lst2_entry B.1 v u x x' y y').trans ?_
      exact if_congr ((stE m).apply_eq_iff_eq.symm.trans hiff.symm)
        (key _ _ _ _ (e v x x').1 (e v x x').2 (e u y y').1 (e u y y').2).symm rfl
    | cast i =>
      have ih := gen_entry B m i (v, x) (u, y)
      rw [Fin.coe_castSucc, gen_lt B m i (by omega)]
      refine (up_entry _ _ _ _ _).trans ?_
      have e : ∀ (w : Strand ι (m + 1)) (z : ι),
          stE (m + 1 + 1) ((w, z) : Strand ι (m + 1) × ι) i.castSucc.castSucc = stE (m + 1) w i.castSucc ∧
          stE (m + 1 + 1) ((w, z) : Strand ι (m + 1) × ι) i.castSucc.succ = stE (m + 1) w i.succ := fun w z =>
        ⟨stE_castSucc w z _, by rw [Fin.succ_castSucc]; exact stE_castSucc w z _⟩
      have key : ∀ a b c d, a = stE (m + 1) (v, x) i.castSucc → b = stE (m + 1) (v, x) i.succ → c = stE (m + 1) (u, y) i.castSucc → d = stE (m + 1) (u, y) i.succ →
          B.1 (single (a, b) 1) (c, d) = B.1 (single (stE (m + 1) (v, x) i.castSucc, stE (m + 1) (v, x) i.succ) 1) (stE (m + 1) (u, y) i.castSucc, stE (m + 1) (u, y) i.succ) := by
        rintro _ _ _ _ rfl rfl rfl rfl; rfl
      rw [ih, ← ite_and]
      refine if_congr ?_ (key _ _ _ _ (e (v, x) x').1 (e (v, x) x').2 (e (u, y) y').1 (e (u, y) y').2).symm rfl
      constructor
      · rintro ⟨h, h'⟩ p h1 h2
        induction p using Fin.lastCases with
        | last => exact (stE_last (n := m + 1) (u, y) y').trans (h.symm.trans (stE_last (n := m + 1) (v, x) x').symm)
        | cast p =>
          refine (stE_castSucc (n := m + 1) (u, y) y' p).trans ((h' p (fun h => h1 (by rw [h])) fun h => h2 ?_).trans
            (stE_castSucc (n := m + 1) (v, x) x' p).symm)
          rw [h, Fin.succ_castSucc]
      · intro h
        refine ⟨?_, fun p h1 h2 => ?_⟩
        · refine (stE_last (n := m + 1) (v, x) x').symm.trans ((h (Fin.last _) (Fin.castSucc_lt_last _).ne' ?_).symm.trans
            (stE_last (n := m + 1) (u, y) y'))
          rw [Fin.succ_castSucc]; exact (Fin.castSucc_lt_last _).ne'
        · refine (stE_castSucc (n := m + 1) (u, y) y' p).symm.trans ((h p.castSucc
            (fun h => h1 (Fin.castSucc_injective _ h)) (fun h => h2 (Fin.castSucc_injective _ ?_))).trans
            (stE_castSucc (n := m + 1) (v, x) x' p))
          rw [h, Fin.succ_castSucc]

omit [DecidableEq ι] in
theorem gen_inv (B : (Op R (ι × ι))ˣ) : ∀ (n i : ℕ), (gen B n i)⁻¹ = gen B⁻¹ n i
  | 0, _ => inv_one
  | 1, _ => inv_one
  | n + 2, i => by
    by_cases h : i = n
    · rw [gen, if_pos h, gen, if_pos h, ← map_inv]
    · rw [gen, if_neg h, gen, if_neg h, ← map_inv, gen_inv B (n + 1) i]

/-! ### Words -/

/-- The braid that a word spells. -/
def spell {m : ℕ} (ℓs : List (Fin m × Bool)) : BraidGroup m :=
  (ℓs.map fun x => if x.2 then σ x.1 else (σ x.1)⁻¹).prod

theorem writhe_spell {m : ℕ} (ℓs : List (Fin m × Bool)) :
    QOU.MathlibExt.MarkovMoveInvariance.writhe m (spell ℓs) = QOU.Torsion.MassTraceMarkov.signedLength ℓs := by
  induction ℓs with
  | nil => simp [spell, QOU.MathlibExt.MarkovMoveInvariance.writhe, QOU.Torsion.MassTraceMarkov.signedLength]
  | cons x ℓs ih =>
    rw [spell, List.map_cons, List.prod_cons, writhe_mul, ← spell, ih, QOU.Torsion.MassTraceMarkov.signedLength]
    congr 1
    split_ifs
    · exact writhe_σ m _
    · rw [writhe_inv, writhe_σ]

variable [Fintype ι] (S : Enhanced R ι) (M : Model R ι)

/-- The vertex model of `S`: its crossing tensors are the entries of `R^{±1}`, its turn weights those of `μ`. -/
structure Matches : Prop where
  pos : ∀ x x' y y', M.X true y' x y x' = S.br.1 (single (x, x') 1) (y, y')
  neg : ∀ x x' y y', M.X false y x' y' x = (S.br⁻¹).1 (single (x, x') 1) (y, y')
  turn : ∀ i, S.mu (single i 1) = (M.K i : R) • single i 1

variable {S M} (h : Matches S M)

include h in
theorem levelMat_entry {m : ℕ} (x : Fin m × Bool) (u v : Strand ι (m + 1)) :
    levelMat M x (stE (m + 1) u) (stE (m + 1) v) =
      (S.rep m (if x.2 then σ x.1 else (σ x.1)⁻¹)).1 (single v 1) u := by
  obtain ⟨i, b⟩ := x
  cases b with
  | true =>
    change _ = (braidRep S.br S.yb m (σ i)).1 _ _
    rw [braidRep_σ, gen_entry]
    exact if_congr Iff.rfl (h.pos _ _ _ _) rfl
  | false =>
    change _ = (braidRep S.br S.yb m (σ i)⁻¹).1 _ _
    rw [map_inv, braidRep_σ, gen_inv, gen_entry]
    exact if_congr Iff.rfl (h.neg _ _ _ _) rfl

include h in
theorem prod_levelMat {m : ℕ} (ℓs : List (Fin m × Bool)) : ∀ u v : Strand ι (m + 1),
    (ℓs.map (levelMat M)).prod (stE (m + 1) u) (stE (m + 1) v) = (S.rep m (spell ℓs)).1 (single v 1) u := by
  induction ℓs with
  | nil =>
    intro u v
    letI : Decidable (v = u) := decidable_of_iff _ (stE (m + 1)).apply_eq_iff_eq
    rw [spell, List.map_nil, List.map_nil, List.prod_nil, List.prod_nil, map_one, Units.val_one, Module.End.one_apply,
      Finsupp.single_apply]
    exact if_congr ((stE (m + 1)).apply_eq_iff_eq.trans eq_comm) rfl rfl
  | cons x ℓs ih =>
    intro u v
    rw [spell, List.map_cons, List.map_cons, List.prod_cons, List.prod_cons, ← spell, map_mul, Units.val_mul,
      mul_single_apply]
    change ∑ c, levelMat M x _ c * (ℓs.map (levelMat M)).prod c _ = _
    rw [← (stE (m + 1)).sum_comp]
    exact sum_congr rfl fun c _ => by rw [levelMat_entry h, ih, mul_comm]

omit [DecidableEq ι] in
include h in
theorem tens_entry : ∀ (n : ℕ) (v : Strand ι n), tens S.mu n (single v 1) = (∏ p, (M.K (stE n v p) : R)) • single v 1
  | 0, v => by simp [tens]
  | n + 1, (v, x) => by
    have h1 : lst (n := n) S.mu (single ((v, x) : Strand ι n × ι) 1) = (M.K x : R) • single ((v, x) : Strand ι n × ι) 1 := by
      refine (ampR_single (J := Strand ι n) S.mu v x).trans ?_
      rw [h.turn, Finsupp.mapDomain_smul, Finsupp.mapDomain_single]; rfl
    have h2 : up (tens S.mu n) (single ((v, x) : Strand ι n × ι) 1) =
        (∏ p, (M.K (stE n v p) : R)) • single ((v, x) : Strand ι n × ι) 1 := by
      refine (ampL_single (J := Strand ι n) _ v x).trans ?_
      rw [tens_entry n v, Finsupp.mapDomain_smul, Finsupp.mapDomain_single]; rfl
    rw [tens, Module.End.mul_apply]
    refine (congrArg _ h1).trans ?_
    refine (LinearMap.map_smul _ _ _).trans ?_
    refine (congrArg _ h2).trans ?_
    refine (smul_smul _ _ _).trans (congrArg (· • (single ((v, x) : Strand ι n × ι) 1 : Strand ι n × ι →₀ R)) ?_)
    rw [Fin.prod_univ_castSucc, mul_comm]
    congr 1
    · exact prod_congr rfl fun p _ => by rw [stE_castSucc]
    · rw [stE_last]

include h in
/-- **The state sum of the closure of a braid word is the operator trace.** -/
theorem value_eq_tr {m : ℕ} (ℓs : List (Fin m × Bool)) :
    value M (braidClosure ℓs) = tr ((S.rep m (spell ℓs)).1 * tens S.mu (m + 1)) := by
  rw [value_braidClosure, ← (stE (m + 1)).sum_comp, tr_apply]
  refine sum_congr rfl fun v _ => ?_
  rw [prod_levelMat h, Module.End.mul_apply, tens_entry h, map_smul, Finsupp.smul_apply, smul_eq_mul]

include h in
/-- **With the framing factor it is the full trace of `T_{S,1}`.** -/
theorem normValue_eq_tr (hb : S.be = 1) {m : ℕ} (ℓs : List (Fin m × Bool)) :
    normValue M S.al ⟨_, braidClosure ℓs⟩ = tr (S.openInv m (spell ℓs) * tens S.mu 1) := by
  rw [normValue, value_eq_tr h, QOU.SchurWeyl.JonesPolynomialClosure.writhe_braidClosure, Enhanced.openInv, smul_mul_assoc,
    map_smul, ← tr_openTr, hb, one_zpow, mul_one, writhe_spell, smul_eq_mul, inv_zpow, zpow_neg]

end MathlibExt.KashaevJones
