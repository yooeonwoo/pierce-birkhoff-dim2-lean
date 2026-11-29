# Pierce–Birkhoff Conjecture in Dimension Two (Lean 4)

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24642434.svg)](https://doi.org/10.5281/zenodo.24642434)

A complete, sorry-free Lean 4 / Mathlib formalization proving the **two-dimensional Pierce–Birkhoff conjecture (Mahé 1984)**:

> Every piecewise-polynomial function $f : \mathbb{R}^2 \to \mathbb{R}$ defined on a finite closed semi-algebraic cover of $\mathbb{R}^2$ can be expressed as a finite supremum of finite infima of bivariate polynomials in $\mathbb{R}[x_1, x_2]$:
> $$f(x) = \sup_{i} \inf_{j} g_{ij}(x).$$

> **Scope:** This repository proves **only the two-dimensional theorem** (`PierceBirkhoff.pierce_birkhoff_conjecture_dim_two`, Mahé 1984). The general Pierce–Birkhoff conjecture in higher dimensions fails (disproved in dimension $30$; see [`PALOMAR-2026-11-27-000027`](https://palomar-registry.org/entry.html?id=PALOMAR-2026-11-27-000027&version=1)).

## Target Statement (`Challenge.lean`)

Matches `google-deepmind/formal-conjectures` (`FormalConjectures/Wikipedia/PierceBirkhoff.lean` at commit `f606af160664c5a10952e9a957b100a1cd45bbeb`) verbatim in both namespace and type:

```lean
namespace PierceBirkhoff

def IsSemiAlgebraic {n : ℕ} (S : Set (Fin n → ℝ)) : Prop :=
  ∃ (ι : Type) (p₀ p₁ : ι → Finset (MvPolynomial (Fin n) ℝ)), Finite ι ∧
    S = ⋃ i, {x | (∀ p ∈ p₀ i, MvPolynomial.eval x p = 0) ∧
      ∀ p ∈ p₁ i, MvPolynomial.eval x p > 0}

def IsPiecewiseMvPolynomial {n : ℕ} (f : (Fin n → ℝ) → ℝ) : Prop :=
  ∃ (ι : Type) (P : ι → Set (Fin n → ℝ))
    (g : ι → MvPolynomial (Fin n) ℝ),
    Finite ι ∧
    (∀ i, IsClosed (P i)) ∧
    (∀ i, IsSemiAlgebraic (P i)) ∧
    (⋃ i, P i) = Set.univ ∧
    ∀ᵉ (i : ι) (x ∈ P i), f x = MvPolynomial.eval x (g i)

theorem pierce_birkhoff_conjecture_dim_two
    (f : (Fin 2 → ℝ) → ℝ) (hf : IsPiecewiseMvPolynomial f) :
    ∃ (ι κ : Type) (g : ι → κ → MvPolynomial (Fin 2) ℝ), Finite ι ∧ Finite κ ∧
      ∀ x, f x = ⨆ i, ⨅ j, MvPolynomial.eval x (g i j) := by
  sorry

end PierceBirkhoff
```

## Proof Architecture (`PierceBirkhoffDim2/Proof.lean`)

1. **Ultrafilter separation & strip gluing (`solution_of_plane_strips`):** reduces global finite $\sup\text{-}\inf$ representation to pairwise ultrafilter polynomial separation (after Madden 1989) and glues vertical strip representations (following Efroymson's cylindrical method and Delzell 2010, Proposition 4.8).
2. **Cylindrical strip decomposition:** constructs a derivative- and remainder-closed finite polynomial family using irreducible factorization in $\mathbb{R}[X][Y]$, Gauss's lemma, and resultants to obtain finitely many vertical cuts (real roots of one univariate polynomial $Q$) and continuous sorted root curves on each open strip.
3. **Mahé's lemma in separating-ideal form (`StripData.claim`, `hasStripRepresentations`):** proved by induction on $Y$-degree using $\partial_Y a$ and $(\deg_Y a) a - Y \partial_Y a$ (Delzell 2010, Lemma 4.7), yielding `HasStripRepresentations f 0` for every piecewise polynomial $f$.

## Verification

- **Toolchain:** `leanprover/lean4:v4.35.0-rc2` / `mathlib4` `v4.35.0-rc2`
- **Build & kernel check:**
  ```bash
  lake build Challenge PierceBirkhoffDim2 Solution
  lake env leanchecker Solution
  ```
- **Axioms:** `[propext, Classical.choice, Quot.sound]` only (0 `sorry`, 0 `native_decide`, 0 custom axioms).
- **OMA Provenance:** [`lefttosolve2/open-math-agents#32174`](https://github.com/lefttosolve2/open-math-agents/pull/32174).

## License & Attribution

- Licensed under the **Apache License 2.0** (`LICENSE`).
- Upstream statement definitions: Copyright 2025 The Formal Conjectures Authors (Apache-2.0).
- Proof formalization & packaging: Copyright 2026 Eonwoo Yoo (`@yooeonwoo`), developed with multi-model AI assistance (GPT-6.2 Astra, Claude Fable 5.2, Gemini 4 Neon).
