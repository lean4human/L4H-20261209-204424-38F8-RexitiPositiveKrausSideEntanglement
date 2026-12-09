# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Rexiti–Memarzadeh–Mancini’s no-advantage conjecture for positive Kraus representations

## Original statement

    Let $H=\mathbb C^d$ be the channel system and $A=\mathbb C^a$ an ancilla, with $d,a\ge 1$. For each $j\in\{1,2\}$, suppose that a quantum channel $\Phi_j$ on $H$ has a finite Kraus representation
    $$
    \Phi_j(X)=\sum_{i=1}^{n_j} K_{j,i}XK_{j,i}^{\dagger},
    \qquad K_{j,i}\succeq 0,\qquad
    \sum_{i=1}^{n_j} K_{j,i}^{\dagger}K_{j,i}=I_H.
    $$
    There is one use of the unknown channel, with prior probability $1/2$ for each channel. For a density matrix $\omega$ and a binary measurement $\{E,I-E\}$, with $E$ assigned to the first channel, the success probability for a pair $\Psi_1,\Psi_2$ is
    $$
    P(\omega,E;\Psi_1,\Psi_2)=
    \tfrac12\operatorname{Re}\operatorname{Tr}\bigl(E\Psi_1(\omega)\bigr)
    +\tfrac12\operatorname{Re}\operatorname{Tr}\bigl((I-E)\Psi_2(\omega)\bigr).
    $$
    Does every assisted strategy $(\rho,M)$ on $A\otimes H$ admit an unassisted strategy $(\sigma,N)$ on $H$ with
    $$
    P(\rho,M;\mathrm{id}_A\otimes\Phi_1,\mathrm{id}_A\otimes\Phi_2)
    \le P(\sigma,N;\Phi_1,\Phi_2)?
    $$

## Source or original work

    Milajiguli Rexiti, Laleh Memarzadeh, and Stefano Mancini, “Discrimination of dephasing channels”, J. Phys. A: Math. Theor. 55 (2022), 245301, doi:10.1088/1751-8121/ac6d2c, arXiv:2201.00388v2. Section 7, “Concluding remarks”, arXiv v2 p. 17, closing paragraph on side entanglement. “In contrast, if all Kraus operators have simply the identity as unitary part in the polar decomposition, there is no benefit from side entanglement.”

## Definitions and assumptions

    A square Kraus operator admits the identity as a unitary polar factor exactly when it is positive semidefinite, including the singular case. Each channel must have a Kraus representation with this property, and the two representations may have different lengths. A density matrix is positive semidefinite with trace one. A binary measurement effect satisfies $0\preceq E\preceq I$ on the output system. The ancilla is left unchanged by the channel. The probe has no energy constraint.
