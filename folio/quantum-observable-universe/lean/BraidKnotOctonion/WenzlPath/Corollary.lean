import BraidKnotOctonion.WenzlPath.Restriction

/-!
# Wenzl's path idempotents of the Hecke algebra (Wenzl 1988, Corollary 2.3)

Wenzl's parameter is `q²` here, his generator is `g_i = q σ_i`, and his spectral projection for the
eigenvalue `-1` is `e_i = (q² - g_i) / (1 + q²)` (`projGen`). For a tableau `T` let
`d_i(T) = c_i(T) - c_{i+1}(T)` be the difference of the contents of the cells of `i` and `i + 1`, and
`a_d = (1 - q^{2(d+1)}) / ((1 + q²)(1 - q^{2d}))` (`coeff`, `coeff_spec`).

`corollary_2_3` states, over every commutative ring in which `q` and `[1]_q, …, [n+2]_q` are units:

* the recursion `p_T = z_λ p_{T'}`, where `λ` is the shape of `T`, `T'` is `T` without its largest
  entry and `z_λ` is the central idempotent of the block of `λ`, starting from `p = 1` for one cell;
* (a) the `p_T` are orthogonal idempotents, and each is minimal;
* (b) `∑_{T of shape λ} p_T = z_λ`;
* (c) `∑_T p_T = 1`;
* (d) `p_T = ∏_U (p_{T'} e_{n+1} p_{T'} - a_{d(U)} p_{T'}) / (a_{d(T)} - a_{d(U)})`, over the other
  tableaux `U` with `U' = T'`, in any order;
* (e) `p_T e_i p_T = a_{d_i(T)} p_T`.

## Base ring (§7c)

Wenzl's hypothesis is that `q²` is a nonzero complex number and not a root of unity of order
`2, …, n + 2`. Over `ℂ` this is the hypothesis here (`regular_of_field`), and it includes `q² = 1`.
Over a commutative ring the quantum integers have to be units. For two cells the idempotents are
`(σ + q⁻¹) / (q + q⁻¹)` and `(q - σ) / (q + q⁻¹)`, which need `[2]`.

-- Ref: [wenzl1988] Corollary 2.3 (p. 366–367), (2.7), Lemma 2.1.
-/

set_option autoImplicit false

namespace QOU.WenzlPath

open Finset QOU.SchurWeyl QOU.SchurWeyl.TableauCells
open QOU.SchurWeyl.HeckeSeparable QOU.SchurWeyl.HeckeSplit QOU.SchurWeyl.HeckeInclusion
open QOU.Mathlib (StandardYoungTableau partitionShape)

variable {R : Type*} [CommRing R] (q qi : R)

/-- `a_d = [d + 1] / ([2] [d])` up to the power of `q` that makes it a function of `q²`. -/
noncomputable def coeff (d : ℤ) : R :=
  Ring.inverse (1 + q ^ 2) * (num q qi (d + 1) * Ring.inverse (num q qi d))

/-- Wenzl's projection `e_i = (q² - q σ_i) / (1 + q²)`. -/
noncomputable def projGen {n : ℕ} (i : Fin n) : Hecke R q qi n :=
  Ring.inverse (1 + q ^ 2) • (q ^ 2 • 1 - q • Hecke.σ R q qi n i)

/-- `d_{k+1}(T)`: the content of the cell of `k + 1` minus that of the cell of `k + 2`. -/
def dist {n : ℕ} (T : Tab n) (k : ℕ) : ℤ := T.content k - T.content (k + 1)

variable {q qi} {n : ℕ}

theorem isUnit_two (hN : Regular q (n + 2)) : IsUnit (1 + q ^ 2) := by
  simpa [sum_range_succ] using hN 2 (by omega) (by omega)

theorem isUnit_num (hqi : q * qi = 1) {N : ℕ} (hN : Regular q N) {d : ℤ} (h1 : d ≠ 0)
    (h2 : d.natAbs ≤ N) : IsUnit (num q qi d) := by
  have h := isUnit_num_sub' hqi hN (c := d) (d := 0) (by omega) (by simpa using h2)
  rwa [num_zero, sub_zero] at h

theorem num_add' (hqi : q * qi = 1) (d m : ℤ) : ∃ u : Rˣ,
    num q qi (d + m) = num q qi d + u * num q qi m := by
  let v : Rˣ := ⟨q, qi, hqi, (mul_comm qi q).trans hqi⟩
  exact ⟨v ^ (2 * d), num_add v d m⟩

theorem num_one_add (hqi : q * qi = 1) (d : ℤ) :
    num q qi (d + 1) = q + q ^ 2 * num q qi d := by
  let v : Rˣ := ⟨q, qi, hqi, (mul_comm qi q).trans hqi⟩
  have h := num_add v 1 d
  have h1 : num q qi 1 = q := by
    change ∑ i ∈ range 1, _ = _; simp
  have h2 : ((v ^ (2 * (1 : ℤ)) : Rˣ) : R) = q ^ 2 := by
    rw [show (2 * (1 : ℤ)) = ((2 : ℕ) : ℤ) by norm_num, zpow_natCast, Units.val_pow_eq_pow_val]
  rw [add_comm d 1]
  change num (v : R) (↑v⁻¹ : R) (1 + d) = _
  rw [h, h2]
  exact congrArg (· + _) h1

/-- **The defining equation of `a_d`**: `(1 + q²) (1 - q^{2d}) a_d = 1 - q^{2(d+1)}`. -/
theorem coeff_spec (u : Rˣ) (h2 : IsUnit (1 + (u : R) ^ 2)) {d : ℤ}
    (hd : IsUnit (num (u : R) (↑u⁻¹ : R) d)) :
    (1 + (u : R) ^ 2) * (1 - ↑(u ^ (2 * d))) * coeff (u : R) (↑u⁻¹ : R) d
      = 1 - ↑(u ^ (2 * (d + 1))) := by
  have h3 := sub_mul_num u d
  have h4 := sub_mul_num u (d + 1)
  have h5 := Ring.mul_inverse_cancel _ h2
  have h6 := Ring.mul_inverse_cancel _ hd
  rw [coeff]
  set W := Ring.inverse (1 + (u : R) ^ 2)
  set D := Ring.inverse (num (u : R) (↑u⁻¹ : R) d)
  set N := num (u : R) (↑u⁻¹ : R) (d + 1)
  linear_combination ((1 + (u : R) ^ 2) * W * (N * D)) * h3 - h4
    - (((u : R) - ↑u⁻¹) * N * ((1 + (u : R) ^ 2) * W)) * h6 - (((u : R) - ↑u⁻¹) * N) * h5

/-- `a_d = (q² + q / (q^d [d])) / (1 + q²)`. -/
theorem coeff_eq (hqi : q * qi = 1) {d : ℤ} (hd : IsUnit (num q qi d)) :
    coeff q qi d = Ring.inverse (1 + q ^ 2) * (q ^ 2 + q * Ring.inverse (num q qi d)) := by
  have h := Ring.mul_inverse_cancel _ hd
  rw [coeff, num_one_add hqi]
  linear_combination Ring.inverse (1 + q ^ 2) * q ^ 2 * h

section

variable (hqi : q * qi = 1) (hN : Regular q (n + 2))

theorem dist_ne_zero (T : Tab (n + 1)) {k : ℕ} (hk : k ≤ n) : dist T k ≠ 0 := by
  have hc := partitionShape_card_succ T.1
  have h := axialDist_ne_zero T.2 (k := k + 1) ⟨by omega, by omega⟩ ⟨by omega, by omega⟩
  intro h'
  apply h
  simp only [dist, Tab.content] at h'
  simp only [axialDist, axialDistance]
  omega

theorem natAbs_dist_le (T : Tab (n + 1)) {k : ℕ} (hk : k ≤ n) : (dist T k).natAbs ≤ n + 1 := by
  have hc := partitionShape_card_succ T.1
  have m1 := cellOf_mem T.2 (k := k + 1) ⟨by omega, by omega⟩
  have m2 := cellOf_mem T.2 (k := k + 1 + 1) ⟨by omega, by omega⟩
  have h1 := content_sub_le hc m1 m2
  have h2 := content_sub_le hc m2 m1
  simp only [dist, Tab.content]
  omega

include hqi hN

theorem isUnit_num_dist (T : Tab (n + 1)) {k : ℕ} (hk : k ≤ n) : IsUnit (num q qi (dist T k)) :=
  isUnit_num hqi hN (dist_ne_zero T hk) ((natAbs_dist_le T hk).trans (by omega))

/-- **(e)** `p_T e_i p_T = a_d p_T`. -/
theorem pathIdem_projGen (T : Tab (n + 1)) {k : ℕ} (hk : k < n + 1) :
    pathIdem q qi T * projGen q qi ⟨k, hk⟩ * pathIdem q qi T
      = coeff q qi (dist T k) • pathIdem q qi T := by
  have hd := isUnit_num_dist hqi hN T (Nat.lt_succ_iff.1 hk)
  have h := pathIdem_σ_pathIdem hqi hN T T hk
  rw [pathIdem_mul_self hqi hN] at h
  set x := pathIdem q qi T * Hecke.σ R q qi (n + 1) ⟨k, hk⟩ * pathIdem q qi T
  let v : Rˣ := ⟨q, qi, hqi, (mul_comm qi q).trans hqi⟩
  have h1 : num q qi (T.content k) = num q qi (T.content (k + 1))
      + ↑(v ^ (2 * T.content (k + 1))) * num q qi (dist T k) := by
    have := num_add v (T.content (k + 1)) (dist T k)
    rwa [show T.content (k + 1) + dist T k = T.content k by rw [dist]; ring] at this
  have h2 : (q - qi) * num q qi (T.content (k + 1)) + 1 = ↑(v ^ (2 * T.content (k + 1))) := by
    have := sub_mul_num v (T.content (k + 1))
    exact (congrArg (· + 1) this).trans (sub_add_cancel _ _)
  rw [h2, h1, show ∀ a b c : R, a - (a + b * c) = b * -c from fun a b c => by ring, mul_smul] at h
  have h3 : (-num q qi (dist T k)) • x = pathIdem q qi T :=
    (v ^ (2 * T.content (k + 1))).isUnit.smul_left_cancel.1 h
  have h4 : x = -Ring.inverse (num q qi (dist T k)) • pathIdem q qi T := by
    rw [← h3, smul_smul, neg_mul_neg, Ring.inverse_mul_cancel _ hd, one_smul]
  have h5 : pathIdem q qi T * projGen q qi ⟨k, hk⟩ * pathIdem q qi T
      = Ring.inverse (1 + q ^ 2) • (q ^ 2 • pathIdem q qi T - q • x) := by
    simp only [projGen, mul_smul_comm, smul_mul_assoc, mul_sub, sub_mul, mul_one,
      pathIdem_mul_self hqi hN, x]
  rw [h5, h4, coeff_eq hqi hd, smul_smul, ← sub_smul, smul_smul]
  congr 1
  ring

/-- The last projection has no entry between two extensions of one tableau. -/
theorem pathIdem_projGen_of_ne {T U : Tab (n + 1)} {S : Tab n} (h : Restricts T S)
    (h' : Restricts U S) (hne : T ≠ U) :
    pathIdem q qi T * projGen q qi (Fin.last n) * pathIdem q qi U = 0 := by
  have h1 := pathIdem_σ_pathIdem hqi hN T U (k := n) (Nat.lt_succ_self n)
  rw [pathIdem_mul_of_ne hqi hN hne, smul_zero, h.content le_rfl, ← h'.content le_rfl] at h1
  have hu : IsUnit (num q qi (U.content (n + 1)) - num q qi (U.content n)) := by
    have hd := dist_ne_zero U (k := n) le_rfl
    have hd' := natAbs_dist_le U (k := n) le_rfl
    simp only [dist] at hd hd'
    exact isUnit_num_sub' hqi hN (by omega) (by omega)
  have h2 := hu.smul_eq_zero.1 h1
  change pathIdem q qi T * (Ring.inverse (1 + q ^ 2) • (q ^ 2 • 1
    - q • Hecke.σ R q qi (n + 1) ⟨n, Nat.lt_succ_self n⟩)) * pathIdem q qi U = 0
  simp only [mul_smul_comm, smul_mul_assoc, mul_sub, sub_mul, mul_one, h2,
    pathIdem_mul_of_ne hqi hN hne, smul_zero, sub_zero]

/-- The last projection, compressed by the idempotent of `S`. -/
theorem compress_projGen (S : Tab n) :
    heckeIncl R q qi n (pathIdem q qi S) * projGen q qi (Fin.last n)
        * heckeIncl R q qi n (pathIdem q qi S)
      = ∑ U : Tab (n + 1) with Restricts U S, coeff q qi (dist U n) • pathIdem q qi U := by
  rw [heckeIncl_pathIdem hqi hN, sum_mul, sum_mul]
  refine sum_congr rfl fun T hT => ?_
  have hT := (mem_filter.1 hT).2
  rw [mul_sum, sum_eq_single T]
  · exact pathIdem_projGen hqi hN T (Nat.lt_succ_self n)
  · exact fun U hU hne => pathIdem_projGen_of_ne hqi hN hT (mem_filter.1 hU).2 hne.symm
  · exact fun h => absurd (mem_filter.2 ⟨mem_univ T, hT⟩) h

theorem isUnit_coeff_sub {T U : Tab (n + 1)} {S : Tab n} (h : Restricts T S) (h' : Restricts U S)
    (hne : T ≠ U) : IsUnit (coeff q qi (dist T n) - coeff q qi (dist U n)) := by
  have hT := isUnit_num_dist hqi hN T (k := n) le_rfl
  have hU := isUnit_num_dist hqi hN U (k := n) le_rfl
  have h1 : IsUnit (num q qi (dist U n) - num q qi (dist T n)) := by
    obtain ⟨h1, h2⟩ := h.content_ne h' hne
    refine isUnit_num_sub' hqi hN ?_ ?_ <;>
    · simp only [dist]
      rw [h.content le_rfl, h'.content le_rfl]
      omega
  have h2 : coeff q qi (dist T n) - coeff q qi (dist U n) = Ring.inverse (1 + q ^ 2) * q *
      (Ring.inverse (num q qi (dist T n)) * Ring.inverse (num q qi (dist U n)))
        * (num q qi (dist U n) - num q qi (dist T n)) := by
    rw [coeff_eq hqi hT, coeff_eq hqi hU]
    have e1 := Ring.mul_inverse_cancel _ hT
    have e2 := Ring.mul_inverse_cancel _ hU
    linear_combination Ring.inverse (1 + q ^ 2) * q * Ring.inverse (num q qi (dist U n)) * e1
      - Ring.inverse (1 + q ^ 2) * q * Ring.inverse (num q qi (dist T n)) * e2
  rw [h2]
  exact ((((isUnit_two hN).ringInverse).mul (IsUnit.of_mul_eq_one (a := q) qi hqi)).mul
    (hT.ringInverse.mul hU.ringInverse)).mul h1

/-- **(d)** The idempotent of `T` from that of `T'`, as a spectral projection of the compressed
generator. `l` lists the other extensions of `T'`, in any order. -/
theorem pathIdem_eq_prod {T : Tab (n + 1)} {S : Tab n} (h : Restricts T S) (l : List (Tab (n + 1)))
    (hl : ∀ U, U ∈ l ↔ Restricts U S ∧ U ≠ T) :
    pathIdem q qi T = heckeIncl R q qi n (pathIdem q qi S) * (l.map fun U =>
      Ring.inverse (coeff q qi (dist T n) - coeff q qi (dist U n)) •
        (heckeIncl R q qi n (pathIdem q qi S) * projGen q qi (Fin.last n)
            * heckeIncl R q qi n (pathIdem q qi S)
          - coeff q qi (dist U n) • heckeIncl R q qi n (pathIdem q qi S))).prod := by
  set P := heckeIncl R q qi n (pathIdem q qi S)
  have key : ∀ (V : Tab (n + 1)), Restricts V S → ∀ l : List (Tab (n + 1)),
      pathIdem q qi V * (l.map fun U =>
        Ring.inverse (coeff q qi (dist T n) - coeff q qi (dist U n)) •
          (P * projGen q qi (Fin.last n) * P - coeff q qi (dist U n) • P)).prod
      = (l.map fun U => Ring.inverse (coeff q qi (dist T n) - coeff q qi (dist U n))
          * (coeff q qi (dist V n) - coeff q qi (dist U n))).prod • pathIdem q qi V := by
    intro V hV l
    induction l with
    | nil => simp
    | cons U l ih =>
      have h1 : pathIdem q qi V * (P * projGen q qi (Fin.last n) * P)
          = coeff q qi (dist V n) • pathIdem q qi V := by
        rw [compress_projGen hqi hN, mul_sum, sum_eq_single V]
        · rw [mul_smul_comm, pathIdem_mul_self hqi hN]
        · intro W _ hW
          rw [mul_smul_comm, pathIdem_mul_of_ne hqi hN hW.symm, smul_zero]
        · exact fun h => absurd (mem_filter.2 ⟨mem_univ V, hV⟩) h
      rw [List.map_cons, List.prod_cons, List.map_cons, List.prod_cons, ← mul_assoc, mul_smul_comm,
        mul_sub, h1, mul_smul_comm, pathIdem_mul_incl hqi hN hV, ← sub_smul, smul_smul,
        smul_mul_assoc, ih, smul_smul]
  have hP : ∀ X, P * X = ∑ V : Tab (n + 1) with Restricts V S, pathIdem q qi V * X := fun X => by
    rw [← sum_mul]; exact congrArg (· * X) (heckeIncl_pathIdem hqi hN S)
  rw [hP, sum_congr rfl fun V hV => key V (mem_filter.1 hV).2 l, sum_eq_single T]
  · rw [List.prod_eq_one, one_smul]
    intro y hy
    obtain ⟨U, hU, rfl⟩ := List.mem_map.1 hy
    obtain ⟨h1, h2⟩ := (hl U).1 hU
    exact Ring.inverse_mul_cancel _ (isUnit_coeff_sub hqi hN h h1 h2.symm)
  · intro V hV hne
    rw [List.prod_eq_zero (List.mem_map.2 ⟨V, (hl V).2 ⟨(mem_filter.1 hV).2, hne⟩, by
      rw [sub_self, mul_zero]⟩), zero_smul]
  · exact fun h' => absurd (mem_filter.2 ⟨mem_univ T, h⟩) h'

/-- **(2.7)** `p_T = z_λ p_{T'}`, with `z_λ` the sum of the idempotents of the shape of `T`. -/
theorem sum_shape_mul_incl {lam : Nat.Partition (n + 1 + 1)}
    {T : StandardYoungTableau (partitionShape lam)} {S : Tab n} (h : Restricts ⟨lam, T⟩ S) :
    (∑ U, pathIdem q qi (⟨lam, U⟩ : Tab (n + 1))) * heckeIncl R q qi n (pathIdem q qi S)
      = pathIdem q qi (⟨lam, T⟩ : Tab (n + 1)) := by
  rw [sum_mul, sum_eq_single T]
  · exact pathIdem_mul_incl hqi hN h
  · exact fun U _ hU => pathIdem_mul_incl_of_not hqi hN fun h' => hU (h'.eq_of_shape h)
  · exact fun h' => absurd (mem_univ T) h'

end

/-- For one cell the idempotent is `1`. -/
theorem pathIdem_one_cell (hqi : q * qi = 1) (T : Tab 0) : pathIdem q qi T = 1 := by
  have hN : Regular q (0 + 1) := fun m h1 h2 => by
    obtain rfl : m = 1 := by omega
    simp
  have h : ∀ U : Tab 0, U = T := fun U => by
    by_contra hne
    obtain ⟨k, hk, h1, -⟩ := Tab.exists_content_ne hne
    obtain rfl : k = 0 := by omega
    have e : ∀ V : Tab 0, V.content 0 = 0 := fun V => by
      have hc := partitionShape_card_succ V.1
      have m1 := cellOf_mem V.2 (k := 0 + 1) ⟨by omega, by omega⟩
      have h0 : ((0, 0) : ℕ × ℕ) ∈ (partitionShape V.1).cells :=
        (YoungDiagram.mem_cells _).2 ((partitionShape V.1).up_left_mem (Nat.zero_le _)
          (Nat.zero_le _) ((YoungDiagram.mem_cells _).1 m1))
      have e := card_le_one.1 hc.le _ m1 _ h0
      rw [Tab.content, e]; rfl
    rw [e, e, sub_self] at h1
    exact absurd h1 (by decide)
  rw [← sum_pathIdem hqi hN, sum_eq_single T (fun U _ hU => absurd (h U) hU)
    fun h' => absurd (mem_univ T) h']

/-- **Wenzl's hypothesis gives units**: in a field of characteristic zero, if `q ≠ 0` and `q²` is not
a root of unity of order `2, …, N`, then `[1]_q, …, [N]_q` are not zero. `q² = 1` is allowed. -/
theorem regular_of_field {K : Type*} [CommRing K] (hK : IsField K) [CharZero K] {q : K} {N : ℕ}
    (hq : ∀ m, 2 ≤ m → m ≤ N → (q ^ 2) ^ m = 1 → q ^ 2 = 1) : Regular q N := by
  intro m h1 h2
  have hne : ∑ i ∈ range m, q ^ (2 * i) ≠ 0 := by
    intro h
    simp only [pow_mul] at h
    by_cases h3 : q ^ 2 = 1
    · simp only [h3, one_pow, sum_const, card_range, nsmul_eq_mul, mul_one] at h
      exact absurd (Nat.cast_eq_zero.1 h) (by omega)
    · have h4 := geom_sum_mul (q ^ 2) m
      rw [h, zero_mul, eq_comm, sub_eq_zero] at h4
      rcases Nat.lt_or_ge m 2 with hm | hm
      · obtain rfl : m = 1 := by omega
        exact h3 (by simpa using h4)
      · exact h3 (hq m hm h2 h4)
  obtain ⟨b, hb⟩ := hK.mul_inv_cancel hne
  exact IsUnit.of_mul_eq_one (a := _) b hb

/-- **Wenzl 1988, Corollary 2.3, over a commutative ring.** Let `q` and `[1]_q, …, [n+2]_q` be units.
There is an algebra isomorphism `e` from `H_{n+2}(q)` to the product of the algebras `End(R^{SYT(λ)})`,
in which the Jucys–Murphy elements act on the tableaux by their contents. With
`z_λ = e⁻¹(1_λ)`, the central idempotent of the block of `λ`, and `p_T = pathIdem T`:

* (2.7) `p_T = z_λ p_{T'}` for `T` of shape `λ`, and `p_T = 1` for one cell;
* (a) `p_T p_T = p_T` and `p_T p_U = 0` for `T ≠ U`; each `p_T` is minimal;
* (b) `∑_{T of shape λ} p_T = z_λ`;
* (c) `∑_T p_T = 1`;
* (d) `p_T = ∏_U (p_{T'} e_{n+1} p_{T'} - a_{d(U)} p_{T'}) / (a_{d(T)} - a_{d(U)})` over the `U ≠ T` with
  `U' = T'`, where the denominators are units; the empty product is `p_{T'}`;
* (e) `p_T e_{k+1} p_T = a_d p_T` with `d = d_{k+1}(T)`.

Cited result: wenzl1988#corollary:2.3 -/
theorem corollary_2_3 (hqi : q * qi = 1) (hN : Regular q (n + 2)) :
    ∃ e : Hecke R q qi (n + 1) ≃ₐ[R] ∀ lam : Nat.Partition (n + 1 + 1),
        Module.End R (StandardYoungTableau (partitionShape lam) → R),
      (∀ (T : Tab (n + 1)), ∀ k ≤ n + 1,
        e (jm q qi (n + 1) k) T.1 (Pi.single T.2 1) = num q qi (T.content k) • Pi.single T.2 1) ∧
      ((∀ T : Tab 0, pathIdem q qi T = 1) ∧ ∀ (T : Tab (n + 1)) (S : Tab n), Restricts T S →
        pathIdem q qi T = e.symm (Pi.single T.1 1) * heckeIncl R q qi n (pathIdem q qi S)) ∧
      ((∀ T : Tab (n + 1), pathIdem q qi T * pathIdem q qi T = pathIdem q qi T) ∧
        (∀ T U : Tab (n + 1), T ≠ U → pathIdem q qi T * pathIdem q qi U = 0) ∧
        ∀ (T : Tab (n + 1)) (x : Hecke R q qi (n + 1)),
          ∃ r : R, pathIdem q qi T * x * pathIdem q qi T = r • pathIdem q qi T) ∧
      (∀ lam, ∑ T, pathIdem q qi (⟨lam, T⟩ : Tab (n + 1)) = e.symm (Pi.single lam 1)) ∧
      ∑ T : Tab (n + 1), pathIdem q qi T = 1 ∧
      (∀ (T : Tab (n + 1)) (S : Tab n), Restricts T S → ∀ l : List (Tab (n + 1)),
        (∀ U, U ∈ l ↔ Restricts U S ∧ U ≠ T) →
        (∀ U ∈ l, IsUnit (coeff q qi (dist T n) - coeff q qi (dist U n))) ∧
        pathIdem q qi T = heckeIncl R q qi n (pathIdem q qi S) * (l.map fun U =>
          Ring.inverse (coeff q qi (dist T n) - coeff q qi (dist U n)) •
            (heckeIncl R q qi n (pathIdem q qi S) * projGen q qi (Fin.last n)
                * heckeIncl R q qi n (pathIdem q qi S)
              - coeff q qi (dist U n) • heckeIncl R q qi n (pathIdem q qi S))).prod) ∧
      ∀ (T : Tab (n + 1)) (k : ℕ) (hk : k < n + 1),
        pathIdem q qi T * projGen q qi ⟨k, hk⟩ * pathIdem q qi T
          = coeff q qi (dist T k) • pathIdem q qi T := by
  obtain ⟨e, he⟩ := exists_split_quantum_integers q qi hqi (n + 1) hN
  have hb : ∀ lam, ∑ T, pathIdem q qi (⟨lam, T⟩ : Tab (n + 1)) = e.symm (Pi.single lam 1) :=
    fun lam => (AlgEquiv.symm_apply_eq e).2 (apply_sum_shape hqi hN e he lam).symm |>.symm
  refine ⟨e, he, ⟨pathIdem_one_cell hqi, ?_⟩, ⟨pathIdem_mul_self hqi hN,
    fun T U h => pathIdem_mul_of_ne hqi hN h, pathIdem_mul_mul hqi hN⟩, hb, sum_pathIdem hqi hN,
    fun T S h l hl => ⟨fun U hU => isUnit_coeff_sub hqi hN h ((hl U).1 hU).1 ((hl U).1 hU).2.symm,
      pathIdem_eq_prod hqi hN h l hl⟩, fun T k hk => pathIdem_projGen hqi hN T hk⟩
  rintro ⟨lam, T⟩ S h
  rw [← hb]
  exact (sum_shape_mul_incl hqi hN h).symm

end QOU.WenzlPath
