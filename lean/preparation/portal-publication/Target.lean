import Mathlib

open Matrix
open scoped BigOperators Kronecker ComplexOrder

abbrev WolkGuhne.Bits (m : ℕ) := Fin m → Fin 2

/-- Computational basis of the two halves of the chain. -/
abbrev WolkGuhne.Sys (m : ℕ) := WolkGuhne.Bits m × WolkGuhne.Bits m

noncomputable def WolkGuhne.pauliX : Matrix (Fin 2) (Fin 2) ℂ := !![0, 1; 1, 0]

noncomputable def WolkGuhne.pauliZ : Matrix (Fin 2) (Fin 2) ℂ := !![1, 0; 0, -1]

/-- The three Pauli matrices in the order X, Y, Z. -/
noncomputable def WolkGuhne.pauli (l : Fin 3) : Matrix (Fin 2) (Fin 2) ℂ :=
  ![WolkGuhne.pauliX, Complex.I • (WolkGuhne.pauliX * WolkGuhne.pauliZ), WolkGuhne.pauliZ] l

/-- A site operator is a tensor product with one non-identity factor. -/
noncomputable def WolkGuhne.localOp {m : ℕ} (j : Fin m)
    (A : Matrix (Fin 2) (Fin 2) ℂ) : Matrix (WolkGuhne.Bits m) (WolkGuhne.Bits m) ℂ :=
  Matrix.of fun x y =>
    ∏ i, (Function.update (fun _ : Fin m => (1 : Matrix (Fin 2) (Fin 2) ℂ)) j A) i
      (x i) (y i)

/-- Sites with zero-based indices below m act on the first tensor factor. -/
noncomputable def WolkGuhne.siteOp (m : ℕ) (k : Fin (2 * m))
    (A : Matrix (Fin 2) (Fin 2) ℂ) : Matrix (WolkGuhne.Sys m) (WolkGuhne.Sys m) ℂ :=
  if h : k.val < m then WolkGuhne.localOp ⟨k.val, h⟩ A ⊗ₖ 1
  else 1 ⊗ₖ WolkGuhne.localOp ⟨k.val - m, by omega⟩ A

/-- Squared total spin J² in Pauli normalization. -/
noncomputable def WolkGuhne.totalSpinSq (m : ℕ) : Matrix (WolkGuhne.Sys m) (WolkGuhne.Sys m) ℂ :=
  ∑ l : Fin 3, (∑ k : Fin (2 * m), WolkGuhne.siteOp m k (WolkGuhne.pauli l)) ^ 2

/-- The gradient weight 2k - N - 1 with the paper's one-based site numbering. -/
noncomputable def WolkGuhne.gradientWeight (m : ℕ) (k : Fin (2 * m)) : ℂ :=
  (((2 * (k.val + 1) : ℝ) - 2 * m - 1 : ℝ) : ℂ)

/-- Squared gradient spin B² from Appendix D. -/
noncomputable def WolkGuhne.gradientSq (m : ℕ) : Matrix (WolkGuhne.Sys m) (WolkGuhne.Sys m) ℂ :=
  ∑ l : Fin 3, (∑ k : Fin (2 * m),
    WolkGuhne.gradientWeight m k • WolkGuhne.siteOp m k (WolkGuhne.pauli l)) ^ 2

/-- A state is separable across the cut if it is a finite convex mixture of product states. -/
def WolkGuhne.IsSeparable {X Y : Type*} [Fintype X] [Fintype Y]
    (ρ : Matrix (X × Y) (X × Y) ℂ) : Prop :=
  ∃ (n : ℕ) (p : Fin n → ℝ) (σ : Fin n → Matrix X X ℂ) (τ : Fin n → Matrix Y Y ℂ),
    (∀ t, 0 ≤ p t) ∧
      (∑ t, p t = 1) ∧
      (∀ t, ((σ t).PosSemidef ∧ (σ t).trace = 1) ∧ ((τ t).PosSemidef ∧ (τ t).trace = 1)) ∧
      ρ = ∑ t, (p t : ℂ) • (σ t ⊗ₖ τ t)

/-- Appendix D, (D3), with the classical endpoint given in the preceding paragraph. -/
def wishpool_target_prop : Prop :=
  ∀ m : ℕ, 2 ≤ m → ∀ ρ : Matrix (WolkGuhne.Sys m) (WolkGuhne.Sys m) ℂ,
    ρ.PosSemidef → ρ.trace = 1 → WolkGuhne.IsSeparable ρ →
      (ρ * WolkGuhne.gradientSq m).trace.re ≤
        6 * (2 * (m : ℝ)) +
          (((2 * (m : ℝ)) ^ 4 / 4 +
            2 * (2 * (m : ℝ) - 1) * (2 * (m : ℝ)) * (2 * (m : ℝ) + 1) / 3 -
            6 * (2 * (m : ℝ))) / (2 * (2 * (m : ℝ)))) *
              (ρ * WolkGuhne.totalSpinSq m).trace.re
