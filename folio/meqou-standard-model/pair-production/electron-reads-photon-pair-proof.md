The relations reduce every word to a combination of $1, \sigma_0, \sigma_1, \sigma_0\sigma_1, \sigma_1\sigma_0, \Delta$. So the four properties of $t$ fix every value, and the proof finds the ones it needs. It uses $\sigma_i^{-1} = \sigma_i - h$, and that $\Delta$ exchanges the crossings: $\sigma_0\Delta = \Delta\sigma_1$ and $\sigma_1\Delta = \Delta\sigma_0$. Write $V = \sigma_0\sigma_1^{-1}$ for the vertex. Note that $h^2 + 2 = q^2 + q^{-2}$.

**The electron word.** Because $\sigma_1 = \Delta\sigma_0\Delta^{-1}$, also $t(\sigma_1) = h$. Moving the last letter of $\Delta$ to the front gives $t(\Delta) = t(\sigma_0^2\sigma_1) = h\,t(\sigma_0\sigma_1) + t(\sigma_1) = -h + h = 0$.

**One letter after the electron.** $t(\Delta\sigma_0) = h\,t(\Delta) + t(\sigma_0\sigma_1) = -1$, and $t(\Delta\sigma_1) = t(\sigma_0\Delta) = -1$.

**Two crossings after it.** $t(\Delta\sigma_0^2) = h\,t(\Delta\sigma_0) + t(\Delta) = -h$. Moving a letter around the electron word changes its index, so $t(\Delta\sigma_i\sigma_j) = -h$ for all four choices. It follows that $t(\Delta V) = t(\Delta\sigma_0\sigma_1) - h\,t(\Delta\sigma_0) = 0$.

**One crossing and the vertex.** Two of the products are short: $V\sigma_1 = \sigma_0$ and $\sigma_0 V = hV + \sigma_1 - h$, so both have value $-1$ after $\Delta$. The other two contain a whole electron word: $\sigma_1 V = \Delta - h\,\sigma_1\sigma_0$. Here

$$
  \Delta^2 = (\Delta\sigma_0)\,\sigma_1\sigma_0 = h\,\Delta\sigma_1\sigma_0 + h\,\Delta + \sigma_0^2 ,
$$

so $t(\Delta^2) = -h^2 + 0 + (h^2 + 2) = 2$ and $t(\Delta\sigma_1 V) = 2 + h^2$. Moving $\sigma_0$ around gives the same value for $V\sigma_0$.

**Two vertices.** $V^2 = V\sigma_0\sigma_1 - h\,V\sigma_0$. Moving $\sigma_1$ around, $t(\Delta V\sigma_0\sigma_1) = t(\Delta\sigma_0 V\sigma_0)$, and $\sigma_0 V = hV + \sigma_1 - h$ turns this into $h(h^2 + 2) - h + h$. The two parts cancel, so $t(\Delta V^2) = 0$.

**Item 1.** Expand the product of the two photons and add these values with their weights. The large factor $q^2 + q^{-2}$ belongs to the two orders in which a crossing and the vertex complete an electron word.

**Item 2.** Exchange $\varphi$ and $\psi$ in item 1 and subtract. The terms without a vertex weight are symmetric and cancel. What is left has $\varphi_{01}\psi_0 - \varphi_0\psi_{01}$ and $\varphi_1\psi_{01} - \varphi_{01}\psi_1$, each with factor $q^2 + q^{-2}$ from one term and $1$ from the other. The order of two photons matters to the electron only if at least one of them has its vertex term.

**Item 3.** Replacing each inverse by $\sigma_i - h$ gives

$$
  \Delta^{-1} - \Delta = -h(\sigma_0\sigma_1 + \sigma_1\sigma_0) + h^2(\sigma_0 + \sigma_1) - h(1 + h^2) .
$$

The product of this element with each of the six words $1, \sigma_0, \sigma_1, \sigma_0\sigma_1, \sigma_1\sigma_0, \Delta$ has value $0$. For the word $1$ this is $2h + 2h^3 - 2h(1 + h^2) = 0$, and for $\Delta$ it is $2h^2 - 2h^2 = 0$. The others are the same kind of sum. So $t$ does not tell the electron from the positron in any combination of these words.

**Item 4.** The first value is above and the third is given. For the second, $\sigma_0^2\sigma_1^{-1} = \sigma_0 V = hV + \sigma_1 - h$ and $t(V) = -1 - h^2$, so the value is $-h - h^3 + h - 2h = -h(h^2 + 2)$.

**Item 5.** Apply the operators to $(1, 0)$ and $(0, 1)$. Both sides of each relation agree there, by $q q^{-1} = 1$. The trace is cyclic, the identity of $R^2$ has trace $2$, and $\sigma_0$ has trace $q - q^{-1} = h$. The product $\sigma_0\sigma_1$ sends $(1, 0)$ to $(0, -q^{-1})$ and $(0, 1)$ to $(q, -1)$, so its trace is $-1$.
