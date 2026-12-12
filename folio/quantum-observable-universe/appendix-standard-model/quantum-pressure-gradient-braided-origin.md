The $h$ in the quantum-pressure gradient $D[1,+;h_q]$ (Row 34) is the absorption coefficient of the Hecke reduction $\sigma^2 = h\sigma + 1$ on a braid generator. It is not a free q-number. Write $\mathrm{P}(u) := u + u^{-1} - 2$ for the Reeb pressure operator at a unit $u$. For a braid generator $\sigma$ with inverse $\sigma^{-1}$, and with the Hecke relation and $h$ central, three facts hold over any ring.

- The pressure at the monodromy $\sigma^2$ is $\mathrm{P}(\sigma^2) = (\sigma - \sigma^{-1})^2$. This identity needs no relation (`reebOp_sq`).
- Under $\sigma^2 = h\sigma + 1$, one has $\sigma - \sigma^{-1} = h$, so $\mathrm{P}(\sigma^2) = h^2$ (`reebOp_sq_hecke`).
- Equivalently $\sigma^2 + \sigma^{-2} = 2 + h^2$ (`trace_sq_hecke`). For the scalar $\sigma = q$ this reads $q^2 + q^{-2} - 2 = (q - q^{-1})^2$ (`reebOp_sq_scalar`).

So the $h^2$ appearing in the pressure rows is the pressure of the monodromy, a statement about one braid generator and its Hecke relation, and it carries no measured value. The remark does not claim that this pressure is a bond length or a force constant; that identification is the open class `BondLengthIsPressure`.
