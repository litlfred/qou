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

end QOU.QuantumGroup
