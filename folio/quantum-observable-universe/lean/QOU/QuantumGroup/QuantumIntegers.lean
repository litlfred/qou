/-!
# Quantum integers (Chebyshev recursion) and the Clebsch–Gordan / negligible-ideal identities
No Mathlib: works over any `Lean.Grind.CommRing`. `u t n` is `[n]_q` with `t = q + q⁻¹`.
-/
namespace QOU.QuantumGroup
open Lean.Grind

variable {R : Type _} [CommRing R]

def u (t : R) : Nat → R
  | 0 => 0
  | 1 => 1
  | (n+2) => t * u t (n+1) - u t n

@[simp] theorem u_zero (t : R) : u t 0 = 0 := rfl
@[simp] theorem u_one (t : R) : u t 1 = 1 := rfl
theorem u_succ_succ (t : R) (n : Nat) : u t (n+2) = t * u t (n+1) - u t n := rfl

/-- Addition formula `[m+n+1] = [m+1][n+1] - [m][n]`. -/
theorem u_add (t : R) (m n : Nat) :
    u t (m + n + 1) = u t (m+1) * u t (n+1) - u t m * u t n := by
  induction n using Nat.strongRecOn generalizing m with
  | _ n ih =>
    match n with
    | 0 => simp [u]; grind
    | 1 => 
      have : m + 1 + 1 = m + 2 := rfl
      show u t (m+2) = _
      simp [u]; grind
    | (k+2) =>
      have h1 := ih (k+1) (by omega) m
      have h2 := ih k (by omega) m
      have e1 : m + (k+2) + 1 = (m + k + 1) + 2 := by omega
      have e2 : m + (k+1) + 1 = (m + k + 1) + 1 := by omega
      rw [e1, u_succ_succ]
      rw [e2] at h1
      have e3 : m + k + 1 = m + k + 1 := rfl
      rw [h1, h2, u_succ_succ t (k+1), u_succ_succ t k]
      grind

/-- Cassini-type identity. -/
theorem u_cassini (t : R) (n : Nat) :
    u t (n+1) * u t (n+1) - t * u t (n+1) * u t n + u t n * u t n = 1 := by
  induction n with
  | zero => simp; grind
  | succ n ih =>
    rw [u_succ_succ]; grind

/-- Clebsch–Gordan for quantum dimensions: `[m+1][m+d+1] = ∑_{k ≤ m} [d+2k+1]`. -/
theorem u_cg (t : R) (m d : Nat) :
    u t (m+1) * u t (m+d+1) = (List.range (m+1)).foldl (fun acc k => acc + u t (d+2*k+1)) 0 := by
  induction m with
  | zero => simp [List.range_succ]; grind
  | succ m ih =>
    have h := u_add t (m+1) (m+d+1)
    have e : m + 1 + (m + d + 1) + 1 = d + 2*(m+1) + 1 := by omega
    have e2 : m + 1 + d + 1 = m + d + 1 + 1 := by omega
    rw [e] at h
    rw [e2, List.range_succ (n := m+1), List.foldl_append, ← ih]
    simp only [List.foldl_cons, List.foldl_nil]
    grind

/-- Periodicity at `[ℓ] = 0` (`ℓ = k+1`): `[n+ℓ] = -[ℓ-1]·[n]`. -/
theorem u_periodic (t : R) (k n : Nat) (h : u t (k+1) = 0) :
    u t (k + n + 1) = - (u t k * u t n) := by
  have := u_add t k n
  rw [h] at this
  grind

/-- At `[ℓ] = 0` the quantum integer `[ℓ-1]` is a square root of one (`[ℓ-1] = ±1` over a domain). -/
theorem u_pred_sq (t : R) (k : Nat) (h : u t (k+1) = 0) : u t k * u t k = 1 := by
  have := u_cassini t k
  rw [h] at this
  grind

/-- Period `2ℓ`: `[n+2ℓ] = [n]` when `[ℓ] = 0`. -/
theorem u_period_two (t : R) (k n : Nat) (h : u t (k+1) = 0) :
    u t (n + 2*(k+1)) = u t n := by
  have h1 := u_periodic t k (n + (k+1)) h
  have h2 := u_periodic t k n h
  have h3 := u_pred_sq t k h
  have e1 : k + (n + (k+1)) + 1 = n + 2*(k+1) := by omega
  have e2 : k + n + 1 = n + (k+1) := by omega
  rw [e1] at h1
  rw [e2] at h2
  rw [h1, h2]
  grind

/-- Classical specialisation `q = 1`, `t = 2`: `[n] = n`. -/
theorem u_two (n : Nat) : u (2 : Int) n = n := by
  induction n using Nat.strongRecOn with
  | _ n ih =>
    match n with
    | 0 => rfl
    | 1 => rfl
    | (k+2) =>
      have a := ih (k+1) (by omega)
      have b := ih k (by omega)
      rw [u_succ_succ, a, b]; omega

/-- `t = 1` (`q = e^{iπ/3}`, `ℓ = 3`): `[3] = 0`, `[2] = 1`. -/
example : u (1 : Int) 3 = 0 := by decide
/-- `t = 0` (`q = i`, `ℓ = 2`). -/
example : u (0 : Int) 2 = 0 := by decide
/-- `t = -1` (`q = e^{2πi/3}`, `ℓ = 3`, `q^3=1`). -/
example : u (-1 : Int) 3 = 0 := by decide

/-- Chebyshev shift: `[n+2ℓ] + [n] = y·[n+ℓ]`, `ℓ = k+1`, `y = [ℓ+1] - [ℓ-1]` (class of `Fr* V(1)`). -/
theorem u_shift (t : R) (k n : Nat) :
    u t (n + 2*(k+1)) + u t n = (u t (k+2) - u t k) * u t (n + (k+1)) := by
  have e : n + 2*(k+1) = (n+k+1) + k + 1 := by omega
  have e2 : n + (k+1) = n + k + 1 := by omega
  rw [e, e2]
  have a1 := u_add t (n+k+1) k
  have a2 := u_add t n k
  have a3 := u_add t (n+1) k
  have e3 : n + 1 + k + 1 = n + k + 1 + 1 := by omega
  rw [e3] at a3
  have c := u_cassini t k
  have r1 := u_succ_succ t n
  have r2 := u_succ_succ t k
  rw [show n + k + 1 + 1 = n + k + 2 from rfl] at a1 a3
  rw [show n + 1 + 1 = n + 2 from rfl] at a3
  have hc := congrArg (fun x => u t n * x) c
  rw [a1, a3, r1, r2, a2]
  grind

/-- The Frobenius class `y = [ℓ+1] - [ℓ-1]` (`ℓ = k+1`), the class of `Fr* V(1)` in `K₀`;
it equals `2 T_ℓ(t/2)`. -/
def frob (t : R) (k : Nat) : R := u t (k+2) - u t k

/-- Steinberg factorisation of Weyl characters on the Steinberg line:
`[V(ℓ(m+1) - 1)] = [V(ℓ-1)] · [Fr* V(m)]`, i.e. `[ℓ(m+1)] = [ℓ]·u_{m+1}(y)`. -/
theorem u_steinberg (t : R) (k m : Nat) :
    u t ((k+1)*(m+1)) = u t (k+1) * u (frob t k) (m+1) := by
  induction m using Nat.strongRecOn with
  | _ m ih =>
    match m with
    | 0 => simp [u]; grind
    | 1 =>
      have := u_shift t k 0
      have e : (k+1)*(1+1) = 0 + 2*(k+1) := by omega
      rw [e]
      simp [u, frob] at this ⊢
      grind
    | (j+2) =>
      have a := ih (j+1) (by omega)
      have b := ih j (by omega)
      have s := u_shift t k ((k+1)*(j+1))
      have e1 : (k+1)*(j+2+1) = (k+1)*(j+1) + 2*(k+1) := by
        rw [show j+2+1 = (j+1)+2 by omega, Nat.mul_add]; omega
      have e2 : (k+1)*(j+1) + (k+1) = (k+1)*(j+1+1) := by
        exact (Nat.mul_succ _ _).symm
      rw [e2] at s
      rw [e1]
      have r := u_succ_succ (frob t k) (j+1)
      rw [show j + 2 + 1 = (j+1)+2 by omega, r]
      have : u t ((k+1)*(j+1) + 2*(k+1)) = frob t k * u t ((k+1)*(j+1+1)) - u t ((k+1)*(j+1)) := by
        unfold frob; grind
      rw [this, a]
      have b' := b
      rw [b']
      grind

end QOU.QuantumGroup
