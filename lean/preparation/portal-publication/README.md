# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lin–Wang–Liu–Huang conjecture on the delayed RCQC dimension witness S

## Original statement

    In the delayed 1-U-M remote-controlled quantum computing circuit of Fig. 3, the program and remote-control qubits start in $(|00\rangle+|11\rangle)/\sqrt{2}$. The data qubit starts in a unit state $|d\rangle\in\mathbb{C}^2$. The program branch $0$ applies $A$ to the data qubit and branch $1$ applies $B$, where
    $$
    A=\begin{pmatrix}1&0\\0&e^{\mathrm{i}(\beta+\delta)}\end{pmatrix},
    \qquad
    B=\begin{pmatrix}0&-1\\e^{\mathrm{i}(\beta-\delta)}&0\end{pmatrix}.
    $$
    Apply a Hadamard to the program qubit and measure it in the computational basis, obtaining $m\in\{0,1\}$. Measure the data qubit with projectors $|b\rangle\langle b|$ and $I-|b\rangle\langle b|$, with outcomes $n=0$ and $n=1$, respectively. Use the paper's first preparation labeling $x=2m+n$.
    
    At setting $y\in\{0,1\}$, remote outcome $r=0$ projects onto $|P_y^*\rangle=\overline{a_0(y)}|0\rangle+\overline{a_1(y)}|1\rangle$ and outcome $r=1$ uses the complementary projector. Up to a global phase,
    $$
    a_0(y)=e^{-\mathrm{i}(\beta+\delta)/2}\cos(\gamma_y/2),
    \qquad
    a_1(y)=e^{-\mathrm{i}(\beta-\delta)/2}\sin(\gamma_y/2).
    $$
    Let $p(r\mid x,y)$ be the conditional Born probability of the remote outcome. With $E_{xy}=p(0\mid x,y)-p(1\mid x,y)$, the dimension witness in Eq. (2) is
    $$
    S=E_{00}-E_{01}-E_{10}+E_{11}-E_{20}-E_{21}+E_{30}+E_{31}.
    $$
    
    Prove that for every unit data state $|d\rangle$ there exist $\beta,\delta,\gamma_0,\gamma_1\in\mathbb{R}$ and a unit vector $|b\rangle\in\mathbb{C}^2$ for which all four preparation labels occur with positive probability and $S>4$.

## Source or original work

    Peicun Lin, Dongyang Wang, Yong Liu and Anqi Huang. Nonclassicality of a delayed remote-controlled quantum computing model. arXiv:2606.31103v1 (2026). DOI 10.48550/arXiv.2606.31103. §III, printed and PDF p. 5, right column, final paragraph beginning “Similarly, for the second situation”, with the conjecture in its final sentence. The specific circuit is Fig. 3 on p. 5 and Eq. (3) on p. 4. The witness is Eq. (2) in §II B on p. 4. Fig. 4(c) on p. 6 reports the numerical evidence.

## Definitions and assumptions

    The gate parameters $\beta$ and $\delta$ are shared by the circuit and both remote settings. The parameters and the data measurement may be chosen separately for each $|d\rangle$. The bound $S\le 4$ concerns the two-dimensional classical prepare-and-measure model with preshared correlations under the causal assumptions of §II B.
