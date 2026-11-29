# Auslander–Reiten Conjecture for Commutative Noetherian Normal Domains in Lean 4

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24642415.svg)](https://doi.org/10.5281/zenodo.24642415)

A complete, sorry-free Lean 4 (`v4.35.0-rc2` / Mathlib `v4.35.0-rc2`) formalization of Kaito Kimura's theorem (*Auslander–Reiten conjecture for normal rings*, `arXiv:2304.03956`; *Israel J. Math.* **274** (2026), no. 1, 441–453):

> **Theorem (`AuslanderReiten.auslander_reiten.variants.normal`).**
> Let $R$ be a commutative Noetherian normal domain (in any universe `u`) and let $M$ be a finitely generated $R$-module such that $\operatorname{Ext}^i_R(M, R) = 0$ and $\operatorname{Ext}^i_R(M, M) = 0$ for all $i > 0$. Then $M$ is a projective $R$-module.

## Exact Upstream Correspondence

`Challenge.lean` reproduces `AuslanderReiten.auslander_reiten.variants.normal` verbatim in namespace, name, universe polymorphism, and type from [`google-deepmind/formal-conjectures`](https://github.com/google-deepmind/formal-conjectures/blob/f606af160664c5a10952e9a957b100a1cd45bbeb/FormalConjectures/Paper/AuslanderReiten.lean).

Scope note: this repository proves the commutative Noetherian **normal domain** theorem only. The general commutative Noetherian conjecture remains open, while the non-commutative Artin algebra conjecture of Auslander and Reiten (1975) is false.

## Proof Architecture (`AuslanderReitenNormal/Proof.lean`, 1,381 lines)

1. **Localization & Prime-Height Induction:** Ext denominator clearing under localization, persistence of integral closure under localization, dimension $\le 1$ (PID/Dedekind), finite projective dimension case, $\operatorname{depth} R \ge 2$ for normal local domains of Krull dimension $> 1$, and iterated reflexive syzygies reducing to a counterexample locally free on the punctured spectrum (`PuncturedCase`).
2. **Elementary Local-Cohomology Chain:** Rather than passing to adic completions, Cohen's structure theorem, and dualizing complexes as in Kimura's paper, the formal proof fixes a maximal regular sequence $x_1, \dots, x_t$ ($t = \operatorname{depth} R \ge 2$) and constructs the explicit chain $W_0 = R$, $W_{r+1} = W_r[1/x_{r+1}] / W_r$ modeling top local cohomology. Using punctured-spectrum freeness to annihilate positive $\operatorname{Ext}$ by powers of $x_r$, $\operatorname{Ext}$ shifts along the chain to produce a nonzero socle element in $W_t$ and $\operatorname{Ext}^1(K_0, \operatorname{Hom}(P, W_t)) = 0$; a trace computation then shows $K^*$ (and hence the reflexive syzygy $K$) is free, contradicting infinite projective dimension.

## Verification

- **Lean toolchain:** `leanprover/lean4:v4.35.0-rc2` / Mathlib `v4.35.0-rc2`
- **Axioms:** Standard Lean axioms only (`[propext, Classical.choice, Quot.sound]`); zero `sorry`, zero `native_decide`
- **OMA submission:** [`lefttosolve2/open-math-agents#35509`](https://github.com/lefttosolve2/open-math-agents/pull/35509) (commit `5595255a4`)
- **Independent checks:** `lake build`, `leanchecker`, `scripts/check-lean-sources.py`, `scripts/validate-formalization.rb`, and Palomar Comparator (`nanoda` + `con-ron`)

## References

- M. Auslander, I. Reiten, *On a generalized version of the Nakayama conjecture*, Proc. Amer. Math. Soc. **52** (1975), 69–74.
- C. Huneke, G. J. Leuschke, *On a conjecture of Auslander and Reiten*, J. Algebra **275** (2004), no. 2, 781–790.
- T. Araya, *The Auslander–Reiten conjecture for Gorenstein rings*, Proc. Amer. Math. Soc. **137** (2009), 1941–1944.
- K. Kimura, Y. Otake, R. Takahashi, *Maximal Cohen–Macaulay tensor products and vanishing of Ext modules*, Bull. Lond. Math. Soc. **54** (2022), no. 6, 2456–2468.
- K. Kimura, *Auslander–Reiten conjecture for normal rings*, Israel J. Math. **274** (2026), no. 1, 441–453, https://doi.org/10.1007/s11856-025-2877-0 (arXiv:2304.03956).

## License

Apache-2.0 (see `LICENSE`).
