import CompactQuantumMetrics.FourDCalculus.Basic
import BraidKnotOctonion.QuantumSl2CovariantLaplacianEnd
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Positivity
import Mathlib.Order.Monotone.Basic
import Mathlib.Algebra.Order.Ring.Defs

set_option autoImplicit false

/-!
# The part of `da` along the invariant one-form is the quantum Casimir

Conventions of `CompactQuantumMetrics/FourDCalculus/Basic.lean`: left-invariant one-forms are
`V = E × E`, the invariant one-form is `cup`, `da = θa − aθ`, and `actV i j` is `v ↦ v ◁ u i j`.
The part of a one-form along `θ` is read off by `cap`, which kills the other three directions;
`cap cup = −(q + q⁻¹)`.

* `form_std`: on the generators, the action is the matrix `form` of the standard representation.
* `form_mul`, `run_eq_form`: `form` is multiplicative, so on any number of commuting strands the
  action is `form` of the total generators.
* `theta_part`: its part along `θ` is minus the Casimir `EF + q K⁻¹ + q⁻¹ K` (`E`, `F` carry the
  factor `q − q⁻¹`).
* `cas_ofRep`, `cas_irrep`: that element is the paper's covariant `q`-Laplacian; on label `a` it is `q^(a+1) + q^(−a−1)`.
* `casimir_twist`: that number is fixed by the twist, through the fusion rule with one strand.
* `cas_strictMono`, `twist_strictMono`: for `q > 1` both separate the labels.
* `c_inv`, `twist_inv`: reversing `q` leaves the Casimir alone and inverts the twist.

The commuting strands of `run_eq_form` are the tensor factors of a tensor power; that a matrix
coefficient of a tensor power acts by them is the usual coproduct and is not formalised here.

That the extra invariant direction of such calculi is linked to the Laplace operator, and its reading
as time, are due to Majid.

-- Ref: S. Majid, Noncommutative model with spontaneous time generation and Planckian bound,
--      https://arxiv.org/abs/hep-th/0507271
-/

namespace QOU.FourDCalculus.ThetaPartIsCasimir

open QOU.FourDCalculus

section Algebra
variable {A : Type*} [Ring A]

/-- Rescaled generators `K, K⁻¹, (q − q⁻¹)E, (q − q⁻¹)F`. -/
structure Gen (A : Type*) where
  K : A
  Ki : A
  E : A
  F : A

/-- The action on the four one-forms; row = output, column = input. -/
def form (g : Gen A) : P → P → A := fun x y =>
  match x, y with
  | (𝟎, 𝟎), (𝟎, 𝟎) => 1
  | (𝟎, 𝟎), (𝟎, 𝟏) => -g.F
  | (𝟎, 𝟏), (𝟎, 𝟏) => g.K
  | (𝟏, 𝟎), (𝟎, 𝟎) => g.E
  | (𝟏, 𝟎), (𝟎, 𝟏) => -(g.E * g.F)
  | (𝟏, 𝟎), (𝟏, 𝟎) => g.Ki
  | (𝟏, 𝟎), (𝟏, 𝟏) => -(g.Ki * g.F)
  | (𝟏, 𝟏), (𝟎, 𝟏) => g.E * g.K
  | (𝟏, 𝟏), (𝟏, 𝟏) => 1
  | _, _ => 0

/-- One action after another. -/
def comp (M N : P → P → A) : P → P → A := fun x y => ∑ z, M x z * N z y

/-- The coproduct: first strand `g`, second strand `g'`. -/
def Gen.add (g g' : Gen A) : Gen A :=
  ⟨g.K * g'.K, g'.Ki * g.Ki, g'.E + g'.Ki * g.E, g.F + g'.F * g.K⟩

/-- Every generator of `g` commutes with every generator of `g'`. -/
structure Gen.Comm (g g' : Gen A) : Prop where
  h : ∀ x ∈ [g.K, g.Ki, g.E, g.F], ∀ y ∈ [g'.K, g'.Ki, g'.E, g'.F], x * y = y * x

theorem form_mul (g g' : Gen A) (hg : g.Ki * g.K = 1) (hg' : g'.Ki * g'.K = 1)
    (hc : g.Comm g') : comp (form g') (form g) = form (g.add g') := by
  have c := hc.h
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at c
  obtain ⟨⟨kk, kki, ke, kf⟩, ⟨kik, kiki, kie, kif⟩, ⟨ek, eki, ee, ef⟩, ⟨fk, fki, fe, ff⟩⟩ := c
  have e1 : g'.Ki * g'.F * (g.E * g.K) = g'.Ki * g.E * (g'.F * g.K) := by
    rw [mul_assoc, ← mul_assoc g'.F, ← ef]; simp only [mul_assoc]
  have e2 : g'.Ki * g.Ki * (g'.F * g.K) = g'.Ki * g'.F := by
    rw [mul_assoc, ← mul_assoc g.Ki, kif, mul_assoc g'.F, hg, mul_one]
  have e3 : g'.E * (g.K * g'.K) = g'.E * g'.K * g.K := by rw [kk, mul_assoc]
  have e4 : g'.Ki * g.E * (g.K * g'.K) = g.E * g.K := by
    rw [kk, mul_assoc, ← mul_assoc g.E, ek, ← mul_assoc, ← mul_assoc, hg', one_mul]
  funext x y
  obtain ⟨x1, x2⟩ := x
  obtain ⟨y1, y2⟩ := y
  cases x1 <;> cases x2 <;> cases y1 <;> cases y2 <;>
    simp [comp, Fintype.sum_prod_type, form, Gen.add]
  · exact kk.symm
  · exact add_comm _ _
  · rw [e1]; noncomm_ring
  · rw [mul_add, e2]; noncomm_ring
  · rw [add_mul, e3, e4]; noncomm_ring

/-- `form` on `n` strands, applied one strand after another. -/
def run (Q : ℕ → Gen A) : ℕ → P → P → A
  | 0 => fun x y => if x = y then 1 else 0
  | n + 1 => comp (form (Q n)) (run Q n)

/-- The total generators of `n` strands (iterated coproduct). -/
def total (Q : ℕ → Gen A) : ℕ → Gen A
  | 0 => ⟨1, 1, 0, 0⟩
  | n + 1 => (total Q n).add (Q n)

/-- Minus the `cap`–`cup` part of `form g`: the Casimir, in rescaled generators. -/
def cas (q p : A) (g : Gen A) : A := g.E * g.F + q * g.Ki + p * g.K

/-- The part along `θ` of a row vector of one-forms: `cap ∘ M ∘ cup`, for central `q`, `p`. -/
def capCup (q p : A) (M : P → P → A) : A :=
  (M (𝟏, 𝟎) (𝟎, 𝟏) - q * M (𝟏, 𝟎) (𝟏, 𝟎)) - p * (M (𝟎, 𝟏) (𝟎, 𝟏) - q * M (𝟎, 𝟏) (𝟏, 𝟎))

theorem capCup_form (q p : A) (g : Gen A) : capCup q p (form g) = -cas q p g := by
  simp [capCup, form, cas]; noncomm_ring

theorem one_comm (g : Gen A) : (⟨1, 1, 0, 0⟩ : Gen A).Comm g := ⟨by simp⟩

theorem add_comm_of {a b g : Gen A} (ha : a.Comm g) (hb : b.Comm g) : (a.add b).Comm g := by
  refine ⟨fun x hx y hy => ?_⟩
  have A' : ∀ z ∈ [a.K, a.Ki, a.E, a.F], Commute z y := fun z hz => ha.h z hz y hy
  have B' : ∀ z ∈ [b.K, b.Ki, b.E, b.F], Commute z y := fun z hz => hb.h z hz y hy
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at A' B'
  obtain ⟨a1, a2, a3, a4⟩ := A'
  obtain ⟨b1, b2, b3, b4⟩ := B'
  simp only [Gen.add, List.mem_cons, List.not_mem_nil, or_false] at hx
  rcases hx with rfl | rfl | rfl | rfl
  · exact a1.mul_left b1
  · exact b2.mul_left a2
  · exact b3.add_left (b2.mul_left a3)
  · exact a4.add_left (b4.mul_left a1)

theorem add_inv {g g' : Gen A} (hg : g.Ki * g.K = 1) (hg' : g'.Ki * g'.K = 1) (hc : g.Comm g') :
    (g.add g').Ki * (g.add g').K = 1 := by
  have c := hc.h g.K (by simp) g'.K (by simp)
  simp only [Gen.add]
  rw [c, ← mul_assoc, mul_assoc g'.Ki]
  have k := hc.h g.Ki (by simp) g'.K (by simp)
  rw [k, ← mul_assoc g'.Ki, hg', one_mul, hg]

variable (Q : ℕ → Gen A) (hQ : ∀ n, (Q n).Ki * (Q n).K = 1)
  (hc : ∀ m n, m < n → (Q m).Comm (Q n))
include hQ hc

theorem total_spec (n : ℕ) : (total Q n).Ki * (total Q n).K = 1 ∧
    ∀ m, n ≤ m → (total Q n).Comm (Q m) := by
  induction n with
  | zero => exact ⟨by simp [total], fun m _ => one_comm _⟩
  | succ n ih =>
    exact ⟨add_inv ih.1 (hQ n) (ih.2 n le_rfl),
      fun m hm => add_comm_of (ih.2 m (by omega)) (hc n m (by omega))⟩

/-- **On any number of strands the action is `form` of the total generators.** -/
theorem run_eq_form (n : ℕ) : run Q n = form (total Q n) := by
  induction n with
  | zero =>
    funext ⟨a, b⟩ ⟨c, d⟩
    cases a <;> cases b <;> cases c <;> cases d <;> simp [run, total, form]
  | succ n ih =>
    have h := total_spec Q hQ hc n
    rw [run, ih, form_mul _ _ h.1 (hQ n) (h.2 n le_rfl)]
    rfl

/-- **The part along `θ` is minus the Casimir of the total generators.** -/
theorem theta_part (q p : A) (n : ℕ) : capCup q p (run Q n) = -cas q p (total Q n) := by
  rw [run_eq_form Q hQ hc, capCup_form]

end Algebra

/-! ### The link with the paper's `q`-Laplacian and the action table -/

section Link
variable {R : Type*} [CommRing R]
open QOU.QuantumGroup.CovariantQLaplacian QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg

variable {q qi : R} {A : Type*} [Ring A] [Algebra R A]

/-- The rescaled generators of a representation of `U_q(sl₂)`. -/
def ofRep (ρ : RepIn q qi A) : Gen A := ⟨ρ.Kp, ρ.Km, (q - qi) • ρ.E, (q - qi) • ρ.F⟩

/-- **The element `cas` is the paper's covariant `q`-Laplacian `Δ_q`.** -/
theorem cas_ofRep (ρ : RepIn q qi A) :
    cas (algebraMap R A q) (algebraMap R A qi) (ofRep ρ) = casimir ρ := by
  have h := congrArg (fun x => (q - qi) • x) ρ.EF
  simp only [smul_smul, smul_sub] at h
  have h' : (q - qi) ^ 2 • (ρ.E * ρ.F) =
      (q - qi) ^ 2 • (ρ.F * ρ.E) + ((q - qi) • ρ.Kp - (q - qi) • ρ.Km) := by
    rw [pow_two, ← h]; abel
  have h2 : ((q - qi) • ρ.E) * ((q - qi) • ρ.F) = (q - qi) ^ 2 • (ρ.E * ρ.F) := by
    rw [smul_mul_smul_comm, pow_two]
  simp only [cas, ofRep, casimir]
  rw [h2, h', ← Algebra.smul_def, ← Algebra.smul_def, sub_smul, sub_smul]
  abel

/-- On the irreducible of label `a` it is the scalar `q^(a+1) + q^(-a-1)`. -/
theorem cas_irrep (hqi : q * qi = 1) (a : ℕ) :
    cas (algebraMap R _ q) (algebraMap R _ qi) (ofRep (irrepEnd hqi a)) =
      (q ^ (a + 1) + qi ^ (a + 1)) • 1 := by
  rw [cas_ofRep, casimir_irrep]

/-- The operator on one strand with coefficients `m i j`. -/
def op (m : E → E → R) : Module.End R (E → R) where
  toFun v i := m i 𝟎 * v 𝟎 + m i 𝟏 * v 𝟏
  map_add' v w := by funext i; simp only [Pi.add_apply]; ring
  map_smul' r v := by funext i; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem op_apply (m : E → E → R) (v : E → R) (i : E) :
    op m v i = m i 𝟎 * v 𝟎 + m i 𝟏 * v 𝟏 := rfl

/-- One strand, with rescaled generators. -/
def std (q : Rˣ) : Gen (Module.End R (E → R)) where
  K := op fun i j => if i = j then (if i then ((q⁻¹ : Rˣ) : R) else q) else 0
  Ki := op fun i j => if i = j then (if i then (q : R) else ((q⁻¹ : Rˣ) : R)) else 0
  E := op fun i j => if i = false ∧ j = true then (q : R) - ((q⁻¹ : Rˣ) : R) else 0
  F := op fun i j => if i = true ∧ j = false then (q : R) - ((q⁻¹ : Rˣ) : R) else 0

/-- **On the generators `u i j` the action of the paper's calculus is `form` of one strand.** -/
theorem form_std (q : Rˣ) (i j : E) (v : V → R) (k : V) :
    actV q i j v k = ∑ m : V, form (std q) k m (sg j) i * v m := by
  have h : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  obtain ⟨k1, k2⟩ := k
  rw [actV_apply]
  cases i <;> cases j <;> cases k1 <;> cases k2 <;>
    simp [Fintype.sum_prod_type, form, std, op_apply, sg] <;> grind

/-- The part of `θ ◁ u i j` along `θ`, computed from the calculus itself. -/
theorem cap_theta_u (q : Rˣ) (i j : E) : cap q (actV q i j (cup q)) =
    if i = j then -((q : R) ^ 2 + ((q⁻¹ : Rˣ) : R) ^ 2) else 0 := by
  have h : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  cases i <;> cases j <;> simp [cap_apply, actV_apply, cup] <;> grind

end Link

/-! ### The two clocks -/

section Clocks
variable {R : Type*} [CommRing R]

/-- The Casimir on label `a`. -/
def c (q : Rˣ) (a : ℤ) : R := ((q ^ (a + 1) : Rˣ) : R) + ((q ^ (-a - 1) : Rˣ) : R)
/-- `(q − q⁻¹)` times the quantum dimension of label `a`. -/
def dim (q : Rˣ) (a : ℤ) : R := ((q ^ (a + 1) : Rˣ) : R) - ((q ^ (-a - 1) : Rˣ) : R)
/-- The twist on label `a`, with `s² = q`: `q^(a(a+2)/2)`. -/
def twist (s : Rˣ) (a : ℤ) : Rˣ := s ^ (a * (a + 2))

theorem twist_up (s : Rˣ) (a : ℤ) : twist s (a + 1) = (s ^ 2) ^ a * twist s a * twist s 1 := by
  simp only [twist, ← zpow_natCast, ← zpow_mul, ← zpow_add]; congr 1; push_cast; ring

theorem twist_down (s : Rˣ) (a : ℤ) :
    twist s (a - 1) = (s ^ 2) ^ (-a - 2) * twist s a * twist s 1 := by
  simp only [twist, ← zpow_natCast, ← zpow_mul, ← zpow_add]; congr 1; push_cast; ring

theorem c_dim (q : Rˣ) (a : ℤ) : c q a * dim q a =
    ((q ^ a : Rˣ) : R) * dim q (a + 1) + ((q ^ (-a - 2) : Rˣ) : R) * dim q (a - 1) := by
  simp only [c, dim, mul_sub, add_mul, ← Units.val_mul, ← zpow_add]
  ring_nf

/-- **The Casimir is one strand circling the block, and the twist fixes it.** -/
theorem casimir_twist (s : Rˣ) (a : ℤ) :
    c (s ^ 2) a * dim (s ^ 2) a * (twist s a : R) * (twist s 1 : R) =
      (twist s (a + 1) : R) * dim (s ^ 2) (a + 1) +
        (twist s (a - 1) : R) * dim (s ^ 2) (a - 1) := by
  rw [c_dim, twist_up, twist_down]; push_cast; ring

/-- Reversing `q` leaves the Casimir alone … -/
theorem c_inv (q : Rˣ) (a : ℤ) : c q⁻¹ a = c q a := by
  simp only [c, inv_zpow', neg_add, neg_sub]; rw [add_comm]; congr 3; ring

/-- … and inverts the twist. -/
theorem twist_inv (s : Rˣ) (a : ℤ) : twist s⁻¹ a = (twist s a)⁻¹ := by simp [twist]

end Clocks

section Order
variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {q qi : R}

/-- **For `q > 1` the Casimir separates the labels.** -/
theorem cas_strictMono (h : q * qi = 1) (hq : 1 < q) :
    StrictMono fun a : ℕ => q ^ (a + 1) + qi ^ (a + 1) := by
  have h0 : 0 < q := by linarith
  have hi : 0 < qi := by
    by_contra hn; push_neg at hn; nlinarith
  have hi1 : qi < 1 := by nlinarith
  refine strictMono_nat_of_lt_succ fun a => ?_
  have h1 : 1 < q ^ (a + 1) := one_lt_pow₀ hq (by omega)
  have h2 : qi ^ (a + 2) < 1 := pow_lt_one₀ hi.le hi1 (by omega)
  have h3 : q * qi ^ (a + 2) = qi ^ (a + 1) := by rw [pow_succ']; linear_combination qi ^ (a+1) * h
  have : 0 < (q - 1) * (q ^ (a + 1) - qi ^ (a + 2)) := by apply mul_pos <;> linarith
  have e : q ^ (a + 1 + 1) = q * q ^ (a + 1) := pow_succ' _ _
  show q ^ (a + 1) + qi ^ (a + 1) < q ^ (a + 1 + 1) + qi ^ (a + 2)
  nlinarith

/-- **For `s > 1` the twist separates the labels.** -/
theorem twist_strictMono {s : R} (hs : 1 < s) : StrictMono fun a : ℕ => s ^ (a * (a + 2)) :=
  fun a b hab => pow_lt_pow_right₀ hs (by nlinarith)

end Order

end QOU.FourDCalculus.ThetaPartIsCasimir
