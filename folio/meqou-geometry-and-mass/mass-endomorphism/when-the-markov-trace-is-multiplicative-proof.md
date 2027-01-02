*Part 1.* By the braid relation $(\sigma_m\sigma_{m+1})^2 = \sigma_m\,(\sigma_m\sigma_{m+1}\sigma_m)$. We use the trace property to move the last $\sigma_m$ to the front, then the Markov property for $\sigma_{m+1}$, and move $\sigma_m$ back:
$$
  \mathrm{tr}_z\bigl(x\,\sigma_m^2\,\sigma_{m+1}\,\sigma_m\bigr) = \mathrm{tr}_z\bigl(\sigma_m x\,\sigma_m^2\,\sigma_{m+1}\bigr) = z\,\mathrm{tr}_z(x\,\sigma_m^3) .
$$
We have $\sigma_m^3 = (h^2 + 1)\,\sigma_m + h$ and $\mathrm{tr}_z(x\,\sigma_m) = z\,\mathrm{tr}_z(x)$, so this is $z\,\bigl((h^2 + 1)\,z + h\bigr)\,\mathrm{tr}_z(x)$. On the other side $\sigma_{m+1}^2 = h\,\sigma_{m+1} + 1$ gives
$$
  \mathrm{tr}_z(x\,\sigma_m^2\,\sigma_{m+1}^2) = (hz + 1)\,\mathrm{tr}_z(x\,\sigma_m^2) = (hz + 1)^2\,\mathrm{tr}_z(x) .
$$
The difference of the two factors is $z^2 - hz - 1 = (z - q)(z + q^{-1})$.

*Part 2.* In both cases we move the last $\sigma_m$ to the front by the trace property and remove the highest generators by the Markov property. The first trace becomes $z\,\mathrm{tr}_z(\sigma_m x\,\sigma_m) = z\,\mathrm{tr}_z(x\,\sigma_m^2)$, and the second $z^2\,\mathrm{tr}_z(x\,\sigma_m^2)$. The right sides have the same values.

*Part 3.* The first statement implies the second, because $\mathrm{tr}_z(\sigma_1^2\sigma_2^2) = (hz + 1)^2 = \mathrm{tr}_z(\sigma_1^2)\,\mathrm{tr}_z(\sigma_2^2)$ holds always, and $R$ is commutative. The first also implies the third, with $x = y = \sigma_1$. By part 1 with $x = 1$ and $m = 1$ the second is equivalent to the fourth. The third is equivalent to the fourth, because $\mathrm{tr}_z(\sigma_1^2) - \mathrm{tr}_z(\sigma_1)^2 = hz + 1 - z^2$. Let the fourth hold, so $z^2 = hz + 1$. Then $\sigma_i \mapsto z$ respects the quadratic relation and the braid relations, and defines algebra maps $\chi \colon H_n \to R$ for all $n$. They are linear, compatible with $H_n \subset H_{n+1}$, and satisfy $\chi(1) = 1$, $\chi(xy) = \chi(yx)$ and $\chi(x\,\sigma_n) = z\,\chi(x)$. The Markov trace is the only family with these properties, so $\mathrm{tr}_z = \chi$, and this is multiplicative.
