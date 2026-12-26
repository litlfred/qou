import MathlibExt.Electrical.ElectricalLieTheorem
import Mathlib.Algebra.MvPolynomial.Derivation
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.Data.Sym.Sym2

/-!
# The infinitesimal action on response matrices (Lam–Pylyavskyy, Section 4.3)

Let `x_{pq} = x_{qp}` be the coordinates of a symmetric `N × N` matrix over a commutative ring `k`.
For vectors `u`, `w` of `k^N` let `D(u, w)` be the derivation of `k[x_{pq}]` with
`x_{pq} ↦ ℓ_p ℓ_q`, `ℓ_p = u_p + Σₐ wₐ x_{ap}`. Then `[D(v), D(v')] = Ω(v, v') D(v, v')`, where
`Ω((u, w), (u', w')) = ⟨w', u⟩ - ⟨w, u'⟩` and `D(v, v')` is the polarisation of `D`
(`lie_quadDer`). So the electrical Lie algebra on `m ≤ 2N` generators acts by derivations
(`action`), with the formulas (4) and (5) of the paper (`action_gen_odd`, `action_gen_even`): this
is Proposition 4.9, where `N = n + 1` and `m = 2n` (`proposition_4_9`).

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Proposition 4.9. [lam-pylyavskyy2015]
-/

namespace MathlibExt.Electrical

open ExpBraid MvPolynomial

noncomputable section

variable {k : Type*} [CommRing k] {N : ℕ}

variable (k N) in
/-- The polynomials in the entries `x_{pq} = x_{qp}` of a symmetric `N × N` matrix. -/
abbrev SymPoly : Type _ := MvPolynomial (Sym2 (Fin N)) k

/-- The polynomial `ℓ_p = u_p + Σₐ wₐ x_{ap}` for `v = (u, w)`. -/
def ell (v : (Fin N → k) × (Fin N → k)) (p : Fin N) : SymPoly k N :=
  C (v.1 p) + ∑ a, C (v.2 a) * X s(a, p)

/-- The derivation `x_{pq} ↦ ℓ_p ℓ_q`. -/
def quadDer (v : (Fin N → k) × (Fin N → k)) : Derivation k (SymPoly k N) (SymPoly k N) :=
  mkDerivation k (Sym2.lift ⟨fun p q => ell v p * ell v q, fun _ _ => mul_comm _ _⟩)

/-- The derivation `x_{pq} ↦ ℓ_p ℓ'_q + ℓ'_p ℓ_q`. -/
def polDer (v v' : (Fin N → k) × (Fin N → k)) : Derivation k (SymPoly k N) (SymPoly k N) :=
  mkDerivation k (Sym2.lift ⟨fun p q => ell v p * ell v' q + ell v' p * ell v q,
    fun _ _ => by ring⟩)

theorem quadDer_X (v : (Fin N → k) × (Fin N → k)) (p q : Fin N) :
    quadDer v (X s(p, q)) = ell v p * ell v q := mkDerivation_X _ _ _

theorem polDer_X (v v' : (Fin N → k) × (Fin N → k)) (p q : Fin N) :
    polDer v v' (X s(p, q)) = ell v p * ell v' q + ell v' p * ell v q := mkDerivation_X _ _ _

/-- The pairing of `w` with `ℓ`. -/
def pair (w : Fin N → k) (v : (Fin N → k) × (Fin N → k)) : SymPoly k N := ∑ a, C (w a) * ell v a

theorem quadDer_ell (v v' : (Fin N → k) × (Fin N → k)) (p : Fin N) :
    quadDer v (ell v' p) = pair v'.2 v * ell v p := by
  rw [ell, map_add, map_sum, pair, Finset.sum_mul, show quadDer v (C (v'.1 p)) = 0 from
    Derivation.map_algebraMap _ _, zero_add]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Derivation.leibniz, quadDer_X, show quadDer v (C (v'.2 a)) = 0 from
    Derivation.map_algebraMap _ _, smul_zero, add_zero, smul_eq_mul, mul_assoc]

variable (k N) in
/-- The form `Ω((u, w), (u', w')) = ⟨u, w'⟩ - ⟨w, u'⟩`, which is the standard symplectic form. -/
abbrev form : LinearMap.BilinForm k ((Fin N → k) × (Fin N → k)) := symplecticForm k N

theorem pair_sub_pair (v v' : (Fin N → k) × (Fin N → k)) :
    pair v'.2 v - pair v.2 v' = C (form k N v v') := by
  have h : ∑ a, C (v'.2 a) * ∑ b, C (v.2 b) * X (R := k) s(b, a)
      = ∑ a, C (v.2 a) * ∑ b, C (v'.2 b) * X s(b, a) := by
    simp only [Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
    rw [Sym2.eq_swap]; ring
  simp only [pair, ell, mul_add, Finset.sum_add_distrib, h, symplecticForm_apply, map_sum, map_sub,
    map_mul, Finset.sum_sub_distrib]
  rw [add_sub_add_right_eq_sub]
  congr 1
  exact Finset.sum_congr rfl fun _ _ => mul_comm _ _

/-- Derivations that agree on the variables are equal. -/
theorem der_ext {D D' : Derivation k (SymPoly k N) (SymPoly k N)}
    (h : ∀ p q, D (X s(p, q)) = D' (X s(p, q))) : D = D' :=
  derivation_ext fun z => Sym2.ind h z

theorem polDer_comm (v v' : (Fin N → k) × (Fin N → k)) : polDer v v' = polDer v' v :=
  der_ext fun p q => by rw [polDer_X, polDer_X]; ring

theorem lie_quadDer (v v' : (Fin N → k) × (Fin N → k)) :
    ⁅quadDer v, quadDer v'⁆ = form k N v v' • polDer v v' := by
  refine der_ext fun p q => ?_
  rw [Derivation.commutator_apply, quadDer_X, quadDer_X, Derivation.leibniz, Derivation.leibniz,
    quadDer_ell, quadDer_ell, quadDer_ell, quadDer_ell, Derivation.smul_apply, polDer_X,
    smul_eq_C_mul, ← pair_sub_pair]
  simp only [smul_eq_mul]
  ring

theorem lie_quadDer_polDer (v a b : (Fin N → k) × (Fin N → k)) :
    ⁅quadDer v, polDer a b⁆ = form k N v b • polDer a v + form k N v a • polDer b v := by
  have hp : ∀ p, polDer a b (ell v p) = pair v.2 a * ell b p + pair v.2 b * ell a p := by
    intro p
    rw [ell, map_add, map_sum, show polDer a b (C (v.1 p)) = 0 from
      Derivation.map_algebraMap _ _, zero_add, pair, pair, Finset.sum_mul, Finset.sum_mul,
      ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun c _ => ?_
    rw [Derivation.leibniz, polDer_X, show polDer a b (C (v.2 c)) = 0 from
      Derivation.map_algebraMap _ _, smul_zero, add_zero, smul_eq_mul]
    ring
  refine der_ext fun p q => ?_
  rw [Derivation.commutator_apply, quadDer_X, polDer_X, map_add]
  simp only [Derivation.leibniz, quadDer_ell, hp, Derivation.add_apply, Derivation.smul_apply,
    polDer_X, smul_eq_C_mul, ← pair_sub_pair, smul_eq_mul]
  ring

theorem isQuadratic_quadDer :
    IsQuadratic (-form k N) (fun v => -quadDer v) (fun v v' => -polDer v v') where
  comm u v := by rw [polDer_comm]
  self x := by
    refine der_ext fun p q => ?_
    simp only [Derivation.neg_apply, Derivation.smul_apply, quadDer_X, polDer_X]
    module
  lie_sq x u := by rw [neg_lie, lie_neg, lie_quadDer]; simp
  lie_sym x u v := by
    rw [neg_lie, lie_neg, lie_quadDer_polDer]
    simp only [LinearMap.neg_apply]
    module

/-! ## The path -/

variable (k N) in
/-- The vector `δₐ`, zero for `a ≥ N`. -/
def delta (a : ℕ) : Fin N → k := fun p => if (p : ℕ) = a then 1 else 0

theorem sum_delta_mul (a : ℕ) (f : Fin N → k) :
    ∑ p, delta k N a p * f p = if h : a < N then f ⟨a, h⟩ else 0 := by
  split_ifs with h
  · rw [Finset.sum_eq_single ⟨a, h⟩]
    · simp [delta]
    · intro p _ hp
      have : (p : ℕ) ≠ a := fun h' => hp (Fin.ext h')
      simp [delta, this]
    · exact fun h' => absurd (Finset.mem_univ _) h'
  · refine Finset.sum_eq_zero fun p _ => ?_
    have : (p : ℕ) ≠ a := fun h' => h (h' ▸ p.2)
    simp [delta, this]

variable (k N) in
/-- The vectors `(0, δ₀), (δ₀ - δ₁, 0), (0, δ₁), (δ₁ - δ₂, 0), …`. -/
def actVec (i : ℕ) : (Fin N → k) × (Fin N → k) :=
  if i % 2 = 0 then (0, delta k N (i / 2)) else (delta k N (i / 2) - delta k N (i / 2 + 1), 0)

theorem isPath_actVec {m : ℕ} (hm : m ≤ 2 * N) :
    IsPath (-form k N) (fun i : Fin m => actVec k N i) := by
  have key : ∀ a b, a < N → ∑ p, delta k N a p * (delta k N b p - delta k N (b + 1) p)
      = if a = b then 1 else if a = b + 1 then -1 else 0 := fun a b ha => by
    rw [sum_delta_mul a fun p => delta k N b p - delta k N (b + 1) p, dif_pos ha]
    simp only [delta]
    split_ifs <;> first | omega | simp
  constructor
  · intro i j hij
    have hj := j.2
    rcases Nat.mod_two_eq_zero_or_one (i : ℕ) with hi | hi
    · simp only [actVec, if_pos hi, if_neg (show ¬ (j : ℕ) % 2 = 0 by omega), LinearMap.neg_apply,
        symplecticForm_apply, Pi.zero_apply, zero_mul, zero_sub, Finset.sum_neg_distrib, neg_neg,
        Pi.sub_apply]
      rw [key _ _ (by omega), if_pos (by omega)]
    · simp only [actVec, if_neg (show ¬ (i : ℕ) % 2 = 0 by omega),
        if_pos (show (j : ℕ) % 2 = 0 by omega), LinearMap.neg_apply,
        symplecticForm_apply, Pi.zero_apply, zero_mul, sub_zero, Pi.sub_apply]
      simp only [mul_comm _ (delta k N ((j : ℕ) / 2) _)]
      rw [key _ _ (by omega), if_neg (by omega), if_pos (by omega), neg_neg]
  · intro i j hij
    have hj := j.2
    rcases Nat.mod_two_eq_zero_or_one (i : ℕ) with hi | hi <;>
      rcases Nat.mod_two_eq_zero_or_one (j : ℕ) with hj' | hj'
    · simp [actVec, hi, hj', symplecticForm_apply]
    · simp only [actVec, if_pos hi, if_neg (show ¬ (j : ℕ) % 2 = 0 by omega), LinearMap.neg_apply,
        symplecticForm_apply, Pi.zero_apply, zero_mul, zero_sub, Finset.sum_neg_distrib, neg_neg,
        Pi.sub_apply]
      rw [key _ _ (by omega), if_neg (by omega), if_neg (by omega)]
    · simp only [actVec, if_neg (show ¬ (i : ℕ) % 2 = 0 by omega), if_pos hj', LinearMap.neg_apply,
        symplecticForm_apply, Pi.zero_apply, zero_mul, sub_zero, Pi.sub_apply]
      simp only [mul_comm _ (delta k N ((j : ℕ) / 2) _)]
      rw [key _ _ (by omega), if_neg (by omega), if_neg (by omega), neg_zero]
    · simp [actVec, hi, hj', symplecticForm_apply]

theorem form_isAlt : (-form k N).IsAlt := fun v => by
  rw [LinearMap.neg_apply, LinearMap.neg_apply, symplecticForm_isAlt N v, neg_zero]

/-! ## The action -/

/-- **Lam–Pylyavskyy, Proposition 4.9.** The electrical Lie algebra on `m ≤ 2N` generators acts by
derivations on the polynomials in the entries of a symmetric `N × N` matrix, over any commutative
ring. The paper has `N = n + 1` and `m = 2n` (`proposition_4_9` states it as a theorem). -/
def action {m : ℕ} (hm : m ≤ 2 * N) :
    ElectricalLie k m →ₗ⁅k⁆ Derivation k (SymPoly k N) (SymPoly k N) :=
  ElectricalLie.lift (isQuadratic_quadDer.isElectrical form_isAlt (isPath_actVec hm))

theorem action_gen {m : ℕ} (hm : m ≤ 2 * N) (i : Fin m) :
    action hm (ElectricalLie.gen k i) = (-1 : k) ^ (i : ℕ) • -quadDer (actVec k N i) :=
  ElectricalLie.lift_gen _ i

theorem ell_inl (u : Fin N → k) (p : Fin N) : ell (u, 0) p = C (u p) := by simp [ell]

theorem ell_delta (a p : Fin N) : ell (0, delta k N a) p = X s(a, p) := by
  rw [ell, Finset.sum_eq_single a]
  · simp [delta]
  · intro b _ hb
    have : (b : ℕ) ≠ a := fun h => hb (Fin.ext h)
    simp [delta, this]
  · exact fun h => absurd (Finset.mem_univ _) h

/-- Formula (5) of the paper: the generator `e_{2i-1}` of the paper, here with index `2a` for
`a = i - 1`, acts by `x_{pq} ↦ -x_{ip} x_{iq}`. -/
theorem action_gen_even {m : ℕ} (hm : m ≤ 2 * N) (a : Fin N) (ha : 2 * (a : ℕ) < m) (p q : Fin N) :
    action hm (ElectricalLie.gen k ⟨2 * a, ha⟩) (X s(p, q)) = -(X s(a, p) * X s(a, q)) := by
  rw [action_gen, Derivation.smul_apply, Derivation.neg_apply, quadDer_X, actVec,
    if_pos (by simp only; omega)]
  simp only [Nat.mul_div_cancel_left _ two_pos, ell_delta, pow_mul, neg_one_sq, one_pow, one_smul]

/-- Formula (4) of the paper: the generator `e_{2i}` of the paper, here with index `2a + 1` for
`a = i - 1`, acts by `x_{pq} ↦ (δ_{pi} - δ_{p,i+1}) (δ_{qi} - δ_{q,i+1})`. -/
theorem action_gen_odd {m : ℕ} (hm : m ≤ 2 * N) (a : ℕ) (ha : 2 * a + 1 < m) (p q : Fin N) :
    action hm (ElectricalLie.gen k ⟨2 * a + 1, ha⟩) (X s(p, q))
      = C ((delta k N a p - delta k N (a + 1) p) * (delta k N a q - delta k N (a + 1) q)) := by
  rw [action_gen, Derivation.smul_apply, Derivation.neg_apply, quadDer_X, actVec,
    if_neg (by simp only; omega)]
  have hs : (-1 : k) ^ (2 * a + 1) = -1 := Odd.neg_one_pow ⟨a, rfl⟩
  simp only [show (2 * a + 1) / 2 = a by omega, ell_inl, Pi.sub_apply, hs, neg_smul, one_smul,
    neg_neg, map_mul]

/-- Formula (6) of the paper, corrected. The bracket `[e_{2i}, e_{2i-1}]` of the paper acts by
`-x_{ii} ∂_{ii} + x_{i,i+1} ∂_{i+1,i+1} + Σ_p (x_{ip} ∂_{i+1,p} - x_{ip} ∂_{ip})`; the paper prints
`x_{i+1,p}` in place of the first `x_{ip}`. In terms of `u = δ_i - δ_{i+1}` this is
`x_{pq} ↦ -(u_p x_{iq} + x_{ip} u_q)`. -/
theorem action_lie {m : ℕ} (hm : m ≤ 2 * N) (a : Fin N) (ha : 2 * (a : ℕ) + 1 < m) (p q : Fin N) :
    action hm ⁅ElectricalLie.gen k ⟨2 * a + 1, ha⟩, ElectricalLie.gen k ⟨2 * a, by omega⟩⁆
        (X s(p, q))
      = -(C (delta k N a p - delta k N (a + 1) p) * X s(a, q)
          + X s(a, p) * C (delta k N a q - delta k N (a + 1) q)) := by
  have h1 := isQuadratic_quadDer.lie_next (isPath_actVec (k := k) hm)
    (i := ⟨2 * a, by omega⟩) (j := ⟨2 * a + 1, ha⟩) rfl
  rw [← lie_skew, LieHom.map_neg, LieHom.map_lie, action_gen, action_gen]
  rw [signed, signed] at h1
  rw [h1, neg_neg, Derivation.neg_apply, polDer_X, actVec, actVec, if_pos (by simp only; omega),
    if_neg (by simp only; omega)]
  simp only [show (2 * (a : ℕ) + 1) / 2 = a by omega, Nat.mul_div_cancel_left _ two_pos, ell_inl,
    ell_delta, Pi.sub_apply]
  ring

/-- **Lam–Pylyavskyy, Proposition 4.9.** Over any commutative ring, the electrical Lie algebra
`el_{2n}` acts by derivations on the polynomials in the entries `x_{pq} = x_{qp}` of a symmetric
matrix of size `n + 1`, and there is exactly one action with the formulas of the paper: for
`a = i - 1`, the generator `e_{2i-1}` acts by `x_{pq} ↦ -x_{ip} x_{iq}` and the generator `e_{2i}` by
`x_{pq} ↦ (δ_{pi} - δ_{p,i+1}) (δ_{qi} - δ_{q,i+1})`.
Ref: [lam-pylyavskyy2015] Proposition 4.9. Cited result: arxiv-1103.3475v3#proposition:4.9 -/
theorem proposition_4_9 (n : ℕ) :
    ∃! f : ElectricalLie k (2 * n) →ₗ⁅k⁆ Derivation k (SymPoly k (n + 1)) (SymPoly k (n + 1)),
      ∀ (a : Fin n) (p q : Fin (n + 1)),
        f (ElectricalLie.gen k ⟨2 * a, by omega⟩) (X s(p, q))
            = -(X s(a.castSucc, p) * X s(a.castSucc, q)) ∧
          f (ElectricalLie.gen k ⟨2 * a + 1, by omega⟩) (X s(p, q))
            = C ((delta k (n + 1) a p - delta k (n + 1) (a + 1) p)
                * (delta k (n + 1) a q - delta k (n + 1) (a + 1) q)) := by
  have hm : 2 * n ≤ 2 * (n + 1) := by omega
  refine ⟨action hm, fun a p q => ⟨action_gen_even hm a.castSucc (by simp) p q,
    action_gen_odd hm a (by omega) p q⟩, fun f hf => ElectricalLie.hom_ext fun i => ?_⟩
  refine der_ext fun p q => ?_
  obtain ⟨i, hi⟩ := i
  obtain ⟨a, rfl | rfl⟩ := Nat.even_or_odd' i
  · exact (hf ⟨a, by omega⟩ p q).1.trans
      (action_gen_even hm (⟨a, by omega⟩ : Fin n).castSucc (by simp; omega) p q).symm
  · exact (hf ⟨a, by omega⟩ p q).2.trans (action_gen_odd hm a hi p q).symm

end

end MathlibExt.Electrical
