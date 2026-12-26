*Part 1* (`pow_succ_eq`) is induction on $n$: $s^{n+2} = s(f_{n+1}s + f_n) = f_{n+1}(hs + 1) + f_n s = f_{n+2}s + f_{n+1}$.

*Part 2* (`bracket_pow`). By part 1 both powers are affine in one letter, $s^{m+1} = a s + b$ and $t^{n+1} = c t + d$ with $b, d$ scalars, and $[as + b, ct + d] = ac[s, t]$ (`comm_affine`).

*Part 3* (`trace_mul_comm_vanish`, `wwz_vanish`). Since $zx = xz$, cyclicity gives $\tau\bigl((zx)y\bigr) = \tau\bigl((xz)y\bigr) = \tau\bigl(x\,(zy)\bigr) = \tau\bigl((zy)\,x\bigr)$, so $\tau(z(xy - yx)) = \tau(zxy) - \tau(zyx) = 0$. Take $z = s^6$, $x = s^4$.

*Part 4* (`wwgamma_reduces`) is part 2 with $m = n = 3$ and linearity of $\tau$.

*Part 5* (`piR_mul_piL`, `s_mul_piL`, `piR_mul_s`, `sandwich_sq`, `sandwich_ad`). $\Pi_R \Pi_L = (q - s)(s + q^{-1}) = -s^2 + (q - q^{-1})s + 1 = 0$ by the Hecke relation. Also $s\Pi_L = q\Pi_L$ and $\Pi_R s = -q^{-1}\Pi_R$. Hence $Y^2 = \Pi_L X (\Pi_R \Pi_L) X \Pi_R = 0$ and $sY - Ys = qY + q^{-1}Y$. $\square$
