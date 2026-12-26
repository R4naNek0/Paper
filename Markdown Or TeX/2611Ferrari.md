---
title: "Time-consistency of cash-subadditive risk measures: The infimal cocycle property"
authors:
  - Matteo Ferrari
  - Roger J. A. Laeven
  - Emanuela Rosazza Gianin
  - Marco Zullino
date: "November 30, 2026"
subject: "Dynamic risk measures, cash-subadditivity, time-consistency, cocycle property, minimal penalty, minimax theorem, BSDEs, interest rate ambiguity"
---

# Time-consistency of cash-subadditive risk measures: The infimal cocycle property

**Matteo Ferrari** — Dept. of Quantitative Economics, University of Amsterdam and AC3R, The Netherlands · M.Ferrari@uva.nl

**Roger J. A. Laeven** — Dept. of Quantitative Economics, University of Amsterdam, AC3R, CentER and EURANDOM, The Netherlands · R.J.A.Laeven@uva.nl

**Emanuela Rosazza Gianin** — Dept. of Statistics and Quantitative Methods, University of Milano-Bicocca, Italy · emanuela.rosazza1@unimib.it

**Marco Zullino** — Dept. of Mathematics and Applications, University of Milano-Bicocca, Italy · M.Zullino@campus.unimib.it

*November 30, 2026*

---

## Abstract

We characterize the time-consistency of convex, cash-subadditive dynamic risk measures in terms of their minimal penalty. The dual variables are conditional sub-probability densities, which factorize across an intermediate date in many ways, according to how the discount is allocated to the two periods. We introduce an *infimal cocycle property*, in which the penalty is the infimum over all such factorizations, and show that it is equivalent to time-consistency, with the infimum attained. This holds on $L^\infty$ under continuity from below, and on $L^p$, $p<\infty$, without continuity assumptions. In the cash-additive case it reduces to the classical cocycle property. For risk measures induced by BSDEs, it represents the dynamic programming principle of a stochastic control problem whose value is the penalty.

**Keywords:** Dynamic risk measures, cash-subadditivity, time-consistency, cocycle property, minimal penalty, minimax theorem, BSDEs, interest rate ambiguity

**MSC 2020:** 91G70, 60G07, 46N10, 91B05, 49J35, 60H10, 93E20

---

> **Funding footnote.** This research was funded in part by the Netherlands Organization for Scientific Research (NWO) under grant NWO Vici 2020–2027 (Ferrari, Laeven, Zullino) and by an UvA-AC3R Midsize Grant (Ferrari, Laeven). Matteo Ferrari, Emanuela Rosazza Gianin, and Marco Zullino are members of *Gruppo Nazionale per l'Analisi Matematica, la Probabilità e le loro Applicazioni* (GNAMPA) of INdAM.

---

## 1. Introduction

Risk measures quantify the risk of financial positions, and are used to determine capital requirements [ADEH99; Del02; FS02; FR02]. In a dynamic setting, a risk measure $\rho=(\rho_{s,t})_{0\le s\le t}$ quantifies, at time $s$, the risk of a financial position $X$ with maturity $t$ by an $\mathcal{F}_s$-measurable random variable $\rho_{s,t}(X)$ [Del06; Rie04; FR04; DS05; CDK06]. Most of the literature assumes **cash-additivity**,

$$\rho_{s,t}(X-k)=\rho_{s,t}(X)+k,$$

which identifies cash available at time $s$ with cash available at the maturity $t$. This is justified when positions are expressed in units of a known numéraire [FKM14], but not under stochastic or ambiguous interest rates. For this reason, El Karoui and Ravanelli [ER09] replaced cash-additivity with **cash-subadditivity**,

$$\rho_{s,t}(X-k)\le \rho_{s,t}(X)+k \quad\text{for } k\ge 0:$$

cash withdrawn at maturity is discounted, and increases the risk at time $s$ by at most its amount. Cash-subadditive risk measures have since been studied from several angles [CMMM11; FM11; DK13; LRZ26; HWWX26], and discounting ambiguity for cash flows is analyzed, e.g., in [AFP12; PR15], the latter also in connection with BSDEs.

In a dynamic setting, the central property of a risk measure is **time-consistency**,

$$\rho_{s,t}(X)=\rho_{s,u}\bigl(-\rho_{u,t}(X)\bigr),\qquad 0\le s\le u\le t,$$

i.e., measuring the risk of $X$ directly at time $s$, or through an intermediate reevaluation at time $u$, gives the same result. It makes the evaluations at different dates mutually coherent, and it underlies recursive valuation and the monitoring of risk over time; see [AP11] and [FS16, Chapter 11] for overviews. In terms of acceptance sets, time-consistency is characterized by the decomposition $\mathcal{A}_{s,t}=\mathcal{A}_{s,u}+\mathcal{A}_{u,t}$ in the cash-additive case [CDK06; Bio08], and by its leveled version $\mathcal{A}^m_{s,t}=\bigcup_{n\in\mathcal{A}^m_{s,u}}\mathcal{A}^{-n}_{u,t}$ in general [FLRZ26a], where

$$\mathcal{A}^m_{s,t}:=\{X\in L^p(\mathcal{F}_t):\rho_{s,t}(X)\le m\},\qquad \mathcal{A}_{s,t}:=\mathcal{A}^0_{s,t}.$$

In terms of the dual representation's minimal penalty, for convex cash-additive risk measures time-consistency is equivalent to the **cocycle property**

$$c_{s,t}(Q)=c_{s,u}(Q)+\mathbb{E}_Q[c_{u,t}(Q)\mid\mathcal{F}_s]$$

for all probability measures $Q\ll\mathbb{P}$ on $\mathcal{F}_t$ with $Q=\mathbb{P}$ on $\mathcal{F}_s$ [Bio08; Bio09; FP06; DPR10; LS14]. For convex cash-subadditive risk measures, [MR15] shows that a generalized cocycle condition, formulated along the factorization prescribed by a pair of a discount factor and a probability measure, is sufficient for time-consistency under additional conditions. In discrete time and under a strictly stronger notion of time-consistency, [MR19, Theorem 2] shows that only a one-step version of this condition is necessary. In this paper, we fully characterize time-consistency of convex cash-subadditive risk measures, in continuous time, in terms of the minimal penalty.

The dual variables of a convex cash-subadditive risk measure are discounted probabilities [ER09; MR15]. We write them as $\mathcal{F}_s$-conditional sub-probability densities, so that, under continuity from above and with $c_{s,t}$ the minimal penalty,

$$\rho_{s,t}(X)=\operatorname*{ess\,sup}_{Z\in\mathcal{Z}_{s,t}}\Bigl\{\mathbb{E}[-ZX\mid\mathcal{F}_s]-c_{s,t}(Z)\Bigr\},\qquad \mathcal{Z}_{s,t}:=\Bigl\{Z\in L^1(\mathcal{F}_t):Z\ge 0,\ \mathbb{E}[Z\mid\mathcal{F}_s]\le 1\Bigr\}.$$

The set $\mathcal{Z}_{s,t}$ has the property of being closed under products: $Z_1Z_2\in\mathcal{Z}_{s,t}$ for $Z_1\in\mathcal{Z}_{s,u}$ and $Z_2\in\mathcal{Z}_{u,t}$. This product structure makes visible the feature that distinguishes the cash-subadditive case. A probability density factorizes uniquely into its restriction to $\mathcal{F}_u$ and a conditional density given $\mathcal{F}_u$, whereas a sub-probability density $Z$ factorizes as $Z=Z_1Z_2$ in many ways, since its discount can be allocated to the periods $[s,u]$ and $[u,t]$ in many ways. No allocation is canonical: the discounted expectation $\rho_{s,t}(X)=-e^{-r(t-s)}\mathbb{E}[X\mid\mathcal{F}_s]$, $r>0$, is time-consistent, and its penalty satisfies the cocycle property along the allocation $e^{-r(t-s)}=e^{-r(u-s)}e^{-r(t-u)}$, but not along the restriction factorization, which assigns the whole discount to $[s,u]$. We therefore replace the cocycle property with the **infimal cocycle property** (IC)

$$c_{s,t}(Z)=\operatorname*{ess\,inf}_{Z=Z_1Z_2}\Bigl\{c_{s,u}(Z_1)+\mathbb{E}\bigl[Z_1c_{u,t}(Z_2)\mid\mathcal{F}_s\bigr]\Bigr\},$$

where the infimum runs over all factorizations with $Z_1\in\mathcal{Z}_{s,u}$ and $Z_2\in\mathcal{Z}_{u,t}$. In words, the penalty of reaching the density $Z$ at time $t$ is the cheapest way of first reaching an intermediate density $Z_1$ at time $u$ and then the remaining density $Z_2$ at time $t$, the cost of the second period being weighted by $Z_1$.

Our main result, **Theorem 3.10**, concerns local, convex, cash-subadditive and normalized risk measures on $L^\infty$. Under continuity from below, time-consistency and the infimal cocycle property are equivalent, and the infimum is attained. On $L^p$, $p<\infty$, the equivalence holds without any continuity assumption (**Theorem 3.14**). In the cash-additive case, the infimum is attained at the restriction factorization, and (IC) reduces to the classical cocycle property (**Remark 3.9**).

The main technical difficulty is the intricate implication from time-consistency to (IC). In the cash-additive case it follows from the acceptance sets: the factorization is unique, and the decomposition $\mathcal{A}_{s,t}=\mathcal{A}_{s,u}+\mathcal{A}_{u,t}$ splits the supremum defining $c_{s,t}$ into those defining $c_{s,u}$ and $c_{u,t}$. In the cash-subadditive case the factorization is not unique, and the level decomposition, being a union over levels rather than a Minkowski sum, does not split the penalty. The proof combines four ingredients. First, we reduce to densities $Z$ whose penalty has finite expectation, and write $\mathbb{E}[c_{s,t}(Z)]$ as a sup-inf over positions $X$ and intermediate densities $Z_1$. Second, under continuity from below, the sublevel sets $\{Z_1:\mathbb{E}[c_{s,u}(Z_1)]\le\kappa\}$ of the expected penalty are weakly compact by the Dunford–Pettis theorem. Third, on these compact sets, Fan's minimax theorem [Fan53] allows us to exchange the supremum and the infimum, for positions in balls of $L^\infty$. Finally, as the radius of the balls tends to infinity, the Eberlein–Šmulian theorem yields a weak limit $Z_1$ of the approximate minimizers, which attains the infimum in (IC). On $L^p$, $p<\infty$, the results follow by restriction to bounded positions, since continuity from below is automatic [RS06; BF09].

As an application, we show in Section 4 that, for risk measures induced by BSDEs, the minimal penalty is the value of a stochastic control problem in which an ambiguous interest rate is optimally scheduled over time, and (IC) is its dynamic programming principle.

The paper is organized as follows. Section 2 fixes the setting. Section 3 contains the duality on $L^\infty$ (Section 3.1), factorizations and the infimal cocycle property (Section 3.2), the main result (Section 3.3) and its extension to $L^p$ (Section 3.4). Section 4 applies the results to risk measures induced by BSDEs. Appendices A and B contain the proofs of Propositions 3.13 and 4.1.

---

## 2. Preliminaries

Fix a filtered probability space $(\Omega,\mathcal{F},\mathbb{F},\mathbb{P})$ with filtration $\mathbb{F}=(\mathcal{F}_t)_{t\ge 0}$. For $t\ge 0$ and $p\in[1,+\infty]$, we write $L^p(\mathcal{F}_t):=L^p(\Omega,\mathcal{F}_t,\mathbb{P})$, and $L^p_+(\mathcal{F}_t)$ and $L^p_-(\mathcal{F}_t)$ for the sets of its nonnegative and nonpositive elements, respectively; $L^0\bigl(\mathcal{F}_t;[0,+\infty]\bigr)$ denotes the set of $\mathcal{F}_t$-measurable random variables with values in $[0,+\infty]$. Random variables that coincide $\mathbb{P}$-a.s. are identified, and equalities and inequalities between random variables are understood $\mathbb{P}$-a.s., unless otherwise stated. Essential infima and suprema are taken with the conventions $\operatorname{ess\,inf}\emptyset=+\infty$ and $\operatorname{ess\,sup}\emptyset=-\infty$; see [FS16, Section A.5]. An essential supremum (infimum) that is attained is written $\operatorname{ess\,max}$ ($\operatorname{ess\,min}$).

A **(dynamic) risk measure** on $L^p$ is a family $\rho=(\rho_{s,t})_{0\le s\le t}$ of monotone maps $\rho_{s,t}:L^p(\mathcal{F}_t)\to L^p(\mathcal{F}_s)$, i.e., $X\le Y$ implies $\rho_{s,t}(X)\ge\rho_{s,t}(Y)$, for all $X,Y\in L^p(\mathcal{F}_t)$. The static case is recovered for $s=0$ and trivial $\mathcal{F}_0$, with fixed $t>0$.

Throughout, we shall always assume that $\rho$ is

- **cash-subadditive**, i.e., $\rho_{s,t}(X-k)\le\rho_{s,t}(X)+k$ for all $k\in L^p_+(\mathcal{F}_s)$;
- **normalized**, i.e., $\rho_{s,t}(0)=0$;
- **convex**, i.e., $\rho_{s,t}\bigl(\lambda X+(1-\lambda)Y\bigr)\le\lambda\rho_{s,t}(X)+(1-\lambda)\rho_{s,t}(Y)$ for all $\lambda\in[0,1]$, $X,Y\in L^p(\mathcal{F}_t)$;
- **local**, i.e., $\rho_{s,t}(1_AX+1_{A^c}Y)=1_A\rho_{s,t}(X)+1_{A^c}\rho_{s,t}(Y)$ for all $A\in\mathcal{F}_s$, $X,Y\in L^p(\mathcal{F}_t)$.

For $X\in L^\infty(\mathcal{F}_t)$, let $k:=\|X\|_{L^\infty}\in L^p_+(\mathcal{F}_s)$, so that $-k\le X\le k$. Monotonicity, cash-subadditivity and normalization give

$$|\rho_{s,t}(X)|\le\|X\|_{L^\infty},\qquad 0\le s\le t,\ X\in L^\infty(\mathcal{F}_t). \tag{2.1}$$

Moreover, we will say that $\rho$ is

- **time-consistent** if $\rho_{s,t}(X)=\rho_{s,u}\bigl(-\rho_{u,t}(X)\bigr)$ for all $0\le s\le u\le t$ and $X\in L^p(\mathcal{F}_t)$;
- **cash-additive** if $\rho_{s,t}(X-k)=\rho_{s,t}(X)+k$ for all $k\in L^p(\mathcal{F}_s)$;
- **continuous from above** if $\rho_{s,t}(X_n)\uparrow\rho_{s,t}(X)$ $\mathbb{P}$-a.s. whenever $X_n\downarrow X$ $\mathbb{P}$-a.s. with $X_n,X\in L^p(\mathcal{F}_t)$;
- **continuous from below** if $\rho_{s,t}(X_n)\downarrow\rho_{s,t}(X)$ $\mathbb{P}$-a.s. whenever $X_n\uparrow X$ $\mathbb{P}$-a.s. with $X_n,X\in L^p(\mathcal{F}_t)$.

These notions are standard; see, e.g., [ADEH99] and [FS16, Chapter 4] in the static case, [Del06; DS05; CDK06; Bio08] and [FS16, Chapter 11] in the dynamic case, [ER09; MR15] for cash-subadditivity, [LFRZ25; FLRZ26b] for an application to financial resilience and [DR24] for horizon risk.

On $L^\infty$, continuity from below implies continuity from above. Indeed, by (2.1) and monotone convergence, $X\mapsto\mathbb{E}[\rho_{s,t}(X)]$ is a convex, monotone, cash-subadditive and normalized functional on $L^\infty(\mathcal{F}_t)$ that is continuous from below; hence it is represented on $\sigma$-additive sub-probabilities by [MR15, Propositions 1 and 3], and so it is continuous from above by [MR15, Theorem 4]. If $X_n\downarrow X$, then $\rho_{s,t}(X_n)\uparrow R\le\rho_{s,t}(X)$ by monotonicity, and $\mathbb{E}[R]=\mathbb{E}[\rho_{s,t}(X)]$ by dominated convergence and the continuity from above of $X\mapsto\mathbb{E}[\rho_{s,t}(X)]$, so that $R=\rho_{s,t}(X)$.

Without cash-additivity, convexity is strictly stronger than quasi-convexity [CMMM11]. We nevertheless assume convexity, as in [ER09; MR15], because quasi-convexity is not preserved by the composition $\rho_{s,u}(-\rho_{u,t}(\cdot))$ that defines time-consistency (see, e.g., [MR19, Examples 7 and 8]) and does not yield an additive penalty in general [FM11].

---

## 3. Time-consistency and the infimal cocycle property

In Sections 3.1–3.3 we take $p=\infty$; Section 3.4 treats $p\in[1,+\infty)$.

### 3.1. Duality on $L^\infty$

**Definition 3.1.** For $0\le s\le t$, the set of $\mathcal{F}_s$-conditional sub-probability densities on $\mathcal{F}_t$ is

$$\mathcal{Z}_{s,t}:=\Bigl\{Z\in L^1(\mathcal{F}_t):Z\ge 0,\ \mathbb{E}[Z\mid\mathcal{F}_s]\le 1\Bigr\}.$$

For $s=0$ and trivial $\mathcal{F}_0$, $\mathcal{Z}_{0,t}$ is the set of densities of the sub-probabilities $\mu\ll\mathbb{P}$, $\mu(\Omega)\le 1$, on which convex cash-subadditive risk measures are represented in [ER09, Theorem 4.3 (b)]; see also [MR15, Remark 2 and Theorem 4]. In the dynamic case, [MR15] uses pairs of a discount factor and a probability measure instead; the conditional density formulation is equivalent (Remark 3.3), but, unlike the pairs, it is closed under products, which is what the factorizations of Section 3.2 rely on.

**Lemma 3.2.** Let $0\le s\le u\le t$.

(a) $\mathcal{Z}_{s,t}$ is convex and $\sigma(L^1,L^\infty)$-closed.

(b) $\mathcal{Z}_{s,t}$ is stable under countable $\mathcal{F}_s$-pasting: if $(A_i)_i\subseteq\mathcal{F}_s$ is a countable partition of $\Omega$ and $Z_i\in\mathcal{Z}_{s,t}$, then $\sum_i 1_{A_i}Z_i\in\mathcal{Z}_{s,t}$.

(c) $\mathcal{Z}_{s,t}$ is closed under restriction and product:

$$Z\in\mathcal{Z}_{s,t}\ \Longrightarrow\ \mathbb{E}[Z\mid\mathcal{F}_u]\in\mathcal{Z}_{s,u},\qquad Z_1\in\mathcal{Z}_{s,u},\ Z_2\in\mathcal{Z}_{u,t}\ \Longrightarrow\ Z_1Z_2\in\mathcal{Z}_{s,t}.$$

*Proof.* Convexity and stability under $\mathcal{F}_s$-pasting follow from the properties of conditional expectation. If $Z_j\in\mathcal{Z}_{s,t}$ and $Z_j\to Z$ in $L^1$, then $Z\ge 0$ and $\mathbb{E}[Z\mid\mathcal{F}_s]=\lim_j\mathbb{E}[Z_j\mid\mathcal{F}_s]\le 1$, by the $L^1$-continuity of the conditional expectation; hence $\mathcal{Z}_{s,t}$ is closed in $L^1$ and, being convex, $\sigma(L^1,L^\infty)$-closed by Mazur's theorem (see [FS16, Theorem A.63]). The first implication in (c) follows from the tower property. For the second one, $Z_1Z_2\ge 0$ and, by monotone convergence and the tower property,

$$\mathbb{E}[Z_1Z_2\mid\mathcal{F}_s]=\mathbb{E}\bigl[Z_1\mathbb{E}[Z_2\mid\mathcal{F}_u]\mid\mathcal{F}_s\bigr]\le\mathbb{E}[Z_1\mid\mathcal{F}_s]\le 1;$$

in particular, $Z_1Z_2\in L^1(\mathcal{F}_t)$. $\square$

**Remark 3.3.** In [MR15, Proposition 6] the dual variables are pairs $(D,Q)$ of a discount factor $D\in L^\infty(\mathcal{F}_s;[0,1])$ and a probability measure $Q\in\mathcal{Q}^{ac}_{s,t}$, the set of probability measures $Q$ on $(\Omega,\mathcal{F}_t)$ with $Q\ll\mathbb{P}$ on $\mathcal{F}_t$ and $Q=\mathbb{P}$ on $\mathcal{F}_s$. For $Z\in\mathcal{Z}_{s,t}$, let $D:=\mathbb{E}[Z\mid\mathcal{F}_s]$ and let $Q\in\mathcal{Q}^{ac}_{s,t}$ be given by $dQ/d\mathbb{P}:=(Z/D)1_{\{D>0\}}+1_{\{D=0\}}$. Then $Z=D\,dQ/d\mathbb{P}$ and $\mathbb{E}[ZX\mid\mathcal{F}_s]=D\,\mathbb{E}_Q[X\mid\mathcal{F}_s]$ for $X\in L^\infty(\mathcal{F}_t)$; conversely, every such pair defines an element of $\mathcal{Z}_{s,t}$. Working with $Z$ removes the non-uniqueness of the pair on $\{D=0\}$ and makes the products in Lemma 3.2 (c) available.

For $Z\in\mathcal{Z}_{s,t}$ we define the **penalty**

$$c_{s,t}(Z):=\operatorname*{ess\,sup}_{X\in L^\infty(\mathcal{F}_t)}\Bigl\{\mathbb{E}[-ZX\mid\mathcal{F}_s]-\rho_{s,t}(X)\Bigr\}. \tag{3.1}$$

If $\rho_{s,t}$ is cash-additive, then $c_{s,t}(Z)=+\infty$ on $\{\mathbb{E}[Z\mid\mathcal{F}_s]<1\}$ (Remark 3.9), and (3.1) reduces to the usual minimal penalty on $\mathcal{Q}^{ac}_{s,t}$ (Remark 3.3).

**Proposition 3.4.** Let $\rho$ be continuous from above. Then, for all $0\le s\le t$:

(a) $c_{s,t}:\mathcal{Z}_{s,t}\to L^0(\mathcal{F}_s;[0,+\infty])$ is countably local: if $(A_i)_i\subseteq\mathcal{F}_s$ is a countable partition of $\Omega$ and $Z_i\in\mathcal{Z}_{s,t}$, then $c_{s,t}\bigl(\sum_i 1_{A_i}Z_i\bigr)=\sum_i 1_{A_i}c_{s,t}(Z_i)$.

(b) For all $X\in L^\infty(\mathcal{F}_t)$,

$$\rho_{s,t}(X)=\operatorname*{ess\,sup}_{Z\in\mathcal{Z}_{s,t}}\Bigl\{\mathbb{E}[-ZX\mid\mathcal{F}_s]-c_{s,t}(Z)\Bigr\}, \tag{3.2}$$

and $c_{s,t}$ is minimal: if (3.2) holds with some $\alpha:\mathcal{Z}_{s,t}\to L^0(\mathcal{F}_s;[0,+\infty])$ in place of $c_{s,t}$, then $c_{s,t}\le\alpha$.

(c) For every $X\in L^\infty(\mathcal{F}_t)$ there are $Z_n\in\mathcal{Z}_{s,t}$ such that

$$-\|X\|_{L^\infty}-1\le\mathbb{E}[-Z_nX\mid\mathcal{F}_s]-c_{s,t}(Z_n)\uparrow\rho_{s,t}(X),$$

and for every $Z\in\mathcal{Z}_{s,t}$ there are $X_n\in L^\infty(\mathcal{F}_t)$ such that

$$0\le\mathbb{E}[-ZX_n\mid\mathcal{F}_s]-\rho_{s,t}(X_n)\uparrow c_{s,t}(Z).$$

In particular,

$$\mathbb{E}[\rho_{s,t}(X)]=\sup_{Z\in\mathcal{Z}_{s,t}}\mathbb{E}\bigl[-ZX-c_{s,t}(Z)\bigr], \tag{3.3}$$

$$\mathbb{E}[c_{s,t}(Z)]=\sup_{X\in L^\infty(\mathcal{F}_t)}\mathbb{E}\bigl[-ZX-\rho_{s,t}(X)\bigr]. \tag{3.4}$$

*Proof.* **(a).** This is immediate from (3.1); choosing $X=0$ gives $c_{s,t}\ge 0$.

**(b).** [MR15, Proposition 6], applied to the horizon $t$ and translated through Remark 3.3, yields (3.2), with the minimal penalty (3.1). If (3.2) holds with $\alpha$, then $\alpha(Z)\ge\mathbb{E}[-ZX\mid\mathcal{F}_s]-\rho_{s,t}(X)$ for all $X$, hence $\alpha(Z)\ge c_{s,t}(Z)$.

**(c).** We reason as in [DS05, Lemma 1]. Fix $X\in L^\infty(\mathcal{F}_t)$ and set $v_X(Z):=\mathbb{E}[-ZX\mid\mathcal{F}_s]-c_{s,t}(Z)$ for $Z\in\mathcal{Z}_{s,t}$, so that $\rho_{s,t}(X)=\operatorname{ess\,sup}_{Z\in\mathcal{Z}_{s,t}}v_X(Z)$ by (b). For $Z,Z'\in\mathcal{Z}_{s,t}$, let $A:=\{v_X(Z)\ge v_X(Z')\}\in\mathcal{F}_s$ and $Z'':=1_AZ+1_{A^c}Z'\in\mathcal{Z}_{s,t}$ (Lemma 3.2 (b)). By (a), $v_X(Z'')=1_Av_X(Z)+1_{A^c}v_X(Z')=v_X(Z)\vee v_X(Z')$. Hence the family $\{v_X(Z)\}_{Z\in\mathcal{Z}_{s,t}}$ is directed upward, and [FS16, Theorem A.37 (b)] yields $Z_n\in\mathcal{Z}_{s,t}$ with $v_X(Z_n)\uparrow\rho_{s,t}(X)$. Moreover, $\rho_{s,t}(X)\in L^\infty(\mathcal{F}_s)$ by (2.1).

The lower bound, which allows monotone convergence in (3.3) and in the proof of Theorem 3.10, is obtained by pasting. Let $N\in\mathcal{F}_s$ be a $\mathbb{P}$-null set outside of which $v_X(Z_n)\uparrow\rho_{s,t}(X)\in\mathbb{R}$. The sets $B_n:=N\cup\{v_X(Z_n)\ge\rho_{s,t}(X)-1\}\in\mathcal{F}_s$ increase to $\Omega$. The countable pasting $\hat Z:=\sum_n 1_{B_n\setminus B_{n-1}}Z_n$ (with $B_0:=\emptyset$) satisfies $v_X(\hat Z)\ge\rho_{s,t}(X)-1\ge-\|X\|_{L^\infty}-1$ by (a). Finally, let $A_n:=\{v_X(Z_n)\ge v_X(\hat Z)\}\in\mathcal{F}_s$ and $Z'_n:=1_{A_n}Z_n+1_{A_n^c}\hat Z\in\mathcal{Z}_{s,t}$. By (a), $v_X(Z'_n)=v_X(Z_n)\vee v_X(\hat Z)$, which is nondecreasing in $n$, bounded from below by $v_X(\hat Z)\ge-\|X\|_{L^\infty}-1$, and converges to $\rho_{s,t}(X)\vee v_X(\hat Z)=\rho_{s,t}(X)$, since $v_X(\hat Z)\le\rho_{s,t}(X)$ by (b). Thus $(Z'_n)_n$ satisfies the first claim.

The second claim is proved in the same way with $w_Z(X):=\mathbb{E}[-ZX\mid\mathcal{F}_s]-\rho_{s,t}(X)$, $X\in L^\infty(\mathcal{F}_t)$, in place of $v_X$: the family $\{w_Z(X)\}_X$ is directed upward by the locality of $\rho_{s,t}$, $c_{s,t}(Z)=\operatorname{ess\,sup}_X w_Z(X)$ by (3.1), and the lower bound $0$ is obtained by pasting with $X=0$, since $w_Z(0)=-\rho_{s,t}(0)=0$. (3.3) and (3.4) follow by monotone convergence. $\square$

**Lemma 3.5.** Let $\rho$ be continuous from above and fix $0\le s\le t$. The function $\mathcal{Z}_{s,t}\ni Z\mapsto\mathbb{E}[c_{s,t}(Z)]\in[0,+\infty]$ is convex and $\sigma(L^1,L^\infty)$-lower semicontinuous. If, moreover, $\rho_{s,t}$ is continuous from below, then $K^\kappa_{s,t}:=\{Z\in\mathcal{Z}_{s,t}:\mathbb{E}[c_{s,t}(Z)]\le\kappa\}$ is convex and $\sigma(L^1,L^\infty)$-compact for every $\kappa\ge 0$.

*Proof.* By (3.4), $\mathbb{E}[c_{s,t}(\cdot)]=\sup_{X\in L^\infty(\mathcal{F}_t)}f_X$ on $\mathcal{Z}_{s,t}$, where $f_X(Z):=\mathbb{E}[-ZX]-\mathbb{E}[\rho_{s,t}(X)]$. Each $f_X$ is affine, hence $\mathbb{E}[c_{s,t}(\cdot)]$ is convex. Moreover, each $f_X$ is $\sigma(L^1,L^\infty)$-continuous; then $\mathbb{E}[c_{s,t}(\cdot)]$ is $\sigma(L^1,L^\infty)$-lower semicontinuous since its sublevel sets $\{\mathbb{E}[c_{s,t}(\cdot)]\le a\}=\bigcap_X\{f_X\le a\}$, $a\in\mathbb{R}$, are intersections of closed sets. This proves the first claim.

Since $\mathcal{Z}_{s,t}$ is convex and $\sigma(L^1,L^\infty)$-closed (Lemma 3.2 (a)), $K^\kappa_{s,t}$, a sublevel set of a convex lower semicontinuous function on $\mathcal{Z}_{s,t}$, is convex and $\sigma(L^1,L^\infty)$-closed.

Assume now that $\rho_{s,t}$ is continuous from below. $K^\kappa_{s,t}$ is bounded in $L^1$, since $\mathbb{E}[Z]=\mathbb{E}[\mathbb{E}[Z\mid\mathcal{F}_s]]\le 1$ for $Z\in\mathcal{Z}_{s,t}$. Let $(B_n)_n\subseteq\mathcal{F}_t$ with $1_{B_n}\downarrow 0$ a.s. and $\lambda>0$. For $Z\in K^\kappa_{s,t}$, (3.4) with $X=-\lambda1_{B_n}$ gives $\kappa\ge\mathbb{E}[c_{s,t}(Z)]\ge\lambda\,\mathbb{E}[Z1_{B_n}]-\mathbb{E}[\rho_{s,t}(-\lambda1_{B_n})]$, i.e.,

$$\sup_{Z\in K^\kappa_{s,t}}\mathbb{E}[Z1_{B_n}]\le\frac{\kappa+\mathbb{E}[\rho_{s,t}(-\lambda1_{B_n})]}{\lambda}.$$

Since $-\lambda\le-\lambda1_{B_n}\le 0$, monotonicity, cash-subadditivity and normalization give $0=\rho_{s,t}(0)\le\rho_{s,t}(-\lambda1_{B_n})\le\rho_{s,t}(-\lambda)\le\rho_{s,t}(0)+\lambda=\lambda$. Since $-\lambda1_{B_n}\uparrow 0$ a.s., continuity from below and normalization give $\rho_{s,t}(-\lambda1_{B_n})\downarrow 0$ a.s., hence $\mathbb{E}[\rho_{s,t}(-\lambda1_{B_n})]\to 0$ by dominated convergence. Thus $\limsup_n\sup_{Z\in K^\kappa_{s,t}}\mathbb{E}[Z1_{B_n}]\le\kappa/\lambda$ for every $\lambda>0$, and letting $\lambda\to\infty$,

$$\lim_{n}\sup_{Z\in K^\kappa_{s,t}}\mathbb{E}[Z1_{B_n}]=0. \tag{3.5}$$

We claim that $K^\kappa_{s,t}$ is uniformly integrable, i.e., since it is bounded in $L^1$, that $\sup\{\mathbb{E}[Z1_C]:Z\in K^\kappa_{s,t},\,C\in\mathcal{F}_t,\,\mathbb{P}(C)\le\delta\}\to 0$ as $\delta\downarrow 0$. Otherwise, there would be $\varepsilon>0$, $Z_k\in K^\kappa_{s,t}$ and $C_k\in\mathcal{F}_t$ with $\mathbb{P}(C_k)\le 2^{-k}$ and $\mathbb{E}[Z_k1_{C_k}]\ge\varepsilon$ for all $k\in\mathbb{N}$. Since $\sum_k\mathbb{P}(C_k)<\infty$, the Borel–Cantelli lemma (see, e.g., [Wil91, Section 2.7]) gives $\mathbb{P}(\limsup_k C_k)=0$, so that $B_n:=\bigcup_{k\ge n}C_k$ satisfies $1_{B_n}\downarrow 1_{\limsup_k C_k}=0$ a.s. However, $\sup_{Z\in K^\kappa_{s,t}}\mathbb{E}[Z1_{B_n}]\ge\mathbb{E}[Z_n1_{B_n}]\ge\mathbb{E}[Z_n1_{C_n}]\ge\varepsilon$ for all $n$, contradicting (3.5). By the Dunford–Pettis theorem (see [FS16, Theorem A.70]), a bounded and uniformly integrable subset of $L^1(\mathcal{F}_t)$ is relatively $\sigma(L^1,L^\infty)$-compact. Since $K^\kappa_{s,t}$ is $\sigma(L^1,L^\infty)$-closed, it is $\sigma(L^1,L^\infty)$-compact. $\square$

### 3.2. Factorizations and the infimal cocycle property

**Definition 3.6.** Let $0\le s\le u\le t$ and $Z\in\mathcal{Z}_{s,t}$. A **factorization** of $Z$ at time $u$ is a pair $(Z_1,Z_2)\in\mathcal{Z}_{s,u}\times\mathcal{Z}_{u,t}$ with $Z=Z_1Z_2$; we denote by $\Phi_u(Z)$ the set of such pairs. We set, with the convention $0\cdot(+\infty)=0$,

$$\Gamma_{s,u,t}(Z_1,Z_2):=c_{s,u}(Z_1)+\mathbb{E}\bigl[Z_1c_{u,t}(Z_2)\mid\mathcal{F}_s\bigr],\qquad (Z_1,Z_2)\in\mathcal{Z}_{s,u}\times\mathcal{Z}_{u,t},$$

$$\gamma_{s,u,t}(Z):=\operatorname*{ess\,inf}_{(Z_1,Z_2)\in\Phi_u(Z)}\Gamma_{s,u,t}(Z_1,Z_2),\qquad Z\in\mathcal{Z}_{s,t}.$$

Moreover, for $Z\in\mathcal{Z}_{s,t}$ and $Z_1\in\mathcal{Z}_{s,u}$ we write

$$Z_u:=\mathbb{E}[Z\mid\mathcal{F}_u],\qquad Z\oslash Z_1:=(Z/Z_1)1_{\{Z_1>0\}}+1_{\{Z_1=0\}}.$$

**Lemma 3.7.** Let $0\le s\le u\le t$ and $Z\in\mathcal{Z}_{s,t}$.

(a) If $(Z_1,Z_2)\in\Phi_u(Z)$, then $Z_1\ge Z_u$.

(b) If $Z_1\in\mathcal{Z}_{s,u}$ and $Z_1\ge Z_u$, then $(Z_1,Z\oslash Z_1)\in\Phi_u(Z)$. Moreover,

$$\Gamma_{s,u,t}(Z_1,Z_2)=\Gamma_{s,u,t}(Z_1,Z\oslash Z_1),\qquad (Z_1,Z_2)\in\Phi_u(Z).$$

In particular, $\Phi_u(Z)\neq\emptyset$.

(c) If $(A_i)_i\subseteq\mathcal{F}_s$ is a countable partition of $\Omega$, $Z_i\in\mathcal{Z}_{s,t}$ and $(Z^1_i,Z^2_i)\in\Phi_u(Z_i)$, then $\sum_i(Z^1_i,Z^2_i)1_{A_i}\in\Phi_u\bigl(\sum_i Z_i1_{A_i}\bigr)$ and $\Gamma_{s,u,t}$ is local with respect to such pastings:

$$\Gamma_{s,u,t}\Bigl(\sum_i 1_{A_i}(Z^1_i,Z^2_i)\Bigr)=\sum_i 1_{A_i}\Gamma_{s,u,t}(Z^1_i,Z^2_i).$$

*Proof.* **(a).** We have $Z_u=\mathbb{E}[Z_1Z_2\mid\mathcal{F}_u]=Z_1\mathbb{E}[Z_2\mid\mathcal{F}_u]\le Z_1$.

**(b).** Since $\mathbb{E}[Z1_{\{Z_u=0\}}]=\mathbb{E}[Z_u1_{\{Z_u=0\}}]=0$ and $Z\ge 0$, we have $Z=0$ a.s. on $\{Z_u=0\}\supseteq\{Z_1=0\}$, whence $Z=Z_1\cdot(Z\oslash Z_1)$. Moreover, $\mathbb{E}[Z\oslash Z_1\mid\mathcal{F}_u]=Z_u/Z_1\le 1$ on $\{Z_1>0\}$ and $=1$ on $\{Z_1=0\}$, so that $Z\oslash Z_1\in\mathcal{Z}_{u,t}$. If $(Z_1,Z_2)\in\Phi_u(Z)$, then $Z_2=Z\oslash Z_1$ on $\{Z_1>0\}\in\mathcal{F}_u$; by locality of $c_{u,t}$ (immediate from (3.1)) and the convention $0\cdot(+\infty)=0$, $Z_1c_{u,t}(Z_2)=Z_1c_{u,t}(Z\oslash Z_1)$.

**(c).** This follows from Lemma 3.2 (b), applied to $\mathcal{Z}_{s,u}$ and $\mathcal{Z}_{u,t}$ (note $\mathcal{F}_s\subseteq\mathcal{F}_u$), and from the locality of $c_{s,u}$ and $c_{u,t}$. $\square$

By Lemma 3.7, the only free variable in a factorization is the intermediate density $Z_1\ge Z_u$; on $\{Z_u>0\}$ it is determined by the $\mathcal{F}_u$-measurable factor $\mathbb{E}[Z_2\mid\mathcal{F}_u]=Z_u/Z_1\in(0,1]$, which is the part of the discount allocated to $[u,t]$.

**Definition 3.8.** The penalty $c$ satisfies the **infimal cocycle property** if $c_{s,t}=\gamma_{s,u,t}$ for all $0\le s\le u\le t$, namely

$$c_{s,t}(Z)=\operatorname*{ess\,inf}_{(Z_1,Z_2)\in\Phi_u(Z)}\Bigl\{c_{s,u}(Z_1)+\mathbb{E}\bigl[Z_1c_{u,t}(Z_2)\mid\mathcal{F}_s\bigr]\Bigr\},\qquad Z\in\mathcal{Z}_{s,t}. \tag{IC}$$

**Remark 3.9** (The restriction factorization). Every $Z\in\mathcal{Z}_{s,t}$ admits the **restriction factorization** $(Z_u,Z\oslash Z_u)\in\Phi_u(Z)$, which allocates the whole discount to $[s,u]$. If $\rho_{u,t}$ is cash-additive, this is the only relevant one, since discounting on $[u,t]$ has infinite cost: $\rho_{u,t}(k)=-k$ and (3.1) give $c_{u,t}(Z_2)\ge k(1-\mathbb{E}[Z_2\mid\mathcal{F}_u])$ for all $k\in L^\infty(\mathcal{F}_u)$, hence $c_{u,t}(Z_2)=+\infty$ on $\{\mathbb{E}[Z_2\mid\mathcal{F}_u]<1\}$, which, by Lemma 3.7, contains the set $\{Z_1>Z_u\}$ where a factorization differs from the restriction one. Hence (IC) reduces to $c_{s,t}(Z)=c_{s,u}(Z_u)+\mathbb{E}[Z_uc_{u,t}(Z\oslash Z_u)\mid\mathcal{F}_s]$, which, for $Z=dQ/d\mathbb{P}$ with $Q\in\mathcal{Q}^{ac}_{s,t}$ (Remark 3.3), is the classical cocycle property $c_{s,t}(Q)=c_{s,u}(Q)+\mathbb{E}_Q[c_{u,t}(Q)\mid\mathcal{F}_s]$; see [Bio08; Bio09].

In the cash-subadditive case the restriction is in general not optimal. For instance, for $r>0$ the discounted expectation $\rho_{s,t}(X):=-e^{-r(t-s)}\mathbb{E}[X\mid\mathcal{F}_s]$ is a local, convex, cash-subadditive, normalized and time-consistent risk measure on $L^\infty$, continuous from above and from below, but not cash-additive. Since $\rho_{s,t}$ is linear, (3.1) gives $c_{s,t}(e^{-r(t-s)})=0$ and $c_{s,t}(Z)=+\infty$ on $\{\mathbb{P}(Z\neq e^{-r(t-s)}\mid\mathcal{F}_s)>0\}$: only the deterministic discount is admissible. For $Z:=e^{-r(t-s)}$ and $s<u<t$, the restriction puts the whole discount on $[s,u]$ and gives $\Gamma_{s,u,t}(Z_u,Z\oslash Z_u)=+\infty$, whereas splitting it as $(e^{-r(u-s)},e^{-r(t-u)})$ gives $\Gamma_{s,u,t}=0=c_{s,t}(Z)$. Thus the infimum in (IC) is genuinely an optimization over factorizations.

### 3.3. Main result on $L^\infty$

**Theorem 3.10.** Let $\rho$ be a local, convex, cash-subadditive and normalized risk measure on $L^\infty$.

(a) If $\rho$ is time-consistent, then $c$ satisfies the **sub-cocycle inequality**: for $0\le s\le u\le t$,

$$c_{s,t}(Z_1Z_2)\le c_{s,u}(Z_1)+\mathbb{E}\bigl[Z_1c_{u,t}(Z_2)\mid\mathcal{F}_s\bigr],\qquad Z_1\in\mathcal{Z}_{s,u},\ Z_2\in\mathcal{Z}_{u,t}. \tag{3.6}$$

(b) If $\rho$ is continuous from above and $c$ satisfies (IC), then $\rho$ is time-consistent.

(c) If $\rho$ is continuous from below, then $\rho$ is time-consistent if and only if $c$ satisfies (IC). In this case, the essential infimum in (IC) is attained.

*Proof.* **(a).** Let $0\le s\le u\le t$, $Z_1\in\mathcal{Z}_{s,u}$, $Z_2\in\mathcal{Z}_{u,t}$ and $X\in L^\infty(\mathcal{F}_t)$. By time-consistency and (3.1) for $c_{s,u}$ at $-\rho_{u,t}(X)\in L^\infty(\mathcal{F}_u)$,

$$\rho_{s,t}(X)=\rho_{s,u}\bigl(-\rho_{u,t}(X)\bigr)\ge\mathbb{E}\bigl[Z_1\rho_{u,t}(X)\mid\mathcal{F}_s\bigr]-c_{s,u}(Z_1).$$

Since $\mathbb{E}[-Z_1Z_2X\mid\mathcal{F}_s]=\mathbb{E}\bigl[Z_1\mathbb{E}[-Z_2X\mid\mathcal{F}_u]\mid\mathcal{F}_s\bigr]$, adding this identity to the previous inequality yields

$$\mathbb{E}[-Z_1Z_2X\mid\mathcal{F}_s]-\rho_{s,t}(X)\le c_{s,u}(Z_1)+\mathbb{E}\Bigl[Z_1\bigl(\mathbb{E}[-Z_2X\mid\mathcal{F}_u]-\rho_{u,t}(X)\bigr)\mid\mathcal{F}_s\Bigr]\le c_{s,u}(Z_1)+\mathbb{E}\bigl[Z_1c_{u,t}(Z_2)\mid\mathcal{F}_s\bigr],$$

where the second inequality follows from $Z_1\ge 0$ and (3.1) for $c_{u,t}$ (with the convention $0\cdot(+\infty)=0$). Taking the essential supremum over $X$ gives (3.6).

**(b).** Assume that $\rho$ is continuous from above. We first show that, for all $0\le s\le u\le t$ and $X\in L^\infty(\mathcal{F}_t)$,

$$\rho_{s,u}\bigl(-\rho_{u,t}(X)\bigr)=\operatorname*{ess\,sup}_{Z\in\mathcal{Z}_{s,t}}\Bigl\{\mathbb{E}[-ZX\mid\mathcal{F}_s]-\gamma_{s,u,t}(Z)\Bigr\}. \tag{3.7}$$

Fix $Z_1\in\mathcal{Z}_{s,u}$. By Proposition 3.4 (c) at $(u,t)$, there are $Z^n_2\in\mathcal{Z}_{u,t}$ such that $Y_n:=\mathbb{E}[-Z^n_2X\mid\mathcal{F}_u]-c_{u,t}(Z^n_2)$ increases to $\rho_{u,t}(X)$ and $Y_n\ge-\|X\|_{L^\infty}-1$. By monotone convergence, since $Z_1\ge 0$ and $\mathbb{E}[Z_1\mathbb{E}[-Z_2X\mid\mathcal{F}_u]\mid\mathcal{F}_s]=\mathbb{E}[-Z_1Z_2X\mid\mathcal{F}_s]$,

$$\mathbb{E}\bigl[Z_1\rho_{u,t}(X)\mid\mathcal{F}_s\bigr]=\operatorname*{ess\,sup}_{Z_2\in\mathcal{Z}_{u,t}}\Bigl\{\mathbb{E}[-Z_1Z_2X\mid\mathcal{F}_s]-\mathbb{E}\bigl[Z_1c_{u,t}(Z_2)\mid\mathcal{F}_s\bigr]\Bigr\},$$

where "$\ge$" holds because $\mathbb{E}[-Z_2X\mid\mathcal{F}_u]-c_{u,t}(Z_2)\le\rho_{u,t}(X)$ for each $Z_2$. Plugging this into (3.2) for $\rho_{s,u}$ at $-\rho_{u,t}(X)\in L^\infty(\mathcal{F}_u)$ gives

$$\rho_{s,u}\bigl(-\rho_{u,t}(X)\bigr)=\operatorname*{ess\,sup}_{(Z_1,Z_2)\in\mathcal{Z}_{s,u}\times\mathcal{Z}_{u,t}}\Bigl\{\mathbb{E}[-Z_1Z_2X\mid\mathcal{F}_s]-\Gamma_{s,u,t}(Z_1,Z_2)\Bigr\}.$$

By Lemmas 3.2 (c) and 3.7 (b), the products $Z_1Z_2$ range over all of $\mathcal{Z}_{s,t}$ and, for fixed $Z$, the pairs with $Z_1Z_2=Z$ form $\Phi_u(Z)\neq\emptyset$. Grouping the pairs according to $Z=Z_1Z_2$ gives (3.7).

Under (IC), $\gamma_{s,u,t}=c_{s,t}$, so (3.7) and (3.2) for $\rho_{s,t}$ give $\rho_{s,u}(-\rho_{u,t}(X))=\rho_{s,t}(X)$, i.e., $\rho$ is time-consistent.

**(c).** Since continuity from below implies continuity from above (Section 2), (b) applies; hence it suffices to show that time-consistency implies (IC) and that the essential infimum is attained. Assume that $\rho$ is time-consistent and continuous from below, fix $0\le s\le u\le t$ and $Z\in\mathcal{Z}_{s,t}$. By (a), $c_{s,t}(Z)\le\gamma_{s,u,t}(Z)$, so it suffices to find $(Z^*_1,Z^*_2)\in\Phi_u(Z)$ with

$$\Gamma_{s,u,t}(Z^*_1,Z^*_2)\le c_{s,t}(Z)\quad\mathbb{P}\text{-a.s.} \tag{3.8}$$

*Step 1: reduction to $C:=\mathbb{E}[c_{s,t}(Z)]<\infty$.* It suffices to prove (3.8) for every $Z\in\mathcal{Z}_{s,t}$ with $\mathbb{E}[c_{s,t}(Z)]<\infty$. Indeed, let $Z\in\mathcal{Z}_{s,t}$ be arbitrary. By (3.3) with $X=0$, there is $Z_0\in\mathcal{Z}_{s,t}$ with $\mathbb{E}[c_{s,t}(Z_0)]\le 1$. For $k\in\mathbb{N}$ let $A_k:=\{c_{s,t}(Z)\le k\}\in\mathcal{F}_s$, $A_0:=\emptyset$, and $Z_k:=1_{A_k}Z+1_{A^c_k}Z_0$, so that $\mathbb{E}[c_{s,t}(Z_k)]\le k+1$ by locality and $c_{s,t}(Z_k)=c_{s,t}(Z)$ on $A_k$. By the reduced claim applied to $Z_k$, there is $(Z^{1*}_k,Z^{2*}_k)\in\Phi_u(Z_k)$ with $\Gamma_{s,u,t}(Z^{1*}_k,Z^{2*}_k)\le c_{s,t}(Z_k)$. By Lemma 3.7 (c),

$$(Z^*_1,Z^*_2):=\sum_{k=1}^\infty(Z^{1*}_k,Z^{2*}_k)1_{A_k\setminus A_{k-1}}+(Z_u,Z\oslash Z_u)1_{\{c_{s,t}(Z)=+\infty\}}\in\Phi_u(Z)$$

and satisfies (3.8).

*Step 2: a saddle function.* For $X\in L^\infty(\mathcal{F}_t)$ and $Z_1\in\mathcal{Z}_{s,u}$ let

$$f(X,Z_1):=\mathbb{E}[-ZX]-\mathbb{E}\bigl[Z_1\rho_{u,t}(X)\bigr]+\mathbb{E}[c_{s,u}(Z_1)]\in(-\infty,+\infty].$$

By (3.4) for $c_{s,t}$, by time-consistency, and by (3.3) for $\rho_{s,u}$ at $-\rho_{u,t}(X)$,

$$C=\sup_{X\in L^\infty(\mathcal{F}_t)}\Bigl\{\mathbb{E}[-ZX]-\mathbb{E}\bigl[\rho_{s,u}\bigl(-\rho_{u,t}(X)\bigr)\bigr]\Bigr\}=\sup_{X\in L^\infty(\mathcal{F}_t)}\inf_{Z_1\in\mathcal{Z}_{s,u}}f(X,Z_1). \tag{3.9}$$

*Step 3: the inner supremum.* We claim that, for $Z_1\in\mathcal{Z}_{s,u}$,

$$\sup_{X\in L^\infty(\mathcal{F}_t)}f(X,Z_1)=\begin{cases}\mathbb{E}\bigl[\Gamma_{s,u,t}(Z_1,Z\oslash Z_1)\bigr], & \text{if } Z_1\ge Z_u,\\ +\infty, & \text{otherwise}.\end{cases} \tag{3.10}$$

If $Z_1\ge Z_u$, set $Z_2:=Z\oslash Z_1$, so that $Z=Z_1Z_2$ and

$$f(X,Z_1)=\mathbb{E}\Bigl[Z_1\bigl(\mathbb{E}[-Z_2X\mid\mathcal{F}_u]-\rho_{u,t}(X)\bigr)\Bigr]+\mathbb{E}[c_{s,u}(Z_1)].$$

By Proposition 3.4 (c) at $(u,t)$, there are $X_n\in L^\infty(\mathcal{F}_t)$ such that the bracket is nonnegative and increases to $c_{u,t}(Z_2)$, its upper bound by (3.1); monotone convergence gives the first case.

Otherwise, $B:=\{Z_1<Z_u\}\in\mathcal{F}_u$ has positive probability. For $\lambda>0$, locality, normalization and cash-subadditivity give $\rho_{u,t}(-\lambda1_B)=1_B\rho_{u,t}(-\lambda)\le\lambda1_B$; since $B\in\mathcal{F}_u$, $\mathbb{E}[Z1_B]=\mathbb{E}[Z_u1_B]$, so that

$$f(-\lambda1_B,Z_1)\ge\lambda\,\mathbb{E}\bigl[(Z_u-Z_1)1_B\bigr]+\mathbb{E}[c_{s,u}(Z_1)]\xrightarrow[\lambda\to\infty]{}+\infty.$$

*Step 4: minimax on balls.* For $r>0$ let $B_r:=\{X\in L^\infty(\mathcal{F}_t):\|X\|_{L^\infty}\le r\}$. For $X\in B_r$, $|\rho_{u,t}(X)|\le r$ by (2.1) and $\mathbb{E}[Z_1]\le 1$ give $f(X,Z_1)\ge\mathbb{E}[-ZX]-r+\mathbb{E}[c_{s,u}(Z_1)]$. By (3.3) with $X=0$ there is $Z^1_0\in\mathcal{Z}_{s,u}$ with $\mathbb{E}[c_{s,u}(Z^1_0)]\le 1$, and $f(X,Z^1_0)\le\mathbb{E}[-ZX]+r+1$. Hence $f(X,Z_1)\le f(X,Z^1_0)$ implies $\mathbb{E}[c_{s,u}(Z_1)]-r\le r+1$, i.e., $Z_1\in K^{2r+1}_{s,u}$. Since also $Z^1_0\in K^{2r+1}_{s,u}$, every $Z_1\notin K^{2r+1}_{s,u}$ satisfies $f(X,Z_1)>f(X,Z^1_0)\ge\inf_{K^{2r+1}_{s,u}}f(X,\cdot)$, so that

$$\inf_{Z_1\in\mathcal{Z}_{s,u}}f(X,Z_1)=\inf_{Z_1\in K^{2r+1}_{s,u}}f(X,Z_1),\qquad X\in B_r.$$

On $K^{2r+1}_{s,u}\times B_r$, $f$ is real-valued and concave in $X$, since $\rho_{u,t}$ is convex and $Z_1\ge 0$. It is convex and $\sigma(L^1,L^\infty)$-lower semicontinuous in $Z_1$, by Lemma 3.5 and since $\rho_{u,t}(X)\in L^\infty(\mathcal{F}_u)$. Since $K^{2r+1}_{s,u}$ is compact by Lemma 3.5, Fan's minimax theorem [Fan53, Theorem 2] yields, with $H_r(Z_1):=\sup_{X\in B_r}f(X,Z_1)$,

$$\sup_{X\in B_r}\inf_{Z_1\in\mathcal{Z}_{s,u}}f(X,Z_1)=\min_{Z_1\in K^{2r+1}_{s,u}}H_r(Z_1)\ge h(r):=\inf_{Z_1\in\mathcal{Z}_{s,u}}H_r(Z_1).$$

By (3.9), the left-hand side is at most $C$; hence $h(r)\le C$ for all $r>0$.

*Step 5: letting $r\to\infty$.* Since $\rho_{u,t}(0)=0$, $H_r(Z_1)\ge f(0,Z_1)=\mathbb{E}[c_{s,u}(Z_1)]$, so that $\{H_r\le C+1\}\subseteq K^{C+1}_{s,u}$. $H_r$ is lower semicontinuous (a supremum of such maps) and $K^{C+1}_{s,u}$ is compact, so $h(r)$ is attained at some $Z^1_r\in K^{C+1}_{s,u}$. By the Eberlein–Šmulian theorem (see [FS16, Theorem A.69]) there are $r_j\uparrow\infty$ and $Z^*_1\in K^{C+1}_{s,u}$ with $Z^1_{r_j}\to Z^*_1$ in $\sigma(L^1,L^\infty)$. Since $H_r$ is nondecreasing in $r$, for fixed $r$ and $r_j\ge r$ we have $H_r(Z^1_{r_j})\le H_{r_j}(Z^1_{r_j})=h(r_j)\le C$, and lower semicontinuity gives $H_r(Z^*_1)\le C$. Taking the supremum over $r$, since $\bigcup_r B_r=L^\infty(\mathcal{F}_t)$, and using (3.10), we get $Z^*_1\ge Z_u$ and, with $Z^*_2:=Z\oslash Z^*_1$,

$$\mathbb{E}\bigl[\Gamma_{s,u,t}(Z^*_1,Z^*_2)\bigr]=\sup_{X\in L^\infty(\mathcal{F}_t)}f(X,Z^*_1)\le C=\mathbb{E}[c_{s,t}(Z)].$$

*Step 6: conclusion.* By Lemma 3.7 (b), $(Z^*_1,Z^*_2)\in\Phi_u(Z)$, and by (3.6), $c_{s,t}(Z)\le\Gamma_{s,u,t}(Z^*_1,Z^*_2)$ a.s. By Step 5 and $C<\infty$, $\mathbb{E}[\Gamma_{s,u,t}(Z^*_1,Z^*_2)-c_{s,t}(Z)]\le 0$, hence $\Gamma_{s,u,t}(Z^*_1,Z^*_2)=c_{s,t}(Z)$ a.s. In particular, (3.8) holds (with equality). $\square$

**Remark 3.11** (Relation with [MR15; MR19]). A family of pairs $(D_{s,t},Q)$ as in Remark 3.3 prescribes a factorization. Indeed, let $L_v:=\mathbb{E}[dQ/d\mathbb{P}\mid\mathcal{F}_v]$ and $L_{v,w}:=L_w/L_v$; by Bayes' formula, the stability assumption (QDa) of [MR19] with $Q_1=Q_2=Q$ and $D_1=D_2=D$ requires $Z:=D_{s,t}L_{s,t}$ to factorize as $Z=Z_1Z_2$, with $Z_1:=D_{s,u}L_{s,u}$ and $Z_2:=D_{u,t}L_{u,t}$. Along this factorization, their generalized cocycle condition (Cc) for the minimal penalty reads $c_{s,t}(Z)=\Gamma_{s,u,t}(Z_1,Z_2)$, and [MR19, Theorem 1] shows that, together with the other assumptions of that theorem, it implies time-consistency. In discrete time and under continuity from below, [MR19, Theorem 2] shows that a one-step version of (Cc), with $u=s+1$ and horizon $t=T$, holds along a fixed factorization if $\bigl(\rho_{s,t}(\cdot+X_s)+X_s\bigr)_{s\le t}$ is time-consistent for every adapted $(X_s)_{0\le s\le t}$, a property that is strictly stronger than time-consistency. Theorem 3.10 provides the converse under time-consistency alone, with the prescribed factorization replaced by an optimal one. By Remark 3.9, (Cc) along a fixed factorization, such as the restriction one, may fail for a time-consistent $\rho$; e.g., the discounted expectation is time-consistent but does not satisfy the stronger property above.

### 3.4. The case $p<\infty$

Throughout this subsection, let $p\in[1,+\infty)$. Unlike in Sections 3.1–3.3, no continuity is assumed: the automatic continuity of finite convex monotone functionals on Banach lattices (see [RS06; BF09]) yields the Lebesgue property of $\rho$, hence continuity from above and from below, for free (Lemma 3.12 (a)). As a consequence, the restriction of $\rho$ to bounded positions satisfies the assumptions of Sections 3.1–3.3. This is how the results on $L^\infty$ are transferred to $L^p$.

**Lemma 3.12.** For all $0\le s\le t$:

(a) $\bullet$ $L^p(\mathcal{F}_t)\ni X\mapsto\mathbb{E}[1_A\rho_{s,t}(X)]$ is norm-continuous for every $A\in\mathcal{F}_s$;

$\bullet$ $\rho$ has the **Lebesgue property**: $X_n\to X$ $\mathbb{P}$-a.s. and $|X_n|\le U\in L^p(\mathcal{F}_t)$ imply $\rho_{s,t}(X_n)\to\rho_{s,t}(X)$ $\mathbb{P}$-a.s.

(b) The restriction $\tilde\rho$ of $\rho$ to $L^\infty$ is a local, convex, cash-subadditive and normalized risk measure on $L^\infty$, continuous from above and from below.

*Proof.* Fix $0\le s\le t$.

**(a).** *Norm continuity.* Let $A\in\mathcal{F}_s$ and $\phi_A(X):=\mathbb{E}[1_A\rho_{s,t}(X)]$, $X\in L^p(\mathcal{F}_t)$. Since $\rho_{s,t}(X)\in L^p(\mathcal{F}_s)\subseteq L^1(\mathcal{F}_s)$, $\phi_A$ is real-valued; since $\rho_{s,t}$ is convex and monotone and $1_A\ge 0$, $\phi_A$ is convex and nonincreasing. Hence $\phi_A$ is norm-continuous on the Banach lattice $L^p(\mathcal{F}_t)$ by [RS06, Proposition 3.1], an extension of the Namioka–Klee theorem; see also [BF09].

*Lebesgue property.* Let first $X_n,X\in L^p(\mathcal{F}_t)$ with $X_n\downarrow X$ $\mathbb{P}$-a.s. (the case $X_n\uparrow X$ is symmetric). Since $|X_n-X|\le|X_1-X|\in L^p$ and $p<\infty$, $X_n\to X$ in $L^p$ by dominated convergence. By monotonicity, $\rho_{s,t}(X_n)$ is nondecreasing and bounded above by $\rho_{s,t}(X)$, so it converges $\mathbb{P}$-a.s. to some $R$ with $\rho_{s,t}(X_1)\le R\le\rho_{s,t}(X)$; in particular, $R$ is integrable. By monotone convergence and the continuity of $\phi_\Omega$, $\mathbb{E}[R]=\lim_n\mathbb{E}[\rho_{s,t}(X_n)]=\mathbb{E}[\rho_{s,t}(X)]$. Since $\rho_{s,t}(X)-R\ge 0$ has zero expectation, $R=\rho_{s,t}(X)$ $\mathbb{P}$-a.s.

Let now $X_n\to X$ $\mathbb{P}$-a.s. with $|X_n|\le U\in L^p(\mathcal{F}_t)$, and set $I_n:=\inf_{k\ge n}X_k$ and $S_n:=\sup_{k\ge n}X_k$. Then $|I_n|,|S_n|,|X|\le U$, so that $I_n,S_n,X\in L^p(\mathcal{F}_t)$, and $I_n\uparrow X$, $S_n\downarrow X$ $\mathbb{P}$-a.s. By monotonicity, $\rho_{s,t}(S_n)\le\rho_{s,t}(X_n)\le\rho_{s,t}(I_n)$, and both bounds converge to $\rho_{s,t}(X)$ $\mathbb{P}$-a.s. by the monotone case. Hence $\rho_{s,t}(X_n)\to\rho_{s,t}(X)$ $\mathbb{P}$-a.s. Continuity from above and from below are the special cases $X_n\downarrow X$ and $X_n\uparrow X$, with $U:=|X_1|+|X|$.

**(b).** By (2.1), $\rho_{s,t}(X)\in L^\infty(\mathcal{F}_s)$ for $X\in L^\infty(\mathcal{F}_t)$, so that $\tilde\rho$ is a dynamic risk measure on $L^\infty$. Locality, convexity and normalization pass to the restriction, and so does cash-subadditivity, since $L^\infty_+(\mathcal{F}_s)\subseteq L^p_+(\mathcal{F}_s)$. If $X_n,X\in L^\infty(\mathcal{F}_t)$ and $X_n\downarrow X$ or $X_n\uparrow X$ $\mathbb{P}$-a.s., then $|X_n|\le|X_1|+|X|\in L^p(\mathcal{F}_t)$, so that the Lebesgue property in (a) gives continuity from above and from below of $\tilde\rho$. $\square$

We keep the dual variables $\mathcal{Z}_{s,t}\subseteq L^1(\mathcal{F}_t)$ of Section 3.1, and we define $c_{s,t}(Z)$ by (3.1), i.e., through bounded positions only. By Lemma 3.12 (b), $c$ is the minimal penalty of the restriction $\tilde\rho$ of $\rho$ to $L^\infty$, so that all the results of Sections 3.1–3.3 apply to $\tilde\rho$ and $c$. The next result shows that $c$ is also the minimal penalty of $\rho$ on the whole of $L^p$, so that the penalty does not depend on $p$.

**Proposition 3.13.** Let $0\le s\le t$. For all $Z\in\mathcal{Z}_{s,t}$ and $X\in L^p(\mathcal{F}_t)$, we have $\mathbb{E}[Z|X|\mid\mathcal{F}_s]<\infty$ on $\{c_{s,t}(Z)<\infty\}$, so that $\mathbb{E}[-ZX\mid\mathcal{F}_s]-c_{s,t}(Z)$ is well defined, with the convention that it equals $-\infty$ on $\{c_{s,t}(Z)=+\infty\}$. Moreover, the dual representation (3.2) holds for all $X\in L^p(\mathcal{F}_t)$, and $c_{s,t}$ is minimal.

Since Proposition 3.13 is not used in what follows, we defer its proof to Appendix A.

**Theorem 3.14.** Let $p\in[1,+\infty)$ and let $\rho$ be a local, convex, cash-subadditive and normalized risk measure on $L^p$.

(a) If $\rho$ is time-consistent, then $c$ satisfies the sub-cocycle inequality (3.6).

(b) $\rho$ is time-consistent if and only if $c$ satisfies (IC). In this case, the essential infimum in (IC) is attained.

*Proof.* Let $\tilde\rho$ be the restriction of $\rho$ to $L^\infty$, as in Lemma 3.12 (b). By the latter, $\tilde\rho$ is a local, convex, cash-subadditive and normalized risk measure on $L^\infty$, continuous from above and from below, so that all parts of Theorem 3.10 apply to $\tilde\rho$. Moreover, by (3.1), the penalty of $\tilde\rho$ is $c$.

We first show that $\rho$ is time-consistent if and only if $\tilde\rho$ is time-consistent. The forward implication holds because $\rho_{u,t}(X)\in L^\infty(\mathcal{F}_u)$ for $X\in L^\infty(\mathcal{F}_t)$ by (2.1). Conversely, assume that $\tilde\rho$ is time-consistent, let $0\le s\le u\le t$ and $X\in L^p(\mathcal{F}_t)$, and set $X_k:=(X\wedge k)\vee(-k)$, $k\in\mathbb{N}$. Then $X_k\in L^\infty(\mathcal{F}_t)$, so that $\rho_{s,t}(X_k)=\rho_{s,u}(-\rho_{u,t}(X_k))$ for every $k$. Since $X_k\to X$ $\mathbb{P}$-a.s. and $|X_k|\le|X|$, the Lebesgue property in Lemma 3.12 (a) gives $\rho_{s,t}(X_k)\to\rho_{s,t}(X)$ and $\rho_{u,t}(X_k)\to\rho_{u,t}(X)$ $\mathbb{P}$-a.s. Moreover, $-|X|\le X_k\le|X|$ and monotonicity give $\rho_{u,t}(|X|)\le\rho_{u,t}(X_k)\le\rho_{u,t}(-|X|)$, so that $|\rho_{u,t}(X_k)|\le|\rho_{u,t}(|X|)|+|\rho_{u,t}(-|X|)|\in L^p(\mathcal{F}_u)$. Hence, again by the Lebesgue property, now at $(s,u)$, $\rho_{s,u}(-\rho_{u,t}(X_k))\to\rho_{s,u}(-\rho_{u,t}(X))$ $\mathbb{P}$-a.s., and therefore $\rho_{s,t}(X)=\rho_{s,u}(-\rho_{u,t}(X))$.

Then, (a), (b) follow from Theorem 3.10 (a), (c) applied to $\tilde\rho$. $\square$

Remarks 3.9 and 3.11 remain valid on $L^p$, since, by Proposition 3.13, the minimal penalty of $\rho$ on $L^p$ is the penalty $c$ of its restriction to $L^\infty$.

---

## 4. Application to BSDEs and interest rate ambiguity

Backward stochastic differential equations (BSDEs) whose driver is nonincreasing in $y$ induce time-consistent cash-subadditive risk measures, which model ambiguity about interest rates [ER09, Section 7]. We show that their penalty is the value of a stochastic control problem, in which an ambiguous short rate is optimally scheduled over time, and that (IC) is its dynamic programming principle.

Throughout, $p=2$, $\mathbb{F}$ is the augmented filtration of a $d$-dimensional Brownian motion $W$, and $\mathcal{P}$ is the predictable $\sigma$-algebra on $\Omega\times[0,+\infty)$. Let $\mu>0$ and let $g:\Omega\times[0,+\infty)\times\mathbb{R}\times\mathbb{R}^d\to\mathbb{R}$ be $\mathcal{P}\otimes\mathcal{B}(\mathbb{R}\times\mathbb{R}^d)$-measurable, with $g(\cdot,0,0)=0$, and such that $(y,z)\mapsto g(\omega,v,y,z)$ is convex, nonincreasing in $y$, and $\mu$-Lipschitz. As usual, we suppress the dependence on $\omega$.

For $0\le s\le t$ and $X\in L^2(\mathcal{F}_t)$, let $\rho_{s,t}(X):=Y_s$, where $(Y,V)$ is the unique solution of

$$Y_v=-X+\int_v^t g(w,Y_w,V_w)\,dw-\int_v^t V_w\cdot dW_w,\qquad v\in[0,t],$$

with $Y$ continuous and adapted, $\mathbb{E}[\sup_{v\le t}|Y_v|^2]<\infty$, and $V$ predictable, $\mathbb{E}[\int_0^t|V_v|^2\,dv]<\infty$ [PP90, Theorem 3.1]; see also [EPQ97, Theorem 2.1].

Then $\rho$ is a local, convex, cash-subadditive and normalized risk measure on $L^2$, and it is time-consistent (see, e.g., [EPQ97; ER09]; [ER09, Proposition 7.3] treats bounded $X$, and its proof extends to $L^2$ by the comparison theorem [EPQ97, Theorem 2.2]). By Theorem 3.14, the minimal penalty $c$ of $\rho$ satisfies (IC), and the essential infimum is attained.

For $(\beta,q)\in\mathbb{R}\times\mathbb{R}^d$, let

$$G(v,\beta,q):=\sup_{(y,z)\in\mathbb{R}\times\mathbb{R}^d}\Bigl\{-\beta y+q\cdot z-g(v,y,z)\Bigr\}\in[0,+\infty],$$

which is $\mathcal{P}\otimes\mathcal{B}(\mathbb{R}\times\mathbb{R}^d)$-measurable, since the supremum can be taken over a countable dense set, and nonnegative, since $g(\cdot,0,0)=0$. Since $g$ is nonincreasing in $y$ and $\mu$-Lipschitz, $G(v,\beta,q)=+\infty$ unless $0\le\beta\le\mu$ and $|q|\le\mu$. Let $U$ be the set of predictable processes $(\beta,q):\Omega\times[0,+\infty)\to[0,\mu]\times\{x\in\mathbb{R}^d:|x|\le\mu\}$ and, for $(\beta,q)\in U$ and $0\le s\le t$, let

$$\Lambda^{\beta,q}_{s,t}:=\exp\Bigl(-\int_s^t\beta_v\,dv+\int_s^t q_v\cdot dW_v-\frac12\int_s^t|q_v|^2\,dv\Bigr),$$

$$c^{\beta,q}_{s,t}:=\mathbb{E}\Bigl[\int_s^t\Lambda^{\beta,q}_{s,v}G(v,\beta_v,q_v)\,dv\ \Big|\ \mathcal{F}_s\Bigr]\in L^0\bigl(\mathcal{F}_s;[0,+\infty]\bigr).$$

Here $\beta$ is a scenario for the short rate, $q$ is the Girsanov kernel of a scenario for the model, and $G$ penalizes the scenarios according to their plausibility. Since $q$ is bounded, Novikov's criterion gives $\mathbb{E}[\Lambda^{0,q}_{s,t}\mid\mathcal{F}_s]=1$, so that $\Lambda^{\beta,q}_{s,t}\in\mathcal{Z}_{s,t}$ is the conditional density of the probability measure with Girsanov kernel $q$, discounted at the short rate $\beta$.

For $(\beta,q)\in U$ and $X\in L^2(\mathcal{F}_t)$, Itô's formula for $\Lambda^{\beta,q}_{s,\cdot}Y$ on $[s,t]$ gives

$$\rho_{s,t}(X)=\mathbb{E}\Bigl[-\Lambda^{\beta,q}_{s,t}X+\int_s^t\Lambda^{\beta,q}_{s,v}\bigl(g(v,Y_v,V_v)+\beta_vY_v-q_v\cdot V_v\bigr)dv\ \Big|\ \mathcal{F}_s\Bigr],$$

and $g(v,Y_v,V_v)+\beta_vY_v-q_v\cdot V_v\ge-G(v,\beta_v,q_v)$ by definition of $G$, with equality for a predictable selection of maximizers [EPQ97, Proposition 3.4]. Hence, for all $X\in L^2(\mathcal{F}_t)$,

$$\rho_{s,t}(X)=\operatorname*{ess\,max}_{(\beta,q)\in U}\Bigl\{\mathbb{E}\bigl[-\Lambda^{\beta,q}_{s,t}X\mid\mathcal{F}_s\bigr]-c^{\beta,q}_{s,t}\Bigr\}; \tag{4.1}$$

see also [ER09, Theorem 7.5] for bounded positions. Since $\Lambda^{\beta,q}_{s,v}=\Lambda^{\beta,q}_{s,u}\Lambda^{\beta,q}_{u,v}$ for $s\le u\le v$, the tower property gives

$$c^{\beta,q}_{s,t}=c^{\beta,q}_{s,u}+\mathbb{E}\bigl[\Lambda^{\beta,q}_{s,u}c^{\beta,q}_{u,t}\mid\mathcal{F}_s\bigr],\qquad 0\le s\le u\le t. \tag{4.2}$$

As a function of the scenario $(\beta,q)$, the penalty thus satisfies a cocycle property along the factorization $(\Lambda^{\beta,q}_{s,u},\Lambda^{\beta,q}_{u,t})$; see [DKRT16, Remark 4.1], and compare with (Cc) in Remark 3.11. However, a density $Z\in\mathcal{Z}_{s,t}$ does not determine the scenario: its discount can be accrued along many rate paths $\beta$, which lead to different intermediate values $\Lambda^{\beta,q}_{s,u}$. The minimal penalty selects the cheapest one.

**Proposition 4.1.** Let $0\le s\le u\le t$ and $Z\in\mathcal{Z}_{s,t}$ with $c_{s,t}(Z)<\infty$ $\mathbb{P}$-a.s.

(a) $c_{s,t}(Z)=\operatorname*{ess\,min}\bigl\{c^{\beta,q}_{s,t}:(\beta,q)\in U,\ \Lambda^{\beta,q}_{s,t}=Z\bigr\}$, $\mathbb{P}$-a.s.

(b) If $(\beta^*,q^*)$ attains the minimum in (a) and $\Lambda^*:=\Lambda^{\beta^*,q^*}$, then $(\Lambda^*_{s,u},\Lambda^*_{u,t})\in\Phi_u(Z)$ attains the essential infimum in (IC), and $c_{s,u}(\Lambda^*_{s,u})=c^{\beta^*,q^*}_{s,u}$, $c_{u,t}(\Lambda^*_{u,t})=c^{\beta^*,q^*}_{u,t}$.

The proof is given in Appendix B.

**Remark 4.2.** By Proposition 4.1, $c_{s,t}(Z)$ is the value of a stochastic control problem (for $s=0$, cf. [DKRT16, Remark 3.9]), in which the discounted density $\Lambda^{\beta,q}_{s,\cdot}$ is driven from $1$ at time $s$ to $Z$ at time $t$ at minimal expected cost. Fixing the state $Z_1=\Lambda^{\beta,q}_{s,u}$ at the intermediate date splits this problem into two problems on $[s,u]$ and $[u,t]$, with values $c_{s,u}(Z_1)$ and $\mathbb{E}[Z_1c_{u,t}(Z_2)\mid\mathcal{F}_s]$, $Z_2=Z/Z_1$, and (IC) is the dynamic programming principle.

The relation between time-consistency and Bellman's principle is well known on the primal side, where time-consistency of $\rho$ itself is read as a dynamic programming principle [ADE+07; FP06; BCP17]. To our knowledge, the corresponding dual statement, with the penalty as the value function and the factorizations as intermediate states, has not been made explicit.

**Remark 4.3.** If $g$ does not depend on $y$, then $\rho$ is cash-additive, $G(v,\beta,q)=+\infty$ for $\beta\neq 0$, the kernel $q$ is determined by $Z=\Lambda^{0,q}_{s,t}$, and Proposition 4.1 (a) reduces to the representation

$$c_{s,t}(Z)=\mathbb{E}\Bigl[Z\int_s^t G(v,0,q_v)\,dv\ \Big|\ \mathcal{F}_s\Bigr]$$

of [DPR10, Theorem 3.2 (i)], with no minimization.

**Example 4.4** (Ambiguous interest rates). The basic model of interest rate ambiguity in [ER09] is that of a regulator who only knows that the short rate lies in a corridor $[\underline r,\overline R]$, e.g., between a deposit and a lending rate, and who evaluates positions under the worst rate. We show that, in this case, (IC) states that the admissible scenarios can be switched at any intermediate date, and that the restriction factorization is not optimal as soon as $\underline r>0$.

Let $0\le\underline r\le\overline R$, $\nu\ge 0$ and $g(v,y,z):=\overline Ry^--\underline ry^++\nu|z|$, which is $\mu$-Lipschitz with $\mu:=\overline R\vee\nu$ and, for $\nu=0$, is the driver of [ER09, Example 7.2]; the term $\nu|z|$ adds ambiguity about the model. Then $G(v,\beta,q)=0$ if $\underline r\le\beta\le\overline R$ and $|q|\le\nu$, and $G(v,\beta,q)=+\infty$ otherwise, so that $\rho_{s,t}(X)=\operatorname*{ess\,max}_{Z\in\mathcal{D}_{s,t}}\mathbb{E}[-ZX\mid\mathcal{F}_s]$ is the worst-case discounted expected loss over

$$\mathcal{D}_{s,t}:=\Bigl\{\Lambda^{\beta,q}_{s,t}:(\beta,q):\Omega\times[0,+\infty)\to\mathbb{R}\times\mathbb{R}^d\ \text{predictable},\ \underline r\le\beta\le\overline R,\ |q|\le\nu\Bigr\},$$

i.e., over the short rates in the corridor $[\underline r,\overline R]$ and the models with kernel bounded by $\nu$. By (4.1) and Proposition 4.1, $c_{s,t}(Z)=0$ for $Z\in\mathcal{D}_{s,t}$ and $\mathbb{E}[c_{s,t}(Z)]=+\infty$ otherwise, and (IC) reduces to the stability under products

$$\mathcal{D}_{s,t}=\{Z_1Z_2:Z_1\in\mathcal{D}_{s,u},\ Z_2\in\mathcal{D}_{u,t}\}:$$

following an admissible scenario up to time $u$ and another one afterwards yields an admissible scenario. For $Z\in\mathcal{D}_{s,t}$, every factorization in $\mathcal{D}_{s,u}\times\mathcal{D}_{u,t}$ is optimal. If $\underline r>0$ and $u<t$, the restriction factorization is not: $\mathbb{E}[Z\oslash Z_u\mid\mathcal{F}_u]=1$, whereas $\mathbb{E}[Z_2\mid\mathcal{F}_u]\le e^{-\underline r(t-u)}<1$ for $Z_2\in\mathcal{D}_{u,t}$, so that $c_{u,t}(Z\oslash Z_u)=+\infty$.

**Example 4.5** (Penalized interest rates). In Example 4.4, all rates in the corridor are equally plausible. A smoother description of ambiguity, as in the multiplier and variational preferences of [HS01; MMR06], admits rates above a reference rate but penalizes them according to their distance from it. Then the penalty is not trivial, and (IC) is a genuine optimization, which we solve explicitly.

Let $\theta,R>0$ and $g(v,y,z):=\max_{0\le\beta\le R}\{-\beta y-\beta^2/(2\theta)\}$, which is $\mu$-Lipschitz with $\mu:=R$. Then $G(v,\beta,q)=\beta^2/(2\theta)$ if $0\le\beta\le R$ and $q=0$, and $G(v,\beta,q)=+\infty$ otherwise: the reference rate is $0$, rates up to $R$ are admitted, and $\theta$ measures the tolerance towards high rates. Fix $s<u<t$ and a discount factor $z\in L^\infty(\mathcal{F}_s)$ known at time $s$, with $0<z\le 1$. We compute $c_{s,t}(z)$ by Proposition 4.1 (a), i.e., by minimizing $c^{\beta,q}_{s,t}$ over the scenarios $(\beta,q)\in U$ with $\Lambda^{\beta,q}_{s,t}=z$.

Since $G=+\infty$ for $q\neq 0$, a scenario has finite cost only if $q=0$ on $[s,t]$; then $\Lambda_v:=\Lambda^{\beta,0}_{s,v}=\exp\bigl(-\int_s^v\beta_w\,dw\bigr)$ is absolutely continuous and nonincreasing in $v$, with $\Lambda_s=1$, $\Lambda_t=z$ and $\beta_v=-\Lambda'_v/\Lambda_v$. Then the running cost is

$$\Lambda_vG(v,\beta_v,0)=\Lambda_v\frac{\beta_v^2}{2\theta}=\frac{(\Lambda'_v)^2}{2\theta\Lambda_v}=\frac{2}{\theta}\bigl((\sqrt{\Lambda_v})'\bigr)^2,$$

so that

$$c^{\beta,0}_{s,t}=\frac{2}{\theta}\,\mathbb{E}\Bigl[\int_s^t\bigl((\sqrt{\Lambda_v})'\bigr)^2dv\ \Big|\ \mathcal{F}_s\Bigr].$$

Along each path, $\sqrt{\Lambda}$ goes from $1$ to $\sqrt z$, and the Cauchy–Schwarz inequality gives

$$\bigl(1-\sqrt z\bigr)^2=\Bigl(\int_s^t\bigl(\sqrt{\Lambda_v}\bigr)'dv\Bigr)^2\le(t-s)\int_s^t\bigl((\sqrt{\Lambda_v})'\bigr)^2dv,$$

with equality if and only if $(\sqrt{\Lambda_v})'$ is constant, i.e., $\sqrt{\Lambda_v}=\sqrt{\Lambda^*_v}:=1-a(v-s)$ with $a:=(1-\sqrt z)/(t-s)$. Hence $c^{\beta,0}_{s,t}\ge 2(1-\sqrt z)^2/(\theta(t-s))$, with equality if and only if $\Lambda=\Lambda^*$. The path $\Lambda^*$ corresponds to the rate $\beta^*_v=-(\Lambda^*_v)'/\Lambda^*_v=2a/(1-a(v-s))$, which is $\mathcal{F}_s$-measurable and nondecreasing in $v$, so that $0\le\beta^*_v\le\beta^*_t=2a/\sqrt z$. Hence $(\beta^*,0)\in U$ if and only if $2a/\sqrt z\le R$, i.e.,

$$z\ge\Bigl(1+\frac{R(t-s)}{2}\Bigr)^{-2},$$

which we assume from now on: the discount to be generated is not so large that the optimal rate exceeds the bound $R$. Then the minimum is attained at $(\beta^*,0)$.

By Proposition 4.1, it follows that

$$c_{s,t}(z)=\frac{2(1-\sqrt z)^2}{\theta(t-s)},\qquad \sqrt{Z_1}=\sqrt{\Lambda^*_u}=\frac{t-u}{t-s}+\frac{u-s}{t-s}\sqrt z,$$

where $(Z_1,z/Z_1)$ is the unique optimal factorization of $z$ at time $u$, since every optimal factorization is generated by a minimizing scenario, by Proposition 4.1 (a) and (4.2).

The optimal factorization describes how the total discount $z$ is split between the two periods: $Z_1=\Lambda^*_u$ is the discount accrued on $[s,u]$, and $z/Z_1$ the one accrued on $[u,t]$. Two allocations are natural candidates: the restriction factorization $Z_1=z$, which accrues the whole discount on $[s,u]$, and the constant-rate allocation $Z_1=z^{(u-s)/(t-s)}$, which accrues it proportionally to time. The optimal one is neither: if $z<1$, the weighted arithmetic–geometric mean inequality gives

$$z<z^{(u-s)/(t-s)}<\Lambda^*_u<1,$$

i.e., the optimal factorization accrues on $[s,u]$ less discount than both candidates, and postpones the rest to $[u,t]$.

---

## Appendix A. Proof of Proposition 3.13

*Proof of Proposition 3.13.* Fix $Z\in\mathcal{Z}_{s,t}$ and $X\in L^p(\mathcal{F}_t)$.

*Step 1: integrability.* We first show that, for all $U\in L^p_+(\mathcal{F}_t)$ and $\lambda>0$,

$$\mathbb{E}[ZU\mid\mathcal{F}_s]\le\frac1\lambda\Bigl(c_{s,t}(Z)+\rho_{s,t}(-\lambda U)\Bigr). \tag{A.1}$$

For $n\in\mathbb{N}$, $-\lambda(U\wedge n)\in L^\infty(\mathcal{F}_t)$ and $-\lambda(U\wedge n)\ge-\lambda U$, so that (3.1) and monotonicity give $\lambda\,\mathbb{E}[Z(U\wedge n)\mid\mathcal{F}_s]\le c_{s,t}(Z)+\rho_{s,t}(-\lambda(U\wedge n))\le c_{s,t}(Z)+\rho_{s,t}(-\lambda U)$. Monotone convergence gives (A.1), and the first claim follows with $U:=|X|$ and $\lambda:=1$, since $\rho_{s,t}(-|X|)$ is finite.

*Step 2: the inequality "$\ge$" in (3.2).* Write $h_{Z'}(X):=\mathbb{E}[-Z'X\mid\mathcal{F}_s]-c_{s,t}(Z')$ for $Z'\in\mathcal{Z}_{s,t}$, and $X_k:=(X\wedge k)\vee(-k)$, $k\in\mathbb{N}$. Since $X_k\in L^\infty(\mathcal{F}_t)$, (3.1) gives $h_Z(X_k)\le\rho_{s,t}(X_k)$. As $k\to\infty$, $\rho_{s,t}(X_k)\to\rho_{s,t}(X)$ by Lemma 3.12 (a). Moreover, $ZX_k\to ZX$ with $|ZX_k|\le Z|X|$, where $Z|X|$ need not be integrable; however, on each $B_n:=\{\mathbb{E}[Z|X|\mid\mathcal{F}_s]\le n\}\in\mathcal{F}_s$ the variable $1_{B_n}Z|X|$ is integrable, so that conditional dominated convergence gives $h_Z(X_k)\to h_Z(X)$ on $B_n$. Since $\bigcup_n B_n\supseteq\{c_{s,t}(Z)<\infty\}$ by Step 1, $h_Z(X_k)\to h_Z(X)$ on $\{c_{s,t}(Z)<\infty\}$, while $h_Z(X)=-\infty$ on its complement. Hence $h_Z(X)\le\rho_{s,t}(X)$, and, since $Z$ is arbitrary, $R(X):=\operatorname*{ess\,sup}_{Z'\in\mathcal{Z}_{s,t}}h_{Z'}(X)\le\rho_{s,t}(X)$.

*Step 3: the inequality "$\le$" in (3.2).* By Lemma 3.12 (b), Proposition 3.4 applies to $\tilde\rho$, and $c_{s,t}$ is the minimal penalty of $\tilde\rho_{s,t}$. Fix $k\in\mathbb{N}$. By Proposition 3.4 (c), there are $Z_n\in\mathcal{Z}_{s,t}$ with $-k-1\le h_{Z_n}(X_k)\uparrow\rho_{s,t}(X_k)$, so that, by monotone convergence, $\mathbb{E}[h_{Z_n}(X_k)]\to\mathbb{E}[\rho_{s,t}(X_k)]$. Choosing $Z_k:=Z_n$ for $n$ large enough, we obtain $\mathbb{E}[h_{Z_k}(X_k)]\ge\mathbb{E}[\rho_{s,t}(X_k)]-\frac1k$. Since $h_{Z_k}(X_k)\ge-k-1$, $c_{s,t}(Z_k)$ is finite and integrable, and since $Z_kX_k$ is integrable, the tower property gives

$$\mathbb{E}[-Z_kX_k]-\mathbb{E}[c_{s,t}(Z_k)]=\mathbb{E}[h_{Z_k}(X_k)]\ge\mathbb{E}[\rho_{s,t}(X_k)]-\frac1k. \tag{A.2}$$

We now bound $\mathbb{E}[c_{s,t}(Z_k)]$ uniformly in $k$. Taking expectations in (A.1) with $Z=Z_k$, $U=|X|$ and $\lambda=2$ gives

$$\mathbb{E}[Z_k|X|]\le\frac12\mathbb{E}[c_{s,t}(Z_k)]+\frac12\mathbb{E}[\rho_{s,t}(-2|X|)]. \tag{A.3}$$

Since $-Z_kX_k\le Z_k|X_k|\le Z_k|X|$ and, by monotonicity, $\rho_{s,t}(X_k)\ge\rho_{s,t}(|X|)$ (as $X_k\le|X|$), (A.2) and (A.3) yield

$$\mathbb{E}[c_{s,t}(Z_k)]\le\mathbb{E}[Z_k|X|]-\mathbb{E}[\rho_{s,t}(X_k)]+\frac1k\le\frac12\mathbb{E}[c_{s,t}(Z_k)]+\frac12\mathbb{E}[\rho_{s,t}(-2|X|)]-\mathbb{E}[\rho_{s,t}(|X|)]+1.$$

As $\mathbb{E}[c_{s,t}(Z_k)]<\infty$, rearranging yields

$$\mathbb{E}[c_{s,t}(Z_k)]\le\kappa:=\mathbb{E}[\rho_{s,t}(-2|X|)]-2\,\mathbb{E}[\rho_{s,t}(|X|)]+2,$$

where $\kappa<\infty$ because $\rho_{s,t}(-2|X|),\rho_{s,t}(|X|)\in L^p(\mathcal{F}_s)\subseteq L^1(\mathcal{F}_s)$. In particular, $Z_k|X|$ is integrable by (A.3).

We now pass from $X_k$ to $X$. Since $c_{s,t}(Z_k)<\infty$ $\mathbb{P}$-a.s. and $Z_kX,Z_kX_k$ are integrable,

$$h_{Z_k}(X)=h_{Z_k}(X_k)-\mathbb{E}[Z_k(X-X_k)\mid\mathcal{F}_s]\ge h_{Z_k}(X_k)-\mathbb{E}[Z_k|X-X_k|\mid\mathcal{F}_s].$$

Taking expectations and using (A.2), together with (A.1) with $Z=Z_k$ and $U:=|X-X_k|=(|X|-k)^+$, we obtain for every $\lambda>0$

$$\mathbb{E}[h_{Z_k}(X)]\ge\mathbb{E}[\rho_{s,t}(X_k)]-\frac1k-\frac1\lambda\Bigl(\kappa+\mathbb{E}\bigl[\rho_{s,t}\bigl(-\lambda(|X|-k)^+\bigr)\bigr]\Bigr).$$

As $k\to\infty$, $\mathbb{E}[\rho_{s,t}(X_k)]\to\mathbb{E}[\rho_{s,t}(X)]$ and $\mathbb{E}[\rho_{s,t}(-\lambda(|X|-k)^+)]\to 0$. Indeed, by the Lebesgue property in Lemma 3.12 (a), with $U:=|X|$ and $U:=\lambda|X|$, respectively, we have $\rho_{s,t}(X_k)\to\rho_{s,t}(X)$ and $\rho_{s,t}(-\lambda(|X|-k)^+)\to\rho_{s,t}(0)=0$ $\mathbb{P}$-a.s. Moreover, by monotonicity,

$$\rho_{s,t}(|X|)\le\rho_{s,t}(X_k)\le\rho_{s,t}(-|X|),\qquad 0=\rho_{s,t}(0)\le\rho_{s,t}\bigl(-\lambda(|X|-k)^+\bigr)\le\rho_{s,t}(-\lambda|X|),$$

with integrable bounds, so that dominated convergence applies. Since $h_{Z_k}(X)\le R(X)\le\rho_{s,t}(X)$ by Step 2, we obtain, for every $\lambda>0$,

$$\mathbb{E}[\rho_{s,t}(X)]-\frac{\kappa}{\lambda}\le\liminf_k\mathbb{E}[h_{Z_k}(X)]\le\mathbb{E}[R(X)]\le\mathbb{E}[\rho_{s,t}(X)].$$

Letting $\lambda\to\infty$ gives $\mathbb{E}[R(X)]=\mathbb{E}[\rho_{s,t}(X)]$. As $R(X)\le\rho_{s,t}(X)$ and $\rho_{s,t}(X)$ is integrable, $R(X)=\rho_{s,t}(X)$ $\mathbb{P}$-a.s., which is (3.2).

*Step 4: minimality.* If (3.2) holds on $L^p(\mathcal{F}_t)$ with $\alpha$, then it holds on $L^\infty(\mathcal{F}_t)$, and $c_{s,t}\le\alpha$ by Proposition 3.4 (b) applied to $\tilde\rho$. $\square$

---

## Appendix B. Proof of Proposition 4.1

*Proof of Proposition 4.1.* *Step 1.* For $(\beta,q)\in U$, the dual representation (4.1) gives $c^{\beta,q}_{s,t}\ge\mathbb{E}[-\Lambda^{\beta,q}_{s,t}X\mid\mathcal{F}_s]-\rho_{s,t}(X)$ for all $X\in L^\infty(\mathcal{F}_t)$. Hence, by definition (3.1) of the penalty,

$$c_{s,t}\bigl(\Lambda^{\beta,q}_{s,t}\bigr)\le c^{\beta,q}_{s,t}. \tag{B.1}$$

*Step 2 (linearization).* For $(\beta,q)\in U$, set $\Lambda_v:=\Lambda^{\beta,q}_{s,v}$, $b:=\Lambda\beta$ and $\eta:=\Lambda q$ on $[s,t]$, so that

$$\Lambda_v=1-\int_s^v b_w\,dw+\int_s^v\eta_w\cdot dW_w,\qquad 0\le b\le\mu\Lambda,\quad|\eta|\le\mu\Lambda. \tag{B.2}$$

Since $\Lambda_v>0$, $\Lambda_vG(v,\beta_v,q_v)=\hat G(v,\Lambda_v,b_v,\eta_v)$, where

$$\hat G(v,\lambda,b,\eta):=\sup_{(y,z)\in\mathbb{R}\times\mathbb{R}^d}\bigl\{-by+\eta\cdot z-\lambda g(v,y,z)\bigr\}\ge 0$$

is convex and lower semicontinuous in $(\lambda,b,\eta)\in[0,+\infty)\times\mathbb{R}\times\mathbb{R}^d$, as a supremum of linear functions. Conversely, let $K$ be the set of predictable $(b,\eta)\in L^2(\Omega\times[s,t])$ satisfying the inequalities in (B.2), with $\Lambda$ defined by the identity in (B.2). For $(b,\eta)\in K$, the processes $\beta:=(b/\Lambda)1_{\{\Lambda>0\}}$ and $q:=(\eta/\Lambda)1_{\{\Lambda>0\}}$ belong to $U$, and $\Lambda=\Lambda^{\beta,q}_{s,\cdot}$, since $b=\eta=0$ on $\{\Lambda=0\}$ and both processes solve $d\Lambda=\Lambda(-\beta\,dv+q\cdot dW)$, $\Lambda_s=1$. Hence, for $Z\in L^1(\mathcal{F}_t)$,

$$\phi(Z):=\inf\bigl\{\mathbb{E}[c^{\beta,q}_{s,t}]:(\beta,q)\in U,\ \Lambda^{\beta,q}_{s,t}=Z\bigr\}=\inf\bigl\{J(b,\eta):(b,\eta)\in K,\ \Lambda_t=Z\bigr\},$$

with $\inf\emptyset:=+\infty$ and $J(b,\eta):=\mathbb{E}\bigl[\int_s^t\hat G(v,\Lambda_v,b_v,\eta_v)\,dv\bigr]$.

*Step 3 (compactness).* The set $K$ is convex, closed and bounded in $L^2$, since $\mathbb{E}[\Lambda_v^2]\le e^{\mu^2(v-s)}$, hence weakly compact. The map $(b,\eta)\mapsto\Lambda_t$ is affine and continuous from $L^2$ to $L^2(\mathcal{F}_t)$, hence weakly continuous. The functional $J$ is convex and, by Fatou's lemma, lower semicontinuous on $K$, hence weakly lower semicontinuous. Since $J$ is convex, $K$ is convex and $(b,\eta)\mapsto\Lambda_t$ is affine, the function $((b,\eta),Z)\mapsto J(b,\eta)$ on $\{(b,\eta)\in K,\ \Lambda_t=Z\}$, and $+\infty$ elsewhere, is jointly convex, so that $\phi$ is convex by [Roc74, Theorem 1]. It is also lower semicontinuous on $L^1(\mathcal{F}_t)$: let $Z_n\to Z$ in $L^1(\mathcal{F}_t)$ and, passing to a subsequence, assume $\phi(Z_n)\to\liminf_n\phi(Z_n)<\infty$; choose $(b_n,\eta_n)\in K$, for $n$ large enough, with $\Lambda^n_t=Z_n$ and $J(b_n,\eta_n)\le\phi(Z_n)+1/n$; a further subsequence converges weakly to some $(b,\eta)\in K$, with $\Lambda_t=Z$ and $J(b,\eta)\le\lim_n\phi(Z_n)$. Taking $Z_n:=Z$, the infimum defining $\phi(Z)$ is attained whenever it is finite.

*Step 4 (duality).* By (4.1) with $X=0$, there is $(\beta,q)\in U$ with $c^{\beta,q}_{s,t}=0$, so that $\phi$ is proper. For $X\in L^\infty(\mathcal{F}_t)$, the essential supremum in (4.1) is attained, so that

$$\sup_{Z\in L^1(\mathcal{F}_t)}\bigl\{\mathbb{E}[-ZX]-\phi(Z)\bigr\}=\sup_{(\beta,q)\in U}\mathbb{E}\bigl[-\Lambda^{\beta,q}_{s,t}X-c^{\beta,q}_{s,t}\bigr]=\mathbb{E}[\rho_{s,t}(X)].$$

By Step 3 and the Fenchel–Moreau theorem [FS16, Theorem A.65] on $L^1(\mathcal{F}_t)$, whose dual is $L^\infty(\mathcal{F}_t)$, and by (3.4), for all $Z\in\mathcal{Z}_{s,t}$,

$$\phi(Z)=\sup_{X\in L^\infty(\mathcal{F}_t)}\mathbb{E}\bigl[-ZX-\rho_{s,t}(X)\bigr]=\mathbb{E}[c_{s,t}(Z)].$$

**(a).** Assume first $\mathbb{E}[c_{s,t}(Z)]<\infty$. Since $\phi(Z)=\mathbb{E}[c_{s,t}(Z)]$, by Step 3 there is $(\beta^*,q^*)\in U$ with $\Lambda^{\beta^*,q^*}_{s,t}=Z$ and $\mathbb{E}[c^{\beta^*,q^*}_{s,t}]=\mathbb{E}[c_{s,t}(Z)]$. By (B.1), $c_{s,t}(Z)\le c^{\beta,q}_{s,t}$ for every $(\beta,q)\in U$ with $\Lambda^{\beta,q}_{s,t}=Z$; hence $c^{\beta^*,q^*}_{s,t}=c_{s,t}(Z)$. In general, let $A_n:=\{n-1\le c_{s,t}(Z)<n\}\in\mathcal{F}_s$, let $(\beta^0,q^0)\in U$ with $c^{\beta^0,q^0}_{s,t}=0$ (Step 4), so that $c_{s,t}\bigl(\Lambda^{\beta^0,q^0}_{s,t}\bigr)=0$ by (B.1), and let $Z_n:=1_{A_n}Z+1_{A^c_n}\Lambda^{\beta^0,q^0}_{s,t}$. By Proposition 3.4 (a), $c_{s,t}(Z_n)=1_{A_n}c_{s,t}(Z)\le n$, so that the first case gives $(\beta^n,q^n)\in U$ with $\Lambda^{\beta^n,q^n}_{s,t}=Z_n$ and $c^{\beta^n,q^n}_{s,t}=c_{s,t}(Z_n)$. Since $(A_n)_n$ is an $\mathcal{F}_s$-partition of $\Omega$, $(\beta^*,q^*):=\sum_n1_{A_n}(\beta^n,q^n)$ on $(s,t]$ belongs to $U$, and $\Lambda^{\beta^*,q^*}_{s,t}=\sum_n1_{A_n}Z_n=Z$ and $c^{\beta^*,q^*}_{s,t}=\sum_n1_{A_n}c_{s,t}(Z_n)=c_{s,t}(Z)$; minimality follows from (B.1) as before.

**(b).** By (a), by (4.2), by (B.1) at $(s,u)$ and at $(u,t)$, and by (3.6), letting $c^{\beta^*,q^*}=:c^*$,

$$c_{s,t}(Z)=c^*_{s,u}+\mathbb{E}\bigl[\Lambda^*_{s,u}c^*_{u,t}\mid\mathcal{F}_s\bigr]\ge c_{s,u}(\Lambda^*_{s,u})+\mathbb{E}\bigl[\Lambda^*_{s,u}c_{u,t}(\Lambda^*_{u,t})\mid\mathcal{F}_s\bigr]=\Gamma_{s,u,t}(\Lambda^*_{s,u},\Lambda^*_{u,t})\ge c_{s,t}(Z).$$

Hence equality holds throughout, and $(\Lambda^*_{s,u},\Lambda^*_{u,t})\in\Phi_u(Z)$ attains the essential infimum in (IC). Since $c_{s,t}(Z)<\infty$ and both inequalities in (B.1) hold termwise, $c_{s,u}(\Lambda^*_{s,u})=c^*_{s,u}$ and $\mathbb{E}\bigl[\Lambda^*_{s,u}(c^*_{u,t}-c_{u,t}(\Lambda^*_{u,t}))\mid\mathcal{F}_s\bigr]=0$, where the integrand is nonnegative; since $\Lambda^*_{s,u}>0$, $c_{u,t}(\Lambda^*_{u,t})=c^*_{u,t}$. $\square$

---

## References

[AFP12] Beatrice Acciaio, Hans Föllmer, and Irina Penner. "Risk assessment for uncertain cash flows: model ambiguity, discounting ambiguity, and the role of bubbles." *Finance Stoch.* 16.4 (2012), pp. 669–709. doi: 10.1007/s00780-012-0176-1.

[AP11] Beatrice Acciaio and Irina Penner. "Dynamic risk measures." In: *Advanced Mathematical Methods for Finance*. Ed. by Giulia Di Nunno and Bernt Øksendal. Springer, Heidelberg, 2011, pp. 1–34. doi: 10.1007/978-3-642-18412-3_1.

[ADEH99] Philippe Artzner, Freddy Delbaen, Jean-Marc Eber, and David Heath. "Coherent measures of risk." *Math. Finance* 9.3 (1999), pp. 203–228. doi: 10.1111/1467-9965.00068.

[ADE+07] Philippe Artzner, Freddy Delbaen, Jean-Marc Eber, David Heath, and Hyejin Ku. "Coherent multiperiod risk adjusted values and Bellman's principle." *Ann. Oper. Res.* 152 (2007), pp. 5–22. doi: 10.1007/s10479-006-0132-6.

[BF09] Sara Biagini and Marco Frittelli. "On the extension of the Namioka–Klee theorem and on the Fatou property for risk measures." In: *Optimality and Risk—Modern Trends in Mathematical Finance*. Ed. by Freddy Delbaen, Miklós Rásonyi, and Christophe Stricker. Springer, Berlin, 2009, pp. 1–28. doi: 10.1007/978-3-642-02608-9_1.

[BCP17] Tomasz R. Bielecki, Igor Cialenco, and Marcin Pitera. "A survey of time consistency of dynamic risk measures and dynamic performance measures in discrete time: LM-measure perspective." *Probab. Uncertain. Quant. Risk* 2, Paper No. 3 (2017). doi: 10.1186/s41546-017-0012-9.

[Bio08] Jocelyne Bion-Nadal. "Dynamic risk measures: time consistency and risk measures from BMO martingales." *Finance Stoch.* 12.2 (2008), pp. 219–244. doi: 10.1007/s00780-007-0057-1.

[Bio09] Jocelyne Bion-Nadal. "Time consistent dynamic risk processes." *Stochastic Process. Appl.* 119.2 (2009), pp. 633–654. doi: 10.1016/j.spa.2008.02.011.

[CMMM11] Simone Cerreia-Vioglio, Fabio Maccheroni, Massimo Marinacci, and Luigi Montrucchio. "Risk measures: rationality and diversification." *Math. Finance* 21.4 (2011), pp. 743–774. doi: 10.1111/j.1467-9965.2010.00450.x.

[CDK06] Patrick Cheridito, Freddy Delbaen, and Michael Kupper. "Dynamic monetary risk measures for bounded discrete-time processes." *Electron. J. Probab.* 11.3 (2006), pp. 57–106. doi: 10.1214/EJP.v11-302.

[Del02] Freddy Delbaen. "Coherent risk measures on general probability spaces." In: *Advances in Finance and Stochastics*. Ed. by Klaus Sandmann and Philipp J. Schönbucher. Springer, Berlin, 2002, pp. 1–37. doi: 10.1007/978-3-662-04790-3_1.

[Del06] Freddy Delbaen. "The structure of m-stable sets and in particular of the set of risk neutral measures." In: *In Memoriam Paul-André Meyer: Séminaire de Probabilités XXXIX*. Vol. 1874. Lecture Notes in Math. Springer, Berlin, 2006, pp. 215–258. doi: 10.1007/978-3-540-35513-7_17.

[DPR10] Freddy Delbaen, Shige Peng, and Emanuela Rosazza Gianin. "Representation of the penalty term of dynamic concave utilities." *Finance Stoch.* 14.3 (2010), pp. 449–472. doi: 10.1007/s00780-009-0119-7.

[DS05] Kai Detlefsen and Giacomo Scandolo. "Conditional and dynamic convex risk measures." *Finance Stoch.* 9.4 (2005), pp. 539–561. doi: 10.1007/s00780-005-0159-6.

[DR24] Giulia Di Nunno and Emanuela Rosazza Gianin. "Fully dynamic risk measures: horizon risk, time-consistency, and relations with BSDEs and BSVIEs." *SIAM J. Financial Math.* 15.2 (2024), pp. 399–435. doi: 10.1137/23M1546804.

[DK13] Samuel Drapeau and Michael Kupper. "Risk preferences and their robust representation." *Math. Oper. Res.* 38.1 (2013), pp. 28–62. doi: 10.1287/moor.1120.0560.

[DKRT16] Samuel Drapeau, Michael Kupper, Emanuela Rosazza Gianin, and Ludovic Tangpi. "Dual representation of minimal supersolutions of convex BSDEs." *Ann. Inst. Henri Poincaré Probab. Stat.* 52.2 (2016), pp. 868–887. doi: 10.1214/14-AIHP664.

[EPQ97] Nicole El Karoui, Shige Peng, and Marie-Claire Quenez. "Backward stochastic differential equations in finance." *Math. Finance* 7.1 (1997), pp. 1–71. doi: 10.1111/1467-9965.00022.

[ER09] Nicole El Karoui and Claudia Ravanelli. "Cash subadditive risk measures and interest rate ambiguity." *Math. Finance* 19.4 (2009), pp. 561–590. doi: 10.1111/j.1467-9965.2009.00380.x.

[Fan53] Ky Fan. "Minimax theorems." *Proc. Nat. Acad. Sci. U.S.A.* 39.1 (1953), pp. 42–47. doi: 10.1073/pnas.39.1.42.

[FKM14] Walter Farkas, Pablo Koch-Medina, and Cosimo Munari. "Beyond cash-additive risk measures: when changing the numéraire fails." *Finance Stoch.* 18.1 (2014), pp. 145–173. doi: 10.1007/s00780-013-0220-9.

[FLRZ26a] Matteo Ferrari, Roger J. A. Laeven, Emanuela Rosazza Gianin, and Marco Zullino. *Characterization of BSDE-induced dynamic risk measures via acceptance sets*. 2026. arXiv: 2611.35922 [q-fin.MF].

[FLRZ26b] Matteo Ferrari, Roger J. A. Laeven, Emanuela Rosazza Gianin, and Marco Zullino. *Financial resilience evaluation: from conditional expectations to dynamic convex risk measures*. 2026. arXiv: 2606.30070 [q-fin.MF].

[FP06] Hans Föllmer and Irina Penner. "Convex risk measures and the dynamics of their penalty functions." *Statist. Decisions* 24.1 (2006), pp. 61–96. doi: 10.1524/stnd.2006.24.1.61.

[FS02] Hans Föllmer and Alexander Schied. "Convex measures of risk and trading constraints." *Finance Stoch.* 6.4 (2002), pp. 429–447. doi: 10.1007/s007800200072.

[FS16] Hans Föllmer and Alexander Schied. *Stochastic Finance: An Introduction in Discrete Time*. 4th ed. De Gruyter Graduate. De Gruyter, Berlin, 2016. doi: 10.1515/9783110463453.

[FM11] Marco Frittelli and Marco Maggis. "Dual representation of quasi-convex conditional maps." *SIAM J. Financial Math.* 2.1 (2011), pp. 357–382. doi: 10.1137/09078033X.

[FR02] Marco Frittelli and Emanuela Rosazza Gianin. "Putting order in risk measures." *J. Bank. Finance* 26.7 (2002), pp. 1473–1486. doi: 10.1016/S0378-4266(02)00270-4.

[FR04] Marco Frittelli and Emanuela Rosazza Gianin. "Dynamic convex risk measures." In: *Risk Measures for the 21st Century*. Ed. by Giorgio Szegö. John Wiley & Sons, Chichester, 2004, pp. 227–248.

[HWWX26] Xia Han, Qiuqi Wang, Ruodu Wang, and Jianming Xia. "Cash-subadditive risk measures without quasi-convexity." *Math. Oper. Res.* 51.2 (2026), pp. 1205–1226. doi: 10.1287/moor.2022.0312.

[HS01] Lars Peter Hansen and Thomas J. Sargent. "Robust control and model uncertainty." *Amer. Econ. Rev.* 91.2 (2001), pp. 60–66. doi: 10.1257/aer.91.2.60.

[LFRZ25] Roger J. A. Laeven, Matteo Ferrari, Emanuela Rosazza Gianin, and Marco Zullino. *Measuring financial resilience using backward stochastic differential equations*. 2025. arXiv: 2505.07502 [q-fin.MF].

[LRZ26] Roger J. A. Laeven, Emanuela Rosazza Gianin, and Marco Zullino. "Star-shaped and dynamic return risk measures via BSDEs." *Finance Stoch.* 30.3 (2026), pp. 903–950. doi: 10.1007/s00780-026-00598-4.

[LS14] Roger J. A. Laeven and Mitja Stadje. "Robust portfolio choice and indifference valuation." *Math. Oper. Res.* 39.4 (2014), pp. 1109–1141. doi: 10.1287/moor.2014.0646.

[MMR06] Fabio Maccheroni, Massimo Marinacci, and Aldo Rustichini. "Ambiguity aversion, robustness, and the variational representation of preferences." *Econometrica* 74.6 (2006), pp. 1447–1498. doi: 10.1111/j.1468-0262.2006.00716.x.

[MR15] Elisa Mastrogiacomo and Emanuela Rosazza Gianin. *Time-consistency of cash-subadditive risk measures*. 2015. arXiv: 1512.03641 [q-fin.RM].

[MR19] Elisa Mastrogiacomo and Emanuela Rosazza Gianin. "Time-consistency of risk measures: how strong is such a property?" *Decis. Econ. Finance* 42.1 (2019), pp. 287–317. doi: 10.1007/s10203-019-00233-2.

[PP90] Étienne Pardoux and Shige Peng. "Adapted solution of a backward stochastic differential equation." *Systems Control Lett.* 14.1 (1990), pp. 55–61. doi: 10.1016/0167-6911(90)90082-6.

[PR15] Irina Penner and Anthony Réveillac. "Risk measures for processes and BSDEs." *Finance Stoch.* 19.1 (2015), pp. 23–66. doi: 10.1007/s00780-014-0243-x.

[Rie04] Frank Riedel. "Dynamic coherent risk measures." *Stochastic Process. Appl.* 112.2 (2004), pp. 185–200. doi: 10.1016/j.spa.2004.03.004.

[Roc74] R. Tyrrell Rockafellar. *Conjugate Duality and Optimization*. Vol. 16. CBMS-NSF Regional Conference Series in Applied Mathematics. SIAM, Philadelphia, PA, 1974.

[RS06] Andrzej Ruszczyński and Alexander Shapiro. "Optimization of convex risk functions." *Math. Oper. Res.* 31.3 (2006), pp. 433–452. doi: 10.1287/moor.1050.0186.

[Wil91] David Williams. *Probability with Martingales*. Cambridge University Press, Cambridge, 1991. doi: 10.1017/CBO9780511813658.
