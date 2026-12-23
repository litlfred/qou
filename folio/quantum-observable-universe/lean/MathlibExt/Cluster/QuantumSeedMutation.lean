import MathlibExt.Cluster.QuantumYSystemExtend
import MathlibExt.Cluster.SeedMutation

/-!
# Quantum mutations of seeds, in cluster coordinates

A seed has an exchange matrix `ε` and positive multipliers `m` with `ε i j * m j = -(ε j i * m i)`.
Its cluster coordinates `x i` satisfy `x i * x j = q ^ (2 ε i j m j) * x j * x i`. In the notation of
the source `q_i = q ^ m i`; so `q` here is a root of the source's `q` when the `d_i` are not `1`.

* `IsQMut` is the quantum mutation in coordinates, Lemma 3.5: `x' k = (x k)⁻¹` and
  `x' l = x l * factor (ε l k)`. `factor_eq_oddFactor` and `inv_factor_eq_oddFactor` write the factor
  as the product in formula (56), for both signs.
* `IsCoord.mutate`: the new coordinates satisfy the relations of the mutated seed.
* `IsQMut.symm`: a quantum mutation is an involution, Lemma 3.7.

The coordinates are units of any algebra in which the binomials `1 + q_k ^ (2 i + 1) x_k` are units.

## References

* V. V. Fock, A. B. Goncharov, *Cluster ensembles, quantization and the dilogarithm*, Ann. Sci.
  Éc. Norm. Supér. 42 (2009), 865–930, section 3. [fock-goncharov2009]
-/

set_option autoImplicit false

namespace MathlibExt.Cluster.QuantumSeed

open QuantumMutation QuantumRankTwo QuantumYSystem Seed

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {I : Type*} [DecidableEq I]

/-! ### The factors, written as products -/

section Factor

variable {Q : Rˣ} {x : Aˣ} {u u' : ℤ → Aˣ}

theorem shift_eq_oddFactor (hu : Factors Q (x : A) u) (n : ℕ) :
    ((shift u n : Aˣ) : A) = oddFactor (Q : R) n (x : A) := by
  induction n with
  | zero => simp [oddFactor]
  | succ n ih =>
    rw [Nat.cast_succ, shift_add_one, Units.val_mul, ih, oddFactor, hu]
    congr 3

/-- The factors of `x⁻¹`, from the factors `u` of `x`. -/
def invFactors (Q : Rˣ) (x : Aˣ) (u : ℤ → Aˣ) (i : ℤ) : Aˣ :=
  sc A (Q ^ (2 * i + 1)) * x⁻¹ * u (-i - 1)

theorem factors_invFactors (hu : Factors Q (x : A) u) :
    Factors Q ((x⁻¹ : Aˣ) : A) (invFactors Q x u) := by
  intro i
  rw [invFactors, Units.val_mul, Units.val_mul, hu, sc_val, mul_add, mul_one, smul_mul_assoc, mul_smul_comm,
    Units.inv_mul, smul_smul, ← Units.val_mul, ← zpow_add]
  rw [show 2 * i + 1 + (2 * (-i - 1) + 1) = 0 by ring, zpow_zero, Units.val_one, one_smul, add_comm]

theorem Factors.unique (hu : Factors Q (x : A) u) (hu' : Factors Q (x : A) u') : u = u' :=
  funext fun i => Units.ext ((hu i).trans (hu' i).symm)

theorem factor_inv_aux (hu : Factors Q (x : A) u) (hu' : Factors Q ((x⁻¹ : Aˣ) : A) u') (n : ℕ) :
    factor Q x⁻¹ u' (-n) = (factor Q x u n)⁻¹ := by
  obtain rfl := Factors.unique hu' (factors_invFactors hu)
  rw [factor_of_nonpos (by omega), neg_neg, factor_of_nonneg_aux (by omega)]
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.cast_succ, shift_add_one, ih, invFactors]
    have hs := shift_add_one u (-n - 1)
    rw [sub_add_cancel] at hs
    have cu : ∀ k, Commute x (shift u k) := fun k => commute_shift (fun i => hu.self_commute i) k
    have c1 := (cu (-n - 1))
    rw [show -((n : ℤ) + 1) = -n - 1 by ring, hs]
    have cS : ∀ (s : Rˣ) (y : Aˣ), sc A s * y = y * sc A s := fun s y => (sc_commute s y).eq
    have e : sc A (Q ^ (-(((n : ℤ) + 1) * (n + 1))))
        = sc A (Q ^ (-((n : ℤ) * n))) * (sc A (Q ^ (2 * (n : ℤ) + 1)))⁻¹ := by
      rw [← map_inv, ← map_mul, ← zpow_neg, ← zpow_add]; congr 2; ring
    rw [e, zpow_add_one x]
    have c2 : Commute (x ^ (n : ℤ)) (u (-n - 1)) := (hu.self_commute _).zpow_left _
    have c3 : Commute x (u (-n - 1)) := hu.self_commute _
    have c4 : Commute (shift u (-n - 1)) (u (-n - 1)) := by
      have : u (-n - 1) = (shift u (-n - 1))⁻¹ * shift u (-n) := by rw [hs, inv_mul_cancel_left]
      rw [this]
      exact (Commute.refl _).inv_right.mul_right (hu.shift_comm _ _)
    have cX : Commute (x ^ (n : ℤ)) x := (Commute.refl x).zpow_left _
    have cw := cS (Q ^ (-((n : ℤ) * n)))
    generalize sc A (Q ^ (-((n : ℤ) * n))) = w at *
    have cs' := cS (Q ^ (2 * (n : ℤ) + 1))
    generalize sc A (Q ^ (2 * (n : ℤ) + 1)) = v at *
    generalize shift u (-n - 1) = S at *
    generalize u (-n - 1) = g at *
    generalize x ^ (n : ℤ) = X at *
    have cv : ∀ y, Commute v y := cs'
    have cw : ∀ y, Commute w y := cw
    apply inv_injective
    have h1 : Commute g (x * v⁻¹ * S) :=
      (c3.symm.mul_right (cv g).symm.inv_right).mul_right c4.symm
    rw [inv_inv]
    calc _ = g⁻¹ * (x * v⁻¹ * S * g) * (w * X) := by group
      _ = x * v⁻¹ * S * (w * X) := by rw [← h1.eq]; group
      _ = x * (v⁻¹ * S) * w * X := by group
      _ = (x * S) * (v⁻¹ * w) * X := by rw [(cv S).inv_left.eq]; group
      _ = S * (x * (w * v⁻¹)) * X := by rw [c1.eq, (cv w).inv_left.eq]; group
      _ = S * ((w * v⁻¹) * (x * X)) := by
        rw [← ((cw x).mul_left (cv x).inv_left).eq]; group
      _ = _ := by rw [← cX.eq]

/-- **The factor of `x⁻¹`** for the opposite exponent is the inverse of the factor of `x`. -/
theorem factor_inv (hu : Factors Q (x : A) u) (hu' : Factors Q ((x⁻¹ : Aˣ) : A) u') (a : ℤ) :
    factor Q x⁻¹ u' (-a) = (factor Q x u a)⁻¹ := by
  obtain ⟨n, rfl | rfl⟩ := a.eq_nat_or_neg
  · exact factor_inv_aux hu hu' n
  · have hu2 : Factors Q (((x⁻¹)⁻¹ : Aˣ) : A) u := by rwa [inv_inv]
    have := factor_inv_aux hu' hu2 n
    rw [inv_inv] at this
    rw [neg_neg, this, inv_inv]

/-- Formula (56) for a nonpositive exponent. -/
theorem factor_eq_oddFactor (hu : Factors Q (x : A) u) (n : ℕ) :
    ((factor Q x u (-n) : Aˣ) : A) = oddFactor (Q : R) n (x : A) := by
  rw [factor_of_nonpos (by omega), neg_neg, shift_eq_oddFactor hu]

/-- Formula (56) for a nonnegative exponent. -/
theorem inv_factor_eq_oddFactor (hu : Factors Q (x : A) u) (n : ℕ) :
    (((factor Q x u n)⁻¹ : Aˣ) : A) = oddFactor (Q : R) n ((x⁻¹ : Aˣ) : A) := by
  rw [← factor_inv hu (factors_invFactors hu), factor_eq_oddFactor (factors_invFactors hu)]

end Factor

/-! ### Commutation up to a power of `q` -/

section QC

variable {q : Rˣ} {x y z : Aˣ} {a b n : ℤ}

theorem sc_one : sc A (1 : Rˣ) = 1 := map_one _

theorem sc_mul (s t : Rˣ) : sc A (s * t) = sc A s * sc A t := map_mul _ _ _

/-- `x y = q ^ n y x`. -/
def QC (q : Rˣ) (n : ℤ) (x y : Aˣ) : Prop := x * y = sc A (q ^ n) * (y * x)

theorem qc_zero : QC q 0 x y ↔ Commute x y := by
  rw [QC, zpow_zero, sc_one, one_mul]; rfl

theorem QC.symm (h : QC q n x y) : QC q (-n) y x := by
  rw [QC, h, ← mul_assoc, ← map_mul, ← zpow_add, neg_add_cancel, zpow_zero, map_one, one_mul]

theorem QC.mul_left (h : QC q a x z) (h' : QC q b y z) : QC q (a + b) (x * y) z := by
  have c := (sc_commute (A := A) (q ^ b) x).eq
  calc x * y * z = x * (y * z) := mul_assoc _ _ _
    _ = (x * sc A (q ^ b)) * z * y := by rw [h']; group
    _ = sc A (q ^ b) * (x * z) * y := by rw [← c]; group
    _ = _ := by rw [h, zpow_add, sc_mul, (sc_commute (A := A) (q ^ a) (sc A (q ^ b))).eq]; group

theorem QC.mul_right (h : QC q a x y) (h' : QC q b x z) : QC q (a + b) x (y * z) := by
  have := (h.symm.mul_left h'.symm).symm
  rwa [neg_add, neg_neg, neg_neg] at this

theorem QC.inv_left (h : QC q n x y) : QC q (-n) x⁻¹ y := by
  have h' := h.symm
  have c := (sc_commute (A := A) (q ^ (-n)) x⁻¹).eq
  change x⁻¹ * y = _
  calc x⁻¹ * y = x⁻¹ * (y * x) * x⁻¹ := by group
    _ = (x⁻¹ * sc A (q ^ (-n))) * x * y * x⁻¹ := by rw [h']; group
    _ = _ := by rw [← c]; group

theorem QC.inv_right (h : QC q n x y) : QC q (-n) x y⁻¹ := by
  simpa using h.symm.inv_left.symm

theorem QC.zpow_right (h : QC q n x y) (k : ℤ) : QC q (k * n) x (y ^ k) := by
  induction k using Int.induction_on with
  | zero => rw [zero_mul, zpow_zero, qc_zero]; exact Commute.one_right x
  | succ i ih =>
    rw [zpow_add_one, show ((i : ℤ) + 1) * n = i * n + n by ring]; exact ih.mul_right h
  | pred i ih =>
    rw [zpow_sub_one, show (-(i : ℤ) - 1) * n = -i * n + -n by ring]
    exact ih.mul_right h.inv_right

theorem QC.zpow_left (h : QC q n x y) (k : ℤ) : QC q (k * n) (x ^ k) y := by
  have := (h.symm.zpow_right k).symm
  rwa [mul_neg, neg_neg] at this

theorem qc_sc_left (s : Rˣ) : QC q 0 (sc A s) y := qc_zero.2 (sc_commute s y)

theorem qc_sc_right (s : Rˣ) : QC q 0 x (sc A s) := qc_zero.2 (sc_commute s x).symm

end QC

/-! ### Seeds and their quantum mutations -/

variable {q : Rˣ} {m : I → ℤ} {ε : I → I → ℤ} {k : I} {x x' : I → Aˣ}

/-- The exchange matrix is skew-symmetrised by the positive multipliers `m`. -/
structure IsSkew (m : I → ℤ) (ε : I → I → ℤ) : Prop where
  pos : ∀ i, 0 < m i
  skew : ∀ i j, ε i j * m j = -(ε j i * m i)

/-- The commutation relations of the quantum torus of the seed. -/
def IsCoord (q : Rˣ) (m : I → ℤ) (ε : I → I → ℤ) (x : I → Aˣ) : Prop :=
  ∀ i j, QC q (2 * (ε i j * m j)) (x i) (x j)

/-- `x'` is the quantum mutation of `x` at `k`, in coordinates. All the elements
`1 + q_k ^ (2 i + 1) x_k` are units, where `q_k = q ^ m k`. -/
structure IsQMut (q : Rˣ) (m : I → ℤ) (ε : I → I → ℤ) (k : I) (u : ℤ → Aˣ) (x x' : I → Aˣ) :
    Prop where
  factors : Factors (q ^ m k) (x k : A) u
  centre : x' k = (x k)⁻¹
  other : ∀ l, l ≠ k → x' l = x l * factor (q ^ m k) (x k) u (ε l k)

omit [DecidableEq I] in
theorem IsSkew.diag (h : IsSkew m ε) (i : I) : ε i i = 0 := by
  have h1 := h.skew i i
  have h2 : ε i i * m i = 0 := by omega
  exact (mul_eq_zero.1 h2).resolve_right (h.pos i).ne'

/-- The change of a matrix entry in a mutation is a bump. -/
theorem mutE_other (ε : I → I → ℤ) {k i j : I} (hi : i ≠ k) (hj : j ≠ k) :
    mutE ε k i j = ε i j + bump (ε i k) (-ε k j) := by
  have h : (|ε i k| * ε k j + ε i k * |ε k j|) = 2 * bump (ε i k) (-ε k j) := by
    rw [bump, neg_neg]
    rcases le_total 0 (ε i k) with h | h <;> rcases le_total 0 (ε k j) with h' | h' <;>
      simp only [abs_of_nonneg, abs_of_nonpos, max_eq_left, max_eq_right, h, h', neg_nonneg,
        neg_nonpos] <;> ring
  rw [mutE, if_neg (by tauto), h, Int.mul_ediv_cancel_left _ two_ne_zero]

theorem mutE_left (ε : I → I → ℤ) (k j : I) : mutE ε k k j = -ε k j := if_pos (Or.inl rfl)

theorem mutE_right (ε : I → I → ℤ) (k i : I) : mutE ε k i k = -ε i k := if_pos (Or.inr rfl)

/-- Mutation of the exchange matrix is an involution. -/
theorem mutE_mutE (ε : I → I → ℤ) (k : I) : mutE (mutE ε k) k = ε := by
  funext i j
  by_cases hi : i = k
  · subst hi; rw [mutE_left, mutE_left, neg_neg]
  by_cases hj : j = k
  · subst hj; rw [mutE_right, mutE_right, neg_neg]
  rw [mutE_other _ hi hj, mutE_other _ hi hj, mutE_left, mutE_right]
  simp only [bump, neg_neg]
  ring

omit [DecidableEq I] in
theorem IsSkew.bump (h : IsSkew m ε) (i j k : I) :
    bump (ε i k) (-ε k j) * m j = m k * (ε i k * max (ε j k) 0 - max (ε i k) 0 * ε j k) := by
  have hs := h.skew k j
  have p1 : max (ε k j) 0 * m j = max (-ε j k) 0 * m k := by
    have h1 := h.pos j; have h2 := h.pos k
    rw [max_mul_of_nonneg _ _ h1.le, max_mul_of_nonneg _ _ h2.le, hs]; ring_nf
  have p2 : max (-ε k j) 0 * m j = max (ε j k) 0 * m k := by
    have h1 := h.pos j; have h2 := h.pos k
    rw [max_mul_of_nonneg _ _ h1.le, max_mul_of_nonneg _ _ h2.le]; rw [neg_mul, hs]; ring_nf
  have e1 : ε i k = max (ε i k) 0 - max (-ε i k) 0 := by omega
  have e2 : ε j k = max (ε j k) 0 - max (-ε j k) 0 := by omega
  rw [QuantumYSystem.bump, neg_neg]
  linear_combination max (ε i k) 0 * p1 - max (-ε i k) 0 * p2
    - m k * max (ε j k) 0 * e1 + m k * max (ε i k) 0 * e2

theorem IsSkew.mutE (h : IsSkew m ε) (k : I) : IsSkew m (mutE ε k) where
  pos := h.pos
  skew i j := by
    by_cases hi : i = k
    · subst hi; rw [mutE_left, mutE_right, neg_mul, neg_mul, h.skew]
    by_cases hj : j = k
    · subst hj; rw [mutE_left, mutE_right, neg_mul, neg_mul, h.skew]
    rw [mutE_other _ hi hj, mutE_other _ hj hi, add_mul, add_mul, h.bump, h.bump, h.skew i j]
    ring

/-! ### The mutated coordinates satisfy the relations of the mutated seed -/

section Shift

variable {u : ℤ → Aˣ} {y : Aˣ}

/-- Moving a unit that commutes with `x` up to a power of `Q` past the factors of `x`. -/
theorem shift_mul_of_qc {Q : Rˣ} {x : Aˣ} (hu : Factors Q (x : A) u) {a : ℤ}
    (h : QC Q (-(2 * a)) x y) (n : ℤ) : shift u n * y = y * ((shift u (-a))⁻¹ * shift u (-a + n)) := by
  have h1 : ∀ i, y⁻¹ * u i * y⁻¹⁻¹ = u (i + -a) := fun i => by
    rw [inv_inv, mul_assoc, inv_mul_eq_iff_eq_mul]
    ext
    have h' : (x : A) * y = ((Q ^ (-(2 * a)) : Rˣ) : R) • ((y : A) * x) := by
      have := congrArg Units.val h
      rwa [Units.val_mul, Units.val_mul, sc_val, Units.val_mul] at this
    rw [Units.val_mul, Units.val_mul, hu, hu, add_mul, mul_add, one_mul, mul_one, smul_mul_assoc,
      h', smul_smul, mul_smul_comm, ← Units.val_mul, ← zpow_add]
    congr 4; ring
  have h2 := shift_conj y⁻¹ u n
  rw [shift_congr h1, inv_inv] at h2
  rw [shift_add, inv_mul_cancel_left, h2]; group

end Shift

theorem IsCoord.mutate {u : ℤ → Aˣ} (hε : IsSkew m ε) (hx : IsCoord q m ε x)
    (h : IsQMut q m ε k u x x') : IsCoord q m (mutE ε k) x' := by
  -- the monomial part of `x' l`
  let g : I → Aˣ := fun l =>
    sc A ((q ^ m k) ^ (-(max (ε l k) 0 * max (ε l k) 0))) * (x l * x k ^ max (ε l k) 0)
  have hx' : ∀ l, l ≠ k → x' l = g l * shift u (-ε l k) := fun l hl => by
    have c1 : Commute (x k ^ max (ε l k) 0) (shift u (-ε l k)) :=
      (commute_shift (fun i => h.factors.self_commute i) _).zpow_left _
    have c2 := (sc_commute (A := A) ((q ^ m k) ^ (-(max (ε l k) 0 * max (ε l k) 0)))
      (x l * shift u (-ε l k))).eq
    rw [h.other l hl, factor]
    calc _ = (x l * shift u (-ε l k)) * sc A ((q ^ m k) ^ (-(max (ε l k) 0 * max (ε l k) 0)))
          * x k ^ max (ε l k) 0 := by group
      _ = sc A ((q ^ m k) ^ (-(max (ε l k) 0 * max (ε l k) 0))) * (x l * (shift u (-ε l k)
          * x k ^ max (ε l k) 0)) := by rw [← c2]; group
      _ = _ := by rw [← c1.eq]; simp only [g, mul_assoc]
  have hd := hε.diag k
  have gk : ∀ l, QC q (2 * (ε l k * m k)) (g l) (x k) := fun l => by
    have h1 := (qc_sc_left (q := q) (y := x k)
      ((q ^ m k) ^ (-(max (ε l k) 0 * max (ε l k) 0)))).mul_left
        ((hx l k).mul_left ((hx k k).zpow_left (max (ε l k) 0)))
    rwa [hd, zero_mul, mul_zero, mul_zero, add_zero, zero_add] at h1
  have gg : ∀ l l', QC q (2 * (ε l l' * m l' + bump (ε l k) (-ε k l') * m l')) (g l) (g l') := by
    intro l l'
    have h1 := (hx l l').mul_right ((hx l k).zpow_right (max (ε l' k) 0))
    have h2 := (hx k l').mul_right ((hx k k).zpow_right (max (ε l' k) 0))
    have h3 := (qc_sc_left (q := q) ((q ^ m k) ^ (-(max (ε l k) 0 * max (ε l k) 0)))).mul_left
      (h1.mul_left (h2.zpow_left (max (ε l k) 0)))
    have h4 := (qc_sc_right (q := q) ((q ^ m k) ^ (-(max (ε l' k) 0 * max (ε l' k) 0)))).mul_right h3
    rw [hε.bump]
    have hs := hε.skew k l'
    convert h4 using 1
    rw [hd, hs]; ring
  have move : ∀ l n, shift u n * g l = g l * ((shift u (-ε l k))⁻¹ * shift u (-ε l k + n)) :=
    fun l n => by
      refine shift_mul_of_qc h.factors ?_ n
      have h1 := (gk l).symm
      rw [QC, ← zpow_mul]
      rw [QC] at h1
      convert h1 using 4
      ring
  have hsym : ∀ i, QC q (2 * (mutE ε k i k * m k)) (x' i) (x' k) := fun i => by
    by_cases hi : i = k
    · subst hi; rw [mutE_left, hd, neg_zero, zero_mul, mul_zero, qc_zero]
    · rw [hx' i hi, h.centre, mutE_right]
      have h1 := ((gk i).mul_left (y := shift u (-ε i k)) (b := 0)
        (qc_zero.2 (commute_shift (fun j => h.factors.self_commute j) _).symm)).inv_right
      convert h1 using 1; ring
  intro i j
  by_cases hj : j = k
  · subst hj; exact hsym i
  by_cases hi : i = k
  · subst hi
    have := (hsym j).symm
    rwa [← mul_neg, ← (hε.mutE i).skew] at this
  rw [mutE_other _ hi hj, add_mul, hx' i hi, hx' j hj]
  have hg := gg i j
  have e : ∀ i j, g i * shift u (-ε i k) * (g j * shift u (-ε j k))
      = g i * g j * shift u (-ε i k + -ε j k) := fun i j => by
    rw [mul_assoc, ← mul_assoc (shift u _), move, add_comm (-ε i k)]
    have c := (h.factors.shift_comm (-ε j k + -ε i k) (-ε j k)).eq
    calc _ = g i * g j * (shift u (-ε j k))⁻¹ * (shift u (-ε j k + -ε i k) * shift u (-ε j k)) := by
          group
      _ = _ := by rw [c]; group
  rw [QC, e, e, hg, add_comm (-ε i k)]; group

omit [DecidableEq I] in
/-- The mutated coordinate and another one satisfy the opposite relation. -/
theorem IsQMut.qc {u : ℤ → Aˣ} (h : IsQMut q m ε k u x x') {l : I} (hl : l ≠ k) {n : ℤ}
    (hn : QC q n (x k) (x l)) : QC q (-n) (x' k) (x' l) := by
  rw [h.centre, h.other l hl, factor]
  have c : ∀ p, Commute (x k) (shift u p) := commute_shift fun i => h.factors.self_commute i
  have := hn.mul_right ((qc_zero.2 (c (-ε l k))).mul_right ((qc_sc_right (q := q)
    ((q ^ m k) ^ (-(max (ε l k) 0 * max (ε l k) 0)))).mul_right
      (qc_zero.2 ((Commute.refl (x k)).zpow_right (max (ε l k) 0)))))
  rw [add_zero, add_zero, add_zero] at this
  exact this.inv_left

omit [DecidableEq I] in
/-- A quantum mutation at `k` depends only on the column `k` of the exchange matrix. -/
theorem IsQMut.congr {ε' : I → I → ℤ} {u : ℤ → Aˣ} (h : IsQMut q m ε k u x x')
    (e : ∀ l, ε l k = ε' l k) : IsQMut q m ε' k u x x' :=
  ⟨h.factors, h.centre, fun l hl => by rw [← e]; exact h.other l hl⟩

/-- **Lemma 3.7: a quantum mutation is an involution.** -/
theorem IsQMut.symm {u : ℤ → Aˣ} (h : IsQMut q m ε k u x x') :
    IsQMut q m (mutE ε k) k (invFactors (q ^ m k) (x k) u) x' x := by
  have hu := factors_invFactors h.factors
  refine ⟨by rw [h.centre]; exact hu, by rw [h.centre, inv_inv], fun l hl => ?_⟩
  rw [mutE_right, h.centre, factor_inv h.factors hu, h.other l hl, mul_inv_cancel_right]

end MathlibExt.Cluster.QuantumSeed
